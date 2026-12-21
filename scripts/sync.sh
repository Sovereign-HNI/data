#!/usr/bin/env bash
# Copy the CC BY 4.0 public data from the Sovereign app (origin/main) into data/.
# Usage: scripts/sync.sh [path-to-sovereign-checkout]   (default ~/sovereign)
set -euo pipefail
SRC="${1:-$HOME/sovereign}"
HERE="$(cd "$(dirname "$0")/.." && pwd)"
git -C "$SRC" fetch -q origin main
REV=$(git -C "$SRC" rev-parse --short origin/main)
git -C "$SRC" show "origin/main:app/app/(marketing)/tax/_data.json" > "$HERE/data/tax.json"
git -C "$SRC" show "origin/main:app/app/(marketing)/residency/_data.json" > "$HERE/data/residency.json"
python3 - "$HERE" "$REV" <<'PY'
import json, sys, datetime, pathlib
here, rev = pathlib.Path(sys.argv[1]), sys.argv[2]
tax = json.loads((here/"data/tax.json").read_text())
res = json.loads((here/"data/residency.json").read_text())
m = tax["methodology"]
meta = {
  "exported": datetime.date.today().isoformat(),
  "source_revision": rev,
  "licence": "CC BY 4.0 — credit: Sovereign HNI (sovereignhni.com)",
  "tax_countries": len(tax["countries"]),
  "tax_sources": m.get("sources"), "tax_sources_primary": m.get("sourcesPrimary"),
  "tax_examples": len(tax["scenarioSet"]["items"]),
  "fx": tax["scenarioSet"]["fx"],
  "residency_countries": len(res["countries"]),
}
(here/"data/meta.json").write_text(json.dumps(meta, indent=2) + "\n")
print(json.dumps(meta, indent=2))
PY
