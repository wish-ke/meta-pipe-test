# PROSPERO Registration Draft — fd-pds-nma

**Registration number**: [assigned by PROSPERO]
**Draft date**: 2026-12-19
**Status**: draft for author review; items in **[brackets]** must be completed by the authors before submission.

Sources: `pico.yaml`, `eligibility.md`, `outcomes.md`, `search-plan.md`, `decision-log.md`.

---

## 1. Review title

Prokinetics, fundic relaxants and neuromodulators for the postprandial distress syndrome subtype of
functional dyspepsia: a systematic review and network meta-analysis of randomised controlled trials

## 2. Original language title

English (as above).

## 3. Anticipated or actual start date

2026-12-19

## 4. Anticipated completion date

[2027-06-30, adjust to the team's schedule]

## 5. Stage of review at time of registration

| Stage | Started | Completed |
|---|---|---|
| Preliminary searches | Yes | No |
| Piloting of the study selection process | No | No |
| Formal screening of search results against eligibility criteria | No | No |
| Data extraction | No | No |
| Risk of bias (quality) assessment | No | No |
| Data analysis | No | No |

Preliminary searches: a PubMed strategy was developed and checked against 16 known trials (16/16 retrieved).
No formal screening has started.

## 6–9. Named contact, email, address, country

[Name] · [Email] · [Affiliation and address] · [Country]

## 10. Review team members

[Name, affiliation, ORCID for each member; at least two independent reviewers for screening, extraction and risk of bias]

## 11. Funding sources / sponsors

[None / funder name and grant number]

## 12. Conflicts of interest

[None known / declare]

## 13. Collaborators

[None]

## 14. Review question

In adults with functional dyspepsia of the postprandial distress syndrome (PDS) subtype, what are the
comparative efficacy and tolerability of prokinetics, fundic relaxants and neuromodulators, compared with
each other and with placebo?

## 15. Searches

Databases: MEDLINE (PubMed), Scopus, Embase and the Cochrane Central Register of Controlled Trials (CENTRAL),
from inception to the date of the search. Trial registries: ClinicalTrials.gov and the WHO International
Clinical Trials Registry Platform, for completed trials with posted results. Reference lists of included
trials and of previous network meta-analyses of drugs for functional dyspepsia will be hand-searched.

No language restriction; non-English reports will be translated. A validated RCT filter is applied in
PubMed, Scopus and Embase (CENTRAL needs none). The search will be re-run before the final analysis.

Search terms combine three concepts: functional dyspepsia (including non-ulcer and dysmotility-like
dyspepsia and the PDS cardinal symptoms), the eligible drugs and drug classes, and randomised trials.
PDS is deliberately not a required term, so that mixed-subtype trials reporting PDS subgroups are found.

## 16. URL to search strategy

[Upload the full PubMed strategy, `02_search/dev/pubmed_query_v1.txt`, or give a repository URL]

## 17. Condition or domain being studied

Functional dyspepsia, postprandial distress syndrome subtype (Rome III/IV): bothersome postprandial
fullness and/or early satiation, without structural disease likely to explain the symptoms.

## 18. Participants / population

**Inclusion**: adults (≥18 years) with functional dyspepsia meeting Rome III or Rome IV criteria for PDS,
either (a) in trials restricted to PDS, or (b) as a PDS subgroup reported separately in trials of mixed
functional dyspepsia subtypes (from the publication, supplementary material, registry results or the
trial authors). Trials using Rome II dysmotility-like dyspepsia are included in a sensitivity analysis.

**Exclusion**: children and adolescents; organic dyspepsia; gastro-oesophageal reflux disease- or irritable
bowel syndrome-predominant populations; gastroparesis; mixed-subtype trials without separable PDS data
(after one attempt to contact the authors).

## 19. Intervention(s), exposure(s)

Any dose, given for at least 2 weeks:

- **Prokinetics**: acotiamide, itopride, mosapride, domperidone, metoclopramide, cinitapride, prucalopride, levosulpiride.
- **Fundic relaxants**: buspirone, tandospirone.
- **Neuromodulators**: tricyclic antidepressants (amitriptyline, imipramine, nortriptyline, desipramine),
  mirtazapine, selective serotonin reuptake inhibitors, serotonin-noradrenaline reuptake inhibitors,
  flupentixol-melitracen, pregabalin.
- **Herbal multi-target preparation**: STW 5 (optional node; analysed if connected to the network).

## 20. Comparator(s) / control

Placebo (reference treatment) or another eligible drug. Comparisons only against proton pump inhibitors,
H2-receptor antagonists, Helicobacter pylori eradication or non-drug therapies, with no eligible drug arm,
are excluded. Combination arms are kept only when both arms share the same background drug.

## 21. Types of study to be included

Randomised controlled trials, parallel-group or crossover (first-period or paired data). Conference
abstracts with insufficient data are included only in a sensitivity analysis. Non-randomised studies are excluded.

## 22. Context

Any setting (primary, secondary or tertiary care) and any country.

## 23. Main outcome(s)

**Global symptom response**: proportion of patients responding, as defined by each trial (adequate relief,
overall treatment effect responder, or ≥50% reduction in a global or PDS symptom score), at the end of
treatment closest to 4 weeks.

**Measures of effect**: risk ratio (RR) versus placebo with 95% confidence intervals; absolute responders
per 1,000 using the pooled placebo response. Minimal important difference: [value and source to be added
before submission].

## 24. Additional outcome(s)

- Improvement in postprandial fullness and in early satiation (responder RR, or standardised mean difference).
- Quality of life (e.g. Nepean Dyspepsia Index; standardised mean difference).
- Any adverse event (RR).
- Withdrawal due to adverse events (RR).
- Drug-specific harms reported narratively (e.g. QT prolongation with domperidone, sedation and
  anticholinergic effects with tricyclics, weight gain with mirtazapine).

## 25. Data extraction (selection and coding)

Two reviewers independently screen titles and abstracts, then full texts, against the eligibility
criteria; disagreements are resolved by discussion or a third reviewer. Agreement is reported as Cohen's
kappa. An AI screening assistant may be used as one of the screeners, with its use logged and disclosed
[confirm or delete].

Two reviewers independently extract, with a piloted form: trial design, Rome version, PDS-only or PDS
subgroup, population (H. pylori status, region, refractory status), drug, dose, duration, outcome
definitions and arm-level results. Missing PDS-subgroup data are requested from the trial authors.

## 26. Risk of bias (quality) assessment

Cochrane RoB 2 for each trial and outcome, by two independent reviewers. Risk of bias due to missing
evidence is assessed with ROB-MEN. Certainty of evidence is rated with CINeMA, and conclusions follow the
GRADE minimally contextualised approach against placebo.

## 27. Strategy for data synthesis

Random-effects network meta-analysis at drug level (frequentist, `netmeta` in R), with placebo as the
reference; a Bayesian model (`gemtc`) is run as a sensitivity analysis. Treatment classes are analysed as
nodes in a sensitivity analysis.

- **Transitivity**: the distribution of pre-specified effect modifiers across comparisons is compared
  before pooling.
- **Inconsistency**: assessed globally (design-by-treatment interaction model) and locally (node-splitting).
- **Heterogeneity**: τ² and prediction intervals.
- **Small-study effects**: comparison-adjusted funnel plots when ≥10 trials are available.
- **Rankings**: reported only as a secondary result, never as the headline conclusion.

If the network is disconnected or transitivity is implausible, results are reported as pairwise
meta-analyses or a narrative synthesis.

## 28. Analysis of subgroups or subsets

Pre-specified effect modifiers, examined in subgroup analysis or network meta-regression where data allow:

- Rome version (II, III, IV).
- PDS-only trials versus PDS subgroups of mixed-subtype trials.
- H. pylori status.
- Treatment duration.
- Region (Asia versus elsewhere).
- Refractory versus unselected patients.

Sensitivity analyses:

- Low risk-of-bias trials only.
- Excluding conference abstracts.
- Excluding Rome II trials.
- Using the latest reported time point.

## 29. Type and method of review

Systematic review; network meta-analysis; intervention review.

## 30. Language

English.

## 31. Country

[Country]

## 32. Other registration details

None.

## 33. Reference / URL for published protocol

[None / URL]

## 34. Dissemination plans

Publication in a peer-reviewed gastroenterology journal and conference presentation.

## 35. Keywords

functional dyspepsia; postprandial distress syndrome; prokinetics; fundic relaxants; neuromodulators;
antidepressants; network meta-analysis

## 36. Details of existing review of same topic by same authors

[None]

## 37. Current review status

Ongoing.

## 38. Any additional information

Rationale, from the competitor scan of 2026-12-19:

- Earlier drug network meta-analyses included all functional dyspepsia subtypes, or a single drug class:
  - Ford et al., Aliment Pharmacol Ther 2021: all subtypes, searched to July 2020.
  - A 2023 network meta-analysis of prokinetics only.
  - A 2021 network meta-analysis of psychotropic drugs only.
- A 2026 subtype-based systematic review was narrative.
- No registered or published network meta-analysis restricted to PDS that compares prokinetics, fundic
  relaxants and neuromodulators was identified.
- Ongoing registration CRD42025646074 (pharmacological treatments for all functional dyspepsia subtypes)
  was judged a different scope.

## 39. Details of final report / publication

[To be added after publication]

---

### Before submission (author checklist)

- [ ] Fill in the contact details, review team, funding and conflicts of interest (§6–13, §31).
- [ ] Add the minimal important difference and its source (§23).
- [ ] Confirm the completion date (§4).
- [ ] Confirm or delete the AI-assisted screening sentence (§25).
- [ ] Read the full PROSPERO record CRD42025646074 to confirm it is a different scope (§38).
- [ ] Upload the PubMed search strategy (§16).
- [ ] After registration, record the CRD number and date in `pico.yaml` → `registration`.
