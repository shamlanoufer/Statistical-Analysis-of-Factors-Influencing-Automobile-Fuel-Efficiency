# ======================================================================
# 1. INITIAL SETUP & DATA PREPARATION
# ======================================================================

# Set working directory
setwd("C:/Users/Shamla Noufer/Documents/Shamla Noufer/HD/Year 2/Sem 1/Probability and Statistics/Assignment/Automobile Fuel Efficiency")

# Install and load required packages
install.packages("ggplot2") #for graphs
install.packages("dplyr") #for data manipulation
install.packages("stringr") #to extract car brand from car names

library(ggplot2)
library(dplyr)
library(stringr)

# Load dataset
auto <- read.table("autompg.data", header = FALSE, sep = "", quote = "\"", na.strings = "?", stringsAsFactors = FALSE)
# Add column names
colnames(auto) <- c("mpg", "cylinders", "displacement", "horsepower", "weight",
                    "acceleration", "model_year", "origin", "car_name")

# Display structure
str(auto)

# Take a random sample of 50
set.seed(123)
sample_index <- sample(1:nrow(auto), 50)
auto_sample <- auto[sample_index, ]

# Save and reload
write.csv(auto_sample, "auto_sample.csv", row.names = FALSE)
auto_sample <- read.csv("auto_sample.csv", stringsAsFactors = FALSE)

# Extract brand from car_name
auto_sample$brand <- word(auto_sample$car_name, 1)
auto_sample$brand <- as.factor(auto_sample$brand)

# Convert some columns properly
auto_sample$origin <- factor(auto_sample$origin,
                             levels = c(1, 2, 3),
                             labels = c("USA", "Europe", "Japan"))

auto_sample$cylinders <- factor(auto_sample$cylinders,
                                levels = c(4, 6, 8),
                                labels = c("4 cylinders", "6 cylinders", "8 cylinders"))

# ======================================================================
# 2. DEMOGRAPHIC / CATEGORICAL ANALYSIS
# ======================================================================

# ----------------------------- Origin -----------------------------
origin_count <- table(auto_sample$origin)
pie(origin_count,
    labels = paste(names(origin_count), "-", origin_count),
    col = c("skyblue", "lightgreen", "lightcoral"),
    main = "Pie Chart of Car Origins")

# ----------------------------- Model Year -----------------------------
year_ranges <- cut(auto_sample$model_year,
                   breaks = c(69, 74, 79, 82),
                   labels = c("1970–1974", "1975–1979", "1980–1982"),
                   include.lowest = TRUE)
year_range_count <- table(year_ranges)
pie(year_range_count,
    labels = paste(names(year_range_count), "-", year_range_count),
    col = c("lightblue", "lightgreen", "lightcoral"),
    main = "Pie Chart of Model Year Ranges")

# ----------------------------- Cylinders -----------------------------
cylinder_count <- table(auto_sample$cylinders)
pie(cylinder_count,
    labels = paste(names(cylinder_count), "-", cylinder_count),
    col = c("lightblue", "lightgreen", "lightcoral"),
    main = "Pie Chart of Cylinder Counts")

# ----------------------------- Car Brands -----------------------------
brand_count <- table(auto_sample$brand)
barplot(brand_count,
        col = "lightblue",
        las = 2,
        main = "Distribution of Car Brands",
        ylab = "Number of Cars",
        cex.names = 0.7)

# ======================================================================
# 3. DESCRIPTIVE ANALYSIS OF NUMERICAL VARIABLES
# ======================================================================

# ----------------------------------------------------------------------
# 3.1. Miles Per Gallon (MPG)
# ----------------------------------------------------------------------

mpg <- auto_sample$mpg
sorted_mpg_array <- sort(mpg)
print(sorted_mpg_array)

mean_mpg <- mean(mpg)
median_mpg <- median(mpg)
mode_mpg <- as.numeric(names(sort(table(mpg), decreasing = TRUE))[1])
range_mpg <- range(mpg)
sd_mpg <- sd(mpg)
var_mpg <- var(mpg)
q1_mpg <- quantile(mpg, 0.25)
q3_mpg <- quantile(mpg, 0.75)

ggplot(auto_sample, aes(x = mpg)) +
  geom_histogram(binwidth = 3, fill = "#CC79A7", color = "black") +
  labs(title = "Histogram of MPG", x = "Miles per Gallon", y = "Frequency") +
  theme_minimal()

ggplot(auto_sample, aes(y = mpg)) +
  geom_boxplot(fill = "#56B4E9", color = "black", outlier.color = "red", outlier.shape = 8) +
  labs(title = "Boxplot of MPG", y = "MPG") +
  theme_minimal()

# ----------------------------------------------------------------------
# 3.2. Displacement
# ----------------------------------------------------------------------

