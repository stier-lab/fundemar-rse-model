#!/usr/bin/env Rscript
# Run from the model root in a fresh R session. The notebook owns the code.
main <- function(args) {
  if (length(args) > 1L || (length(args) && !args %in% c("--check", paste0("--figure=", 2:5)))) {
    stop("Usage: Rscript scripts/run_analysis.R [--check | --figure=2 | --figure=3 | --figure=4 | --figure=5]")
  }
  notebook <- "rse_new_scenario_analyses.rmd"
  if (!file.exists(notebook)) stop("Run from the model repository root.")
  lines <- readLines(notebook)
  starts <- grep("^```\\{r[ ,}]", lines)
  ends <- grep("^```\\s*$", lines)
  sections <- grep("^# Figure [2-5] & SM$", lines)
  stopifnot(length(sections) == 4L, length(starts) == length(ends), all(starts < ends))
  blocks <- lapply(seq_along(starts), function(i) {
    parse(text = lines[seq.int(starts[i]+1L, ends[i]-1L)], srcfile = NULL)
  })
  phase <- findInterval(starts, sections) + 1L
  selected <- if (!length(args)) 1:5 else if (args == "--check") 1L else
    c(1L, as.integer(sub("--figure=", "", args)))
  dir.create("TempFigs", showWarnings = FALSE)
  # Keep incidental interactive plots out of the repository root.
  pdf(NULL)
  on.exit(graphics.off(), add = TRUE)
  for (i in which(phase %in% selected)) {
    message(sprintf("Notebook block %d/%d at line %d", i, length(blocks), starts[i]))
    eval(blocks[[i]], envir = globalenv())
  }
  if (identical(args, "--check")) {
    stopifnot(exists("sim1"), length(all_pars_R$growth_pars_L.o) == n_sample1)
    checked <- 0L
    for (site in c("r", "o")) {
      bootstrap <- if (site == "r") field_growth1$mat_list else nurs_growth1$mat_list
      growth <- all_pars_R[[paste0("growth_pars_L.", site)]]
      shrink <- all_pars_R[[paste0("shrink_pars_L.", site)]]
      stopifnot(length(growth) == n_sample1, length(shrink) == n_sample1)
      for (i in seq_len(n_sample1)) {
        sources <- growth[[i]][[1]]
        stopifnot(length(sources) == if (site == "r") 3L else 2L)
        for (k in seq_along(sources)) {
          transition <- G_fun(1, n, sources[[k]], shrink[[i]][[1]][[k]],
                              lapply(seq_len(n), numeric))$G_list[[1]]
          if (any(!is.finite(transition)) || any(transition < 0) ||
              any(abs(colSums(transition) - 1) > 1e-12)) {
            stop(sprintf("Invalid matrix at site %s, draw %d, source %d", site, i, k))
          }
          # Normalization alone cannot detect a splice of two bootstrap rows.
          for (j in seq_len(n)) {
            raw <- c(shrink[[i]][[1]][[k]][[j]], 0, sources[[k]][[j]])
            raw[j] <- 1 - sum(raw)
            distances <- abs(sweep(bootstrap[[j]], 2, raw, "-"))
            if (!any(rowSums(distances) < 1e-12)) {
              stop(sprintf("Unpaired transition at %s, draw %d, source %d, class %d",
                           site, i, k, j))
            }
          }
          checked <- checked + 1L
        }
      }
    }
    message(sprintf("Baseline simulation and %d growth matrices passed the probability and bootstrap row checks.", checked))
  }
}
main(commandArgs(trailingOnly = TRUE))
