-- Weekly retention, GA4 public sample e-commerce data (BigQuery)
WITH activity AS (
  SELECT DISTINCT user_pseudo_id,
    DATE_TRUNC(PARSE_DATE('%Y%m%d', event_date), WEEK(MONDAY)) AS week
  FROM `bigquery-public-data.ga4_obfuscated_sample_ecommerce.events_*`
  WHERE _TABLE_SUFFIX BETWEEN '20201102' AND '20210131'
),
cohorts AS (
  SELECT user_pseudo_id, MIN(week) AS cohort_week FROM activity GROUP BY 1
),
counts AS (
  SELECT cohort_week, DATE_DIFF(week, cohort_week, WEEK(MONDAY)) AS week_number,
    COUNT(*) AS users
  FROM activity JOIN cohorts USING (user_pseudo_id)
  GROUP BY 1, 2
)
SELECT cohort_week, week_number, users,
  ROUND(100 * users / FIRST_VALUE(users) OVER (
    PARTITION BY cohort_week ORDER BY week_number), 2) AS retention_pct
FROM counts
ORDER BY 1, 2;
