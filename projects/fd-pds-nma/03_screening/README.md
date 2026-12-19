# 03 Screening — fd-pds-nma

## Abstract enrichment (2026-12-19)

Input: `02_search/round-01/dedupe.bib` (PubMed only, 1,916 records).
Output: `enriched.csv` (not committed: abstract text, regenerable).

| Source | Records |
|---|---|
| PubMed efetch | 1,641 (85.6%) |
| Unavailable | 275 |

CrossRef and OpenAlex fallbacks were skipped: their hosts are not on this environment's network allowlist.
The 275 records without an abstract are mostly pre-2010 (239/275), letters, comments, corrections and
narrative reviews; 99 have a DOI. Per the pipeline rule they stay in the corpus and screen to
**unclear → full text**, never to exclude.

Regenerate (from the repository root, with `PUBMED_API_KEY` in `.env`):

```bash
uv run --project tooling/python ma-search-bibliography/scripts/enrich_abstracts.py \
  --in-bib projects/fd-pds-nma/02_search/round-01/dedupe.bib \
  --out-csv projects/fd-pds-nma/03_screening/enriched.csv \
  --skip-crossref --skip-openalex --min-coverage 0.85
```

Re-run after Scopus, Embase and CENTRAL are added and the cross-database dedupe is done.
