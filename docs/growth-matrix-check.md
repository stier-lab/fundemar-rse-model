# Growth matrix check, 14 December 2026

The correction changes some estimates but leaves the four comparisons below unchanged at the precision reported in the paper. Figure 2b has a separate problem with repeated disturbance histories.

## Growth and shrinkage

I compared model revision `26b9d99` with the same code after changing only `G_fun`. Both runs used R 4.6.2, [parameters at db76f2a](https://github.com/stier-lab/fundemar-rse-parameters/tree/db76f2a), seed 500 and the same 100 demographic draws. This reconstructs the notebook results. The exact inputs for every archived PDF are unverified.

In orchard draw 71, growth and shrinkage from size class 4 summed to 1.039044 for both sources. The old loop set stasis to zero and rescaled column 1. The corrected loop rescales column 4 in this case, preserving the relative probabilities of the other transitions. Fragmentation is separate. All 300 reef and 200 orchard matrices passed the column sum check within 1e-12.

| Mean ratio across draws, without disturbance | Original | Corrected | Corrected 5th–95th percentiles |
| --- | ---: | ---: | ---: |
| Figure 3, five-year reef cover, all reef / all orchard | 57.21330 | 57.21330 | 42.68–84.70 |
| Figure 3, five-year total ROI, all orchard / all reef | 46.85234 | 46.85193 | 5.12–114.87 |
| Figure 5, five-year reef cover, SC2 / default | 37.11480 | 37.11480 | 5.86–83.79 |
| Figure 5, 50-year total ROI, SC2 / default | 2.27474 | 2.27467 | 1.38–3.85 |

- Figure 2a, 50/50 allocation without external recruits. Mean reef cover after 50 years fell from 753.348 to 753.233 m². Reef-only demographic rates were unaffected.
- Figure 3. The same allocations maximized mean reef cover and mean total ROI across 20 allocations, three disturbance treatments and two horizons with reference larval supply. The largest shift in mean reef cover was 0.095 m². The timing of reaching 75% orchard capacity was unchanged in the two treatments checked.
- Figure 4. The fixed-area projections and the two size sensitivity cases were identical. Size class 2 still gave the most cover at years 5 and 50.
- Figure 5. The equal-budget calculation uses average costs across draws. The adjustment to the number of substrates changed in 25 of 50 years, so effects on the budget-matched size class 1 strategy extend beyond draw 71.

The [paired estimates](growth-matrix-comparison.csv) include means and 5th and 95th percentiles across demographic draws. Figure 2 reports endpoint cover in m². Figure 3 reports cover, total return on investment, orchard function and cost in notebook units with reference larval supply. Figure 5 reports ratios to the default strategy. D0 has no disturbance, D3 affects the reef and D3_2 affects both reef and orchard.

## Separate Figure 2b diagnostic

The original loop draws initial conditions and disturbances, then runs simulations that reset the random seed. Columns 2–50 repeat across all 100 demographic draws. The original code also takes entry 50 of a trajectory that starts at entry 1 in year zero. That measures cover after 49 transitions.

Each cell below gives the percentage of 5,000 projections with reef cover below 100 m² at the indicated time, without external recruitment. The growth correction alone changed none of the original classifications.

| Strategy | Original sampling, year 49 | 50 distinct scenarios, year 49 | Same 50 scenarios, year 50 |
| --- | ---: | ---: | ---: |
| No restoration | 96.08% | 99.76% | 99.76% |
| Half reef, half orchard | 15.06% | 57.70% | 58.78% |
| All reef | 9.18% | 57.46% | 58.48% |

For the diagnostic, start at seed 1000 and draw all 50 sets of initial abundances, disturbance counts, years and severities in notebook order before simulating. Apply each set to all strategies and demographic draws. Compare entries 50 and 51 of each reef cover series. The diagnostic retains the original disturbance-year sampling range of 1–51. The survival loop uses indices 2–51, so a disturbance drawn at index 1 misses that loop. Sample over the 50 modeled transitions before adopting revised estimates.

The two restoration strategies differed by 15 of 5,000 outcomes at year 50. They share the same 50 histories. This run alone gives little basis for ranking them by risk. Check stability across more histories and decide whether to report cover below the threshold **at** year 50 or a crossing **at any time**. A crossing requires a separate calculation and an explicit rule for populations that begin below the threshold.

The notebook retains its original Figure 2b sampling and time index for comparison. Revisit the main panel, the external recruitment supplement, the threshold sensitivity plot and the corresponding methods and caption together.
