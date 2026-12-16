# Run with Rscript --vanilla tests/test_disturbance.R from the model root.
source("R/disturbance.R")
scenarios <- draw_histories(50, 50, 5)
stopifnot(identical(scenarios, draw_histories(50, 50, 5)),
          length(unique(scenarios)) == 50L,
          length(unique(lapply(scenarios, "[[", "years"))) == 50L,
          identical(sort(unique(unlist(lapply(scenarios, "[[", "years")))), 1:50))
for (s in scenarios) {
  stopifnot(length(s$years) %in% 1:25, !anyDuplicated(s$years),
            all((s$years + 1L) %in% 2:51), s$survival >= 0.001, s$survival <= 1)
}
# Year zero, two annual observations. Exactly 100 meets the target.
test <- rbind(c(1, 100, 101), c(1, 99, 100), c(1, 105, 99),
              c(1, 90, 90), c(100, 99, 100))
counts <- threshold_summary(test, 100)
stopifnot(counts$start_below == 4, counts$end_below == 2, counts$ever_below == 4,
          counts$reached == 4, counts$crossed == 2, counts$crossed_and_ended_above == 1)
cat("Disturbance and threshold tests passed.\n")
