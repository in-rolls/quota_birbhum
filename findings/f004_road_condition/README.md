# Road condition threshold

[Table V, condition of roads](https://doi.org/10.1111/j.1468-0262.2004.00539.x) · Open · [Earlier discussion](https://github.com/in-rolls/quota_spending_review/pull/12)

The early survey joins A to B, C and D on council number. Five missing assignments drop out, leaving 54 reserved and 107 unreserved councils with two nonleader villages each. Road condition coded good alone gives +9.62 points. Good or moderate gives +17.38 and comes closer to the printed +18.

Table V prints .41 for reserved villages and .23 for other villages in West Bengal. In Part D, `vroad == 1` yields 22/108 and 23/214, whereas `vroad <= 2` yields 44/108 and 50/214. Only the broader definition reproduces both displayed means to two decimals. The published difference may reflect subtraction of rounded means. The original aggregation code is unavailable.

## Reproduce

From the root, follow the [baseline instructions](../../README.md#reproduce) and run `Rscript --vanilla findings/f004_road_condition/check.R`. The [script](check.R) rebuilds these results and runs the assertions at the end. The [baseline ledger](../../reproduction/exhibits.csv) distinguishes the source workflow from independent calculations.

[birbhum](results/birbhum.csv)
