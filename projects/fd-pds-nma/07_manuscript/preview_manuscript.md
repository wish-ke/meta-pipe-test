---
title: "Prokinetics, fundic relaxants and neuromodulators for the postprandial distress syndrome subtype of functional dyspepsia: a systematic review and network meta-analysis"
subtitle: "PREVIEW DRAFT — NOT FOR SUBMISSION (pipeline dry run, 2026-12-21)"
lang: en-GB
---

::: {.watermark custom-style="Watermark"}
**DRAFT — NOT FOR SUBMISSION.** This preview uses 3 trials (5 with sensitivity analyses) out of 317 reports still awaiting full-text review. Only PubMed has been searched; Scopus, Embase and CENTRAL are pending. Seven eligible trials are awaiting PDS data from their authors. Data extraction and risk-of-bias assessment were done by one AI reviewer. No result in this document should be quoted, presented or used for clinical decisions.
:::

**Authors:** [to be added]  
**Registration:** PROSPERO, not yet registered (draft mode; registration deferred).  
**Word count (main text):** about 2,000 (preview).

# Abstract

**Background.** Treatment for the postprandial distress syndrome (PDS) subtype of functional dyspepsia is often chosen by drug class, but head-to-head evidence restricted to PDS is scarce. Previous network meta-analyses pooled all subtypes of functional dyspepsia.

**Methods.** We searched PubMed/MEDLINE from inception to 19 December 2026 for randomised controlled trials (RCTs) in adults with Rome-defined PDS, or with separable PDS subgroup data, that compared prokinetics, fundic relaxants or neuromodulators with each other or with placebo. The primary outcome was global symptom response at the end of treatment closest to 4 weeks. We fitted a Bayesian binomial-logit network meta-analysis with a common (fixed) effect and rated certainty with CINeMA. *Preview: 33 of 317 candidate full texts assessed.*

**Results.** Three RCTs (1,154 analysed patients; 4 treatments) formed a linear network without closed loops. Acotiamide increased global response compared with placebo (one trial; OR 2.05, 95% credible interval [CrI] 1.56 to 2.69; RR 1.50, 1.31 to 1.69; 174 more responders per 1,000, 107 to 242; low certainty). Estimates for mosapride (OR 0.90, 0.25 to 2.71) and nortriptyline (OR 0.65, 0.12 to 3.22) compared with placebo were indirect only, very imprecise and of very low certainty. They changed noticeably when the stated intention-to-treat denominators of the acotiamide–mosapride trial were used. Any adverse event did not differ clearly between acotiamide and placebo (OR 0.83, 0.64 to 1.09). Inconsistency and heterogeneity could not be assessed.

**Conclusions (preview).** With the evidence assessed so far, acotiamide is the only PDS treatment with direct placebo-controlled evidence. The data cannot yet rank drug classes. The full search and full-text review are needed before any conclusion.

# Introduction

Functional dyspepsia affects about 5–10% of adults. Rome IV divides it into postprandial distress syndrome (PDS), which presents with bothersome postprandial fullness or early satiation, and epigastric pain syndrome (EPS).[1] Guidelines often link the PDS subtype to prokinetic and fundus-relaxing drugs and the EPS subtype to acid suppression and neuromodulators, but this link rests largely on trials that enrolled mixed subtypes.

The most recent comprehensive network meta-analysis (71 RCTs, 19,243 participants) ranked tricyclic antidepressants, sulpiride/levosulpiride and several other drug classes above placebo for functional dyspepsia as a whole.[2] It did not separate PDS from EPS. Whether the ranking holds in PDS, the more common subtype in Asia, is unknown.

We therefore planned a systematic review and network meta-analysis restricted to PDS. It compares prokinetics (including acotiamide, mosapride, itopride, domperidone, metoclopramide, levosulpiride and cisapride), fundic relaxants (buspirone, tandospirone) and neuromodulators (tricyclic antidepressants, mirtazapine, SSRIs) with each other and with placebo.

