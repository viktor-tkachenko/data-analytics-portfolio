# Tableau Dashboard: Cohort Analysis

**Live dashboard:** [Cohort Analysis](https://public.tableau.com/app/profile/viktor.tkachenko/viz/CohortAnalysis_17944827212530/Cohortanalysis)

Cohort retention heatmap: rows are weeks of account creation, columns are weeks after creation (0-5). The value is the share of the cohort's accounts with a visit from an email in that week.

![Cohort Analysis](cohort_analysis.png)

## Data
Prepared with `../sql/cohort_analysis.sql`: one row per account and email-visit date.
