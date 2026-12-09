"""Fill report/template.html with data/report.json and write the site to docs/ (GitHub Pages)."""
import json
import shutil
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
t = (ROOT / "report" / "template.html").read_text(encoding="utf-8")
d = (ROOT / "data" / "report.json").read_text(encoding="utf-8").replace("</", "<\\/")
html = t.replace("__DATA__", d)
for out in (ROOT / "report", ROOT / "docs"):
    out.mkdir(exist_ok=True)
    (out / "index.html").write_text(html, encoding="utf-8")
shutil.copytree(ROOT / "report" / "assets", ROOT / "docs" / "assets", dirs_exist_ok=True, ignore=shutil.ignore_patterns("*.png"))
(ROOT / "docs" / ".nojekyll").write_text("")
print("ok: report/index.html e docs/index.html")
