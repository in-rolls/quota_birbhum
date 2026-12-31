source("reproduction/models.R")
out <- "findings/f002_water_variance/results"
dir.create(out, showWarnings = FALSE, recursive = TRUE)
# Equal villages per GP make the mean contrast identical at both levels.
gp <- v |> summarize(water = mean(water), .by = c(gpnum, r))
stopifnot(nrow(gp) == 161, all(gp$r %in% 0:1), sum(gp$r) == 54)
# Two villages per council give each council equal weight in the village contrast.
treated <- gp$water[gp$r == 1]
control <- gp$water[gp$r == 0]
estimate <- function(pooled) {
  fit <- t.test(treated, control, var.equal = pooled)
  data.frame(
    model = if (pooled) "Pooled" else "Welch",
    reserved_n = length(treated), open_n = length(control),
    reserved_sd = sd(treated), open_sd = sd(control),
    estimate = mean(treated) - mean(control), se = fit$stderr,
    df = unname(fit$parameter), lower = fit$conf.int[1], upper = fit$conf.int[2],
    p = fit$p.value
  )
}
results <- rbind(estimate(TRUE), estimate(FALSE))
write.csv(results, "findings/f002_water_variance/results/water_variance.csv", row.names = FALSE)

library(testthat)
read_result <- function(name) {
  file <- paste0(name, ".csv")
  path <- file.path(out, file)
  if (!file.exists(path)) path <- file.path("reproduction/results", file)
  read.csv(path)
}
test_that("separate council variances preserve the contrast and change uncertainty", {
  x <- read_result("water_variance")
  cd <- subset(read_result("birbhum"), outcome == "Wells and hand pumps")
  expect_equal(x$estimate, rep(cd$estimate, 2))
  welch <- subset(x, model == "Welch")
  expect_equal(welch$se^2, with(welch, reserved_sd^2 / reserved_n + open_sd^2 / open_n))
  expect_equal(round(x$p, 3), c(.023, .072))
})
