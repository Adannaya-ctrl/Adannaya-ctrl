# Model logic and operating guide

## Input schema

| Column | Field | Expected values |
|---|---|---|
| A | Transaction_ID | Unique synthetic ID |
| B | Transaction_Date | Date/time |
| C | Amount | Numeric transaction amount |
| D | Country | Illustrative country code |
| E | Device_Changed | Yes / No |
| F | Transactions_Last_Hour | Non-negative integer |
| G | Account_Age_Days | Non-negative integer |
| H | Failed_Attempts | Non-negative integer |
| I | Known_Fraud_Label | 1 / 0 synthetic evaluation label only |

The VBA macro adds three output columns: Risk_Score, Risk_Band and Review_Alert.

## Scoring

The macro adds points for five risk indicators:
- Amount >= 1,000: 25 points
- At least 5 transactions in one hour: 20 points
- Device changed: 20 points
- Account age below 30 days: 15 points
- At least 3 failed attempts: 20 points

The maximum possible score is 100.

## Review bands

| Score | Band | Action |
|---:|---|---|
| 0–29 | Low | No rule-based alert |
| 30–59 | Medium | Monitor / consider review |
| 60–100 | High | Manual review queue |

## Design choices

- The synthetic known-fraud label is not read by the scoring macro. This prevents target leakage in the rule evaluation.
- A score is not a probability. For example, a score of 80 does not mean an 80% chance of fraud.
- The model prioritises review; it does not automatically decline or block a payment.
- The amount threshold is a simple illustrative setting and should be adapted to a documented business context.

## Reproducibility

Import the VBA module into a macro-enabled workbook, load the CSV into a worksheet named `Transactions`, and run `RunFraudReview`. The output columns can then be compared with the synthetic label for evaluation.
