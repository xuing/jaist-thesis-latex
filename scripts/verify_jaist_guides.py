#!/usr/bin/env python3
"""Verify built JAIST thesis PDFs against official Master's & PhD Application Guides.

References:
  - m.as-guide-e.pdf / m.as-guide.pdf (Master's Degree Application Guide)
  - d.as-guide-e.pdf / d.as-guide.pdf (Doctoral Degree Application Guide)
"""
from __future__ import annotations

import argparse
import re
import subprocess
import sys
import xml.etree.ElementTree as ET
from pathlib import Path

A4_W, A4_H, TOL = 595.276, 841.890, 1.5
WARN_RE = re.compile(
    r"! LaTeX Error|Emergency stop|Undefined control sequence|There were undefined references|"
    r"Citation .* undefined|Missing character:|Overfull \\hbox|Overfull \\vbox|Unused global option|"
    r"LaTeX Font Warning|LaTeX Warning:|LaTeX3 Warning:|Class [a-zA-Z0-9_-]+ Warning:|Package [a-zA-Z0-9_-]+ Warning:"
)


def run_text(cmd: list[str]) -> str:
    return subprocess.run(cmd, capture_output=True, text=True, check=True).stdout


def split_pages(pdf: Path, expected_pages: int) -> list[str]:
    raw = run_text(["pdftotext", str(pdf), "-"])
    pages = raw.split("\x0c")
    if len(pages) > expected_pages and not pages[-1].strip():
        pages = pages[:-1]
    return pages[:expected_pages]


def norm_ws(s: str) -> str:
    return re.sub(r"\s+", " ", s).strip()


def norm_ja(s: str) -> str:
    return re.sub(r"\s+", "", s)


def find_heading_page(pages: list[str], pattern: str) -> int | None:
    rx = re.compile(pattern)
    for idx, txt in enumerate(pages, start=1):
        lines = [line.strip() for line in txt.splitlines() if line.strip()]
        while lines and (lines[0].startswith("DRAFT") or lines[0].startswith("草稿")):
            lines.pop(0)
        if lines and rx.search(lines[0]):
            return idx
    return None


def last_line(txt: str) -> str:
    lines = [line.strip() for line in txt.splitlines() if line.strip()]
    return lines[-1] if lines else ""


def check_keywords_at_least_five(txt: str, label: str, errors: list[str]) -> None:
    m = re.search(r"Keywords:\s*(.+)", norm_ws(txt))
    if not m:
        errors.append(f"{label}: missing 'Keywords:' line (d.as-guide III.3(6))")
        return
    # Stop before any trailing page number if present
    kw_line = re.split(r"\s+\b[ivx\d]+\b\s*$", m.group(1))[0]
    kws = [k.strip() for k in kw_line.split(",") if k.strip()]
    if len(kws) < 5:
        errors.append(f"{label}: expected >= 5 keywords (d.as-guide III.3(6)), got {len(kws)}: {kws}")


def check_class_versions(repo_root: Path, errors: list[str]) -> None:
    en_cls = (repo_root / "english/jaist-thesis.cls").read_text(encoding="utf-8")
    ja_cls = (repo_root / "japanese/jaist-thesis-ja.cls").read_text(encoding="utf-8")
    m_en = re.search(r"\\ProvidesClass\{jaist-thesis\}\[([^\]]+)\]", en_cls)
    m_ja = re.search(r"\\ProvidesClass\{jaist-thesis-ja\}\[([^\]]+)\]", ja_cls)
    if not m_en or not m_ja:
        errors.append("Missing \\ProvidesClass declaration in class files")
        return
    v_en = m_en.group(1).split()[:2]
    v_ja = m_ja.group(1).split()[:2]
    if v_en != v_ja:
        errors.append(f"Class version mismatch: EN={v_en} vs JA={v_ja}")


