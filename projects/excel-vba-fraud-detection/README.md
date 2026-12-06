# Excel VBA Fraud Detection & Risk-Scoring Model

## Project overview

This project demonstrates an Excel VBA workflow for reviewing synthetic transaction records, assigning a transparent risk score, flagging transactions for manual review and producing a summary of flagged activity.

It is designed to showcase spreadsheet automation, rule-based anomaly detection, business controls and exception reporting.

**Tools:** Microsoft Excel, VBA, synthetic transaction data.

## Business problem

A payments or digital-commerce operations team may receive more transactions than it can manually inspect. A simple rules-based review tool can prioritise unusual transactions for investigation while keeping a human analyst responsible for the final decision.

## Model workflow

1. Read transaction records from the `Transactions` worksheet.
2. Evaluate risk indicators such as unusually high transaction value, rapid transaction velocity, new devices, young accounts and repeated failed attempts.
3. Calculate a transparent risk score from 0 to 100.
4. Assign a Low, Medium or High risk band.
5. Flag High-risk transactions for manual review.
6. Generate a summary report with counts, amounts and review rates.

## Risk scoring logic

| Indicator | Condition | Points |
|---|---|---:|
| Transaction amount | Amount at or above configured high-value threshold | 25 |
| Transaction velocity | 5 or more transactions within one hour | 20 |
| Device change | New device indicator is Yes | 20 |
| Account age | Account age below 30 days | 15 |
| Failed attempts | 3 or more failed attempts | 20 |

Risk bands:
- **High:** score 60–100 — send for manual review
- **Medium:** score 30–59 — monitor / consider review
- **Low:** score 0–29 — no rule-based alert

The thresholds are configurable examples, not universal fraud rules.

## Important distinction

The score is a **rule-based risk indicator**, not a probability that a transaction is fraudulent. A high-risk alert is not proof of fraud. The synthetic `known_fraud_label` is included only to evaluate the demonstration rules; it is not used by the macro to calculate a transaction's score.

## Validation approach

The test dataset contains 500 fictional transactions, including deliberately inserted high-risk patterns and a synthetic review label. The validation report compares rule-based alerts with the synthetic label and reports precision, recall and false-positive rate. These metrics describe this artificial test set only and must not be interpreted as real-world fraud performance.

## Files

- `data/synthetic_transactions.csv` — fictional transaction sample
- `vba/FraudDetection.bas` — importable VBA module
- `documentation/model_logic.md` — scoring rules, assumptions and usage
- `documentation/validation_report.md` — test-set validation results
- `sql/fraud_review_queries.sql` — optional SQL review queries

## How to run in Excel

1. Open a new Excel workbook and import the CSV into a worksheet named `Transactions`.
2. Confirm that columns A:I match the field names in the CSV.
3. Save the workbook as an Excel Macro-Enabled Workbook (`.xlsm`).
4. Press `Alt + F11`, choose **File → Import File**, and import `vba/FraudDetection.bas`.
5. Run the `RunFraudReview` macro.
6. Review the generated risk scores, alerts and `Fraud_Summary` worksheet.

Only run macros from files you trust. Enable macros only in your own test workbook.

## Limitations and responsible use

- The rules are intentionally transparent and simplified.
- The model does not learn from data and does not estimate calibrated fraud probabilities.
- Real fraud patterns change over time; thresholds require governance and monitoring.
- False positives can inconvenience legitimate customers.
- Production use would require secure data handling, access controls, analyst review, audit trails and validation on representative, properly labelled data.

**All transaction records are synthetic. No real payment, merchant, customer or employer data is included.**
