"""Make ph-intercept's frontend paths relative so it works under Home Assistant Ingress.

Ingress serves the add-on under /api/hassio_ingress/<token>/, but the upstream frontend asks for
/static/... and /api/... from the site root, which Home Assistant answers with 404. Relative paths
resolve under any prefix and still work unchanged on the direct port, where the page is served at /.

Runs once at image build time. Fails the build if the upstream layout changes, rather than
shipping a half-patched UI.
"""
import pathlib
import re
import sys

APP = pathlib.Path(sys.argv[1] if len(sys.argv) > 1 else "/app")

# A quote or backtick, then a root-absolute /api/ or /static/ path: drop the leading slash.
QUOTED = re.compile(r"""(['"`])/(api|static)/""")
# Stylesheets live in /static/css/, so their font URLs go up one level instead.
CSS_URL = re.compile(r"""url\((['"]?)/static/""")

files = sorted(
    p for p in (APP / "templates").rglob("*.html")
) + sorted(p for p in (APP / "static").rglob("*") if p.suffix in (".js", ".css"))

total = 0
for path in files:
    text = path.read_text(encoding="utf-8")
    new = CSS_URL.sub(r"url(\1../", text) if path.suffix == ".css" else text
    new = QUOTED.sub(r"\1\2/", new)
    if new != text:
        changed = sum(1 for a, b in zip(text.splitlines(), new.splitlines()) if a != b)
        total += changed
        path.write_text(new, encoding="utf-8")
        print(f"ingress_paths: {path.relative_to(APP)}: {changed} line(s)")

leftover = [
    f"{p.relative_to(APP)}:{n}"
    for p in files
    for n, line in enumerate(p.read_text(encoding="utf-8").splitlines(), 1)
    if QUOTED.search(line) or CSS_URL.search(line)
]
if total == 0 or leftover:
    sys.exit(f"ingress_paths: upstream layout changed (patched {total} lines, left {leftover[:5]}); "
             "check the new ph-intercept release before bumping")
print(f"ingress_paths: done, {total} line(s) patched")
