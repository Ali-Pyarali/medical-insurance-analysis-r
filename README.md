# Medical Insurance Cost using R

This project involves exploratory data analysis and statistical testing on a medical insurance dataset to uncover trends and relationships affecting insurance charges.

The dataset includes demographic and lifestyle variables such as age, sex, BMI, region, smoking status, and number of children. The analysis aims to understand how these factors influence insurance premiums.

---

## Key Features

- **Data Cleaning:** Detection and removal of duplicates; data type conversion.
- **Exploratory Visualization:**
  - Density plots of insurance charges
  - Boxplots by gender, region, and BMI category
  - Scatterplot of age vs charges with linear regression
- **Statistical Testing:**
  - One-way ANOVA for region, gender, and smoking status
  - Tukey’s HSD post-hoc test for significant differences
- **Correlation Analysis:**
  - Correlation tests between age, BMI, number of children, and insurance charges
  - Correlation matrix and heatmap visualization

---

## Dataset

- `wesavemed_dataset.csv`: Contains anonymized records of medical insurance customers, including:
  - Age, gender, BMI, number of children
  - Smoking status, region, insurance charges

---

## Technologies Used

- **Language:** R
- **Libraries:** `ggplot2`, `dplyr`, `corrplot`, `car`, `multcompView`, `psych`, `readr`

---

## Objective

Identify which demographic and lifestyle factors significantly impact medical insurance premiums through statistical analysis and visualization.

---

## Insights Extracted

- Smokers are charged significantly higher premiums than non-smokers.
- Regional differences exist in average insurance charges.
- Age and BMI are positively correlated with insurance costs.

---

## Future Improvements
- Apply regression models to quantify the effect of each variable.  
- Expand analysis with larger healthcare datasets.  
- Develop an interactive dashboard to visualize insurance trends.  

