#!/usr/bin/env bash
# Build out/verdict.json from the scanner results.
#
# Usage: make-verdict.sh [work_dir]
#
# Prototype rules (see docs/how.md):
# - verdict is "a-verifier" when any scanner reports a finding, "ok" otherwise;
# - "complete" stays false until every planned scanner exists: an "ok" with
#   complete=false means "nothing found by the scanners that ran", not "safe".
set -euo pipefail

WORK="${1:-work}"
OUT="$WORK/out"

[ -f "$OUT/meta.json" ] || { echo "missing meta.json" >&2; exit 2; }
[ -f "$OUT/secrets.json" ] || { echo "missing secrets.json (scanner did not run)" >&2; exit 2; }

# Number of findings. A list counts its items, null counts as zero. Any other shape
# is an error: an unknown report format must never be read as "no findings".
SECRETS="$(jq 'if type == "array" then length elif . == null then 0 else error("unexpected report shape") end' "$OUT/secrets.json")" || {
  echo "unexpected report shape; start of the file:" >&2
  head -c 300 "$OUT/secrets.json" >&2
  exit 5
}

if [ "$SECRETS" -gt 0 ]; then VERDICT="a-verifier"; else VERDICT="ok"; fi

jq \
  --arg verdict "$VERDICT" \
  --argjson secrets "$SECRETS" \
  '. + {
     verdict: $verdict,
     complete: false,
     scanners_run: ["secrets"],
     scanners_missing: ["code-patterns", "skills-injection", "dependencies", "llm-review"],
     findings: {secrets: $secrets}
   }' "$OUT/meta.json" > "$OUT/verdict.json"

cat "$OUT/verdict.json"
