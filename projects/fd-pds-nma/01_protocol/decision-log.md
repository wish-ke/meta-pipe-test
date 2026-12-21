# Decision log — fd-pds-nma

## 2026-12-19 · Stage 00 competitor scan

- Registries: PROSPERO, INPLASY, OSF positive controls OK; PubMed SR/MA since 2023-12-19.
- Scan file: `competitor-scan/candidates.yaml`; report: `competitor-scan/report.md`.
- Search narrowed: condition = "functional dyspepsia" OR "postprandial distress syndrome"
  (dropping "dyspepsia"/"PDS" avoided a truncated 556-hit PROSPERO query); `--max-records 2000`.
- 34 flagged records adjudicated `different` (notes in candidates.yaml). Decisive one:
  - **CRD42025646074** (2025, Ongoing) "Comparative efficacy and safety of pharmacological treatments
    for FD: SR and MA of RCTs". API returns title only. Field searches: PDS and EPS appear only in the
    full-text field (likely Rome definition), not in participants; interventions include PPI/H2RA;
    no hits for network, Bayesian, SUCRA, ranking, indirect, subgroup. Judged an all-subtype pairwise MA.
    User decided (2026-12-19) to proceed with a PDS-restricted NMA. **To do: read the full PROSPERO
    record in a browser and confirm.**
- Previous drug NMA to update: Ford et al., Aliment Pharmacol Ther 2021 (PMID 32936964,
  CRD42020182093), all FD, search to July 2020. Check its full text for a PDS subgroup analysis.
- Scan decision: `PENDING_REVIEW`, only the manual gates remain.

## Preliminary evidence for the manual gates (PubMed, title/abstract level)

- **Prokinetics, PDS-only RCTs**: acotiamide vs placebo (Gut 2012, PMID 22157329), itopride vs placebo
  (2022, PMID 35357058), domperidone vs placebo (2023, PMID 37902019), cinitapride vs domperidone
  (2014, PMID 24440931), mosapride (elderly PDS, 2020, PMID 32074684). Placebo-anchored, connected.
- **Neuromodulators**: no PDS-only RCT found. FDTT amitriptyline/escitalopram vs placebo
  (Gastroenterology 2015, PMID 25921377) has a post-hoc Rome III PDS/EPS analysis (AJG 2018,
  PMID 29257140). Mirtazapine trials are FD with weight loss. Node depends on PDS subgroup data.
- **Fundic relaxants**: buspirone (CGH 2012, PMID 22813445) and tandospirone (APT 2005,
  PMID 15943845) are all-FD trials; PDS-only data not seen in abstracts.
- Risk: the network may be prokinetic-dominated unless PDS subgroup data from mixed trials are
  admitted (already allowed in TOPIC.txt). Transitivity then hinges on Rome version, PDS-only vs
  PDS-predominant, H. pylori status and treatment duration.

## 2026-12-19 · Scope decision (user)

- **Include PDS subgroup data from mixed-subtype RCTs** when the PDS subgroup is reported separately
  (Rome II dysmotility-like / Rome III / Rome IV PDS), so neuromodulator and fundic-relaxant nodes
  can enter the network. Sensitivity analysis planned: PDS-only trials vs trials contributing a
  PDS subgroup.
- Transitivity risks to examine at the post-screening confirmation gate (`/ma-screening-quality`
  step 8): Rome version, PDS-only vs PDS-predominant / overlap, H. pylori status, treatment duration,
  region (Asia vs West), refractory vs unselected patients.

## 2026-12-19 · Manual gates and scan result

- User approved all three manual gates (connected_rct_network, transitivity, substantive_novelty = true).
  Transitivity stays provisional until the post-screening confirmation gate.
- Competitor scan re-run: **GO**.
- Stage 01 drafts: `pico.yaml`, `analysis-type-decision.md` (Stage 1). MID values TBD (need a source).

## 2026-12-19 · Search scope (user)

- Databases: PubMed, Scopus (mandatory) + Embase + Cochrane CENTRAL (user). CENTRAL is a manual
  export by a person; Embase needs an Elsevier key with Embase entitlement.
- Assumed (proposed, not objected to): inception to search date, no language restriction.
- Wrote `search-plan.md`, `eligibility.md`, `outcomes.md`.

## 2026-12-19 · Quality mode (user)

- Switched `quality_mode` strict → **draft** (`.ma_meta.json`, `DRAFT_MODE.md`). PROSPERO registration
  deferred; `pico.yaml` registration.status = not_registered. Outputs are watermarked
  "DRAFT — NOT FOR SUBMISSION". Return to strict and register before any journal submission.
- The PROSPERO draft (`prospero_registration.md`) is kept unchanged for later use.

## 2026-12-19 · Cisapride (user)

- **Cisapride included** as a prokinetic node (withdrawn in most markets; sensitivity analysis without it
  to be pre-specified). Added to `pico.yaml`, `TOPIC.txt`, query v2 for all databases.
- Round-02 PubMed search (+46 records), screened; Stage 03 check passes; 317 records to full text.
- PROSPERO draft left unchanged as agreed; update it if registration resumes.

## 2026-12-21 · Preview manuscript (user)

- User: skip the 7 AUTHOR_CONTACT trials (Abid 2017, Taghvaei 2021, Jamshidfar 2023, Banihashem 2023,
  Cao 2025, Lee 2021, Vinson 2024) and produce a **preview draft** manuscript now.
- The 7 are NOT excluded: `fulltext_decisions.csv` keeps them as AUTHOR_CONTACT (pending). In the preview
  they are reported as "awaiting PDS data; authors not yet contacted". Contact them before any final version.
- The preview uses only the 33 full texts read so far; 284 records still lack full text, and Scopus,
  Embase and CENTRAL are not yet searched. It is a pipeline dry run, not a finding.
- Evidence sets (fixed before looking at effect estimates, from population definitions only):
  - Primary network: Rome III/IV PDS populations or PDS subgroups with arm counts
    (Matsueda 2012, Sinha 2021, Tae 2024 PDS subgroup).
  - Sensitivity network: + Talley 2015 "dysmotility-like" (Rome II) subgroup as a PDS proxy (Lacy 2018
    Rome III PDS re-analysis not yet obtained) and Song 1998 (whole trial, FD with delayed gastric
    emptying; not PDS-defined).
  - Mosapride immediate release 5 mg tid and controlled release 15 mg qd lumped into one node
    (same agent and daily dose); split is not possible as each form appears in one trial only.
- Software deviation: CRAN is not reachable from this environment, so gemtc/netmeta could not be
  installed. Bayesian NMA fitted directly in JAGS (rjags 4-15; NICE DSU TSD2 binomial-logit model) and
  frequentist contrast-based NMA with metafor::rma.mv (4.4-0). Re-run with gemtc/netmeta for the final version.
- Single extractor and single RoB 2 assessor (draft mode); second extractor required before final version.
