# Fecundity and reproduction in *Acropora palmata*

The [scenario notebook](../rse_new_scenario_analyses.rmd) assigns 0, 0, 3,180, 67,002 and 521,901 embryos per colony per year to size classes SC1 through SC5. These values depend on colony area, the probability that a colony reproduces and oocyte density. The [parameter notes](PARAMETER_PROVENANCE.md) describe how the model uses FUNDEMAR collection records to estimate embryo yield.

An earlier model used 48,274 embryos per colony for all reproductive sizes, based on 1,255,111 embryos collected from 26 colonies in 2025.

## Probability of reproduction by colony size

Soong & Lang (1992) examined 84 *A. palmata* colonies in Panama and found:

| Size class (cm^2) | % colonies fertile | n colonies |
|---|---|---|
| 0--4 | -- | -- |
| 4--15 | 0% | 4 |
| 15--60 | 0% | 9 |
| 60--250 | 7% | 14 |
| 250--1000 | 11% | 16 |
| 1000--4000 | 43% | 7 |
| >4000 | 88% | 33 |

**Puberty size = ~1600 cm^2** (smallest reproductive colony = 16 x 8 cm surface area).

### Model assumptions

The observed size intervals overlap the model classes. The scenario notebook assumes no reproduction in SC1 or SC2 and uses fertility probabilities of 10%, 43% and 88% for SC3, SC4 and SC5, respectively.

## Per-polyp egg production

Soong (1991) studied 11 species of shallow-water reef corals in Panama (including *A. palmata*) and reported:

- *A. palmata* is a **hermaphroditic broadcaster** (eggs and sperm in the same mesenteries)
- **1--4 eggs per ovary**, with **4 mesenteries per polyp** bearing gonads
- So roughly **4--16 eggs per fertile polyp**
- Eggs are slightly irregular ellipses, max size 0.6 x 0.5 mm
- Spawning occurs **Aug--Sept**, cued by rising water temperatures in the preceding spring

### From oocytes to settlers

Mendoza-Quiroz et al. (2023) reported 63.6 ± 43.4 oocytes per cm² and 5.61 ± 1.91 oocytes per polyp. The model uses the area-based estimate. Branch tips and lower surfaces differ in fertility, so the amount of fertile tissue adds uncertainty to the conversion from area to oocyte production.

An illustrative calculation for SC5 gives about 55,600 settlers per colony per year if fertilization succeeds for 71% of oocytes and 15% of embryos settle.

```
9,325 cm² × 0.88 × 63.6 oocytes/cm² × 0.71 × 0.15 ≈ 55,600 settlers
```

This calculation includes two steps after oocyte production. The fecundity vector in the scenario notebook does not include those two factors.

### Steward 2024: an IPM reproduction sub-kernel

Steward (2024) built a full reproduction sub-kernel for an *Acropora* IPM:

```
r(z', z) = P_colony(z) x P_polyps(z) x f_oocytes(z) x f_recruits(z') x P_establishment
```

Steward used Indo-Pacific *Acropora* data (Alvarez-Noriega et al. 2016) for the oocyte term. Mendoza-Quiroz et al. (2023) reported an area-based estimate for *A. palmata*.

## Within-colony reproductive patterns

Soong & Lang (1992) also documented **where** within an *A. palmata* colony reproduction occurs:

- Upper branch surfaces have **much higher fecundity** than lower surfaces (significantly more fertile polyps per cm^2; Wilcoxon T_s = 0, P < 0.01, n = 10 colonies)
- Upper surfaces have larger eggs (T_s = 0, P < 0.01, n = 11 colonies)
- Soft tissue is **at least twice as thick** on upper surfaces (confirmed by X-ray growth bands)
- **Branch tips are infertile** (3--10 cm from tip at spawning); infertile zone is shorter earlier in the year
- **Encrusting bases** are infertile (n = 5 colonies observed)
- The infertile tips of branching *Acropora* are a **time constraint** -- oogenesis takes at least 6 months (Soong 1991), and the tips are the youngest tissue

This means that fragmentation (which often produces tip-heavy fragments) creates colonies that are disproportionately non-reproductive, even if they are technically above the puberty size threshold.

---

## Fragmentation and asexual reproduction

Wallace (1985) studied nine *Acropora* species on the Great Barrier Reef and found:

- All species recruited both sexually (via larvae) and asexually (via fragments)
- **Year-round fragmenters had few larval recruits**; non-fragmenters had many; rough-weather fragmenters were intermediate
- Fragment survival depended on size and substrate (consistent with Lirman 2000, Highsmith 1982)
- Fecundity varied among species but was generally **1--20 eggs per ovary** across *Acropora* spp.

These observations come from the Great Barrier Reef. Their applicability to Caribbean *A. palmata* remains uncertain.

---

## Fertilization success rates

Multiple papers in the library provide fertilization success data for *A. palmata*:

