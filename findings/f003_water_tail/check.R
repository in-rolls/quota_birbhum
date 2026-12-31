source("reproduction/models.R")
out <- "findings/f003_water_tail/results"
dir.create(out, showWarnings = FALSE, recursive = TRUE)
counts <- function(x, id, block, fields) {
  y <- as.data.frame(x[fields])
  stopifnot(!anyNA(y), all(y >= 0))
  names(y) <- c(
    "private_well_built", "private_well_repaired", "private_pump_built",
    "private_pump_repaired", "public_well_built", "public_well_repaired",
    "public_pump_built", "public_pump_repaired", "german_built", "german_repaired"
  )
  y$private <- rowSums(y[1:4])
  y$public <- rowSums(y[5:8])
  y$combined <- y$private + y$public
  y$public_including_german <- y$public + y$german_built + y$german_repaired
  y$private_minus_public <- y$private - y$public
  y$any_private <- as.integer(y$private > 0)
  y$any_public <- as.integer(y$public > 0)
  y$any_private_minus_any_public <- y$any_private - y$any_public
  y$any_private_pump_built <- as.integer(y$private_pump_built > 0)
  y$any_public_pump_built <- as.integer(y$public_pump_built > 0)
  y$private_minus_public_new_pump_indicator <- y$any_private_pump_built - y$any_public_pump_built
  data.frame(id, block, r = x$r, y)
}
early <- counts(v, v$gpnum, 1, c(
  "wwprbt", "wwprrt", "twprbt", "twprrt",
  "wwpubt", "wwpurt", "twpubt", "twpurt", "twgpbt", "twgprt"
))
water <- function(x, sample, adjust = FALSE) {
  bind_rows(lapply(names(x)[-(1:3)], function(outcome) {
    x$y <- x[[outcome]]
    f <- if (adjust) y ~ r | block else y ~ r
    fit <- feols(f, x, vcov = ~id)
    ci <- confint(fit, "r")
    data.frame(sample, outcome,
      villages = nobs(fit), councils = n_distinct(x$id),
      control = mean(x$y[x$r == 0]), reserved = mean(x$y[x$r == 1]),
      estimate = unname(coef(fit)["r"]), se = unname(se(fit)["r"]),
      lower = ci[1, 1], upper = ci[1, 2]
    )
  }))
}
stopifnot(all(early$combined == v$water))
# Equal villages per GP make the mean contrast identical at both levels.
gp <- v |> summarize(water = mean(water), .by = c(gpnum, r))
influence <- bind_rows(lapply(gp$gpnum, function(id) {
  kept <- filter(gp, gpnum != id)
  data.frame(omitted_gp = id, estimate = unname(diff(tapply(kept$water, kept$r, mean))))
}))
save_table(arrange(influence, estimate), "water_influence")
# Outcome-based exclusions only measure sensitivity to the upper tail.
trimmed <- bind_rows(lapply(c(0, 1, 2, 3, 5), function(k) {
  ids <- gp |>
    arrange(desc(water), gpnum) |>
    group_by(r) |>
    slice_head(n = k)
  kept <- filter(early, !id %in% ids$gpnum)
  water(kept, paste("Omit per arm", k)) |>
    filter(outcome %in% c("combined", "private", "public", "private_minus_public"))
}))
save_table(trimmed, "water_trimmed")

library(testthat)
read_result <- function(name) {
  file <- paste0(name, ".csv")
  path <- file.path(out, file)
  if (!file.exists(path)) path <- file.path("reproduction/results", file)
  read.csv(path)
}
test_that("tail comparisons omit whole councils symmetrically", {
  expect_equal(nrow(read_result("water_influence")), 161L)
  x <- subset(read_result("water_trimmed"), outcome == "combined")
  expect_equal(x$councils, 161 - 2 * c(0:3, 5))
  expect_equal(x$villages, 2 * x$councils)
  expect_equal(round(x$estimate[4], 2), 3.84)
})
