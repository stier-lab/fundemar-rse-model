# Draw all histories before model calls reset the random seed.
draw_histories <- function(count, horizon, classes, seed = 1000L) {
  set.seed(seed)
  lapply(seq_len(count), function(i) {
    initial <- sample(0:20, classes, replace = TRUE)
    events <- sample.int(horizon %/% 2L, 1L)
    list(initial = initial, years = sort(sample.int(horizon, events)),
         survival = runif(1L, 0.001, 1))
  })
}

# Each matrix has one row per demographic draw and columns for years 0:H.
simulate_history <- function(history) {
  # The scenario wrappers read N0.r and lambda in their enclosing environment.
  # Give this history its own bindings without changing the notebook defaults.
  environment(orch_exp_fun1) <- environment()
  environment(orch_exp_fun2) <- environment()
  N0.r <- list(list(numeric(n), history$initial, numeric(n)))
  indices <- history$years + 1L
  stopifnot(all(indices >= 2L & indices <= years), !anyDuplicated(indices))
  factors <- list(dist.r = rep(list(matrix(history$survival, length(indices), n)), 3L),
                  dist.o = rep(list(matrix(1, length(indices), n)), 2L))
  out <- list()
  for (lambda in c(0, 100)) {
    for (strategy in c("0", "50", "100")) {
      sims <- orch_exp_fun2(all_pars_R, n_sample1,
                            if (strategy == "50") prop_main[1] else prop_main[2],
                            if (strategy == "0") lambda_Rs[1] else lambda_Rs[2],
                            "lambda_R", TRUE, indices, factors)
      name <- paste0("N0_", strategy, if (lambda == 100) "_100" else "")
      out[[name]] <- t(vapply(sims, function(sim) {
        model_summ(sim[[1]][[1]], "reef", "area_m2", length(reef_treatments),
                   length(orchard_treatments), length(lab_treatments), seq_len(n))
      }, numeric(years)))
    }
  }
  out
}

threshold_summary <- function(cover, threshold) {
  stopifnot(is.matrix(cover), ncol(cover) >= 2L, all(is.finite(cover)))
  below <- cover < threshold
  last <- ncol(cover)
  # A run that never reaches the threshold cannot cross it from above.
  reached <- rowSums(!below) > 0
  crossed <- rowSums(!below[, -last, drop = FALSE] & below[, -1, drop = FALSE]) > 0
  data.frame(runs = nrow(cover), start_below = sum(below[, 1]),
             end_below = sum(below[, last]),
             ever_below = sum(rowSums(below[, -1, drop = FALSE]) > 0),
             reached = sum(reached), crossed = sum(crossed),
             crossed_and_ended_above = sum(crossed & !below[, last]))
}