displacement <- auto_sample$displacement
sorted_displacement_array <- sort(displacement)
print(sorted_displacement_array)

mean_disp <- mean(displacement)
median_disp <- median(displacement)
mode_disp <- as.numeric(names(sort(table(displacement), decreasing = TRUE))[1])
range_disp <- range(displacement)
sd_disp <- sd(displacement)
var_disp <- var(displacement)
q1_disp <- quantile(displacement, 0.25)
q3_disp <- quantile(displacement, 0.75)

ggplot(auto_sample, aes(x = displacement)) +
  geom_histogram(binwidth = 50, fill = "skyblue", color = "black") +
  labs(title = "Histogram of Engine Displacement", x = "Displacement (ci)", y = "Frequency") +
  theme_minimal()

ggplot(auto_sample, aes(y = displacement)) +
  geom_boxplot(fill = "lightgreen", color = "black") +
  labs(title = "Boxplot of Engine Displacement", y = "Displacement (ci)") +
  theme_minimal()

# ----------------------------------------------------------------------
# 3.3. Horsepower
# ----------------------------------------------------------------------

horsepower <- auto_sample$horsepower
sorted_hp_array <- sort(horsepower)
print(sorted_hp_array)

mean_hp <- mean(horsepower, na.rm = TRUE)
median_hp <- median(horsepower, na.rm = TRUE)
mode_hp <- as.numeric(names(sort(table(horsepower), decreasing = TRUE))[1])
range_hp <- range(horsepower, na.rm = TRUE)
sd_hp <- sd(horsepower, na.rm = TRUE)
var_hp <- var(horsepower, na.rm = TRUE)
q1_hp <- quantile(horsepower, 0.25, na.rm = TRUE)
q3_hp <- quantile(horsepower, 0.75, na.rm = TRUE)

ggplot(auto_sample, aes(x = horsepower)) +
  geom_histogram(binwidth = 20, fill = "skyblue", color = "black") +
  labs(title = "Histogram of Horsepower", x = "Horsepower", y = "Frequency") +
  theme_minimal()

ggplot(auto_sample, aes(y = horsepower)) +
  geom_boxplot(fill = "lightgreen", color = "black") +
  labs(title = "Boxplot of Horsepower", y = "Horsepower") +
  theme_minimal()

# ----------------------------------------------------------------------
# 3.4. Weight
# ----------------------------------------------------------------------

weight <- auto_sample$weight
sorted_weight_array <- sort(weight)
print(sorted_weight_array)

mean_weight <- mean(weight)
median_weight <- median(weight)
mode_weight <- as.numeric(names(sort(table(weight), decreasing = TRUE))[1])
range_weight <- range(weight)
sd_weight <- sd(weight)
var_weight <- var(weight)
q1_weight <- quantile(weight, 0.25)
q3_weight <- quantile(weight, 0.75)

ggplot(auto_sample, aes(x = weight)) +
  geom_histogram(binwidth = 500, fill = "skyblue", color = "black") +
  labs(title = "Histogram of Vehicle Weight", x = "Weight (lbs)", y = "Frequency") +
  theme_minimal()

ggplot(auto_sample, aes(y = weight)) +
  geom_boxplot(fill = "lightgreen", color = "black") +
  labs(title = "Boxplot of Vehicle Weight", y = "Weight (lbs)") +
  theme_minimal()

# ----------------------------------------------------------------------
# 3.5. Acceleration
# ----------------------------------------------------------------------

acceleration <- auto_sample$acceleration
sorted_acc_array <- sort(acceleration)
print(sorted_acc_array)

mean_acc <- mean(acceleration)
median_acc <- median(acceleration)
mode_acc <- as.numeric(names(sort(table(acceleration), decreasing = TRUE))[1])
range_acc <- range(acceleration)
sd_acc <- sd(acceleration)
var_acc <- var(acceleration)
q1_acc <- quantile(acceleration, 0.25)
q3_acc <- quantile(acceleration, 0.75)

ggplot(auto_sample, aes(x = acceleration)) +
  geom_histogram(binwidth = 1, fill = "skyblue", color = "black") +
  labs(title = "Histogram of Acceleration", x = "Acceleration (sec)", y = "Frequency") +
  theme_minimal()

ggplot(auto_sample, aes(y = acceleration)) +
  geom_boxplot(fill = "lightgreen", color = "black") +
  labs(title = "Boxplot of Acceleration", y = "Acceleration (sec)") +
  theme_minimal()

# ----------------------------------------------------------------------
# 3.6. Summary Table for All Variables
# ----------------------------------------------------------------------

