#!/usr/bin/env python3
"""Check that each Lean code block on a page matches the compiled Lean file.

A Quarto subfile `chapters/_subfiles/**/_lean-*.qmd` marks the block with
`<!-- lean: lean/Pilot/Induction.lean consecutive-products -->` just before a
```lean fence. The fence must equal the lines of that file between
`-- BEGIN <name>` and `-- END <name>`.
"""
import pathlib
import re
import sys

root = pathlib.Path(__file__).resolve().parent.parent
marker = re.compile(
    r"<!-- lean: (\S+) (\S+) -->\n```lean\n(.*?)\n```", re.S
)
failures = 0
for page in sorted(root.glob("chapters/_subfiles/**/_lean-*.qmd")):
    for path, name, shown in marker.findall(page.read_text()):
        src = (root / path).read_text()
        m = re.search(rf"-- BEGIN {re.escape(name)}\n(.*?)\n-- END {re.escape(name)}", src, re.S)
        if not m:
            print(f"::error file={page}::no block {name} in {path}")
            failures += 1
        elif m.group(1).strip() != shown.strip():
            print(f"::error file={page}::block {name} differs from {path}")
            failures += 1
sys.exit(1 if failures else 0)
