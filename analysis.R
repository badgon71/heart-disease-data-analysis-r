
# STEP 1 — Load Dataset

data <- read.csv("data/heart_dataset_with_issues.csv")

# Preview dataset
head(data)
str(data)
summary(data)


# STEP 2 — Check Missing Values

colSums(is.na(data))


# STEP 3 — Fix Missing Values (Using Median Imputation)

data$chol[is.na(data$chol)] <- median(data$chol, na.rm = TRUE)
data$trestbps[is.na(data$trestbps)] <- median(data$trestbps, na.rm = TRUE)
data$thalach[is.na(data$thalach)] <- median(data$thalach, na.rm = TRUE)

# Check again
colSums(is.na(data))




# STEP 4 — Detect & Handle Outliers (IQR Method)


#  Cholesterol Outliers
boxplot(data$chol, main="Cholesterol Outliers", col="lightblue")

Q1_chol <- quantile(data$chol, 0.25)
Q3_chol <- quantile(data$chol, 0.75)
IQR_chol <- Q3_chol - Q1_chol

lower_chol <- Q1_chol - 1.5 * IQR_chol
upper_chol <- Q3_chol + 1.5 * IQR_chol

data$chol[data$chol < lower_chol] <- lower_chol
data$chol[data$chol > upper_chol] <- upper_chol

boxplot(data$chol, main="Cholesterol After IQR Fix", col="lightgreen")


# Oldpeak Outliers
boxplot(data$oldpeak, main="Oldpeak Outliers", col="orange")

Q1_op <- quantile(data$oldpeak, 0.25)
Q3_op <- quantile(data$oldpeak, 0.75)
IQR_op <- Q3_op - Q1_op

lower_op <- Q1_op - 1.5 * IQR_op
upper_op <- Q3_op + 1.5 * IQR_op

data$oldpeak[data$oldpeak < lower_op] <- lower_op
data$oldpeak[data$oldpeak > upper_op] <- upper_op

boxplot(data$oldpeak, main="Oldpeak After IQR Fix", col="pink")



# STEP 5 — Fix Invalid Data (Negative Blood Pressure)

data$trestbps[data$trestbps < 0] <- median(data$trestbps[data$trestbps > 0])
min(data$trestbps)


# STEP 6 — Remove Duplicate Rows

sum(duplicated(data))
data <- data[!duplicated(data), ]
sum(duplicated(data))


# STEP 7 — Fix Inconsistencies (Sex Column)

table(data$sex)

data$sex[data$sex == "M"] <- 1
data$sex[data$sex == "F"] <- 0

data$sex <- as.numeric(data$sex)

table(data$sex)


# STEP 8 — Convert Types / Categorization

# Age grouping (3 equal groups)
data$age_group <- cut(
  data$age,
  breaks = 3,
  labels = c("Young","Middle","Old")
)
table(data$age_group)

# Convert categorical variables to factor
data$cp <- as.factor(data$cp)
data$fbs <- as.factor(data$fbs)
data$restecg <- as.factor(data$restecg)
data$exang <- as.factor(data$exang)
data$slope <- as.factor(data$slope)
data$ca <- as.factor(data$ca)
data$thal <- as.factor(data$thal)
data$target <- as.factor(data$target)

str(data)



# STEP 9 — Normalization (Min–Max Scaling)

cols <- c("age","trestbps","chol","thalach","oldpeak")

for (col in cols) {
  data[[col]] <- (data[[col]] - min(data[[col]])) /
    (max(data[[col]]) - min(data[[col]]))
}

summary(data[, cols])


# STEP 10 — Filtering Examples

filter_age <- subset(data, age > 0.6)
filter_chol <- subset(data, chol > 0.7)
filter_disease <- subset(data, target == 1)

head(filter_age)
head(filter_chol)
head(filter_disease)

nrow(filter_age)
nrow(filter_chol)
nrow(filter_disease)


# STEP 11 — Class Balance Check
table(data$target)
prop.table(table(data$target))
dim(data)


# STEP 12 — Descriptive Statistics 

library(dplyr)

numeric_vars <- data %>% select(age, trestbps, chol, thalach, oldpeak)

descriptive_stats <- data.frame(
  Variable = colnames(numeric_vars),
  Mean = sapply(numeric_vars, mean),
  Median = sapply(numeric_vars, median),
  Min = sapply(numeric_vars, min),
  Max = sapply(numeric_vars, max),
  Range = sapply(numeric_vars, function(x) max(x) - min(x)),
  SD = sapply(numeric_vars, sd),
  IQR = sapply(numeric_vars, IQR)
)

descriptive_stats


# STEP 13 — EDA (Histograms, Barplots, Boxplots)

# Age Distribution
hist(data$age, main="Age Distribution", xlab="Age (scaled)",
     col="skyblue", border="white")

# Sex Distribution
barplot(table(data$sex), main="Gender Distribution",
        xlab="Sex (0=Female,1=Male)", col=c("pink","lightblue"))

# Chest Pain
barplot(table(data$cp), main="Chest Pain Types",
        xlab="Chest Pain Type", col="orange")

# Cholesterol
hist(data$chol, main="Cholesterol Distribution",
     xlab="Cholesterol (scaled)", col="green", border="white")

boxplot(data$chol, main="Cholesterol Boxplot", col="lightgreen")

# Heart Rate
hist(data$thalach, main="Heart Rate Distribution",
     xlab="Heart Rate (scaled)", col="purple", border="white")

# Target Variable
barplot(table(data$target), main="Heart Disease Distribution",
        xlab="Target", col=c("grey","red"))

# Age vs Disease
boxplot(age ~ target, data=data, main="Age vs Disease",
        xlab="Target", ylab="Age (scaled)", col="yellow")




# STEP 14 — Variation / Spread Comparisons

# Heart Rate vs Chest Pain
boxplot(thalach ~ cp, data=data,
        main="Heart Rate Across Chest Pain Types",
        xlab="Chest Pain Type", ylab="Heart Rate (scaled)",
        col="lightblue")

# Cholesterol vs Disease
boxplot(chol ~ target, data=data,
        main="Cholesterol Variation Across Disease Class",
        xlab="Target", ylab="Cholesterol (scaled)",
        col="lightgreen")



# STEP 15 — Correlation Analysis

numeric_cols <- c("age","trestbps","chol","thalach","oldpeak")
cor_matrix <- cor(data[, numeric_cols])
cor_matrix



# STEP 16 — Train/Test Split

set.seed(123)

sample_index <- sample(1:nrow(data), 0.7*nrow(data))

train_data <- data[sample_index, ]
test_data  <- data[-sample_index, ]

nrow(train_data)
nrow(test_data)


# STEP 17 — Save Clean Dataset


write.csv(data, "cleaned_heart_dataset.csv", row.names = FALSE)