def main() -> int:
    parser = argparse.ArgumentParser()
    parser.add_argument("workdir", type=Path, help="Directory containing unpacked & built variants")
    parser.add_argument("--verapdf", action="store_true", help="Run veraPDF ISO 19005-2 (PDF/A-2b) validation")
    parser.add_argument("--repo-root", type=Path, default=Path(__file__).resolve().parent.parent)
    args = parser.parse_args()

    work = args.workdir
    errors: list[str] = []

    check_class_versions(args.repo_root, errors)

    targets: list[tuple[str, int | None]] = [
        ("en-master/main.pdf", None),
        ("en-lua/main.pdf", None),
        ("en-rp/main.pdf", None),
        ("en-phd/main.pdf", None),
        ("en-phd/phd-abstract.pdf", 1),
        ("en-phd/phd-hearing.pdf", None),
        ("en-phd-opts/main.pdf", None),
        ("ja-master/main.pdf", None),
        ("ja-rp/main.pdf", None),
        ("ja-phd/main.pdf", None),
        ("ja-phd/phd-abstract.pdf", 1),
        ("ja-phd/phd-hearing.pdf", None),
        ("ja-phd-opts/main.pdf", None),
    ]

    page_cache: dict[str, list[str]] = {}

    # 1. Physical PDF specs: A4 portrait, unencrypted, all fonts embedded, 0 build warnings
    for rel, exact_pages in targets:
        pdf = work / rel
        if not pdf.is_file() or pdf.stat().st_size == 0:
            errors.append(f"{rel}: missing or empty PDF")
            continue
        log_path = pdf.with_suffix(".log")
        if not log_path.is_file() or log_path.stat().st_size == 0:
            errors.append(f"{rel}: missing or empty log")
            continue
        info = run_text(["pdfinfo", str(pdf)])
        meta = dict(line.split(":", 1) for line in info.splitlines() if ":" in line)
        pages = int(meta["Pages"].strip())
        if exact_pages is not None and pages != exact_pages:
            errors.append(f"{rel}: expected {exact_pages} page(s) (d.as-guide III.3), got {pages}")
        if meta["Encrypted"].strip().lower() != "no":
            errors.append(f"{rel}: encrypted (prohibited by d.as-guide III.2(3)/III.3(3))")
        boxes = run_text(["pdfinfo", "-f", "1", "-l", str(pages), str(pdf)])
        for pg, ws, hs in re.findall(r"Page\s+(\d+)\s+size:\s+([0-9.]+)\s+x\s+([0-9.]+)\s+pts", boxes):
            if abs(float(ws) - A4_W) > TOL or abs(float(hs) - A4_H) > TOL:
                errors.append(f"{rel} p.{pg}: non-A4 portrait {ws}x{hs} (m/d.as-guide requires A4 portrait)")
        fonts = run_text(["pdffonts", str(pdf)])
        for ln in [x for x in fonts.splitlines()[2:] if x.strip()]:
            if ln.split()[-5] != "yes":
                errors.append(f"{rel}: unembedded font (d.as-guide III.2(3)): {ln}")
        log = log_path.read_text(encoding="utf-8", errors="replace")
        if WARN_RE.search(log):
            errors.append(f"{rel}: error/warning in build log")
        page_cache[rel] = split_pages(pdf, pages)
        print(f"[CHECKED] {rel} pages={pages}")

    # 2. Cover page compliance (official JAIST 2025 templates & guides: no student ID, no examiners)
    cover_specs = [
        ("en-master/main.pdf", ["Master’s Thesis", "Supervisor", "Division of Advanced Science and Technology", "Japan Advanced Institute of Science and Technology"]),
        ("en-rp/main.pdf", ["Master’s Research Project Report", "Supervisor", "Division of Advanced Science and Technology", "Japan Advanced Institute of Science and Technology"]),
        ("en-phd/main.pdf", ["Doctoral Dissertation", "Supervisor", "Division of Advanced Science and Technology", "Japan Advanced Institute of Science and Technology"]),
        ("ja-master/main.pdf", ["修士論文", "主指導教員", "先端科学技術専攻", "北陸先端科学技術大学院大学"]),
        ("ja-rp/main.pdf", ["課題研究報告書", "主指導教員", "先端科学技術専攻", "北陸先端科学技術大学院大学"]),
        ("ja-phd/main.pdf", ["博士論文", "主指導教員", "先端科学技術専攻", "北陸先端科学技術大学院大学"]),
    ]
    for rel, required in cover_specs:
        if rel not in page_cache:
            continue
        p1 = page_cache[rel][0]
        p1_norm = norm_ws(p1.replace("'", "’"))
        for token in required:
            if token not in p1_norm and norm_ja(token) not in norm_ja(p1):
                errors.append(f"{rel} p.1: missing official cover field '{token}'")
        for forbidden in ["0000000", "Main Examiner", "Examiners", "主査", "審査委員"]:
            if forbidden in p1:
                errors.append(f"{rel} p.1: forbidden non-official cover text '{forbidden}'")

    # 3. Official front-matter order: Cover (p.1) < Abstract (p.2) < ToC < LoF < LoT < Chapter 1
    order_specs = [
        ("en-master/main.pdf", [r"^Abstract$", r"^Table of Contents$", r"^List of Figures$", r"^List of Tables$", r"^Chapter 1$"]),
        ("en-phd/main.pdf", [r"^Abstract$", r"^Table of Contents$", r"^List of Figures$", r"^List of Tables$", r"^Chapter 1$"]),
        ("ja-master/main.pdf", [r"^Abstract$", r"^目次$", r"^図目次$", r"^表目次$", r"^第\s*1\s*章"]),
        ("ja-phd/main.pdf", [r"^Abstract$", r"^目次$", r"^図目次$", r"^表目次$", r"^第\s*1\s*章"]),
    ]
    for rel, patterns in order_specs:
        if rel not in page_cache:
            continue
        pages = page_cache[rel]
        found = [find_heading_page(pages, pat) for pat in patterns]
        if any(p is None for p in found):
            errors.append(f"{rel}: missing required front-matter/body heading: {list(zip(patterns, found))}")
        elif not (found[0] == 2 and found == sorted(found) and len(set(found)) == len(found)):
            errors.append(f"{rel}: official front-matter order violated (m/d.as-guide): {list(zip(patterns, found))}")
        else:
            if last_line(pages[0]) in {"1", "i"}:
                errors.append(f"{rel} p.1: cover page must not display a page number")
            if last_line(pages[found[0] - 1]) != "i":
                errors.append(f"{rel} p.{found[0]}: Abstract must start front-matter numbering at 'i', got '{last_line(pages[found[0] - 1])}'")
            if last_line(pages[found[-1] - 1]) != "1":
                errors.append(f"{rel} p.{found[-1]}: Chapter 1 must reset main-matter numbering to '1', got '{last_line(pages[found[-1] - 1])}'")

    # 4. Collaborative Education Program mandatory verbatim statement at end of ToC (m.as-guide III.(7), d.as-guide III.2(6))
    en_collab = "This dissertation was prepared according to the curriculum for the Collaborative Education Program organized by Japan Advanced Institute of Science and Technology and Partner University."
    if "en-phd-opts/main.pdf" in page_cache:
        toc_idx = find_heading_page(page_cache["en-phd-opts/main.pdf"], r"^Table of Contents$")
        toc_window = norm_ws(" ".join(page_cache["en-phd-opts/main.pdf"][(toc_idx or 1) - 1 : (toc_idx or 1) + 2]))
        if en_collab not in toc_window:
            errors.append("en-phd-opts/main.pdf: missing official Collaborative Education Program statement after ToC")
    if "en-master/main.pdf" in page_cache and "Collaborative Education Program" in "\n".join(page_cache["en-master/main.pdf"]):
        errors.append("en-master/main.pdf: Collaborative Education Program statement leaked when unset")

    ja_collab = "この論文は、北陸先端科学技術大学院大学と○○大学との協働教育プログラムにより編成された教育課程に基づき作成したものである。"
    if "ja-phd-opts/main.pdf" in page_cache:
        toc_idx = find_heading_page(page_cache["ja-phd-opts/main.pdf"], r"^目次$")
        toc_window = norm_ja("".join(page_cache["ja-phd-opts/main.pdf"][(toc_idx or 1) - 1 : (toc_idx or 1) + 2]))
        if ja_collab not in toc_window:
            errors.append("ja-phd-opts/main.pdf: missing official Japanese Collaborative Education Program statement after 目次")
    if "ja-master/main.pdf" in page_cache and "協働教育プログラム" in "\n".join(page_cache["ja-master/main.pdf"]):
        errors.append("ja-master/main.pdf: Japanese Collaborative Education Program statement leaked when unset")

    # 5. PhD Abstract: standalone 1-page & bound p.2 both must have >= 5 keywords (d.as-guide III.3(5)-(6))
    for rel in ["en-phd/phd-abstract.pdf", "ja-phd/phd-abstract.pdf"]:
        if rel in page_cache:
            check_keywords_at_least_five(page_cache[rel][0], rel, errors)
    for rel in ["en-phd/main.pdf", "ja-phd/main.pdf"]:
        if rel in page_cache and len(page_cache[rel]) >= 2:
            check_keywords_at_least_five(page_cache[rel][1], f"{rel} p.2 (bound abstract)", errors)

    # 6. PhD Formal Hearing Abstract: required p.1 header items & 3 mandatory parts in order (d.as-guide III.7(3)-(4))
    if "en-phd/phd-hearing.pdf" in page_cache:
        p1 = norm_ws(page_cache["en-phd/phd-hearing.pdf"][0])
        full = norm_ws(" ".join(page_cache["en-phd/phd-hearing.pdf"]))
        for item in ["Abstract of Dissertation for Formal Hearing", "Your Thesis Title Goes Here", "Intended Degree:", "Laboratory:", "Student Number:", "0000000", "Name:"]:
            if item not in p1:
                errors.append(f"en-phd/phd-hearing.pdf p.1: missing required hearing header '{item}' (d.as-guide III.7(3))")
        parts = ["Part 1: Research Content", "Part 2: Research Significance", "Part 3: Research Accomplishment", "[P1]"]
        positions = [full.find(pt) for pt in parts]
        if any(pos < 0 for pos in positions) or positions != sorted(positions):
            errors.append(f"en-phd/phd-hearing.pdf: missing or out-of-order hearing parts (d.as-guide III.7(4)): {list(zip(parts, positions))}")

    if "ja-phd/phd-hearing.pdf" in page_cache:
        p1 = norm_ja(page_cache["ja-phd/phd-hearing.pdf"][0])
        full = norm_ja("".join(page_cache["ja-phd/phd-hearing.pdf"]))
        for item in ["公聴会用博士学位論文概要", "論文題目をここに入力", "希望取得学位：", "研究室名：", "学生番号：", "0000000", "氏名："]:
            if item not in p1:
                errors.append(f"ja-phd/phd-hearing.pdf p.1: missing required Japanese hearing header '{item}' (d.as-guide III.7(3))")
        parts = ["第1部：研究内容", "第2部：研究の意義", "第3部：研究業績", "[P1]"]
        positions = [full.find(pt) for pt in parts]
        if any(pos < 0 for pos in positions) or positions != sorted(positions):
            errors.append(f"ja-phd/phd-hearing.pdf: missing or out-of-order Japanese hearing parts (d.as-guide III.7(4)): {list(zip(parts, positions))}")

    # 7. Japanese multi-label zcref localization
    if "ja-master/main.pdf" in page_cache:
        ja_text = "\n".join(page_cache["ja-master/main.pdf"])
        if not re.search(r"第\s*3\s*章、\s*4\s*章", ja_text) or re.search(r"[図表第]\s*\d+(\.\d+)?\s*(章|節)?\s*(and|to)\s*\d+", ja_text):
            errors.append("ja-master/main.pdf: multi-label Japanese zcref failed localization")

    # 8. Optional veraPDF PDF/A-2b validation (d.as-guide III.2(2)/III.3(2): PDF/A recommended)
    if args.verapdf and not errors:
        pdf_args = [str(work / rel) for rel, _ in targets]
        vp = subprocess.run(["verapdf", "-f", "2b", "--format", "mrr", *pdf_args], capture_output=True, text=True, check=False)
        jobs = ET.fromstring(vp.stdout).findall(".//job")
        if len(jobs) != len(targets):
            errors.append(f"veraPDF returned {len(jobs)} job(s), expected {len(targets)}")
        for job in jobs:
            name = job.findtext(".//item/name") or "unknown"
            reps = job.findall(".//validationReport")
            if not reps or any(r.attrib.get("isCompliant") != "true" for r in reps):
                errors.append(f"{name}: veraPDF PDF/A-2b non-compliant")

    if errors:
        print("JAIST GUIDE VERIFICATION FAILED:", file=sys.stderr)
        for err in errors:
            print(f"  - {err}", file=sys.stderr)
        return 1

    print(f"ALL {len(targets)} PDF & JAIST OFFICIAL GUIDE CHECKS PASSED.")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
