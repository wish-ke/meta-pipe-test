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

## Title/abstract screening, round-01 (2026-12-19)

- Input: `screening-database.csv`, 1,916 PubMed records (quality mode: draft).
- Two independent AI reviewers (`ai_screen.py`, backend `claude`, model haiku, batch 10), 8 shards each,
  merged with `merge_screening_shards.py` (1,916/1,916 per reviewer).
- Agreement (`round-01/agreement.md`): 95.9%, **Cohen's kappa 0.859** (3 categories).
- 78 disagreements adjudicated by a third reviewer (the coordinating agent); reasons in `Final_Reason`.

| Final decision | Records |
|---|---|
| include | 14 |
| maybe (to full text) | 281 |
| exclude | 1,621 |

Records advanced to full text: **295** (include + maybe).

Open protocol question: **cisapride** is not in the protocol drug list, but 24 cisapride trials are
advanced (22 by both reviewers, 2 at adjudication). Decide at full-text stage whether cisapride is a
network node; otherwise exclude them with reason `I: cisapride not eligible`.

A previous run of this screening was stopped at 60-75% and wrote no output; the test shard from
before it is kept in `round-01/_test/` (not part of the decisions).

## Round-02 (2026-12-19): cisapride added

- User decision: include cisapride as a network node. Round-02 PubMed search adds 46 records.
- The 46 new records: dual AI screening (same set-up), kappa 0.606 (`round-02/agreement-new-records.md`,
  `round-02/decisions-new-records.csv`); 9 conflicts adjudicated (1 advanced: Degryse 1993).
- `round-02/decisions.csv` covers all 1,962 round-02 records: 1,916 carried from round-01 + 46 new.
  Overall kappa 0.852.
- `screening-database.csv` = round-01 + round-02 databases (1,962). Per-round copies kept in each round folder.

| Final decision (round-02, cumulative) | Records |
|---|---|
| include | 14 |
| maybe (to full text) | 303 |
| exclude | 1,645 |

**To full text: 317 records.** `enriched-round-02.csv` (46 records) is not committed, like `enriched.csv`.
