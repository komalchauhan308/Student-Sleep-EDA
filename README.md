# 🌙 Student Sleep, Screen Time and Academic Performance | R

## 📌 Project Overview

This project explores student sleep patterns, screen time, lifestyle habits and academic performance using R. The dataset contains 500 student records and 25 variables, including sleep duration, bedtime, device usage, caffeine consumption, class attendance and CGPA.

The analysis focuses on how daily routines vary across student groups and how these habits are associated with academic performance.

## 🌐 Live R Report

[View the full R report](https://komalchauhan308.github.io/Student-Sleep-EDA/students_sleep-project.html)

## 🎯 Project Objectives

- Analyze sleep duration and bedtime patterns among students.
- Explore daily screen time and device usage.
- Compare sleep habits across age groups and chronotypes.
- Examine CGPA and class attendance across student categories.
- Understand how lifestyle habits differ among students.
- Present findings through visualizations and observations.

## 🛠️ Tools & Technologies

- **R** – Data analysis and statistical summaries
- **RStudio** – Coding and project development
- **Base R** – Data inspection and cleaning
- **dplyr & tidyr** – Data manipulation
- **ggplot2** – Data visualization
- **R Markdown** – Project reporting

## 📂 Dataset Overview

- **Records:** 500
- **Variables:** 25
- **Missing values:** 51 before cleaning
- **Duplicate records:** 0

Key variables include age, gender, major, chronotype, sleep hours, screen time, primary device, physical activity, class attendance and CGPA.

## 🧹 Data Cleaning

- Checked column names, data types and summary statistics.
- Identified missing values and calculated their percentage by column.
- Replaced missing entries with zero.
- Checked for duplicate records and removed extra spaces from text fields.
- Created age categories for group-level analysis.

## 📊 Exploratory Data Analysis

The project includes 35 analysis questions, along with visualizations and observations.

### 1. Student Demographics

- Distribution by gender and age category
- Major categories and year of study
- Residence type and part-time employment

### 2. Sleep and Screen Time

- Average sleep duration by chronotype
- Daily screen time by age category
- Bedtime patterns and pre-sleep screen time
- Primary device usage and device-free habits before bed

### 3. Lifestyle and Academic Performance

- Napping frequency and caffeine consumption
- Energy levels and class attendance
- CGPA across semester types
- Study hours across primary device categories

## 🖼️ Key Visualizations

### Student Distribution by Gender

![Student Distribution by Gender](images/gender-distribution.png)

### Students by Residence Type

![Students by Residence Type](images/residence-type.png)

### Class Attendance

![Class Attendance](images/class-attendance.png)

## 📈 Key Findings

- Young adults were the largest age group, with 305 students.
- Smartphones were the most common primary device, used by 271 students.
- Around one in four students followed a device-free routine before bed.
- Early Birds had the highest average weekday sleep duration at 7.57 hours and the lowest average pre-sleep screen time at 22.2 minutes.
- Average CGPA was approximately 2.79 overall, with Summer having the lowest average among the semester types.
- Class attendance was similar across age groups.

## 📂 Repository Structure

```text
Student-Sleep-EDA/
├── images/
│   ├── class-attendance.png
│   ├── gender-distribution.png
│   └── residence-type.png
├── Student_sleep project.R
├── students_sleep project.Rmd
├── students_sleep-project.html
├── student_sleep_screen_time_academic_performance.csv
└── README.md
```

## 🚀 How to Run This Project

1. Clone or download this repository.
2. Install R and RStudio.
3. Keep the CSV and project files in the same folder.
4. Install the required R packages: `dplyr`, `tidyr`, `ggplot2` and `rmarkdown`.
5. Open the `.Rmd` file in RStudio and select **Knit** to generate the HTML report.

## 💡 Conclusion

The analysis highlights differences in sleep, screen use and daily routines across student groups. The findings describe patterns in the dataset rather than proving that any particular habit causes changes in academic performance.

## 👩‍💻 Author

**Komal Chauhan**

Aspiring Data Analyst | Power BI | SQL | Python | Excel | R

- GitHub: [Komal Chauhan](https://github.com/komalchauhan308)
- LinkedIn: [Komal Chauhan](https://www.linkedin.com/in/komal-chauhan-dataanalyst/)

---

*This project is part of my Data Analytics portfolio, focusing on data cleaning, exploratory analysis, visualization and reporting in R.*