# Cardiovascular Risk Analysis

## Project overview

An educational analysis exploring relationships between selected health indicators and a synthetic heart-disease outcome label.

**Tools:** Microsoft Excel, PostgreSQL, descriptive statistics and visual analysis.  
**Dataset:** 400 fully synthetic records included in this repository.

## Objectives

- Inspect data quality, missing values and variable distributions.
- Explore patterns across demographic and clinical-style indicators.
- Compare elevated resting-BP and fasting-glucose flags against the synthetic outcome label.\n- Examine elevated resting-BP prevalence across age bands.\n- Compare synthetic outcome rates across typical, atypical, non-anginal and asymptomatic chest-pain categories.\n- Distinguish synthetic outcome labels from mortality: the dataset contains no death records.
- Create clear charts and communicate analytical limitations.
- Demonstrate an Excel-based educational scoring workflow.

## Dashboard preview

![Cardiovascular analysis preview](./dashboard-preview.svg)

The [live interactive portfolio dashboard](https://adannaya-ctrl.github.io/Adannaya-ctrl/) includes age-band BP analysis, BP/glucose-flag comparisons, chest-pain outcome rates and a clear mortality-data limitation. This is an exploratory synthetic-data dashboard, not a clinical report.

## Project assets

- [Synthetic cardiovascular dataset](./data/synthetic_cardiovascular_records.csv)
- [PostgreSQL analysis queries](./sql/analysis.sql)
- [Excel analysis and scoring guide](./documentation/excel_analysis_guide.md)
- [Validation summary](./documentation/validation_summary.md)

## Analysis plan

1. Import the CSV into Excel and PostgreSQL.
2. Validate data types, missing values and category values.
3. Calculate descriptive statistics.
4. Compare distributions by the synthetic outcome label.
5. Build charts for age, blood pressure, cholesterol and maximum heart rate.
6. Explain findings without overstating causation or predictive performance.

## Health and modelling disclaimer

This is an educational data-analysis project, not a clinical tool. The records and outcome label are synthetic. The example score is not medically validated and must not be used to diagnose, screen, treat or make individual medical decisions. Associations in an artificial dataset do not establish causation.

## Current status

Synthetic dataset, SQL exploration and Excel analysis guide are included. The cardiovascular section of the interactive portfolio dashboard has been expanded with exploratory risk-factor and age analysis. Native Power BI authoring and live PostgreSQL execution remain separate tasks.

- [PostgreSQL schema](./sql/schema.sql)
