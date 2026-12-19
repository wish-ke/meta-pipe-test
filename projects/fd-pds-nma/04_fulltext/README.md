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

## Stage 04b full-text screening, batch 1 (2026-12-19): the 33 PMC full texts

- Two AI reviewers (`ai_screen.py --stage fulltext`, claude/haiku). Records without a PDF (284) are not sent
  to the LLM; both reviewers record "unclear: no readable full text".
- Agreement on the 33 texts actually read: 78.8%, **kappa 0.652**. (`ft_agreement.md` reports 0.779 over all
  317 rows, inflated by the 284 identical no-text rows.)
- Third-reviewer adjudication of 24 texts after reading them (`FT_Adjudicated_Decision`, `FT_Adjudication_Reason`).

| FT_Final_Decision | Records |
|---|---|
| include | 5 |
| exclude | 21 |
| pending: no full text yet | 284 |
| pending: author contact (mixed FD, PDS data not reported) | 7 |

Included so far: Matsueda 2012 (acotiamide vs placebo), Sinha 2021 (acotiamide vs mosapride), Tae 2024
(mosapride CR vs nortriptyline, PDS subgroup), Talley 2015 FDTT (amitriptyline/escitalopram vs placebo; PDS data
from companion Lacy 2018, full text pending), Song 1998 (levosulpiride vs placebo; Rome II sensitivity only).

Author contact candidates (`FT_Adjudication_Code = AUTHOR_CONTACT`): Abid 2017, Taghvaei 2021, Jamshidfar 2023,
Banihashem 2023, Cao 2025, Lee 2021, Vinson 2024.

**When more PDFs arrive**: `ai_screen.py` skips rows that already hold a decision, including the
"no readable full text" unclear rows. Clear both reviewer columns for each newly retrieved record before re-running.
