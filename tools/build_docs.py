#!/usr/bin/env python3
"""Compile Typst CV and Resume sources into static PDFs and Django HTML partials."""

from __future__ import annotations

import re
import subprocess
import tempfile
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
TYPST_DIR = ROOT / "typst"
STATIC_DIR = ROOT / "personal" / "static"
TEMPLATE_DIR = ROOT / "personal" / "templates" / "personal"

DOCS = [
    ("cv.typ", "CV_Jay_Rothenberger.pdf", "_cv_content.html"),
    ("resume.typ", "Resume_Jay_Rothenberger.pdf", "_resume_content.html"),
]


def extract_body(html_text: str) -> str:
    match = re.search(r"<body[^>]*>(.*)</body>", html_text, flags=re.DOTALL | re.IGNORECASE)
    if not match:
        raise ValueError("Could not find <body>...</body> in Typst HTML output")
    body = match.group(1).strip()
    # Add rel="noopener" target="_blank" to external http(s) links for a better web experience
    body = re.sub(
        r'<a href="(https?://[^"]+)">',
        r'<a href="\1" target="_blank" rel="noopener">',
        body,
    )
    return body + "\n"


def build_doc(src_name: str, pdf_name: str, partial_name: str) -> None:
    src_path = TYPST_DIR / src_name
    pdf_path = STATIC_DIR / pdf_name
    partial_path = TEMPLATE_DIR / partial_name

    # 1. Compile PDF
    subprocess.run(
        ["typst", "compile", str(src_path), str(pdf_path)],
        check=True,
    )
    print(f"Built PDF:  {pdf_path.relative_to(ROOT)}")

    # 2. Compile HTML and extract inner <body> fragment
    with tempfile.TemporaryDirectory() as tmp:
        tmp_html = Path(tmp) / "out.html"
        subprocess.run(
            [
                "typst",
                "compile",
                "--features",
                "html",
                "--format",
                "html",
                str(src_path),
                str(tmp_html),
            ],
            check=True,
        )
        raw_html = tmp_html.read_text(encoding="utf-8")

    partial_html = "{# Auto-generated from typst/" + src_name + " via tools/build_docs.py #}\n" + extract_body(raw_html)
    partial_path.write_text(partial_html, encoding="utf-8")
    print(f"Built HTML: {partial_path.relative_to(ROOT)}")


def main() -> None:
    for src_name, pdf_name, partial_name in DOCS:
        build_doc(src_name, pdf_name, partial_name)


if __name__ == "__main__":
    main()
