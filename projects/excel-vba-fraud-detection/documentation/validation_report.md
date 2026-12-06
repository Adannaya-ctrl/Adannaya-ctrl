# Synthetic validation report

## Test setup

- Test records: 500 fictional transactions
- Positive label: `known_fraud_label = 1`
- Alert definition: High risk (risk score >= 60)
- Risk score: same five indicator rules documented in `model_logic.md`
- Label is used only for offline evaluation and is not an input to the scoring rule.

## Confusion matrix

| | Synthetic positive | Synthetic negative |
|---|---:|---:|
| High-risk alert | 36 true positives | 0 false positives |
| No high-risk alert | 0 false negatives | 464 true negatives |

## Metrics

| Metric | Result |
|---|---:|
| Precision | 100.0% |
| Recall | 100.0% |
| False-positive rate | 0.0% |
| Accuracy | 100.0% |
| High-risk alerts | 36 |
| Medium-risk records | 25 |
| Low-risk records | 439 |

## Interpretation

These are deterministic results on an artificially constructed dataset where selected risk indicators were intentionally associated with the synthetic positive label. The metrics demonstrate how to calculate and report classification-style evaluation measures; they do **not** estimate performance on real payment traffic.

The high-risk alert is a prioritisation rule, not a fraud verdict. In a real deployment, the model would need representative historical data, time-based holdout testing, threshold calibration, drift monitoring, bias review and human investigation outcomes.
