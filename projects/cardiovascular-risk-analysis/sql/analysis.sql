-- Synthetic cardiovascular dataset exploration (PostgreSQL)

-- 1. Overall cohort summary
SELECT COUNT(*) AS records,
       ROUND(AVG(age), 1) AS average_age,
       ROUND(AVG(resting_bp), 1) AS average_resting_bp,
       ROUND(AVG(cholesterol), 1) AS average_cholesterol
FROM cardiovascular_records;

-- 2. Synthetic label distribution
SELECT synthetic_heart_disease_label, COUNT(*) AS records
FROM cardiovascular_records
GROUP BY synthetic_heart_disease_label
ORDER BY synthetic_heart_disease_label;

-- 3. Average indicators by synthetic outcome
SELECT synthetic_heart_disease_label,
       ROUND(AVG(age), 1) AS avg_age,
       ROUND(AVG(resting_bp), 1) AS avg_resting_bp,
       ROUND(AVG(cholesterol), 1) AS avg_cholesterol,
       ROUND(AVG(max_heart_rate), 1) AS avg_max_heart_rate
FROM cardiovascular_records
GROUP BY synthetic_heart_disease_label;

-- 4. Outcome distribution by exercise angina
SELECT exercise_angina, synthetic_heart_disease_label, COUNT(*) AS records
FROM cardiovascular_records
GROUP BY exercise_angina, synthetic_heart_disease_label
ORDER BY exercise_angina, synthetic_heart_disease_label;

-- 5. Average cholesterol by chest pain category
SELECT chest_pain_type,
       ROUND(AVG(cholesterol), 1) AS average_cholesterol,
       COUNT(*) AS records
FROM cardiovascular_records
GROUP BY chest_pain_type
ORDER BY average_cholesterol DESC;
