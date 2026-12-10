#!/usr/bin/env python3
"""Check that the public install table names real tap entries of the right kind."""
import re
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
README = Path(sys.argv[1]) if len(sys.argv) == 2 else ROOT / "README.md"

available = {
    (kind, path.stem): path
    for kind, directory in (("cask", "Casks"), ("formula", "Formula"))
    for path in (ROOT / directory).glob("*.rb")
}
pattern = re.compile(r"`brew install (?:(--cask|--formula) )?yeasy/tap/([a-z0-9-]+)`")
seen = set()
errors = []

for line in README.read_text().splitlines():
    match = pattern.search(line)
    if not line.startswith("| ["):
        continue
    if not match:
        errors.append(f"missing fully-qualified install command: {line}")
        continue
    flag, name = match.groups()
    columns = [column.strip() for column in line.strip("|").split("|")]
    kind = "cask" if flag == "--cask" else "formula"
    if len(columns) != 4 or columns[1] != kind.capitalize() or not columns[0].startswith(f"[{name}]("):
        errors.append(f"install command/table disagree for {name}")
    key = (kind, name)
    if key not in available:
        errors.append(f"README points to absent {kind}: {name}")
        continue
    if key in seen:
        errors.append(f"duplicate install entry: {name}")
    seen.add(key)

for kind, name in sorted(available.keys() - seen):
    errors.append(f"missing README install entry for {kind}: {name}")

if errors:
    raise SystemExit("\n".join(errors))

print(f"Verified all {len(seen)} README install entries.")