*This document is a preview of the manuscript structure built from the first 33 full texts. It is not a report of the completed review.*

# Methods

## Protocol and reporting

The protocol (PICO, eligibility, outcomes, analysis plan) was fixed in `01_protocol/` before screening. The project runs in draft mode: PROSPERO registration is deferred and is required before submission. Reporting follows PRISMA 2020 and its extension for network meta-analysis.[3,4] Decisions made after the protocol was fixed are listed in the decision log (`01_protocol/decision-log.md`).

## Eligibility

- **Design:** randomised controlled trials (parallel-group; for crossover trials, first-period data only).
- **Population:** adults with functional dyspepsia of the PDS subtype by Rome III or IV criteria, or the PDS subgroup of a mixed-subtype trial when arm-level data were available. Trials using earlier criteria (Rome II "dysmotility-like" dyspepsia, or no criteria) were admitted to a sensitivity analysis only.
- **Interventions and comparators:** any eligible drug from the three classes, or placebo.
- **Outcomes:** global symptom response as defined by the trial (primary); any adverse event (harms).

## Search

PubMed/MEDLINE was searched from inception to 19 December 2026 (query v2, 1,967 records; Supplementary search strategy). Searches of Scopus, Embase and the Cochrane Central Register of Controlled Trials (CENTRAL) are pending. *Preview: they have not been run.*

## Study selection and data extraction

