CREATE TABLE IF NOT EXISTS cardiovascular_records (
    patient_id TEXT PRIMARY KEY,
    age INTEGER NOT NULL,
    sex TEXT NOT NULL,
    resting_bp INTEGER NOT NULL,
    cholesterol INTEGER NOT NULL,
    max_heart_rate INTEGER NOT NULL,
    fasting_blood_sugar TEXT NOT NULL,
    exercise_angina TEXT NOT NULL,
    chest_pain_type TEXT NOT NULL,
    synthetic_heart_disease_label INTEGER NOT NULL
        CHECK (synthetic_heart_disease_label IN (0, 1))
);
