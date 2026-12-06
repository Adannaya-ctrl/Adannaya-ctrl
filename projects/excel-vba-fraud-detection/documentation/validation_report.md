# Synthetic validation report

## Test setup

- Test records: 500 fictional transactions
- Positive label: `known_fraud_label = 1`
- Alert definition: High risk (risk score >= 60)
- Risk score: the five indicator rules documented in `model_logic.md`
- The label is generated separately from the input indicators and is used only for offline evaluation. It is never read by the VBA scoring macro.

## Confusion matrix

| | Synthetic positive | Synthetic negative |
|---|---:|---:|
| High-risk alert | 0 true positives | 34 false positives |
| No high-risk alert | 29 false negatives | 437 true negatives |

## Metrics

| Metric | Result |
|---|---:|
| Precision | 0.0% |
| Recall | 0.0% |
| False-positive rate | 7.2% |
| Accuracy | 87.4% |
| High-risk alerts | 34 |
| Medium-risk records | 64 |
| Low-risk records | 402 |

## Interpretation

These results are calculated from an artificial dataset. The synthetic label is intentionally independent of the five risk indicators, so the rule-based model is not guaranteed to identify every positive record. This is a useful demonstration of why risk rules must be evaluated rather than assumed to work.

These metrics do **not** estimate performance on real payment traffic. The high-risk alert is a prioritisation rule, not a fraud verdict. Real use would require representative historical data, time-based holdout testing, threshold calibration, drift monitoring, bias review and human investigation outcomes.
