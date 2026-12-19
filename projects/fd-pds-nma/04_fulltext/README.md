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

## PMC retrieval (2026-12-19)

- Europe PMC PDF render: HTTP 403 (site refused). NCBI PMC PDF: JavaScript download challenge page; not bypassed.
- Used instead: PMC full-text XML via E-utilities (`efetch db=pmc`), `scripts/pmc_xml_to_pdf.py`.
  Original XML kept in `pmc_xml/`; a text PDF (title, abstract, body, tables as `|`-separated rows) is
  rendered to `pdf/` because `ai_screen.py --stage fulltext` reads PDFs only. Each PDF's first line says it
  is a rendering, and `access_notes` records it. Figures are not included.

| PMC result | Records |
|---|---|
| Full text retrieved | 33 |
| PMC record without full text (publisher restriction) | 19 |
| Not in PMC | 265 |

PDFs and XML are not committed (publisher/author copyright); regenerate with
`uv run --with fpdf2 python -I ../../projects/fd-pds-nma/04_fulltext/scripts/pmc_xml_to_pdf.py ../../projects/fd-pds-nma`
from `tooling/python` (needs `PUBMED_API_KEY` in `.env`).
