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
| High-risk alert | 21 true positives | 0 false positives |
| No high-risk alert | 8 false negatives | 471 true negatives |

## Metrics

| Metric | Result |
|---|---:|
| Precision | 100.0% |
| Recall | 72.4% |
| False-positive rate | 0.0% |
| Accuracy | 98.4% |
| High-risk alerts | 21 |
| Medium-risk records | 20 |
| Low-risk records | 459 |

## Interpretation
The synthetic labels are partly, but not perfectly, associated with the risk indicators. The results illustrate the trade-off between identifying more positive cases and sending legitimate transactions to manual review.

These metrics describe only this artificial sample and do **not** estimate performance on real payment traffic. The alert is a review-prioritisation signal, not a fraud verdict. Real use requires representative historical data, time-based holdout testing, threshold calibration, drift monitoring, bias review and human investigation outcomes.
