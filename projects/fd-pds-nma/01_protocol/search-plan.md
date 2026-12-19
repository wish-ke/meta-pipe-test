# Search plan — fd-pds-nma

## Databases
| Source | Access | Notes |
|---|---|---|
| PubMed/MEDLINE | `pubmed_fetch` (E-utilities) | mandatory |
| Scopus | Elsevier API (`SCOPUS_API_KEY`) | mandatory |
| Embase | Elsevier Embase API (`embase_fetch.py`) | needs Embase entitlement on the Elsevier key |
| Cochrane CENTRAL | **manual**: a person runs the query on cochranelibrary.com, exports RIS, then `import_export.py` | Cochrane bars automated/AI access |
| Trial registries | ClinicalTrials.gov, WHO ICTRP | completed trials with posted results (PDS subgroup data) |
| Hand search | reference lists of included trials and prior NMAs (PMID 32936964, 33590403, 34011118, 37907846) | |

## Limits
- Dates: database inception to search date (assumption; no change requested).
- Language: none (assumption); non-English full texts translated.
- Design filter: Cochrane highly sensitive RCT filter (PubMed); equivalent in Embase/Scopus.

## Concept blocks (AND)
1. **Condition**: "functional dyspepsia" OR "non-ulcer dyspepsia" OR "postprandial distress" OR
   "dysmotility-like dyspepsia" OR "early satiation" OR "postprandial fullness" OR Dyspepsia[MeSH]
2. **Drugs**: prokinetic* OR acotiamide OR itopride OR mosapride OR domperidone OR metoclopramide OR
   cinitapride OR prucalopride OR levosulpiride OR buspirone OR tandospirone OR "fundic relax*" OR
   neuromodulat* OR antidepress* OR amitriptyline OR imipramine OR nortriptyline OR desipramine OR
   mirtazapine OR escitalopram OR sertraline OR duloxetine OR venlafaxine OR flupentixol OR melitracen OR
   pregabalin OR "STW 5" OR Iberogast
3. **Design**: RCT filter

PDS is deliberately **not** a required search term: mixed-subtype trials with PDS subgroups must be found.
PDS data are identified at full-text screening.

## Validation
- Seed set (must all be retrieved): PMIDs 22157329, 35357058, 37902019, 24440931, 25921377, 29257140.
- Search audit per `stage_assertions.py` (Stage 02).