| Condition | Fertilization rate | Source |
|---|---|---|
| F1 sperm x wild gametes | 95% | Mendoza-Quiroz et al. 2023 |
| Healthy wild colonies | 71.5% | Pinon-Gonzalez 2018 |
| Colonies with partial mortality | 80.8% (but ~20% smaller eggs) | Pinon-Gonzalez 2018 |
| Lab-reared sibling crosses | 15% | Mendoza-Quiroz et al. 2023 |
| Under ocean acidification (end-of-century) | Reduced 12--13% | Albright 2010 |
| Optimal sperm concentration | 10^5 -- 10^6 sperm/mL | Albright 2010 |

The sibling cross result (15%) is important for restoration -- it implies that outplanted populations from limited genotype diversity could have dramatically reduced reproductive output even if colonies are large enough to spawn.

---

## Recruitment bottleneck

Williams & Miller (2008) documented **recruitment failure** in Florida Keys *A. palmata*:

- Despite presence of reproductive adults, virtually no successful sexual recruitment observed
- Disease and corallivore predation on juveniles contributed (Williams & Miller 2006)

---

## Bibliography

Lirman, D. (2000). Fragmentation in the branching coral *Acropora palmata* (Lamarck): growth, survivorship, and reproduction of colonies and fragments. *Journal of Experimental Marine Biology and Ecology*, 251, 41--57.

Highsmith, R. C. (1982). Reproduction by fragmentation in corals. *Marine Ecology Progress Series*, 7, 207--226.

Ritson-Williams, R., Arnold, S. N., Paul, V. J., & Steneck, R. S. (2014). Larval settlement preferences of *Acropora palmata* and *Montastraea faveolata* in response to diverse red algae. *Coral Reefs*, 33, 59--66.

Soong, K. (1991). Sexual reproductive patterns of shallow-water reef corals in Panama. *Bulletin of Marine Science*, 49(3), 832--846.

Soong, K., & Lang, J. C. (1992). Reproductive integration in reef corals. *Biological Bulletin*, 183, 418--431.

Szmant, A. M., & Miller, M. W. (2006). Settlement preferences and post-settlement mortality of laboratory cultured and settled larvae of the Caribbean hermatypic corals *Montastraea faveolata* and *Acropora palmata* in the Florida Keys, USA. *Proceedings of the 10th International Coral Reef Symposium*, 1, 43--49.

Wallace, C. C. (1985). Reproduction, recruitment and fragmentation in nine sympatric species of the coral genus *Acropora*. *Marine Biology*, 88, 217--233.

Williams, D. E., & Miller, M. W. (2006). Importance of disease and predation to the growth and survivorship of juvenile *Acropora palmata* and *Acropora cervicornis*: a demographic approach. *Proceedings of the 10th International Coral Reef Symposium*, 1, 1096--1104.

Williams, D. E., & Miller, M. W. (2008). Recruitment failure in Florida Keys *Acropora palmata*, a threatened Caribbean coral. *Coral Reefs*, 27, 697--705.

### Additional references

Acropora Biological Review Team [ABRT]. (2005). *Atlantic Acropora Status Review Document*. Report to NOAA/NMFS. [Cites Soong & Lang 1992 fertility data with 250--1000 cm^2 = 30% fertile, slightly different from Soong's original 11%.]

Albright, R., Mason, B., Miller, M., & Langdon, C. (2010). Ocean acidification compromises recruitment success of the threatened Caribbean coral *Acropora palmata*. *PNAS*, 107, 20400--20404.

Alvarez-Noriega, M., Baird, A. H., Dornelas, M., Madin, J. S., Cumbo, V. R., & Connolly, S. R. (2016). Fecundity and the demographic strategies of coral morphologies. *Ecology*, 97, 3462--3474. [Indo-Pacific *Acropora* oocyte scaling -- used by Steward 2024 as proxy for *A. palmata*.]

Mendoza-Quiroz, T., et al. (2023). Long-term survival, growth, and reproduction of *Acropora palmata* sexual recruits outplanted onto Mexican Caribbean reefs. *PeerJ*, 11, e15813. [Key source: 63.6 oocytes/cm^2, 5.61 oocytes/polyp, 95% fertilization success.]

Pinon-Gonzalez, J. M., et al. (2018). Effects of partial mortality on growth, reproduction, and total colony size of elkhorn coral (*Acropora palmata*). *Frontiers in Marine Science*, 5, 1--12. [71.5% fertilization baseline; partial mortality reduces egg volume ~20%.]

Steward, K. (2024). *Restoration renaissance: charting a course for *Acropora* spp. restoration and management*. PhD dissertation or report. [Full IPM reproduction sub-kernel; uses Indo-Pacific oocyte scaling.]

Vardi, T., Williams, D. E., & Sandin, S. A. (2012). Population dynamics of threatened elkhorn coral in the northern Florida Keys, USA. *Endangered Species Research*, 19, 157--169. [Uses Soong & Lang 1992 to define SC4 (>4000 cm^2) as primary reproductive class.]
