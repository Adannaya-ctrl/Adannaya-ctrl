# Cardiovascular Risk Analysis

## Project overview

An educational analysis exploring relationships between selected health indicators and a synthetic heart-disease outcome label.

**Tools:** Microsoft Excel, PostgreSQL, descriptive statistics and visual analysis.  
**Dataset:** 400 fully synthetic records included in this repository.

## Objectives

- Inspect data quality, missing values and variable distributions.
- Explore patterns across demographic and clinical-style indicators.
- Compare indicator distributions across the synthetic outcome label.
- Create clear charts and communicate analytical limitations.
- Demonstrate an Excel-based educational scoring workflow.

## Dashboard preview

![Cardiovascular analysis preview](./dashboard-preview.svg)

This is a static preview based on synthetic data, not a clinical report or exported Excel screenshot.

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

Synthetic dataset, SQL exploration and Excel analysis guide are included. Further dashboard and visual analysis can be added as the project develops.

- [PostgreSQL schema](./sql/schema.sql)
