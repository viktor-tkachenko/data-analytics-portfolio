# Email Engagement Analysis: Cohorts and RFM

Two views of how accounts engage with marketing emails: **cohort retention** (when accounts drop off) and **RFM segmentation** (which accounts are still active). Data extraction with **SQL (BigQuery)**, RFM in **Python (Google Colab)**, cohort dashboard in **Tableau Public**.

**Links**
- Cohort dashboard: [Cohort Analysis (Tableau Public)](https://public.tableau.com/app/profile/viktor.tkachenko/viz/CohortAnalysis_17944827212530/Cohortanalysis)
- RFM notebook: [Google Colab](https://colab.research.google.com/drive/1xrLsSI_r6zO5DFv35pp1cmo_e1oAJLtN?usp=sharing)

## Data
Source: Google BigQuery (`data-analytics-mate.DA`), tables `account`, `account_session`, `session` and `email_visit`. "Activity" in both parts means a visit to the store from a marketing email, not general product use.

## Part 1. Cohort analysis
- **Cohort:** accounts grouped by the week of their creation date (weeks 45-53 and 1-5).
- **Retention:** share of the cohort's accounts with an email visit in week N after creation. Accounts that never visited stay in the denominator, so week 0 is not 100%.
- The SQL query returns one row per account and visit date (`sql/cohort_analysis.sql`); the cohort table is built in Tableau.

![Cohort Analysis](tableau/cohort_analysis.png)

| Week after creation | 0 | 1 | 2 | 3 | 4 | 5 |
|---|---|---|---|---|---|---|
| Retention range across cohorts | 6.0-9.3% | 7.1-11.2% | 4.6-7.6% | 3.7-6.7% | 2.1-4.5% | 0.0-0.2% |

Cohorts are very similar to each other: the shape of the decline is the same, with a peak in weeks 0-1 and a steady fall afterwards. About 83% of new accounts do not return from an email at all.

### Recommendations
1. **Week 0: onboarding.** Most new accounts never come back, so the biggest potential is in the first days. A welcome series of 2-3 emails during the first week, each with a clear next step.
2. **Weeks 1-2: retention before the main drop.** Retention falls noticeably after week 1. Send personalised content based on the user's first activity to build the habit.
3. **Weeks 3-4: reactivation.** By week 4 only a few percent of a cohort stay active. Test win-back emails with an incentive (discount, exclusive content) and vary subject line and send time.
4. **Testing and monitoring.** Validate changes with A/B tests and use week-1 retention as the key metric: cohorts are so similar that any improvement will be easy to see.

## Part 2. RFM segmentation
RFM scoring of 4,463 accounts that interacted with emails; one row per account:
- `visit_cnt`: number of distinct emails that led to a visit
- `last_visit_date`: date of the latest visit from an email
- `revenue`: a conditional value, `visit_cnt × 10` (see Limitations)

**Method**
- **R (recency):** days from the account's last visit to the latest visit date in the data: up to 30 days = 3, 31-60 = 2, over 60 = 1.
- **F and M:** split into three equal groups (terciles) by rank, because many accounts have identical values.
- **RFM score** is the three digits together (e.g. `333`); **RFM value** is their mean.

| Segment | Rule | Accounts | Share |
|---|---|---|---|
| Top | RFM value ≥ 2.33 (scores 333, 233, 322, 133) | 1,718 | 38.5% |
| Middle | all others (e.g. 311, 211, 122, 222) | 1,955 | 43.8% |
| Lost | score 111 | 790 | 17.7% |

**Recommended actions**
- **Top:** recent and frequent visitors. Personal offers, loyalty programme, exclusive content. Score 133 (very active before, but no visit for over 60 days) should be monitored so these accounts do not move to Lost.
- **Middle:** the largest group and can move either way. Personalise email content, test send time, seasonal and holiday offers.
- **Lost:** no visit for over 60 days and the lowest activity. One last win-back email, then exclude from the mailing to save resources and keep open-rate metrics healthy.

## Limitations
- Retention and RFM measure engagement with emails only, not product usage or customer value.
- Week 5 is close to zero in every cohort (0.0-0.2%), so it is not used for conclusions; the data for that week are most likely incomplete.
- There are no purchases in the email data, so `revenue` is a conditional value (10 × visits), not real income. Because it is a fixed multiple of visits, M repeats F, and the segmentation is in practice driven by recency and frequency.
- RFM thresholds (30 and 60 days) and three-level scoring were chosen for simplicity; five-level scoring would give finer segments. Segments are not validated against later behaviour.

## Repository structure
- `python/`: Jupyter notebook with the RFM query, scoring, segmentation and charts
- `sql/`: SQL query for the cohort analysis
- `tableau/`: dashboard link and screenshot
