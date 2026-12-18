#!/usr/bin/env bash
# Fetch a public GitHub repository at a pinned commit WITHOUT running anything from it.
#
# Usage: fetch-target.sh <repo_url> [ref] [work_dir]
# Output: <work_dir>/target (files only, no .git), <work_dir>/out/meta.json
#
# Rules: no checkout (so no git hooks or filters run), no submodules, symlinks removed,
# size guard. Any failure exits non-zero: no result must never be read as "ok".
set -euo pipefail

REPO_URL="${1:?usage: fetch-target.sh <repo_url> [ref] [work_dir]}"
REF="${2:-HEAD}"
WORK="${3:-work}"
MAX_MB="${MAX_MB:-200}"

re_url='^https://github\.com/[A-Za-z0-9_.-]+/[A-Za-z0-9_.-]+$'
re_ref='^[A-Za-z0-9][A-Za-z0-9._/-]*$'

[[ $REPO_URL =~ $re_url ]] || { echo "invalid repo_url (only https://github.com/<owner>/<repo>)" >&2; exit 2; }
[[ $REF =~ $re_ref ]] || { echo "invalid ref" >&2; exit 2; }

rm -rf "$WORK"
mkdir -p "$WORK/target" "$WORK/out"

export GIT_TERMINAL_PROMPT=0
export GIT_CONFIG_NOSYSTEM=1

# Bare clone: objects only, nothing is checked out.
git -c protocol.allow=never -c protocol.https.allow=always \
  clone --bare --filter=blob:none -- "$REPO_URL" "$WORK/repo.git"

# Resolve the requested ref to one exact commit.
SHA="$(git --git-dir="$WORK/repo.git" rev-parse --verify "${REF}^{commit}")"

# Export the tree as a tar stream. Submodules are not included.
git --git-dir="$WORK/repo.git" archive --format=tar "$SHA" \
  | tar -x -C "$WORK/target" --no-same-owner --no-same-permissions

# Symlinks could point outside the folder: record them and remove them.
find "$WORK/target" -type l -print -delete > "$WORK/out/removed-symlinks.txt"

SIZE_MB="$(du -sm "$WORK/target" | cut -f1)"
if [ "$SIZE_MB" -gt "$MAX_MB" ]; then
  echo "target is ${SIZE_MB} MB, over the ${MAX_MB} MB limit" >&2
  exit 3
fi

FILES="$(find "$WORK/target" -type f | wc -l | tr -d ' ')"
SYMLINKS="$(wc -l < "$WORK/out/removed-symlinks.txt" | tr -d ' ')"

jq -n \
  --arg repo_url "$REPO_URL" \
  --arg ref "$REF" \
  --arg sha "$SHA" \
  --argjson files "$FILES" \
  --argjson size_mb "$SIZE_MB" \
  --argjson symlinks_removed "$SYMLINKS" \
  '{repo_url: $repo_url, ref: $ref, sha: $sha, files: $files, size_mb: $size_mb, symlinks_removed: $symlinks_removed}' \
  > "$WORK/out/meta.json"

echo "fetched $REPO_URL at $SHA ($FILES files, ${SIZE_MB} MB)"
