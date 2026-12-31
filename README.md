# Women as Policy Makers: Evidence from a Randomized Policy Experiment in India

[Chattopadhyay and Duflo (2004), Econometrica](https://doi.org/10.1111/j.1468-0262.2004.00539.x) · [Exhibit ledger](reproduction/exhibits.csv) · [Original source](https://dspace.mit.edu/entities/product/a914f8c8-fc81-49fb-9dd1-c1e89fb3f450)

**What accounts for the higher water count in reserved villages?** The Birbhum survey records facilities built or repaired. Most of the gap comes from repairs to private tube wells and hand pumps. Ownership alone cannot tell us who paid.

| Reserved minus unreserved, per village | Difference |
|---|---:|
| Private facilities | +9.62 |
| Public facilities | −0.37 |
| Total per village (322 villages) | +9.25 |

[Ownership breakdown and questionnaire checks](findings/f001_water_ownership/README.md). Table V reports +9.09 (SE 4.02). Our independent R calculation gives +9.25 (SE 5.04) allowing villages under one council to share shocks. The aggregation and uncertainty calculation remain unresolved.

**Coverage.** 8 numbered exhibits mapped. Of 6 selected estimate, standard error and sample comparisons, 2 match all three and 4 differ on at least one. No original analysis program in the 19-file West Bengal snapshot. Rajasthan inputs unavailable. This is a local assessment of the available materials. No native run is certified.

## Findings

[PR 1](https://github.com/in-rolls/quota_birbhum/pull/1) records the baseline. Each check starts from that comparison. The ranking prioritizes consequences for the main claim, then secondary outcomes and reporting details. Unresolved explanations are listed separately.

| Rank | Finding and evidence | Implication |
|---|---|---|
| 1 | [Private and public facilities](https://github.com/in-rolls/quota_birbhum/issues/2) · [PR 3](https://github.com/in-rolls/quota_birbhum/pull/3) · [Files](findings/f001_water_ownership/README.md) | The +9.25 water difference comprises +9.62 private and −0.37 public facilities. Ownership does not identify the payer. |
| 2 | [Timing of requests](https://github.com/in-rolls/quota_birbhum/issues/11) · [PR 12](https://github.com/in-rolls/quota_birbhum/pull/12) · [Files](findings/f005_complaint_timing/README.md) | Six months of requests overlap the end of two years of investment. The topic gaps persist using women’s requests in unreserved councils, but priorities before investment remain unknown. |
| 3 | [Unequal variation across councils](https://github.com/in-rolls/quota_birbhum/issues/4) · [PR 5](https://github.com/in-rolls/quota_birbhum/pull/5) · [Files](findings/f002_water_variance/README.md) | At +9.25 facilities, allowing separate group variances moves p from .023 to .072. The original Moulton computation is unresolved. |
| 4 | [Large repair counts](https://github.com/in-rolls/quota_birbhum/issues/6) · [PR 7](https://github.com/in-rolls/quota_birbhum/pull/7) · [Files](findings/f003_water_tail/README.md) | Omitting the three highest-count councils in each group reduces +9.25 to +3.84 facilities. The exclusion is outcome-dependent. |

### Open question

[Road condition threshold](https://github.com/in-rolls/quota_birbhum/issues/8) · [PR 9](https://github.com/in-rolls/quota_birbhum/pull/9) · [Files](findings/f004_road_condition/README.md)

Good alone gives +9.62 points. Including moderate gives +17.38. The original recode remains unknown.

## Reproduce

Run `./reproduction/run.sh` with curl and shasum. It retrieves four files from the [pinned study copy](https://github.com/in-rolls/quota_spending/tree/8f869d5ebf912b89e56335734f69582228b14313/data/c_d_rep) if missing, checks each hash, and rebuilds the estimates. To work offline, put those files in `data/derived/birbhum/` first. The [19-file manifest](upstream/birbhum/manifest.csv) also records questionnaires and documentation. The later Beaman comparison remains in the review.

Use the [recorded environment](reproduction/environment/versions.txt) and run commands from the repository root. [Coverage and tolerances](reproduction/README.md) · [Earlier review](https://github.com/in-rolls/quota_spending_review/tree/8317c790dac1be69b4662f7d05229618585f4b0d). The tag `upstream_v1` identifies the archive or intake manifest.

Install R with testthat, fixest, dplyr, digest and haven. After the baseline above succeeds, run every finding from the repository root. The loop stops at the first failed check.

```sh
for script in findings/*/check.R; do
  Rscript --vanilla "$script" || exit 1
done
```
