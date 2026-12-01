# RFM Segmentation of Email-Engaged Accounts

RFM segmentation of accounts that visited the store from marketing emails: data extraction with **SQL (BigQuery)**, scoring and segmentation in **Python (Google Colab)**.

**Links**
- Notebook: [Google Colab](https://colab.research.google.com/drive/1xrLsSI_r6zO5DFv35pp1cmo_e1oAJLtN?usp=sharing)

## Data
Source: Google BigQuery (`data-analytics-mate.DA`), tables `account`, `email_visit`, `account_session` and `session` joined by account. One row per account (4,463 accounts that interacted with emails):
- `visit_cnt`: number of distinct emails that led to a visit
- `last_visit_date`: date of the latest visit from an email
- `revenue`: a conditional value, `visit_cnt × 10` (see Limitations)

## Method
- **R (recency):** days from the account's last visit to the latest visit date in the data: up to 30 days = 3, 31-60 = 2, over 60 = 1.
- **F and M:** split into three equal groups (terciles) by rank, because many accounts have identical values.
- **RFM score** is the three digits together (e.g. `333`); **RFM value** is their mean.

| Segment | Rule | Accounts | Share |
|---|---|---|---|
| Top | RFM value ≥ 2.33 (scores 333, 233, 322, 133) | 1,718 | 38.5% |
| Middle | all others (e.g. 311, 211, 122, 222) | 1,955 | 43.8% |
| Lost | score 111 | 790 | 17.7% |

## Findings and recommended actions
- **Top:** recent and frequent visitors. Personal offers, loyalty programme, exclusive content. Score 133 (very active before, but no visit for over 60 days) should be monitored so these accounts do not move to Lost.
- **Middle:** the largest group and can move either way. Personalise email content, test send time, seasonal and holiday offers.
- **Lost:** no visit for over 60 days and the lowest activity. One last win-back email, then exclude from the mailing to save resources and keep open-rate metrics healthy.

## Limitations
- There are no purchases in the email data, so `revenue` is a conditional value (10 × visits), not real income. Because it is a fixed multiple of visits, M repeats F, and the segmentation is in practice driven by recency and frequency.
- The analysis shows engagement with emails, not customer value.
- Thresholds for R (30 and 60 days) and three-level scoring were chosen for simplicity; five-level scoring would give finer segments.
- Segments are not validated against later behaviour.

## Repository structure
- `python/`: Jupyter notebook with the query, scoring, segmentation and charts
