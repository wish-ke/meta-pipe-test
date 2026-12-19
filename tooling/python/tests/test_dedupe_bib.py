"""Tests for ma-search-bibliography/scripts/dedupe_bib.py — log counts."""

from __future__ import annotations

import subprocess
import sys
from pathlib import Path

SCRIPT = Path(__file__).resolve().parents[3] / "ma-search-bibliography" / "scripts" / "dedupe_bib.py"

BIB = """@article{a1,
  title = {First study},
  doi = {10.1000/same},
  pmid = {111},
  year = {2020}
}

@article{a2,
  title = {First study (second version)},
  doi = {10.1000/SAME},
  pmid = {222},
  year = {2021}
}

@article{b1,
  title = {Another study},
  doi = {10.1000/other},
  pmid = {333},
  year = {2022}
}
"""


def _run(tmp_path: Path) -> dict[str, int]:
    in_bib = tmp_path / "in.bib"
    out_bib = tmp_path / "out.bib"
    out_log = tmp_path / "out.log"
    in_bib.write_text(BIB)
    subprocess.run(
        [sys.executable, str(SCRIPT), "--in-bib", str(in_bib), "--out-bib", str(out_bib), "--out-log", str(out_log)],
        check=True,
    )
    pairs = (line.split(":", 1) for line in out_log.read_text().splitlines() if ":" in line)
    return {k.strip(): int(v) for k, v in pairs}


def test_input_records_counts_entries_before_dedupe(tmp_path: Path) -> None:
    log = _run(tmp_path)
    assert log == {"input_records": 3, "deduped_records": 2, "collisions": 1}


def test_counts_are_consistent(tmp_path: Path) -> None:
    log = _run(tmp_path)
    assert log["input_records"] - log["collisions"] == log["deduped_records"]
