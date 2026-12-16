# Paired growth and shrinkage draws, 16 December 2026

For each habitat and starting size class, the model draws one bootstrap row and uses its probabilities of moving to smaller and larger classes. Stasis is the remaining probability. Starting classes are sampled separately. Sources in the same location share the draw.

The [previous check](growth-matrix-check.md) tested how the model handles impossible transition probabilities. This comparison keeps that correction in both runs and changes how transitions are sampled. Both runs use R 4.6.2, [parameter revision db76f2a](https://github.com/stier-lab/fundemar-rse-parameters/tree/db76f2a), seed 500 and 100 demographic draws. The sampler skips the random numbers formerly used for a second set of row indices. Growth, survival, recruitment survival, fragmentation and the random state after sampling matched the earlier run exactly.

The [setup check](../scripts/run_analysis.R) reconstructs each transition vector before normalization and checks that it occurs in the bootstrap data. All 500 matrices passed. The earlier sampler failed at the first reef draw in size class 2. The 500 matrices represent 100 draws shared across three reef sources and two orchard sources.

## Paper comparisons

The intervals below span the 5th to 95th percentiles across the 100 draws. Ratios are calculated within each draw before averaging. All four strategy comparisons below use the no-disturbance scenario.

| Metric | Separate draws | Paired draws |
| --- | ---: | ---: |
| Annual population growth rate | 0.930 (0.864–1.002) | 0.931 (0.871–1.013) |
| Five-year reef cover, all reef / all orchard | 57.21 (42.68–84.70) | 57.46 (43.02–87.00) |
| Five-year total ROI, all orchard / all reef | 46.85 (5.12–114.87) | 46.64 (5.08–115.76) |
| Five-year reef cover, SC2 / default | 37.11 (5.86–83.79) | 37.05 (5.68–82.79) |
| 50-year total ROI, SC2 / default | 2.275 (1.38–3.85) | 2.245 (1.38–3.44) |

The [512 paired summaries](paired-transitions.csv) use the same metrics and units as the [earlier comparison](growth-matrix-check.md). SC2 denotes transplanting size class 2 from the orchard. SC1L increases the number of size class 1 outplants at a comparable budget.

## Interpretation

- Six of 100 draws had population growth rates of at least one in each run. The implied mean annual decline remains about 7%.
- Without restoration or external recruitment, mean reef cover at year 50 fell from 7.07 to 4.78 m². The median rose from 0.22 to 0.28 m². The five largest projections accounted for 87% of the original sum and 78% of the new sum. With a 50/50 allocation, mean cover fell from 753.23 to 749.00 m². With all substrates on the reef, it fell from 863.34 to 853.55 m².
- Among 20 allocations, the peak of mean total ROI at 50 years without disturbance and with reference larval supply moved from 0% to 5.3% reef investment. The difference between the two allocations was 0.16%, with 53 of 100 draws favoring 5.3%. Mean orchard function shifted the same way, by 0.15%. Treat both as near ties. The allocation maximizing mean reef cover stayed the same across both horizons and all three disturbance treatments.
- The fixed-area outplanting projections were identical. Size class 2 still gave the highest reef cover at years 5 and 50. The lab growout scenarios retained the same best combination of growth and survival for mean cover and total return on investment.
- Across the 12 parameter sensitivity tests, none of the mean responses changed direction. The largest difference was 0.17 percentage points.
- In the Figure 2 caption, replace the claim that every vital rate was drawn independently with “For each habitat and starting size class, we drew growth and shrinkage probabilities together from a single bootstrap replicate.”

## Figure 2b sensitivity check

The original disturbance loop repeats columns 2–50. For the historical comparison, the rerun verified that columns 2 and 3 matched in all six scenarios and reused column 2 for the remaining repeats. Under those settings the fractions below 100 m² without external recruitment changed from 96.08% to 98.04% without restoration, 15.06% to 11.16% for an even split and 9.18% to 8.20% for all reef. These values should not be cited as risk estimates.

A separate diagnostic used the same 50 distinct disturbance histories as the earlier check, with 100 demographic draws per history. At year 50, the fractions below 100 m² changed from 99.76% to 99.94%, 58.78% to 57.94% and 58.48% to 57.76%, respectively. These diagnostics retain the [earlier timing caveat](growth-matrix-check.md). They measure cover at the endpoint. The probability of crossing the threshold at any time remains a separate question. The sampling correction leaves the notebook’s disturbance logic and archived figures unchanged.
