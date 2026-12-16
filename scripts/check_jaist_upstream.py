#!/usr/bin/env python3
"""Check official JAIST thesis template links and Degree Application Guide PDFs for changes.

Exit codes:
  0: No upstream change detected against baseline.
  2: Genuine upstream change detected (writes Markdown report if --report-file given).
  1: Network or runtime error (should NOT open an upstream-change issue).
"""
from __future__ import annotations

import argparse
import hashlib
import json
import re
import subprocess
import sys
import tempfile
import urllib.request
from pathlib import Path

DOCS_URL = "https://www.jaist.ac.jp/education/degree-private/documents.html"
GUIDE_URLS = {
    "m.as-guide-e.pdf": "https://www.jaist.ac.jp/education/degree-private/data/m.as-guide-e.pdf",
    "m.as-guide.pdf": "https://www.jaist.ac.jp/education/degree-private/data/m.as-guide.pdf",
    "d.as-guide-e.pdf": "https://www.jaist.ac.jp/education/degree-private/data/d.as-guide-e.pdf",
    "d.as-guide.pdf": "https://www.jaist.ac.jp/education/degree-private/data/d.as-guide.pdf",
}
USER_AGENT = "jaist-thesis-latex-upstream-watcher/1.0"


def fetch_bytes(url: str) -> bytes:
    req = urllib.request.Request(url, headers={"User-Agent": USER_AGENT})
    with urllib.request.urlopen(req, timeout=30) as resp:
        return resp.read()


def collect_snapshot() -> dict:
    html = fetch_bytes(DOCS_URL).decode("utf-8", errors="replace")
    template_zips = sorted(
        set(re.findall(r'https?://www\.jaist\.ac\.jp/education/degree-private/data/[^"\'\s]+\.zip', html, re.I))
    )
    if not template_zips:
        raise RuntimeError(f"No official template .zip links parsed from {DOCS_URL}")

    guides: dict[str, dict[str, str | int]] = {}
    with tempfile.TemporaryDirectory() as tmpdir:
        tmp = Path(tmpdir)
        for name, url in GUIDE_URLS.items():
            pdf_bytes = fetch_bytes(url)
            if not pdf_bytes.startswith(b"%PDF-"):
                raise RuntimeError(f"{url} did not return a valid PDF")
            pdf_path = tmp / name
            pdf_path.write_bytes(pdf_bytes)
            text = subprocess.run(
                ["pdftotext", str(pdf_path), "-"],
                capture_output=True,
                text=True,
                check=True,
            ).stdout
            normalized = re.sub(r"\s+", " ", text).strip()
            if len(normalized) < 200:
                raise RuntimeError(f"Extracted text from {name} unexpectedly short ({len(normalized)} chars)")
            guides[name] = {
                "url": url,
                "text_sha256": hashlib.sha256(normalized.encode("utf-8")).hexdigest(),
                "text_chars": len(normalized),
            }

    return {
        "documents_url": DOCS_URL,
        "template_zips": template_zips,
        "guides": guides,
    }


def main() -> int:
    parser = argparse.ArgumentParser()
    parser.add_argument(
        "--baseline",
        type=Path,
        default=Path(__file__).resolve().parent.parent / ".github/jaist-official-baseline.json",
    )
    parser.add_argument("--update-baseline", action="store_true")
    parser.add_argument("--report-file", type=Path)
    parser.add_argument(
        "--open-issue",
        action="store_true",
        help="When changes are detected, open or update a GitHub Issue via gh CLI",
    )
    parser.add_argument("--repo", default="xuing/jaist-thesis-latex")
    args = parser.parse_args()

    try:
        current = collect_snapshot()
    except Exception as exc:
        print(f"ERROR fetching JAIST upstream sources: {exc}", file=sys.stderr)
        return 1

    if args.update_baseline:
        args.baseline.parent.mkdir(parents=True, exist_ok=True)
        args.baseline.write_text(json.dumps(current, indent=2, ensure_ascii=False) + "\n", encoding="utf-8")
        print(f"Updated baseline: {args.baseline}")
        return 0

    if not args.baseline.is_file():
        print(f"ERROR: baseline file missing: {args.baseline}", file=sys.stderr)
        return 1

    baseline = json.loads(args.baseline.read_text(encoding="utf-8"))
    changes: list[str] = []

    if baseline.get("template_zips") != current["template_zips"]:
        changes.append(
            "- **Official template ZIP links changed** on "
            f"[{DOCS_URL}]({DOCS_URL}):\n"
            f"  - Baseline: `{baseline.get('template_zips')}`\n"
            f"  - Current:  `{current['template_zips']}`"
        )

    base_guides = baseline.get("guides", {})
    for name, cur_meta in current["guides"].items():
        old_meta = base_guides.get(name, {})
        if old_meta.get("text_sha256") != cur_meta["text_sha256"]:
            changes.append(
                f"- **[{name}]({cur_meta['url']})** text changed "
                f"(`{str(old_meta.get('text_sha256', 'none'))[:12]}` -> `{str(cur_meta['text_sha256'])[:12]}`, "
                f"chars: {old_meta.get('text_chars', '?')} -> {cur_meta['text_chars']})"
            )

    if not changes:
        print("OK: Official JAIST templates and Degree Application Guides match baseline.")
        return 0

    report = "\n".join(
        [
            "Upstream changes were detected in the official JAIST thesis templates or Degree Application Guides:",
            "",
            *changes,
            "",
            "### Next steps",
            "1. Review whether cover fields, front-matter order, abstract rules, or hearing format changed.",
            "2. Update `english/jaist-thesis.cls`, `japanese/jaist-thesis-ja.cls`, and `scripts/verify_jaist_guides.py` if needed.",
            "3. Refresh the baseline with `python3 scripts/check_jaist_upstream.py --update-baseline`.",
            "",
        ]
    )
    print(report)
    if args.report_file:
        args.report_file.write_text(report, encoding="utf-8")
    if args.open_issue:
        title = "[Upstream] JAIST official thesis guides or templates updated"
        existing = subprocess.run(
            [
                "gh", "issue", "list", "--repo", args.repo, "--state", "open",
                "--search", f'in:title "{title}"', "--json", "number",
            ],
            capture_output=True, text=True, check=True,
        ).stdout
        items = json.loads(existing)
        with tempfile.NamedTemporaryFile("w", suffix=".md", delete=False, encoding="utf-8") as fh:
            fh.write(report)
            body_path = Path(fh.name)
        try:
            if items:
                num = str(items[0]["number"])
                subprocess.run(
                    ["gh", "issue", "edit", num, "--repo", args.repo, "--body-file", str(body_path)],
                    check=True,
                )
                print(f"Updated existing open issue #{num}")
            else:
                subprocess.run(
                    ["gh", "issue", "create", "--repo", args.repo, "--title", title, "--body-file", str(body_path)],
                    check=True,
                )
        finally:
            body_path.unlink(missing_ok=True)
    return 2


if __name__ == "__main__":
    raise SystemExit(main())
