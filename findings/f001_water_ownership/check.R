source("reproduction/models.R")
out <- "findings/f001_water_ownership/results"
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
project <- with(v, twgpbt + twgprt)
contrast(v, private, "Private", kind = "component")
contrast(v, public, "Public", kind = "component")
contrast(v, public + project, "Public plus German project", kind = "alternative")
contrast(v, v$water + project, "All including German project", 9.09, 4.02, "alternative")
contrast(v, v$water > 0, "Any construction or repair", kind = "alternative")
save_table(water(early, "CD"), "water")
save_table(bind_rows(run$estimates), "birbhum")

library(testthat)
read_result <- function(name) {
  file <- paste0(name, ".csv")
  path <- file.path(out, file)
  if (!file.exists(path)) path <- file.path("reproduction/results", file)
  read.csv(path)
}
test_that("ownership components account for the water contrast in every sample", {
  water <- read_result("water")
  for (sample in split(water, water$sample)) {
    effect <- setNames(sample$estimate, sample$outcome)
    expect_equal(effect[["combined"]], effect[["private"]] + effect[["public"]])
    expect_equal(effect[["private_minus_public"]], effect[["private"]] - effect[["public"]])
  }
  cd <- subset(water, sample == "CD")
  expect_equal(cd$estimate[cd$outcome == "private_pump_repaired"], 1253 / 108 - 1145 / 214)
  expect_equal(cd$estimate[cd$outcome == "combined"], 2591 / 108 - 3154 / 214)
})
