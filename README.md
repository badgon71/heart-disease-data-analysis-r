# Heart Disease Data Analysis using R

A data science course project focused on **data cleaning, preprocessing, exploratory data analysis (EDA), descriptive statistics, visualization, and correlation analysis** using a Heart Disease dataset in R.

> **Note:** This project does not train a predictive machine-learning model. The dataset is cleaned and prepared for possible future modeling.

## Project Overview

The project analyzes a Heart Disease dataset containing demographic and clinical information such as age, resting blood pressure, cholesterol, chest pain type, maximum heart rate, ECG-related features, and a target label for heart disease.

The main goal is to identify and fix data-quality issues, explore the dataset, and prepare a clean and structured version for further analysis.

## Dataset

- **Source:** Kaggle
- **Dataset:** Heart Disease Dataset
- **Original size:** 1,030 rows and 14 columns
- **Target:** `target`
  - `0` = No heart disease
  - `1` = Heart disease
- **Dataset link:** https://www.kaggle.com/datasets/johnsmith88/heart-disease-dataset

## Main Tasks Performed

- Loaded and inspected the dataset
- Checked missing values
- Replaced missing numerical values using median imputation
- Detected and handled outliers using the IQR method
- Corrected invalid negative resting blood pressure values
- Removed duplicate rows
- Standardized inconsistent values in the `sex` column
- Converted categorical variables to factor type
- Created age groups
- Applied Min-Max normalization to selected numerical features
- Checked class distribution
- Calculated descriptive statistics
- Performed exploratory data analysis using histograms, bar plots, and box plots
- Compared feature distributions across categories
- Performed correlation analysis on numerical variables
- Prepared a 70/30 train-test split for possible future modeling
- Saved the cleaned dataset for reuse

## Technologies Used

- **Language:** R
- **Library:** dplyr
- **Environment:** R / RStudio

## Project Structure

```text
heart-disease-data-analysis-r/
│
├── README.md
├── analysis.R
│
├── data/
│   └── heart_dataset_with_issues.csv
│
├── results/
│   ├── age_distribution.png
│   ├── cholesterol_distribution.png
│   ├── class_distribution.png
│   └── ...
│
└── report/
    └── IDS_mid_project_group_B.pdf
```

## How to Run

1. Install R and, if preferred, RStudio.
2. Clone or download this repository.
3. Open the project folder.
4. Install `dplyr` if it is not already installed:

```r
install.packages("dplyr")
```

5. Make sure the dataset is located at:

```text
data/heart_dataset_with_issues.csv
```

6. In `analysis.R`, load the dataset using:

```r
data <- read.csv("data/heart_dataset_with_issues.csv")
```

7. Run the script from the beginning.

## Data Cleaning Workflow

### Missing Values

Missing values in selected numerical columns are replaced using the median of the corresponding column.

### Outlier Handling

The IQR method is used to detect and cap extreme values in selected features such as cholesterol and oldpeak.

### Invalid Values

Invalid negative resting blood pressure values are replaced using the median of valid positive values.

### Duplicate Removal

Duplicate records are removed to reduce repeated observations and improve data quality.

### Categorical Conversion

Relevant variables are converted to factor type so they can be handled correctly during analysis and visualization.

### Normalization

Min-Max scaling is applied to selected continuous variables so that their values fall between 0 and 1.

## Exploratory Data Analysis

The analysis includes:

- Age distribution
- Gender distribution
- Chest pain type distribution
- Cholesterol distribution
- Heart rate distribution
- Heart disease class distribution
- Age vs. heart disease
- Heart rate across chest pain types
- Cholesterol variation across disease classes

## Correlation Analysis

Correlation analysis is performed on selected numerical features:

- Age
- Resting blood pressure
- Cholesterol
- Maximum heart rate
- Oldpeak

This helps examine the strength and direction of relationships between numerical variables.

## Output

The cleaned dataset is saved as:

```text
cleaned_heart_dataset.csv
```

It can be reused for future analysis or machine-learning experiments without repeating the complete preprocessing workflow.

## Academic Context

This project was completed as part of the **Introduction to Data Science** course at **American International University-Bangladesh (AIUB)**.

## Author

**Badhan Ghosh**

- GitHub: https://github.com/badgon71
- LinkedIn: https://linkedin.com/in/ghbadhan71
