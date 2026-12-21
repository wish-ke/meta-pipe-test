# Validation — PREVIEW NMA (draft, not for submission)

Script: `nma_preview.R` (run from project root). Log: `nma_preview_log.txt`. Seeds fixed; re-runs give identical tables.

| Check | Result |
|---|---|
| Convergence (all reported models) | max Rhat <= 1.001, min ESS > 6,500 |
| Network connected | yes (primary: chain placebo - acotiamide - mosapride - nortriptyline) |
| Closed loops | none; inconsistency (node-splitting, design-by-treatment) not assessable |
| Heterogeneity | not estimable (each comparison has one trial); RE model with HN(0.5) prior reported as sensitivity |
| Frequentist check (metafor rma.mv, common effect) | agrees with Bayesian FE: acotiamide OR 2.04 vs 2.05 |
| Transitivity | doubtful: Sinha 2021 response rates (~90-95%) far exceed Matsueda 2012 (35-52%); 98% women; assessor-blind only |
| Exchangeability (nma_17) | not run (needs >= 2 trials per node) |
| Small-study effects / funnel | not assessable (3 trials) |
| Sensitivity: exclude Sinha 2021 | not possible (disconnects network) |
| Sensitivity: Sinha stated ITT N (107/111) | mosapride OR 0.90 -> 1.39; nortriptyline 0.65 -> 1.03: the indirect estimates are fragile |
| Sensitivity: + Talley 2015 Rome II proxy | acotiamide/mosapride/nortriptyline unchanged; amitriptyline OR 1.26 (0.64-2.53), escitalopram 1.09 (0.55-2.18) |
| Song 1998 | single trial only, OR 70 (3.5-1400), zero placebo responders, not PDS-defined; not pooled |
| Software deviation | gemtc/netmeta unavailable (no CRAN access); hand-written TSD2 JAGS model + metafor |

Ranking (SUCRA) is computed but should not be presented as a conclusion: three single-trial comparisons in a chain.
