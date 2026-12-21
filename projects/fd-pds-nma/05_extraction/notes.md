# Extraction notes (preview draft, single extractor)

Extractor: AI (single), 2026-12-21, from PMC full-text XML (`04_fulltext/pmc_xml/`). Second extractor required
before the final version. Outcome definitions follow `01_protocol/pico.yaml`; time point = end of treatment
closest to 4 weeks (rule `closest`, window short:2-6:4). Talley 2015 only reports the 10-week endpoint (mid window);
Song 1998 only the 3-week endpoint.

## Derived counts

- **Matsueda 2012**: Table 2 reports percentages only. 52.2% x 450 = 234.9 -> 235; 34.8% x 442 = 153.8 -> 154.
- **Sinha 2021**: stated ITT N = 107 / 111, but every ITT percentage in Table 2 resolves to 103 / 109
  (95.15% = 98/103; 89.91% = 98/109; 14.56% = 15/103; 9.17% = 10/109). Analysed denominators used;
  flagged in RoB D3. A sensitivity check with N = 107 / 111 (non-responders added) is in `06_analysis/`.
- **Tae 2024**: the abstract gives PDS responders as 59.3% vs 52.5%. Table 1 gives PDS n = 27 / 23. 16/27 = 59.3%;
  52.5% has no integer solution for n = 23. Subtype responders must sum to the overall 29/54 and 27/50:
  mosapride 4 (EPS 4/9) + 9 (overlap 9/18) + 16 = 29; nortriptyline 2 (EPS 2/5) + 13 (overlap 13/22) + 12 = 27.
  So the nortriptyline PDS count is 12/23 (52.2%); the 52.5% is a typo.
- **Talley 2015**: subgroup arm sizes are not printed. Ulcer-like 11 (39%) / 20 (67%) / 8 (27%) gives n = 28 / 30 / 30
  (total 88, as reported); dysmotility-like n = 97-28, 97-30, 98-30 = 69 / 67 / 68 (total 204, as reported).
- **Song 1998**: physician global rating, excellent + good counted as response. No PDS or dysmotility-like
  dichotomous data; the whole trial is used in the sensitivity set only.

## Not extracted (preview)

- Secondary outcomes (individual symptoms, QoL) and withdrawal due to adverse events: not consistently reported in
  the PDS populations; to be extracted with the full evidence set.
- 7 AUTHOR_CONTACT trials: awaiting PDS data (see decision log 2026-12-21).
