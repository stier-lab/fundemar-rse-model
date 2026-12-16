# From the model root, run Rscript --vanilla tests/test_growth.R
source("coral_demographic_funs.R")
test_growth <- function() {
  n <- 5L
  growth <- list(c(.3, .2, 0, 0), c(.3, .1, 0), c(.2, 0), .3, NULL)
  shrink <- list(NULL, .1, c(.1, .2), c(.1, .1, .1), c(.1, .1, .1, .1))
  # Fragmentation can add individuals and must not be normalized.
  fragments <- lapply(seq_len(n), numeric)
  fragments[[5]] <- c(2, 1, 0, 0, 0)
  baseline <- G_fun(2, n, growth, shrink, fragments)
  for (bad in list(integer(), 4L, c(2L, 4L), c(1L, 5L))) {
    g <- growth
    s <- shrink
    for (j in bad) {
      if (j < n) g[[j]][1] <- 1
      else s[[j]][1] <- 1
    }
    warned <- FALSE
    result <- withCallingHandlers(G_fun(2, n, g, s, fragments), warning = function(w) {
      if (grepl("Growth + shrinkage", conditionMessage(w), fixed = TRUE)) {
        warned <<- TRUE
        invokeRestart("muffleWarning")
      }
    })
    stopifnot(warned == (length(bad) > 0), identical(result$Fr_list, baseline$Fr_list))
    for (Tmat in result$G_list) {
      stopifnot(all(is.finite(Tmat)), all(Tmat >= 0), all(abs(colSums(Tmat) - 1) < 1e-12))
      for (j in seq_len(n)) {
        target <- baseline$G_list[[1]][, j]
        if (j %in% bad) {
          target <- c(s[[j]], 0, g[[j]])
          target <- target / sum(target)
        }
        stopifnot(isTRUE(all.equal(target, Tmat[, j], tolerance = 1e-14)))
      }
    }
  }
}
test_growth()
cat("Growth matrix tests passed.\n")
