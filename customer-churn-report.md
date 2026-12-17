# Monthly subscription churn scoring

Fictional portfolio simulation. No real customer records or measured retention lift.

Training: January–March 2025. Validation: May–June. Final holdout: August–September. April and July are gaps for 30-day label maturity.

## Holdout results

- Test customers: 520; churn prevalence: 10.8%.
- Average precision: 0.368. A random ranking reference is approximately the holdout prevalence.
- Brier score: 0.084 versus 0.096 for the training prevalence baseline (lower is better).
- Threshold selected on validation: 0.20. Flagged 86 customers; precision 26.7%, recall 41.1%.

## Holdout calibration by fixed risk band

| Predicted band | Count | Mean prediction | Observed churn |
|---|---:|---:|---:|
| 0%–20% | 434 | 6.7% | 7.6% |
| 20%–40% | 67 | 27.2% | 19.4% |
| 40%–60% | 19 | 49.2% | 52.6% |

The generator makes the signal explicit and increases baseline risk in the holdout. This demonstrates monitoring and validation, not live model performance. Compare calibration by cohort on real data and use a randomized outreach holdout to test whether targeting actually reduces churn.
