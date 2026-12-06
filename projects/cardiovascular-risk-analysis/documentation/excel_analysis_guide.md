# Cardiovascular risk analysis — data and Excel model guide

## Dataset
`synthetic_cardiovascular_records.csv` contains 400 fictional records generated for a spreadsheet analytics demonstration. It is not a clinical dataset and does not describe real patients.

## Excel analysis
1. Import the CSV into Excel as a table named `HeartData`.
2. Use PivotTables or COUNTIFS/AVERAGEIFS to compare indicators across the synthetic label.
3. Create histograms or column charts for age, resting blood pressure and cholesterol.
4. Add a calculated educational score using the example below.

## Example educational risk score
- Age >= 55: 15 points
- Resting blood pressure >= 140: 20 points
- Cholesterol >= 240: 15 points
- Fasting blood sugar = Yes: 10 points
- Exercise angina = Yes: 20 points
- Maximum heart rate < 120: 20 points
- Asymptomatic chest pain category: 10 points

Example Excel structured-reference formula:
`=IF([@age]>=55,15,0)+IF([@resting_bp]>=140,20,0)+IF([@cholesterol]>=240,15,0)+IF([@fasting_blood_sugar]="Yes",10,0)+IF([@exercise_angina]="Yes",20,0)+IF([@max_heart_rate]<120,20,0)+IF([@chest_pain_type]="Asymptomatic",10,0)`

This is a demonstration score, not a medically validated prediction model. Do not use it to estimate an individual's risk or make healthcare decisions. The synthetic label is included for teaching analysis only.
