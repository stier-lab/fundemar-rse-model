# Figure 2b threshold comparison, 16 December 2026

Figure 2b reports the fraction of projections with reef cover below 100 m² at year 50. All starting populations were below the threshold (0.365–22.242 m²). Every trajectory was also below it in year 1. Using any observation below the threshold would therefore give 100% for every strategy, even after excluding the initial state.

## No external recruitment

| Strategy | Below at year 50 | Ever below in years 1–50 | Reached 100 m² | Later fell below, among those reaching it |
| --- | ---: | ---: | ---: | ---: |
| No restoration | 4,998 (99.96%) | 100% | 2 | 0 of 2 |
| Half reef, half orchard | 2,820 (56.40%) | 100% | 3,235 | 2,072 of 3,235 (64.05%) |
| All reef | 2,809 (56.18%) | 100% | 3,372 | 2,168 of 3,372 (64.29%) |

Each strategy used the same 50 initial population and disturbance histories crossed with 100 demographic draws. The 11-run difference between restoration strategies gives little basis for ranking them. A true downward crossing requires adjacent annual observations at or above 100 m² and then below it. Runs may subsequently recover. In the split and all-reef strategies, 1,017 and 987 runs respectively crossed down and finished at or above 100 m².

## Reproduction

Use parameter commit `db76f2a` and run `Rscript --vanilla scripts/run_analysis.R --figure=2`. The [history sampler](../R/disturbance.R) uses seed 1000 to draw all histories before any simulations. Each history has 1–25 distinct event years drawn from years 1–50, with one reef survival multiplier shared by its events. The model stores initialization at index 1, so event years map to indices 2–51. Year 50 uses entry 51. The model uses the [paired demographic draws](paired-transitions.md) with seed 500. Changing the sampling range also changes the realized random histories, so comparisons to earlier runs combine timing and sampling effects.

The [counts](figure-2b.csv) use N0_0 for no restoration, N0_50 for a 50/50 split and N0_100 for all reef. A further _100 suffix indicates 100 external recruits. The conditional column is a percentage. Other numerical columns are counts. The notebook writes counts for both recruitment settings to TempFigs/Figure2b_counts.csv. The supplement with external recruitment gives year-50 risks of 99.06%, 53.16% and 53.60%, respectively.

## Suggested caption for panel b

Proportion of simulations with reef coral cover below 100 m² at year 50. Each strategy was evaluated under the same 50 combinations of initial abundance and disturbance history, each paired with 100 demographic parameter sets.
