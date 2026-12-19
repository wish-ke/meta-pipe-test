# PubMed search development (not the final search)

Date: 2026-12-19 · Query: `pubmed_query_v1.txt`

| Check | Result |
|---|---|
| Total PubMed hits | 1,921 |
| Seed set (search-plan.md, 6 PMIDs) | 6/6 |
| Extended validation set (10 PMIDs: acotiamide x4, mosapride, tandospirone, buspirone, amitriptyline, subtype-guided, famotidine/mosapride/amitriptyline) | 10/10 |

Design: condition (incl. symptom terms, broad `dyspeps*`) AND drug list (prokinetics, fundic relaxants,
neuromodulators, MeSH classes) AND Cochrane highly sensitive RCT filter. PDS is not required.

Next: translate to Scopus (TITLE-ABS-KEY) and Embase (Emtree) syntax once Elsevier access works;
CENTRAL query for manual export. Final run goes into a `round-01` per /ma-search-bibliography.

## Translations (v1, 2026-12-19)
- `scopus_query_v1.txt`: TITLE-ABS-KEY blocks, full set (dedupe handles PubMed overlap). Optional `AND NOT INDEX(medline)` would remove MEDLINE-indexed records
  but is not used, to keep the dedupe audit complete.
- `embase_query_v1.txt`: Embase.com Emtree syntax; must be checked against the Elsevier Embase API
  query syntax before use. Emtree terms to verify in the thesaurus: 'prokinetic agent',
  'flupentixol plus melitracen', 'iberogast', 'postprandial distress syndrome'.
- `central_query_v1.txt`: Cochrane Library search manager lines for manual run and RIS export.
- Not yet tested: Scopus/Embase (no Elsevier entitlement yet), CENTRAL (manual).
