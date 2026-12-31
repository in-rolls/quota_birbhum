# Unequal variation across councils

[Table V and section 4.2](https://doi.org/10.1111/j.1468-0262.2004.00539.x) · Sensitivity · [Earlier discussion](https://github.com/in-rolls/quota_spending_review/pull/14)

Table V reports +9.09 (SE 4.02) for West Bengal wells and hand pumps. Section 4.2 describes a Moulton correction for within-council correlation. The [baseline](https://github.com/in-rolls/quota_spending_review/blob/8317c790dac1be69b4662f7d05229618585f4b0d/scripts/replication/birbhum.R) checks all 322 village counts and assignments against the QSS extract. Their mean difference is +9.25. The gap with the printed +9.09 remains open.

Each council contributes two villages. Averaging the pair preserves the comparison and yields 54 reserved and 107 other councils. The standard deviations of those averages are 35.48 and 15.83. Pooling the two variances gives more weight to the larger, less variable group. That understates uncertainty if each group has its own variance.

| Council comparison | Difference | SE | 95% interval | Two-sided p |
|---|---:|---:|---:|---:|
| Common variance | 9.25 | 4.04 | 1.27 to 17.24 | .023 |
| Separate variances (Welch) | 9.25 | 5.07 | −0.87 to 19.37 | .072 |

I favor the separate-variance calculation because the smaller group is much more variable. The baseline village regression allowing correlated errors within each council gives a similar SE of 5.04. These are sensitivity checks. The pooled result approximates the published SE without establishing how the authors computed it. Neither calculation addresses the difference between private and public ownership.

## Reproduce

From the root, follow the [baseline instructions](../../README.md#reproduce) and run `Rscript --vanilla findings/f002_water_variance/check.R`. The [script](check.R) rebuilds these results and runs the assertions at the end. The [baseline ledger](../../reproduction/exhibits.csv) distinguishes the source workflow from independent calculations.

[water_variance](results/water_variance.csv)
