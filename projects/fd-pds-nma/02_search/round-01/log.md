# Round 01 search log — fd-pds-nma

| Database | Date run | Query hash (sha256, 16) | Hits | Retrieved | Complete |
|---|---|---|---|---|---|
| PubMed/MEDLINE | 2026-12-19 | fd7a45b0d905f71a | 1921 | 1921 | yes |
| Scopus | pending | — | — | — | awaiting insttoken |
| Embase | pending | — | — | — | awaiting insttoken |
| CENTRAL | pending | — | — | — | manual export |

- Query: `queries.txt` (Main Query); development and validation in `../dev/` (16/16 validation PMIDs).
- Limits: inception to 2026/12/19 (pdat); no language limit.
- Within-PubMed dedupe: 1,921 → 1,916 records (`dedupe.bib`). The 5 removed records are older versions
  of three Cochrane reviews sharing one DOI (CD001961, CD002096, CD001960); not eligible trials.
  `dedupe.log` regenerated 2026-12-19 after fixing the `input_records` count in `dedupe_bib.py`
  (it previously logged 1916); `dedupe.bib` is byte-identical.
- Project quality mode: draft (PROSPERO registration deferred).
- Next: add Scopus, Embase and CENTRAL to this round, then cross-database dedupe with `multi_db_dedupe.py`.
