
# HR Attrition & Retention Analysis

**SQL + Python + Power BI analysis of 1,470 employee records: who leaves, why they leave, which employees are at risk now, and what attrition costs.**

---

## Overview

Employee attrition is expensive and often invisible until people have already left. Beyond the headline attrition rate, a company needs to know which groups leave most, what drives it, and which current employees are at risk.

This project answers those questions in three stages: SQL for the business questions, Python for deeper analysis and risk scoring, and Power BI for a two-page dashboard.

---

## Business Questions

1. What is the overall attrition rate, and which departments and job roles are worst?
2. Does overtime affect attrition?
3. At what point in an employee's tenure are people most likely to leave?
4. How do satisfaction, work-life balance, pay and promotion relate to attrition?
5. Which employees are at high risk of leaving right now?
6. What does attrition cost the company, and where should retention effort go first?

---

## Dataset

- **Source:** IBM HR Analytics Employee Attrition & Performance (Kaggle). It is a fictional dataset created by IBM data scientists, so results show the method, not real company figures.
- **Size:** 1,470 employees, 35 columns
- **Key columns:** `Attrition`, `Department`, `JobRole`, `OverTime`, `YearsAtCompany`, `MonthlyIncome`, `JobSatisfaction`, `EnvironmentSatisfaction`, `WorkLifeBalance`, `DistanceFromHome`, `PerformanceRating`, `YearsSinceLastPromotion`
- Some columns have the same value in every row (such as `EmployeeCount` and `StandardHours`), so I excluded them from the analysis.
- The raw data is not included in this repository. Download it from Kaggle.

---

## Tools

| Area | Tools |
|---|---|
| Business queries | SQL (MySQL) |
| Analysis and risk scoring | Python: Pandas, NumPy, Matplotlib, Seaborn, SciPy |
| Dashboard | Power BI (DAX) |

---

## Approach

### Step 1: SQL for the business questions
I worked through 38 queries, from simple counts to decision-level questions:
- **Attrition rate** overall and by department, job role, gender, marital status, overtime, business travel and education
- **Bands built with `CASE WHEN`:** age, tenure, distance from home
- **Satisfaction factors:** job satisfaction, environment satisfaction, work-life balance, stock options, training and performance rating
- **Window functions and CTEs:** ranking job roles by attrition rate, ranking roles within each department (`PARTITION BY`), and comparing each department with the company average
- **Combined risk groups:** a multi-condition query for employees who work overtime, have low satisfaction and are in their first two years
- **A combined satisfaction score** (average of three satisfaction measures) split into four groups
- **A closing business-recommendation query:** the top attrition drivers that are easiest to fix

### Step 2: Python for deeper analysis
- **Cleaning and checks:** nulls, duplicates, constant columns, and a binary attrition flag
- **Bands and group analysis:** age, tenure and distance bands with `pd.cut`, and attrition rate by `groupby`, `crosstab` and `pivot_table`
- **Visuals:** correlation heatmap, boxplots, stacked bars, scatter plots and histograms
- **Statistical tests:** chi-square for overtime vs attrition and a t-test comparing the income of employees who left with those who stayed
- **Feature engineering:**
  - an overall satisfaction score, the average of environment satisfaction, job satisfaction and work-life balance
  - a rule-based flight-risk score that classifies employees as High, Medium or Low risk
  - an income deviation feature, comparing each person's pay to their department average with `transform`
- **Business calculations:** an estimated attrition cost and a prioritisation of the segments with the highest rate and the largest headcount
- I skipped the machine-learning questions on purpose and plan to return to them later.

### Step 3: Power BI (2 pages)
- **Page 1, attrition overview:** KPI cards (total employees, average income, average tenure, attrition rate), and charts for attrition by department, by overtime, by tenure band and by job role, with department and gender slicers
- **Page 2, risk analysis:** KPI cards (high-risk employees, estimated cost, share of high-risk employees, average satisfaction score), attrition rate by satisfaction score, employees by risk category, a job-role matrix and a risk-category slicer
- **DAX measures:** attrition rate, high-risk count and share, satisfaction score, and estimated cost

---

## Key Results

| Metric | Result |
|---|---|
| Employees analysed | 1,470 |
| Overall attrition rate | 16.12% |
| Average monthly income | about 6.5K |
| Average tenure | about 7 years |
| Attrition rate with overtime vs without | 31% vs 10% |
| High-risk employees (rule-based score) | 153 (10.41% of employees) |
| Risk categories | Medium 679, Low 638, High 153 |
| Estimated attrition cost | about 6.81M (assumption below) |

### Attrition by department
Sales 21%, Human Resources 19%, Research & Development 14%.

### Highest and lowest attrition job roles
Sales Representative 40%, Laboratory Technician 24%, Human Resources 23%, Sales Executive 17%, Research Scientist 16%. The lowest are Manager 5% and Research Director 3%.

### Attrition cases by tenure
0 to 2 years: 102, 3 to 5 years: 60, 6 to 10 years: 55, 10+ years: 20.

### What I found
- **Overtime is the strongest single pattern.** Employees working overtime leave at about three times the rate of those who don't.
- **Attrition is front-loaded.** The largest number of leavers (102) comes from employees in their first two years.
- **Sales roles are the hot spot.** Sales Representatives leave at 40%, far above the company average.
- **Attrition rate falls as overall satisfaction rises.** The lowest satisfaction groups have the highest rates, though they are small groups.
- **About one in ten employees is currently flagged as high risk.**

### Suggested actions (based on the findings above)
1. Review overtime workload and policy, starting with the highest-attrition roles.
2. Strengthen onboarding and check-ins during the first two years.
3. Focus retention effort on Sales Representatives and Laboratory Technicians.
4. Use the high-risk list for manager conversations, and track satisfaction as an early-warning signal.

---

## Repository Structure

```
hr-attrition-analysis/
├── README.md
├── sql/
│   └── attrition_queries.sql
├── notebooks/
│   └── hr_attrition_analysis.ipynb
├── powerbi/
│   └── HR_Attrition_Dashboard.pbix
├── images/                 # dashboard screenshots
└── .gitignore              # raw data is not committed
```

---

## How to Reproduce

1. Download the dataset from Kaggle ().
2. Create a MySQL database, import the CSV as a table called `employees`, and run the queries in `sql/`.
3. Run the notebook in `notebooks/` to build the satisfaction score, risk categories and exported file.
4. Open the dashboard in `powerbi/` and point it at the exported file.

---

## What I Learned

- **Start with the business question.** SQL first made the later analysis more focused.
- **Averages hide risk.** The overall rate is 16%, but one role is at 40%.
- **Feature engineering creates decisions.** Combining three columns into a satisfaction score and a risk category turned raw data into a list of people and groups to act on.
- **Check group sizes** before trusting a rate.
- **State your assumptions.** The cost figure only means something if the 50% assumption is written next to it.

---

## Next Steps

- Add significance tests and effect sizes for the main findings to the write-up
- Build a logistic regression model after learning machine learning, and compare it with the rule-based risk score
- Add a pay-fairness view (income deviation by department) to the dashboard

---
data is collected from kaggle
## Author

**[Ahraz]** |
