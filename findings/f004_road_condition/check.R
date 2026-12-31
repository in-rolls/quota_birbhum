source("reproduction/models.R")
out <- "findings/f004_road_condition/results"
dir.create(out, showWarnings = FALSE, recursive = TRUE)
contrast(d, d$vroad <= 2, "Road good or moderate", .18, .06, "alternative")
save_table(bind_rows(run$estimates), "birbhum")

library(testthat)
read_result <- function(name) {
  file <- paste0(name, ".csv")
  path <- file.path(out, file)
  if (!file.exists(path)) path <- file.path("reproduction/results", file)
  read.csv(path)
}
test_that("road definitions reproduce the two sets of village counts", {
  x <- subset(read_result("birbhum"), grepl("^Road good", outcome))
  expect_equal(x$baseline * 214, c(23, 50))
  expect_equal(x$exposed * 108, c(22, 44))
  expect_equal(x$estimate, x$exposed - x$baseline)
})
