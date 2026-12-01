-- Account creation date and email-visit dates per account (source for the cohort dashboard).
-- LEFT JOIN keeps accounts that never visited from an email (visit_date = NULL).
SELECT DISTINCT
  a.id AS account_id,
  s.date AS account_created_date,
  DATE_ADD(s.date, INTERVAL ev.visit_date DAY) AS visit_date
FROM `DA.account` a
JOIN `DA.account_session` acs
  ON a.id = acs.account_id
JOIN `DA.session` s
  ON s.ga_session_id = acs.ga_session_id
LEFT JOIN `DA.email_visit` ev
  ON ev.id_account = a.id
ORDER BY account_created_date
