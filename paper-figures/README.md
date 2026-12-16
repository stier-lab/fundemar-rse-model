# FUNDEMAR paper figures and tables

The [December rerun](2026-12-16/) includes [Figure 2](2026-12-16/Figure2.pdf), [Figure 3](2026-12-16/Figure3_props.pdf), [Figure 4](2026-12-16/Figure4.pdf), [Figure 5](2026-12-16/Figure5.pdf) and supplemental panels. Use these for the revision. [Figure 2b](../docs/figure-2b.md) reports the fraction below 100 m² at year 50.

## July archive

The PDFs in this directory are archived model panels from July 2026. They predate the December parameter checks. Use the [scenario notebook](../rse_new_scenario_analyses.rmd) to regenerate plots before comparing new estimates or preparing a revision.

See the [paired transitions](../docs/paired-transitions.md) and [corrected Figure 2b estimates](../docs/figure-2b.md) before using these panels.

| Figure | Files | Source |
|---|---|---|
| 1 | [Schematic](../figure-1/fig1.pdf) and [600 dpi PNG](../figure-1/fig1_600dpi.png) | [Editable HTML and export instructions](../figure-1/README.md) |
| 2 | [Main panel](Figure2.pdf), [inset](Figure2_inset.pdf), [legend](Figure2_legend.pdf) | Figure 2 & SM |
| 3 | [Allocation](Figure3_props.pdf), [disturbance legend](Figure3_dist_legend.pdf), [50%](Figure3_petal50.pdf), [100%](Figure3_petal100.pdf), [petal legend](Figure3_petal_legend.pdf), 50-year panels for [50%](Figure3_petal50_50yr.pdf) and [100%](Figure3_petal100_50yr.pdf) | Figure 3 & SM |
| 4 | [Outplant size](Figure4.pdf) | Figure 4 & SM |
| 5 | [Transplant scenarios](Figure5.pdf) | Figure 5 & SM |

The remaining PDFs contain supplementary plots and individual panels. The notebook writes to `TempFigs/` so reruns leave this archive intact. Set `RSE_PARAMETER_DIR` if the parameter checkout is somewhere other than `../fundemar-rse-parameters`.

The [parameter tables](../tables/) include [Word](../tables/parameter_tables.docx), CSV, HTML and PNG versions. The [table generator](../make_parameter_tables.R) contains the original inputs. Check those values against the analysis before reusing the tables.
