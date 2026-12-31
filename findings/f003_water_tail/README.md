# Large repair counts

[Table V, water](https://doi.org/10.1111/j.1468-0262.2004.00539.x) · Sensitivity · [Earlier discussion](https://github.com/in-rolls/quota_spending_review/pull/11)

Table V combines construction and repairs of water facilities in West Bengal. The reconstruction averages two villages per council in 54 reserved and 107 unreserved councils. The full difference is +9.25 facilities per village.

Any private activity was reported in 64.8% of reserved and 65.0% of unreserved villages. In the two largest observations, 300 of 340 and 250 of 309 were private pump repairs. Omitting one council at a time gives combined differences of +6.44 to +10.27. Dropping the three highest-count councils in each arm gives +3.84. This exclusion uses outcomes and measures sensitivity only.

## Reproduce

From the root, follow the [baseline instructions](../../README.md#reproduce) and run `Rscript --vanilla findings/f003_water_tail/check.R`. The [script](check.R) rebuilds these results and runs the assertions at the end. The [baseline ledger](../../reproduction/exhibits.csv) distinguishes the source workflow from independent calculations.

[water_influence](results/water_influence.csv) · [water_trimmed](results/water_trimmed.csv)
