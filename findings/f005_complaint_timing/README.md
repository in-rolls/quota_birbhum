# Did the requests precede the investments?

[Chattopadhyay and Duflo (2004), pp. 1423–25 and Tables III–VI](https://doi.org/10.1111/j.1468-0262.2004.00539.x) · [Issue 11](https://github.com/in-rolls/quota_birbhum/issues/11)

**The survey cannot establish what women wanted before construction began.** In summer 2000 the Birbhum survey recorded facilities built or repaired since May 1998. It also asked whether women had raised an important issue in the preceding six months. Some work could precede a request, and some could follow it. A repaired well could quiet demands for water. A broken replacement could prompt new ones. The survey windows alone cannot distinguish those stories.

## Who speaks and what they raise

[Village questionnaire D.4.8.A–B](https://github.com/in-rolls/quota_spending/blob/8f869d5ebf912b89e56335734f69582228b14313/data/c_d_rep/womenpolicymakers_quest_partd_.doc) asks about issues women raised in the village. The unit here is a village reporting any issue. Neither the number of women nor the dates of individual complaints can be recovered from this indicator.

| Council leadership | Villages reporting an issue | Share | Table III |
|---|---:|---:|---:|
| Reserved for women | 22 of 108 | 20.37% | 20% |
| Unreserved | 23 of 214 | 10.75% | 11% |

Each council contributes two sampled villages. Comparing the 54 reserved and 107 unreserved council averages, allowing the groups to have different variances, gives +9.62 percentage points (95% interval −0.57 to +19.82). This independent interval includes zero. The paper reports a nine-point difference and describes it as significant. The raw rates agree at displayed precision.

The authors explicitly consider whether reservation changes how people speak up. In Table IV the mix of women's public works requests is similar across groups (reported p = .64). As a check, use only unreserved councils for women's shares and hold the published men's benchmark fixed.

| Share of public works requests | Women, reserved | Women, unreserved | Men, pooled |
|---|---:|---:|---:|
| Drinking water | 30% | 31% | 17% |
| Road improvement | 30% | 32% | 25% |

Both gender gaps survive this substitution. The men's responses come from a later survey of 48 villages (footnote 24). These are rounded published shares. The substitution checks the direction of two gaps, without reconstructing the authors' coding of individual requests or rerunning Table VI.

## What follows

Table V compares investments under randomized reservation. That comparison needs no complaint data. Table VI relates investment differences across goods to district-wide differences in what women and men raised. Aggregation reduces the influence of any one village. Similar topic shares across reservation groups still cannot establish whether earlier work shaped requests in both groups. A pre-election measure of priorities or dated project and request histories would help separate the two directions.

## Reproduce

Follow the [baseline instructions](../../README.md#reproduce), then run `Rscript --vanilla findings/f005_complaint_timing/check.R`. The [check](check.R) uses Part A assignment and Part D `vwiss` (1 yes, 2 no) on the baseline village sample. It verifies the village counts and compares the council calculation with a direct village contrast. Table IV columns 1, 2 and 4 are entered separately.

[Rates](results/village_reports.csv) · [Council comparison](results/council_contrast.csv) · [Published topic shares](results/printed_topic_comparison.csv)
