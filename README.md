
# ✨ Statistical Analysis of Factors Influencing Automobile Fuel Efficiency ✨

Welcome to the official repository for the **Statistical Analysis of Factors Influencing Automobile Fuel Efficiency**.
This project was completed as part of the *Probability and Statistics*
The study examines how key automotive attributes—such as weight, horsepower, displacement, and cylinder count—impacted fuel efficiency between **1970 and 1982**, using the well-known **Auto-MPG dataset**.
It demonstrates end-to-end statistical analysis: sampling, descriptive statistics, inferential testing, and data interpretation.

![img](https://github.com/shamlanoufer/Statistical-Analysis-of-Factors-Influencing-Automobile-Fuel-Efficiency/blob/8de88cb8a98c4d298e658b67bd6399d45cb83321/MPG.png)
---

## 🚗 Project Overview

This report explores the relationships between vehicle characteristics and **miles per gallon (mpg)**, providing insights into how engineering choices affected fuel efficiency during the global oil crisis era.

📘 **Dataset Used:** Auto-MPG Dataset (UCI Machine Learning Repository)
📊 **Sample Size:** 50 automobiles (simple random sampling)
🛠️ **Tools:** RStudio, R language, statistical packages, data visualization methods

---

## 🔗 Repository Contents

📄 **Report (PDF):** Full statistical analysis
📁 **R Scripts:** Commands used for sampling, descriptive analysis, visualizations, and hypothesis testing
📊 **Charts & Tables:** MPG distribution, displacement, horsepower, weight, acceleration, chi-square & t-test outputs

---

## 🌟 Key Highlights

### 1️⃣ Comprehensive Statistical Workflow

This project covers every stage of statistical analysis:

* Data sampling & classification
* Descriptive statistics
* Visualization using bar charts, box plots & pie charts
* Inferential statistics (Welch’s t-test & Chi-square test)
* Hypothesis development & testing
* Interpretation of results with real-world significance

---

## 📈 Major Findings

### 🔹 Cylinder Count vs Fuel Efficiency

✔️ 4-cylinder vehicles show **significantly higher mpg** than 8-cylinder vehicles
✔️ Strong statistical evidence (p < 0.0000000001)

### 🔹 Weight vs Fuel Efficiency

✔️ Lighter vehicles have meaningfully higher mpg
✔️ One of the **strongest predictors** of fuel efficiency

### 🔹 Horsepower & Displacement

✔️ Lower horsepower and lower engine displacement are strongly linked to better mpg

### 🔹 Cylinders vs Country of Origin

✔️ Statistically significant association
✔️ Japan → exclusively 4-cylinders
✔️ USA → dominant in 8-cylinders
✔️ Europe → mostly 4-cylinders

---

## 🧪 Statistical Methods Used

* **Descriptive Analysis:**
  Mean, median, mode, variance, standard deviation, frequency tables
* **Visual Techniques:**
  Pie charts, bar graphs, box plots
* **Inferential Tests:**

  * Welch’s t-test (no equal variance assumption)
  * Chi-square test of independence
* **Assumptions Checked:**
  CLT-based normality, independence, categorical exclusivity

---

## 🛠️ Technologies & Tools

* **Software:** RStudio
* **Programming Language:** R
* **Libraries:** `ggplot2`, `dplyr`, `stats`, `gridExtra`
* **Documentation Tools:** Microsoft Word, PDF generation
* **Dataset:** Auto-MPG (UCI ML Repository)

---

## 🚀 How to Run the Analysis

### Prerequisites

* R and RStudio installed
* Required R packages (`ggplot2`, `dplyr`, `readr`, `stats`)

### Steps

```bash
git clone https://github.com/yourusername/FuelEfficiency-StatisticalAnalysis.git
cd FuelEfficiency-StatisticalAnalysis
```

Open **RStudio → File → Open Project** and run scripts in order:

1. `01_data_import.R`
2. `02_sampling.R`
3. `03_descriptive_analysis.R`
4. `04_inferential_tests.R`
5. `05_visualizations.R`

Output charts and statistics will automatically generate.

---

## 🧭 Study Structure

### **Chapter 1 — Introduction**

Historical background, problem statement, research significance & objectives

### **Chapter 2 — Literature Review**

Fuel efficiency studies from 1973 oil crisis to modern EPA trends

### **Chapter 3 — Theory & Methodology**

Sampling, variable structures, descriptive & preliminary analysis

### **Chapter 4 — Results**

T-tests, chi-square tests, statistical outputs, interpretations

### **Chapter 5 — Discussion & Conclusion**

Summary of insights, limitations, and recommendations

---

## 📝 Design Principles Applied

* Accuracy of statistical assumptions
* Proper variable classification
* CLT justification for mean comparisons
* Clear visualization standards
* Ethical & transparent data usage

---

## 🏆 Project Outcomes

✔️ Identified key predictors of historical fuel efficiency
✔️ Demonstrated strong statistical evidence for weight & engine size effects
✔️ Produced a clean, well-structured academic analysis
✔️ Created reproducible R scripts for future study expansion

---

## 📄 License

This project is created solely for academic purposes under the **Probability and Statistics module at SLIIT City University**.
All materials—including analyses, visualizations, and interpretations—are intended for educational use only.

---

