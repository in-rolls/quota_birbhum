source("shared/io.R")
cd <- "chattopadhyayDuflo2004"
part <- function(i) {
  read_dta(input(
    "data/derived/birbhum",
    paste0("womenpolicymakers_part", i, ".dta")
  ))
}
a <- part("a") |> select(gpnum, womres)
stopifnot(
  nrow(a) == 166, !anyDuplicated(a$gpnum), !anyNA(a$gpnum),
  sum(is.na(a$womres)) == 5, all(na.omit(a$womres) %in% 1:2)
)
assigned <- function(x, villages = TRUE) {
  stopifnot(all(x$gpnum %in% a$gpnum), nrow(x) == if (villages) 498 else 166)
  if (villages) {
    stopifnot(!anyDuplicated(x[c("gpnum", "villnum")]), all(x$villnum %in% 1:3))
    x <- filter(x, villnum != 1)
  } else {
    stopifnot(!anyDuplicated(x$gpnum))
  }
  left_join(x, a, by = "gpnum", relationship = "many-to-one") |>
    filter(!is.na(womres)) |>
    mutate(r = as.integer(womres == 1))
}
v <- assigned(part("c"))
d <- assigned(part("d"))
b <- assigned(part("b"), FALSE)
stopifnot(
  nrow(v) == 322, all(v$prvill == "NO"), all(d$vroad %in% 1:3),
  sum(b$r) == 54, identical(sort(d$gpnum), sort(v$gpnum))
)
contrast <- function(x, y, label, target = NA, s = NA, kind = "reconstruction") {
  x$y <- as.numeric(y)
  stopifnot(!anyNA(x$y))
  fit <- feols(y ~ r, x, vcov = ~gpnum)
  means <- tapply(x$y, x$r, mean)
  stopifnot(abs(diff(means) - coef(fit)["r"]) < 1e-8)
  record(
    cd, "V", label, fit, "r", target, s, if (nrow(x) == 161) 161 else 322,
    kind, unname(means[1]), unname(means[2])
  )
}
private <- with(v, wwprbt + wwprrt + twprbt + twprrt)
public <- with(v, wwpubt + wwpurt + twpubt + twpurt)
v$water <- private + public
v$irrigation <- with(v, spprrt + spprbt + sppurt + sppubt + dwprrt + dwprbt + dwpurt + dwpubt)
contrast(v, v$irrigation, "Irrigation", -.38, 1.26)
contrast(v, v$water, "Wells and hand pumps", 9.09, 4.02)
contrast(d, d$vroad == 1, "Road good", .18, .06)
contrast(b, b$gtubb == 1, "GP new tube well", .07, .03)
contrast(b, b$gmetb == 1 | b$gmetr == 1, "GP metal road", .19, .08)
contrast(b, b$gssk == 1, "GP education center", -.16, .07)

results <- bind_rows(run$estimates)
stopifnot(all(is.finite(results$estimate)), all(results$se > 0))
save_table(results, "birbhum")
