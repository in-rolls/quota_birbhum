source("reproduction/models.R")
out <- "findings/f005_complaint_timing/results"
dir.create(out, recursive = TRUE, showWarnings = FALSE)

# Part D, D.4.8.A is the village question. Part B asks about the whole council.
stopifnot(grepl("past 6 mo", attr(d$vwiss, "label"), fixed = TRUE),
          all(d$vwiss %in% 1:2), all(table(d$gpnum) == 2))
councils <- d |>
  summarize(yes = sum(vwiss == 1), share = mean(vwiss == 1), .by = c(gpnum, r))
stopifnot(nrow(councils) == 161, !anyDuplicated(councils$gpnum))
rates <- councils |>
  summarize(councils = n(), villages = 2 * n(), reporting = sum(yes),
            share = mean(share), .by = r) |>
  arrange(desc(r)) |>
  mutate(table_III = c(.20, .11))
test <- t.test(councils$share[councils$r == 1], councils$share[councils$r == 0])
gap <- rates$share[1] - rates$share[2]
direct <- with(d, mean(vwiss[r == 1] == 1) - mean(vwiss[r == 0] == 1))
stopifnot(all(rates$councils == c(54, 107)), all(rates$reporting == c(22, 23)),
          all(round(rates$share, 2) == rates$table_III), abs(direct - gap) < 1e-12,
          test$conf.int[1] < 0, test$conf.int[2] > 0)
save_table(rates, "village_reports")
save_table(data.frame(difference = gap, lower = test$conf.int[1],
                      upper = test$conf.int[2], p = test$p.value), "council_contrast")

# Table IV, West Bengal, public works rows, columns 1, 2 and 4.
# Hold the pooled men's benchmark fixed. Printed shares are already rounded.
topics <- data.frame(topic = c("Drinking water", "Road improvement"),
                     women_reserved = c(.30, .30), women_unreserved = c(.31, .32),
                     men_pooled = c(.17, .25)) |>
  mutate(gap_reserved = women_reserved - men_pooled,
         gap_unreserved = women_unreserved - men_pooled)
stopifnot(all(topics$gap_reserved > 0), all(topics$gap_unreserved > 0))
save_table(topics, "printed_topic_comparison")
