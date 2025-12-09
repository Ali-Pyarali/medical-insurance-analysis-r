# ================================================
# Medical Insurance Data Analysis using R
# ================================================

# ---------------------------------
# Loading in the necessary packages
# ---------------------------------

library(ggplot2) # For plotting
library(dplyr) # Data Manipulation
library(gridExtra) # Combining multiple ggplots in a grid
library(corrplot) # Correlation matrix plots
library(car) # Tool for ANOVA 
library(multcompView) # Tukey HSD groupings
library(psych) # Stats, correlations and p-values
library(readr) # Reading csv files

# ---------------------------------
# Loading Dataset
# ---------------------------------
data <- read.csv("wesavemed_dataset.csv")


# ---------------------------------
# Data Cleaning
# ---------------------------------
head(data)
tail(data)

# Check for nulls and duplicates
sum(is.null(data))
sum(duplicated(data))

# Dropping duplicates
data <- distinct(data)
sum(duplicated(data))

# Inspect column names and structure
colnames(data)
str(data)

# Converting certain columns to required data types
data$sex <- as.factor(data$sex)
data$smoker <- as.factor(data$smoker)
data$region <- as.factor(data$region)

# Confirm structure again
str(data)

# Summary statistics
summary(data)


# ================================================
# Visual Analysis
# ================================================

# a) Density Plot of Insurance Premiums
ggplot(data, aes(x=charges)) + 
  geom_density(fill = "blue", alpha=0.5) + 
  ggtitle("Density Plot of Insurance Across Customer") + 
  xlab("Charges")+
  ylab("Density")


# b) Boxplot by gender
ggplot(data, aes(x=sex, y=charges))+
  geom_boxplot(fill = "lightgreen")+
  ggtitle("Boxplot of Insurance Premium per Gender")+
  xlab("Gender")+
  ylab("Insurance Premium")


# c) Boxplot by region
ggplot(data, aes(x=region, y=charges))+
  geom_boxplot(fill = "orange")+
  ggtitle("Boxplot of Insurance Premium per Region")+
  xlab("Region")+
  ylab("Insurance Premium")


# d) Boxplot by BMI category 
#     overweight, obese)
# Transforming the BMI column 
data$bmi_category <- cut(
  data$bmi, 
  breaks = c(0, 18.5, 24.9, 29.9, Inf),
  labels = c("Underweight", "Healthy", "Overweight", "Obese"))


ggplot(data, aes(x=bmi_category, y=charges))+
  geom_boxplot(fill = "pink")+
  ggtitle("Boxplot of Insurance Premium per BMI")+
  xlab("BMI")+
  ylab("Insurance Premium")


# e) Scatter plot: Age vs Charges with regression line
ggplot(data, aes(x=age, y=charges)) +
  geom_point(size=3, color="yellow")+
  geom_smooth(method = "lm", se = FALSE, color="red")+
  ggtitle("Scatter Plot of Insurance Premium per Age")+
  xlab("Age")+ 
  ylab("Insurance Premium")



# ================================================
# ANOVA and Tukey HSD
# ================================================

# a) Region
# H0: The mean insurance are the same across all regions
# H1: At least one region has a significantly different mean insurance premium

anova_region <- aov(charges ~ region, data = data) # ANOVA Test
summary(anova_region)
TukeyHSD(anova_region) # Tukey Test

# Result: Statistically significant (p < 0.05), indicating 
# differences in mean charges across regions


# b) Gender
# H0: The mean insurance premiums are equal between males and females
# H1: There is a significant difference in average premiums between genders

anova_gender <- aov(charges ~ sex, data = data) # ANOVA Test
summary(anova_gender)
TukeyHSD(anova_gender) # Tukey Test

# Result: Statistically significant (p < 0.05), suggesting a 
# difference in average charges between genders


# c) Smoking
# H0: Smokers and non-smokers have equal average insurance premium
# H1: There is significant difference in insurance premiums between smokers and non-smokers

anova_smoking <- aov(charges ~ smoker, data = data) # ANOVA Test
summary(anova_smoking)
TukeyHSD(anova_smoking) # Tukey Test

# Result: Statistically significant (p < 0.05), showing higher 
# charges for smokers than non-smokers


# ================================================
# Correlation and Hypothesis Testing
# ================================================

# The statistical significance value of 5% is used to reject Null 
# Hypothesis

# Hypothesis For Each Category:
# Correlation between AGE and insurance premium
# H0: There is no correlation between age and insurance premium.
# H1: There is a correlation between age and insurance premium.

# Hypothesis between BMI and insurance premium
# H0: There is no correlation between BMI and insurance premium.
# H1: There is a correlation between BMI and insurance premium.

# Hypothesis between number of children and insurance premium
# H0: There is no correlation between number of children and insurance premium.
# H1: There is a correlation between number of children and insurance premium.


# Running Correlation Test
cor.test(data$age, data$charges)
# Result: Statistically significant correlation (p < 0.05) 
# between age and insurance charges


cor.test(data$children, data$charges)
# Result: Moderate correlation (p < 0.05) between number of 
# children and insurance charges


cor.test(data$bmi, data$charges)
# Result: Positive correlation (p < 0.05) between BMI and 
# insurance charges


# Correlation Matrix
# Selecting relevant numeric columns
cor_data <- data[, c("age", "children", "bmi", "charges")]
cor_matrix <- cor(cor_data)
print(cor_matrix)

# Plot of Correlation Matrix
corrplot(cor_matrix, method = "color", type="full",
         tl.cex = 1, tl.col = "black", addCoef.col = "black")

# ================================================
# End of Analysis
# ================================================