mpg_summary_df <- data.frame(
  Statistic = c("Mean", "Mode", "Median", "Range", "Standard Deviation", "Variance", "Q1 (25th)", "Q3 (75th)"),
  MPG = c(mean_mpg, mode_mpg, median_mpg, paste(range_mpg, collapse = " - "), sd_mpg, var_mpg, q1_mpg, q3_mpg),
  Displacement = c(mean_disp, mode_disp, median_disp, paste(range_disp, collapse = " - "), sd_disp, var_disp, q1_disp, q3_disp),
  Horsepower = c(mean_hp, mode_hp, median_hp, paste(range_hp, collapse = " - "), sd_hp, var_hp, q1_hp, q3_hp),
  Weight = c(mean_weight, mode_weight, median_weight, paste(range_weight, collapse = " - "), sd_weight, var_weight, q1_weight, q3_weight),
  Acceleration = c(mean_acc, mode_acc, median_acc, paste(range_acc, collapse = " - "), sd_acc, var_acc, q1_acc, q3_acc)
)

print(mpg_summary_df)

# ======================================================================
# 4. INFERENTIAL ANALYSIS
# ======================================================================

# ----------------------------- T-Test: Cylinder Count -----------------------------
orderCyl4 <- auto_sample$mpg[auto_sample$cylinders == "4 cylinders"]
orderCyl8 <- auto_sample$mpg[auto_sample$cylinders == "8 cylinders"]

resultCyl <- t.test(orderCyl4, orderCyl8, mu = 0, conf.level = 0.95,
                    alternative = "greater", var.equal = FALSE)
print(resultCyl)

ggplot(auto_sample, aes(x = factor(cylinders), y = mpg)) +
  geom_boxplot(fill = "lightblue") +
  labs(title = "MPG by Cylinder Count", x = "Cylinder Count", y = "MPG") +
  theme_minimal()

# ----------------------------- T-Test: Weight -----------------------------
median_weight <- median(auto_sample$weight, na.rm = TRUE)
low_weight <- auto_sample$mpg[auto_sample$weight <= median_weight]
high_weight <- auto_sample$mpg[auto_sample$weight > median_weight]

result_weight <- t.test(low_weight, high_weight, mu = 0, conf.level = 0.95,
                        alternative = "greater", var.equal = FALSE)
print(result_weight)

ggplot(auto_sample, aes(x = factor(ifelse(weight <= median_weight, "Low Weight", "High Weight")), y = mpg)) +
  geom_boxplot(fill = c("#56B4E9", "#FF9999")) +
  labs(title = "MPG by Vehicle Weight Group", x = "Weight Group", y = "MPG") +
  theme_minimal()

# ----------------------------- T-Test: Horsepower -----------------------------
median_hp <- median(auto_sample$horsepower, na.rm = TRUE)
low_hp <- auto_sample$mpg[auto_sample$horsepower <= median_hp]
high_hp <- auto_sample$mpg[auto_sample$horsepower > median_hp]

result_hp <- t.test(low_hp, high_hp, mu = 0, conf.level = 0.95,
                    alternative = "greater", var.equal = FALSE)
print(result_hp)

ggplot(auto_sample, aes(x = factor(ifelse(horsepower <= median_hp, "Low Horsepower", "High Horsepower")), y = mpg)) +
  geom_boxplot(fill = c("#7FC97F", "#BEAED4")) +
  labs(title = "MPG by Horsepower Group", x = "Horsepower Group", y = "MPG") +
  theme_minimal()

# ----------------------------- T-Test: Displacement -----------------------------
median_disp <- median(auto_sample$displacement, na.rm = TRUE)
low_disp <- auto_sample$mpg[auto_sample$displacement <= median_disp]
high_disp <- auto_sample$mpg[auto_sample$displacement > median_disp]

result_disp <- t.test(low_disp, high_disp, mu = 0, conf.level = 0.95,
                      alternative = "greater", var.equal = FALSE)
print(result_disp)

ggplot(auto_sample, aes(x = factor(ifelse(displacement <= median_disp, "Low Displacement", "High Displacement")), y = mpg)) +
  geom_boxplot(fill = c("pink", "#bab")) +
  labs(title = "MPG by Displacement Group", x = "Displacement Group", y = "MPG") +
  theme_minimal()

# ----------------------------- Chi-Square Test -----------------------------
contingency_table <- table(auto_sample$cylinders, auto_sample$origin)
print(contingency_table)

chi_result <- chisq.test(contingency_table)
print(chi_result)

ggplot(auto_sample, aes(x = factor(cylinders), fill = factor(origin))) +
  geom_bar(position = "dodge") +
  labs(title = "Cylinder Count Distribution by Origin",
       x = "Cylinder Count", y = "Count", fill = "Origin") +
  theme_minimal()

# ======================================================================
# END OF SCRIPT
# ======================================================================

cat("\nAll analyses completed successfully.\n")
