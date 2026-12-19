# 04 Full text — fd-pds-nma

Input: `03_screening/round-02/included.bib` (317 records advanced: 14 include + 303 maybe).
`manifest.csv`: one row per record; `access_notes` holds the PMC ID where one exists.

| Availability (2026-12-19) | Records |
|---|---|
| PMC full text (PubMed elink) | 52 |
| No PMC copy | 265 |
| With DOI | 191 |

By decade: 1960s 4, 1970s 29, 1980s 37, 1990s 61, 2000s 83, 2010s 59, 2020s 44.

`ai_screen.py --stage fulltext` reads PDFs only (`file_path` column). No PDFs retrieved yet:
PMC PDF hosts, Unpaywall and publisher sites are not on the network allowlist, and `UNPAYWALL_EMAIL` is unset.
