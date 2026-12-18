#!/usr/bin/env bash
# Build out/verdict.json from the scanner results.
#
# Usage: make-verdict.sh [work_dir]
#
# Prototype rules (see docs/architecture.md):
# - verdict is "a-verifier" when any scanner reports a finding, "ok" otherwise;
# - "complete" stays false until every planned scanner exists: an "ok" with
#   complete=false means "nothing found by the scanners that ran", not "safe".
set -euo pipefail

WORK="${1:-work}"
OUT="$WORK/out"

[ -f "$OUT/meta.json" ] || { echo "missing meta.json" >&2; exit 2; }
[ -f "$OUT/secrets.json" ] || { echo "missing secrets.json (scanner did not run)" >&2; exit 2; }

# Betterleaks report: {"findings": [...], "scan": {"state": "complete", ...}}.
# Anything else (scan not complete, different shape) is an error: an unknown or
# partial report must never be read as "no findings".
SECRETS="$(jq 'if (.scan.state == "complete") and (.findings | type == "array") then (.findings | length) else error("incomplete or unexpected report") end' "$OUT/secrets.json")" || {
  echo "incomplete or unexpected report; start of the file:" >&2
  head -c 300 "$OUT/secrets.json" >&2
  exit 5
}
BL_VERSION="$(jq -r '.scan.betterleaks_version // "unknown"' "$OUT/secrets.json")"

if [ "$SECRETS" -gt 0 ]; then VERDICT="a-verifier"; else VERDICT="ok"; fi

jq \
  --arg verdict "$VERDICT" \
  --argjson secrets "$SECRETS" \
  --arg bl_version "$BL_VERSION" \
  '. + {
     verdict: $verdict,
     complete: false,
     scanners_run: ["secrets"],
     scanner_versions: {betterleaks: $bl_version},
     scanners_missing: ["code-patterns", "skills-injection", "dependencies", "llm-review"],
     findings: {secrets: $secrets}
   }' "$OUT/meta.json" > "$OUT/verdict.json"

cat "$OUT/verdict.json"
