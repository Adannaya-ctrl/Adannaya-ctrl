# Excel VBA Fraud Detection & Risk-Scoring Model

## Project overview

This project demonstrates an Excel VBA workflow for reviewing synthetic transaction records, assigning a transparent risk score, flagging transactions for manual review and producing an exception summary.

**Tools:** Microsoft Excel, VBA, SQL.  
**Dataset:** 500 synthetic transactions.

## Project assets

- [Synthetic transaction data](./data/synthetic_transactions.csv)
- [Importable VBA module](./vba/FraudDetection.bas)
- [Risk logic and operating guide](./documentation/model_logic.md)
- [Synthetic validation report](./documentation/validation_report.md)
- [Optional PostgreSQL review queries](./sql/fraud_review_queries.sql)

## Dashboard preview

![Fraud review dashboard preview](./dashboard-preview.svg)

This static preview summarises the demonstration test set; it is not an exported Excel screenshot.

## Risk scoring logic

| Indicator | Condition | Points |
|---|---|---:|
| Transaction amount | >= 1,000 | 25 |
| Transaction velocity | >= 5 in one hour | 20 |
| Device change | Yes | 20 |
| Account age | Below 30 days | 15 |
| Failed attempts | >= 3 | 20 |

Risk bands: Low (0–29), Medium (30–59), High (60–100). High-risk records are sent to a manual review queue.

## Important limitations

The score is a rules-based prioritisation indicator, not a probability of fraud. A flagged record is not proof of wrongdoing. The synthetic label is used only for offline evaluation and is not used by the VBA scoring macro. Results from artificial data are not evidence of production fraud-detection performance.

All records are fictional and do not contain actual payment, merchant, customer or employer data.

- [PostgreSQL schema](./sql/schema.sql)
