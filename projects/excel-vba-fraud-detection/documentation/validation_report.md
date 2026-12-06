# Synthetic validation report

## Test setup
- Test records: 500 fictional transactions
- Synthetic positive labels: 29
- Alert definition: High risk (risk score >= 60)
- Risk score: five indicator rules documented in `model_logic.md`
- The label is generated separately from the input indicators and is used only for offline evaluation. It is never read by the VBA scoring macro.

## Confusion matrix

| | Synthetic positive | Synthetic negative |
|---|---:|---:|
| High-risk alert | 21 true positives | 13 false positives |
| No high-risk alert | 8 false negatives | 458 true negatives |

## Metrics

| Metric | Result |
|---|---:|
| Precision | 61.8% |
| Recall | 72.4% |
| False-positive rate | 2.8% |
| Accuracy | 95.8% |
| High-risk alerts | 34 |
| Medium-risk records | 20 |
| Low-risk records | 446 |

## Interpretation
The artificial dataset includes some legitimate transactions with multiple unusual indicators, producing false alerts, and some synthetic positive cases that do not cross the high-risk threshold. This demonstrates both false-positive and false-negative trade-offs.

These metrics describe only this artificial sample and do **not** estimate performance on real payment traffic. The alert is a review-prioritisation signal, not a fraud verdict. Real use requires representative historical data, time-based holdout testing, threshold calibration, drift monitoring, bias review and human investigation outcomes.
