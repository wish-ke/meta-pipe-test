"""Fetch PMC full-text XML via E-utilities and render a text PDF for screening. Original XML kept."""
import csv, sys, time, re, urllib.request, urllib.parse
import xml.etree.ElementTree as ET
from pathlib import Path
from fpdf import FPDF
P = Path(sys.argv[1]); man = P / "04_fulltext/manifest.csv"
xdir = P / "04_fulltext/pmc_xml"; pdir = P / "04_fulltext/pdf"; xdir.mkdir(parents=True, exist_ok=True); pdir.mkdir(exist_ok=True)
key = [l.split("=", 1)[1].strip().strip('"') for l in open(P.parents[1] / ".env") if l.startswith("PUBMED_API_KEY=")][0]
FONT = "/usr/share/fonts/truetype/dejavu/DejaVuSans.ttf"; FONTB = "/usr/share/fonts/truetype/dejavu/DejaVuSans-Bold.ttf"
def txt(el): return re.sub(r"\s+", " ", "".join(el.itertext())).strip() if el is not None else ""
def fetch(pmc):
    q = urllib.parse.urlencode({"db": "pmc", "id": pmc, "rettype": "xml", "api_key": key})
    for t in range(4):
        try: return urllib.request.urlopen("https://eutils.ncbi.nlm.nih.gov/entrez/eutils/efetch.fcgi?" + q, timeout=90).read()
        except Exception: time.sleep(3 * (t + 1))
    raise RuntimeError("fetch failed")
def blocks(root):
    art = root.find(".//article"); art = art if art is not None else root
    yield ("h", txt(art.find(".//article-title")))
    ab = art.find(".//abstract")
    if ab is not None: yield ("h", "Abstract"); yield ("p", txt(ab))
    body = art.find(".//body")
    if body is None: return
    for el in body.iter():
        if el.tag == "sec" and el.find("title") is not None: yield ("h", txt(el.find("title")))
        elif el.tag == "p" and not any(a.tag == "table-wrap" for a in []): yield ("p", txt(el))
        elif el.tag == "table-wrap":
            yield ("h", (txt(el.find("label")) + " " + txt(el.find("caption"))).strip() or "Table")
            for tr in el.iter("tr"): yield ("t", " | ".join(txt(c) for c in tr if c.tag in ("td", "th")))
rows = list(csv.DictReader(open(man))); fields = list(rows[0].keys())
for r in rows:
    if not r["access_notes"].startswith("PMC:"): continue
    pmc = r["access_notes"].split(":", 1)[1]; num = pmc[3:]
    raw = fetch(num); (xdir / f"{r['record_id']}.xml").write_bytes(raw)
    root = ET.fromstring(raw); body = root.find(".//body")
    if body is None or len(txt(body).split()) < 200:
        r["retrieval_status"] = "pmc_no_fulltext"; print(r["record_id"], pmc, "| no full text (publisher restriction or abstract only)", flush=True)
        time.sleep(0.2); continue
    pdf = FPDF(); pdf.set_auto_page_break(True, 15); pdf.add_font("D", "", FONT); pdf.add_font("D", "B", FONTB); pdf.add_page()
    pdf.set_font("D", "", 8); pdf.multi_cell(0, 4, f"Text rendering of PMC full-text XML ({pmc}, PMID {r['pmid']}) for screening. Original: 04_fulltext/pmc_xml/{r['record_id']}.xml"); pdf.ln(2)
    words = 0
    for kind, s in blocks(root):
        if not s: continue
        words += len(s.split())
        pdf.set_font("D", "B" if kind == "h" else "", 10 if kind == "h" else (8 if kind == "t" else 9))
        pdf.multi_cell(0, 4.5, s); pdf.ln(1 if kind != "t" else 0)
    pdf.output(str(pdir / f"{r['record_id']}.pdf"))
    r["file_path"] = f"pdf/{r['record_id']}.pdf"; r["retrieval_status"] = "retrieved"
    r["access_notes"] = f"PMC:{pmc}; PDF rendered from PMC XML (E-utilities)"
    print(r["record_id"], pmc, f"| ok, {words} words", flush=True); time.sleep(0.2)
with open(man, "w", newline="") as f:
    w = csv.DictWriter(f, fieldnames=fields); w.writeheader(); w.writerows(rows)
from collections import Counter
print(Counter(x["retrieval_status"] for x in rows))
