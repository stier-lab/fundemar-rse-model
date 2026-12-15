# Coral restoration strategy evaluation

How should a restoration program divide young corals between a nursery and the reef? When should it transplant nursery colonies, and at what size?

We developed this model with FUNDEMAR in the Dominican Republic to compare restoration strategies for elkhorn coral (*Acropora palmata*). The model follows corals through the lab, nursery and reef. It tracks each cohort by size and origin so we can compare the coral cover and costs associated with each strategy.

## Paper figures and analyses

The [figure index](paper-figures/README.md) links to the editable schematic, archived plots and parameter tables. The [scenario notebook](rse_new_scenario_analyses.rmd) contains the analyses for Figures 2–5 and the supplement.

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

Open `Detmer-2025-coral-RSE.Rproj` in RStudio. Install any missing packages for the scenario notebook.

```r
install.packages(c("tidyverse", "tictoc", "popbio"))
```

Run the chunks in `rse_new_scenario_analyses.rmd` in order from the repository root. If you keep the parameter repository elsewhere, set `RSE_PARAMETER_DIR` to its path before running the notebook. The notebook writes plots to `TempFigs/`. The archived PDFs in `paper-figures/` stay unchanged.

The scenario notebook calls `rse_mod1()` in [rse_funs.R](rse_funs.R) and uses [coral_demographic_funs.R](coral_demographic_funs.R) for demographic calculations. The older [scenario notebook](rse_scenario_analyses.Rmd) uses an earlier model. The separate FUNDEMAR workbook analysis also requires `readxl` and `janitor`.

## Explore the model

The [browser app](coral-app/README.md) runs a separate TypeScript simulation. Use the R notebook for paper results. To explore the [standalone diagram](model-diagram/), run `npm ci` and `npm run dev` from `model-diagram/` and open the address Vite prints.

Stier Lab, University of California, Santa Barbara. Please [open an issue](https://github.com/stier-lab/fundemar-rse-model/issues) for questions about the code.
