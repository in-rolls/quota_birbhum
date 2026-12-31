# How many council assignments would move the water gap?

The private gap stays positive after every single council deletion. The public gap changes sign.

Using the Table V reconstruction, drop both sampled villages together for each of 161 councils. For private facilities the +9.62 difference ranges from +6.89 to +10.00. For public facilities the −0.37 difference ranges from −0.66 to +0.37. The two largest councils account for 17% of all private facilities counted.

As a separate worst case, exchange the reservation labels of one reserved and one unreserved council. Repeat with two, four and eight disjoint pairs. To minimize the gap exchange the largest reserved values with the smallest unreserved values. Two deliberately chosen exchanges push the combined water difference from +9.25 to +0.07. Four can reverse it. These are bounds with fixed group sizes. The source uses council IDs and we have no evidence those labels were wrong.

Run `Rscript --vanilla findings/f005_influence/check.R` after restoring the baseline. [Results](results/influence.csv) cover the six original comparisons and two ownership components.

[Issue 13](https://github.com/in-rolls/quota_birbhum/issues/13)
