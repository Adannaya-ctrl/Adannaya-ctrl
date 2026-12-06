-- Cardiovascular exploratory analysis (PostgreSQL)
-- IMPORTANT: all 400 records and the outcome label are synthetic.
-- resting_bp >= 140 is an exploratory threshold used only for this demo;
-- fasting_blood_sugar is a Yes/No flag, not a confirmed diabetes diagnosis.
-- The dataset contains no death or mortality column.

-- 1. Overall cohort summary
SELECT COUNT(*) AS records,
       ROUND(AVG(age), 1) AS average_age,
       ROUND(AVG(resting_bp), 1) AS average_resting_bp,
       ROUND(AVG(cholesterol), 1) AS average_cholesterol,
       SUM(CASE WHEN synthetic_heart_disease_label = 1 THEN 1 ELSE 0 END) AS synthetic_positive_outcomes
FROM cardiovascular_records;

-- 2. Synthetic outcome distribution (not deaths)
SELECT synthetic_heart_disease_label, COUNT(*) AS records,
       ROUND(100.0 * COUNT(*) / SUM(COUNT(*)) OVER (), 1) AS pct_of_records
FROM cardiovascular_records
GROUP BY synthetic_heart_disease_label
ORDER BY synthetic_heart_disease_label;

-- 3. Resting BP group x fasting-glucose flag x synthetic outcome
SELECT
  CASE WHEN resting_bp >= 140 THEN 'Resting BP 140+' ELSE 'Resting BP below 140' END AS bp_group,
  fasting_blood_sugar AS fasting_glucose_flag,
  synthetic_heart_disease_label,
  COUNT(*) AS records
FROM cardiovascular_records
GROUP BY 1, 2, 3
ORDER BY 1, 2, 3;

-- 4. Positive synthetic outcome rate by BP and glucose-flag combination
SELECT
  CASE WHEN resting_bp >= 140 THEN 'Resting BP 140+' ELSE 'Resting BP below 140' END AS bp_group,
  fasting_blood_sugar AS fasting_glucose_flag,
  COUNT(*) AS records,
  SUM(CASE WHEN synthetic_heart_disease_label = 1 THEN 1 ELSE 0 END) AS positive_outcomes,
  ROUND(100.0 * SUM(CASE WHEN synthetic_heart_disease_label = 1 THEN 1 ELSE 0 END) / NULLIF(COUNT(*), 0), 1) AS positive_outcome_rate_pct
FROM cardiovascular_records
GROUP BY 1, 2
ORDER BY 1, 2;

-- 5. Age bands and elevated-resting-BP prevalence
WITH age_bands AS (
  SELECT *,
    CASE
      WHEN age < 40 THEN 'Under 40'
      WHEN age < 50 THEN '40-49'
      WHEN age < 60 THEN '50-59'
      WHEN age < 70 THEN '60-69'
      ELSE '70+'
    END AS age_group
  FROM cardiovascular_records
)
SELECT age_group,
       COUNT(*) AS records,
       SUM(CASE WHEN resting_bp >= 140 THEN 1 ELSE 0 END) AS records_with_bp_140_plus,
       ROUND(100.0 * SUM(CASE WHEN resting_bp >= 140 THEN 1 ELSE 0 END) / NULLIF(COUNT(*), 0), 1) AS elevated_bp_flag_pct
FROM age_bands
GROUP BY age_group
ORDER BY MIN(age);

-- 6. Chest-pain category and synthetic outcome rate
SELECT chest_pain_type,
       COUNT(*) AS records,
       SUM(CASE WHEN synthetic_heart_disease_label = 1 THEN 1 ELSE 0 END) AS positive_outcomes,
       ROUND(100.0 * SUM(CASE WHEN synthetic_heart_disease_label = 1 THEN 1 ELSE 0 END) / NULLIF(COUNT(*), 0), 1) AS positive_outcome_rate_pct
FROM cardiovascular_records
GROUP BY chest_pain_type
ORDER BY positive_outcome_rate_pct DESC;

-- 7. Outcome distribution by exercise angina
SELECT exercise_angina, synthetic_heart_disease_label, COUNT(*) AS records
FROM cardiovascular_records
GROUP BY exercise_angina, synthetic_heart_disease_label
ORDER BY exercise_angina, synthetic_heart_disease_label;

-- 8. Descriptive indicators by synthetic outcome
SELECT synthetic_heart_disease_label,
       ROUND(AVG(age), 1) AS avg_age,
       ROUND(AVG(resting_bp), 1) AS avg_resting_bp,
       ROUND(AVG(cholesterol), 1) AS avg_cholesterol,
       ROUND(AVG(max_heart_rate), 1) AS avg_max_heart_rate
FROM cardiovascular_records
GROUP BY synthetic_heart_disease_label;

-- Mortality limitation:
-- Do not calculate deaths from this dataset. No death_status, cause_of_death,
-- follow_up, or mortality field is present. The synthetic outcome label is
-- not a mortality indicator.