Two independent LLM reviewers screened titles and abstracts (Cohen's κ 0.85), and disagreements were adjudicated. Full texts were screened the same way (κ 0.65 on the 33 texts read). One reviewer extracted arm-level response counts and adverse events and recorded the source location of every number. When only percentages were reported, counts were back-calculated and checked against reported totals (Supplementary extraction notes). *A second, independent extraction is planned.*

## Risk of bias and certainty

Risk of bias was assessed with RoB 2 for the primary outcome.[5] Certainty of each network estimate was rated with CINeMA domains.[6] Heterogeneity and incoherence were rated "not assessable" because no comparison had more than one trial and the network had no closed loop.

## Statistical analysis

The primary model was a Bayesian binomial-logit network meta-analysis following NICE DSU TSD2,[7] written directly in JAGS 4.3.2 via rjags 4-15 in R 4.3.3, with placebo as reference. Each comparison is informed by a single trial, so the between-trial standard deviation is not identifiable from the data. A common-effect model was therefore primary. A random-effects model with a half-normal(0, 0.5) prior on the standard deviation was a sensitivity analysis. Priors for study baselines and relative effects were vague, N(0, 100²). We ran three chains with 20,000 burn-in and 50,000 iterations each (thinned by 5) and checked convergence with R-hat and effective sample size. Odds ratios were converted to risk ratios and to responders per 1,000 using the pooled placebo response (34.8%). As a frequentist check, we fitted a contrast-based common-effect model with metafor 4.4-0.[8]

Sensitivity analyses:

1. The random-effects model.
2. Adding the Rome II dysmotility-like subgroup of Talley 2015.[9]
3. Using the stated intention-to-treat denominators of Sinha 2021.

Song 1998 had no placebo responders and did not define PDS, so it was reported alone rather than pooled.[10]

*Deviation:* the protocol named gemtc and netmeta, which could not be installed in the analysis environment. The final analysis will be re-run with them.

# Results

## Study selection

PubMed returned 1,967 records, 1,962 after de-duplication. After title and abstract screening, 317 reports were sought in full text. 33 were obtained (all open-access PMC). 284 are not yet retrieved. Of the 33 assessed:

- 21 were excluded: ineligible comparator 7, design 5, population 5, intervention 3, outcome 1.
- 7 met the drug criteria but reported no separable PDS data; their authors have not yet been contacted.
- 5 were included: 3 in the primary network and 2 in sensitivity analyses.

*PRISMA flow diagram: to be drawn when screening is complete.*

## Characteristics of included trials

| Trial | Country | Criteria; population | Comparison (daily dose) | Weeks | Analysed n | Response definition |
|---|---|---|---|---|---|---|
| Matsueda 2012[11] | Japan | Rome III; PDS only | acotiamide 300 mg vs placebo | 4 | 450 / 442 | OTE improved or extremely improved |
| Sinha 2021[12] | India | Rome III; PDS only | acotiamide 300 mg vs mosapride 15 mg | 4 | 103 / 109 | OTE improved or extremely improved |
| Tae 2024[13] | Korea | Rome IV; PDS subgroup | mosapride CR 15 mg vs nortriptyline 10 mg | 4 | 27 / 23 | overall dyspepsia much or very much improved |
| Talley 2015[9] (sensitivity) | USA | Rome II; dysmotility-like subgroup | amitriptyline 50 mg vs escitalopram 10 mg vs placebo | 10 (wk 3–12) | 67 / 68 / 69 | adequate relief ≥5 of 10 weeks |
| Song 1998[10] (reported alone) | Korea | no criteria; delayed gastric emptying | levosulpiride 75 mg vs placebo | 3 | 17 / 15 | physician global excellent or good |

: Table 1. Included trials. OTE, overall treatment effect; CR, controlled release.

The primary network was a linear chain: placebo–acotiamide–mosapride–nortriptyline (Figure 1). Mosapride immediate release (Sinha) and controlled release (Tae), both 15 mg per day, were treated as one node.

Response rates differed sharply across trials. Placebo response was 34.8% in Matsueda 2012, while both active arms of Sinha 2021 exceeded 89%. Sinha 2021 also enrolled 98% women and blinded only the outcome assessor. This casts doubt on the transitivity assumption.

![Figure 1. Primary network. Node size is proportional to analysed patients; edges are labelled with the number of trials.](../06_analysis/figures/network_primary.png){width=70%}

## Risk of bias

- **Some concerns overall:** Matsueda 2012, Tae 2024 and Talley 2015. The concerns were selection of the reported result, missing data in the PDS subgroup, and use of a Rome II proxy.
- **High overall:** Sinha 2021 (patients probably not blinded; analysed denominators differ from the stated intention-to-treat population) and Song 1998 (24% of randomised patients not analysed).

Full judgements are in the Supplementary RoB 2 table.

## Global symptom response

| Treatment vs placebo | OR (95% CrI) | RR (95% CrI) | Responders per 1,000 (95% CrI) | Evidence | Certainty (CINeMA) |
|---|---|---|---|---|---|
| Acotiamide | 2.05 (1.56 to 2.69) | 1.50 (1.31 to 1.69) | 174 more (107 more to 242 more) | direct, 1 trial | Low |
| Mosapride | 0.90 (0.25 to 2.71) | 0.93 (0.34 to 1.70) | 25 fewer (229 fewer to 243 more) | indirect | Very low |
| Nortriptyline | 0.65 (0.12 to 3.22) | 0.74 (0.17 to 1.82) | 90 fewer (288 fewer to 284 more) | indirect | Very low |

: Table 2. Primary network, common-effect Bayesian model. Assumed placebo response 348 per 1,000.

Convergence was satisfactory (maximum R-hat 1.00; minimum effective sample size about 8,700). The frequentist common-effect model gave the same estimates (acotiamide OR 2.04, 95% CI 1.56 to 2.68). Head-to-head estimates are in the league table (Supplementary). None of them except acotiamide vs placebo excluded no difference.

**Sensitivity analyses (Figure 2).**

- **Random-effects model:** the point estimates were kept, but every interval widened to include 1 (acotiamide OR 2.06, 0.66 to 6.25).
- **Adding Talley 2015:** the primary estimates did not change. Amitriptyline (OR 1.26, 0.64 to 2.53) and escitalopram (OR 1.09, 0.55 to 2.18) showed no clear effect compared with placebo in the dysmotility-like subgroup.
- **Stated intention-to-treat denominators for Sinha 2021:** the mosapride estimate moved from 0.90 to 1.39 (0.52 to 3.57) and the nortriptyline estimate from 0.65 to 1.03 (0.23 to 4.58). Both indirect estimates are therefore fragile.
- **Excluding Sinha 2021:** not possible, because it disconnects mosapride and nortriptyline from placebo.
- **Song 1998:** reported alone, levosulpiride gave 12/17 responders vs 0/15 with placebo (OR 70, 95% CI 3.5 to 1,400; 0.5 continuity correction), with high risk of bias.

![Figure 2. Odds ratios of global response vs placebo in the primary and sensitivity analyses.](../06_analysis/figures/forest_vs_placebo.png){width=90%}

## Ranking

Surface under the cumulative ranking curve values were computed (acotiamide 0.95, placebo 0.42, mosapride 0.40, nortriptyline 0.23). We do not interpret them: three single-trial comparisons in a chain cannot support a ranking, and mosapride's and nortriptyline's 95% rank intervals span all four positions.

## Adverse events

- **Acotiamide vs placebo:** any adverse event did not differ clearly (OR 0.83, 0.64 to 1.09; 56.0% vs 60.4%).
- **Acotiamide vs mosapride:** adverse events were rare in both arms (3/108 vs 2/112).
- **Nortriptyline:** adding the whole-trial adverse-event data of Tae 2024 (8/54 vs 6/50) left a very imprecise estimate (OR 0.37, 0.03 to 3.52).
- **Withdrawal due to adverse events:** not extracted in this preview.

# Discussion

In this preview of a PDS-specific network meta-analysis, only acotiamide had direct placebo-controlled evidence. One large Japanese trial showed about 17 more responders per 100 patients over 4 weeks, with low certainty. Every other comparison with placebo was indirect, rested on a single small trial, and was so imprecise that it is compatible with both important benefit and important harm. Comparisons between drug classes, which motivate the review, cannot yet be made.

These findings mainly reflect how little of the evidence has been read so far, rather than the evidence itself.

- 284 of 317 candidate reports, including most of the placebo-controlled domperidone, cisapride, metoclopramide, itopride and buspirone trials, are not yet retrieved.
- Three of four protocol databases have not been searched.
- Seven trials of eligible drugs await PDS data from their authors.

The previous all-subtype network meta-analysis found benefit for several classes, including tricyclic antidepressants and sulpiride/levosulpiride.[2] Our sensitivity data from Talley 2015 suggest little effect of amitriptyline in dysmotility-like (PDS-proxy) patients. This agrees with that trial's own subgroup finding, which located amitriptyline's benefit in ulcer-like dyspepsia.[9] The Rome III PDS re-analysis of the same trial (Lacy 2018) has not yet been obtained and should replace the Rome II proxy.[14]

**Limitations.**

1. The evidence base is incomplete: a single database and 10% of full texts.
2. The network has no closed loops, so consistency cannot be checked.
3. Transitivity is doubtful. Response rates of around 90% in Sinha 2021 suggest a different population, outcome interpretation or blinding problem.
4. Effect estimates depend on one trial per comparison, and the indirect estimates change with reasonable choices of denominator.
5. Extraction and risk-of-bias assessment were done by a single (AI) reviewer.
6. Responder definitions and durations differed (4-week OTE vs 10-week adequate relief).
7. The analysis software deviates from the protocol.
8. No minimal important difference was pre-specified (MID: to be determined).

# Conclusions

*Preview only.* Among the trials assessed so far, acotiamide improves global symptom response in PDS compared with placebo (low certainty). The relative efficacy of other prokinetics, fundic relaxants and neuromodulators in PDS cannot yet be judged. Completing the search, full-text review and author contact is required before any conclusion.

# Declarations

- **AI use:** Large language models screened records (dual independent reviewers), extracted data, assessed risk of bias and drafted this text. Each step is logged in `00_overview/ai_use_log.jsonl`. A RAISE-style disclosure will be generated before submission.
- **Data and code:** extraction (`05_extraction/extraction.csv`) and analysis code (`06_analysis/nma_preview.R`) are in the project repository.
- **Funding and competing interests:** to be completed.

# References

1. Stanghellini V, Chan FKL, Hasler WL, et al. Gastroduodenal disorders. *Gastroenterology* 2016;150:1380–92.
2. Ford AC, Moayyedi P, Black CJ, et al. Systematic review and network meta-analysis: efficacy of drugs for functional dyspepsia. *Aliment Pharmacol Ther* 2021;53:8–21. doi:10.1111/apt.16072
3. Page MJ, McKenzie JE, Bossuyt PM, et al. The PRISMA 2020 statement: an updated guideline for reporting systematic reviews. *BMJ* 2021;372:n71.
4. Hutton B, Salanti G, Caldwell DM, et al. The PRISMA extension statement for reporting of systematic reviews incorporating network meta-analyses of health care interventions. *Ann Intern Med* 2015;162:777–84.
5. Sterne JAC, Savović J, Page MJ, et al. RoB 2: a revised tool for assessing risk of bias in randomised trials. *BMJ* 2019;366:l4898.
6. Nikolakopoulou A, Higgins JPT, Papakonstantinou T, et al. CINeMA: an approach for assessing confidence in the results of a network meta-analysis. *PLoS Med* 2020;17:e1003082.
7. Dias S, Welton NJ, Sutton AJ, Ades AE. NICE DSU Technical Support Document 2: a generalised linear modelling framework for pairwise and network meta-analysis of randomised controlled trials. 2011 (updated 2016).
8. Viechtbauer W. Conducting meta-analyses in R with the metafor package. *J Stat Softw* 2010;36(3):1–48.
9. Talley NJ, Locke GR, Saito YA, et al. Effect of amitriptyline and escitalopram on functional dyspepsia: a multicenter, randomized controlled study. *Gastroenterology* 2015;149:340–9.e2. doi:10.1053/j.gastro.2015.04.020
10. Song CW, Chun HJ, Kim CD, et al. Effects of levosulpiride in patients with functional dyspepsia accompanied by delayed gastric emptying. *Korean J Intern Med* 1998;13:15–21. doi:10.3904/kjim.1998.13.1.15
11. Matsueda K, Hongo M, Tack J, et al. A placebo-controlled trial of acotiamide for meal-related symptoms of functional dyspepsia. *Gut* 2012;61:821–8. doi:10.1136/gutjnl-2011-301454
12. Sinha S, Chary S, Thakur P, et al. Efficacy and safety of acotiamide versus mosapride in patients with functional dyspepsia associated with meal-induced postprandial distress syndrome: a phase III randomized clinical trial. *Cureus* 2021;13:e18109. doi:10.7759/cureus.18109
13. Tae CH, Cha RR, Oh JH, et al. Clinical trial: efficacy of mosapride controlled-release and nortriptyline in patients with functional dyspepsia. *J Neurogastroenterol Motil* 2024;30:106–15. doi:10.5056/jnm23147
14. Lacy BE, Saito YA, Camilleri M, et al. Effects of antidepressants on gastric function in patients with functional dyspepsia. *Am J Gastroenterol* 2018;113:216–24. doi:10.1038/ajg.2017.458

# Supplementary material (preview)

- Search strategy: `02_search/round-02/queries.txt`
- Screening decisions and agreement: `03_screening/round-02/`, `04_fulltext/fulltext_decisions.csv`
- Extraction with source locations and derivation notes: `05_extraction/extraction.csv`, `05_extraction/notes.md`
- RoB 2 table: `05_extraction/rob2.csv`
- League table, ranking, all sensitivity estimates, adverse events, CINeMA: `06_analysis/tables/`
- Validation and model diagnostics: `06_analysis/validation.md`, `06_analysis/nma_preview_log.txt`
