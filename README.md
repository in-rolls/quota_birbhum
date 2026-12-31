# Women as Policy Makers: Evidence from a Randomized Policy Experiment in India

[Chattopadhyay and Duflo (2004), Econometrica](https://doi.org/10.1111/j.1468-0262.2004.00539.x) · [Exhibit ledger](reproduction/exhibits.csv) · [Original source](https://dspace.mit.edu/entities/product/a914f8c8-fc81-49fb-9dd1-c1e89fb3f450)

**Did reserving council leadership for women change water facilities and roads in West Bengal?** The reconstructed water difference is +9.25 facilities per village (council-clustered SE 5.04) against +9.09 (4.02) in Table V. Good road condition alone gives +9.62 percentage points against +18. The original aggregation and standard error calculation remain unresolved.

**Coverage.** 8 numbered exhibits mapped. Of 6 selected estimate, standard error and sample comparisons, 2 match all three and 4 differ on at least one. No original analysis program in the 19-file West Bengal snapshot. Rajasthan inputs unavailable. This is a local assessment of the available materials. No native run is certified.

## Reproduce

Run `./reproduction/run.sh` with curl and shasum. It retrieves four files from the [pinned study copy](https://github.com/in-rolls/quota_spending/tree/8f869d5ebf912b89e56335734f69582228b14313/data/c_d_rep) if missing, checks each hash, and rebuilds the estimates. To work offline, put those files in `data/derived/birbhum/` first. The [19-file manifest](upstream/birbhum/manifest.csv) also records questionnaires and documentation. The later Beaman comparison remains in the review.

Use the [recorded environment](reproduction/environment/versions.txt) and run commands from the repository root. [Coverage and tolerances](reproduction/README.md) · [Earlier review](https://github.com/in-rolls/quota_spending_review/tree/8317c790dac1be69b4662f7d05229618585f4b0d). The tag `upstream_v1` identifies the archive or intake manifest.
