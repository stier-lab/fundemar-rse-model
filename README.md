# Coral restoration strategy evaluation

How should a restoration program divide young corals between a nursery and the reef? When should it transplant nursery colonies, and at what size?

We developed this model with FUNDEMAR in the Dominican Republic to compare restoration strategies for elkhorn coral (*Acropora palmata*). The model follows corals through the lab, nursery and reef. It tracks each cohort by size and origin so we can compare the coral cover and costs associated with each strategy.

## Paper figures and analyses

The [updated figures](paper-figures/2026-12-16/) include the corrected year-50 estimates. The [figure index](paper-figures/README.md) links to the editable schematic, archived plots and parameter tables. The [scenario notebook](rse_new_scenario_analyses.rmd) contains the analyses for Figures 2–5 and the supplement.

| Question | Notebook or source |
| --- | --- |
| How does a cohort move through the model? | [Worked example](model_description.Rmd) and [model structure](docs/model_architecture.md) |
| How did we estimate settlement and survival from FUNDEMAR records? | [Restoration parameters](rest_pars.rmd) and [source workbooks](data/Fundemar/) |
| Where do the demographic rates come from? | [Parameter sources](docs/PARAMETER_PROVENANCE.md) and [fecundity estimates](docs/FECUNDITY_LITERATURE_SUMMARY.md) |
| How sensitive are the results to parameter choices? | [Sensitivity analysis](rse_sensitivity.rmd) |
| How does outplanting affect population viability? | [Population viability analysis](rse_population_viability.Rmd) |

## Run the paper analysis

Clone the model and demographic data into the same parent directory.

```sh
git clone https://github.com/stier-lab/fundemar-rse-model.git
git clone https://github.com/stier-lab/fundemar-rse-parameters.git
cd fundemar-rse-model
```

For the [paired bootstrap comparison](docs/paired-transitions.md) and [earlier growth matrix check](docs/growth-matrix-check.md), use parameter commit `db76f2a` in the fresh clone. Other versions can change the inputs. The [Figure 2b rerun](docs/figure-2b.md) compares year-50 cover with threshold crossings over 50 distinct disturbance histories. The archived PDFs predate this correction.

Install the notebook packages in R.

```r
install.packages(c("tidyverse", "tictoc", "popbio"))
```

For the full package versions used in the checks, see [renv.lock](renv.lock). To restore them in a separate library, install `renv` and run the following from the model root in a shell.

```sh
mkdir -p renv/library
Rscript --vanilla -e 'renv::restore(library = "renv/library", prompt = FALSE)'
export R_LIBS="$PWD/renv/library"
```

If the parameter repository is elsewhere, set `RSE_PARAMETER_DIR` to its path. Run these commands from the model root.

```sh
Rscript --vanilla tests/test_growth.R
Rscript --vanilla scripts/run_analysis.R --check
Rscript --vanilla scripts/run_analysis.R --figure=3
```

The first command tests growth and shrinkage using synthetic data. The second runs the baseline and checks all 500 sampled matrices against the original bootstrap rows and verifies that each column sums to one. The third runs Figure 3 and its supplements. Choose 2, 3, 4 or 5, or omit the flag for the entire notebook. Reruns replace same-name plots in `TempFigs/` and leave the [archive](paper-figures/) intact.

In RStudio, open `Detmer-2025-coral-RSE.Rproj` and run the notebook chunks in order. The notebook uses [allocation scenarios](R/orchard_scenarios.R), [outplant scenarios](R/outplant_scenarios.R) and [performance metrics](R/performance_metrics.R). The model runs in [rse_funs.R](rse_funs.R) with [demographic functions](coral_demographic_funs.R). The [older notebooks](legacy/) use earlier code and assume the model root as the working directory. The separate FUNDEMAR workbook analysis also requires `readxl` and `janitor`.

Run `Rscript --vanilla tests/test_disturbance.R` to check disturbance dates and threshold definitions. The Figure 2 run saves counts for all definitions in `TempFigs/Figure2b_counts.csv`.

## Explore the model

The [browser app](coral-app/README.md) runs a separate TypeScript simulation. Use the R notebook for paper results. To explore the [standalone diagram](model-diagram/), run `npm ci` and `npm run dev` from `model-diagram/` and open the address Vite prints.

Stier Lab, University of California, Santa Barbara. Please [open an issue](https://github.com/stier-lab/fundemar-rse-model/issues) for questions about the code.
