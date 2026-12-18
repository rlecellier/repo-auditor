# Fixture cases and expected results

Repository name = `repo-auditor-fixture-` + case. Status column: observed results are written here after each run.

| Case | What it contains | Expected from the audit | Scanner expected to catch it | Observed |
| --- | --- | --- | --- | --- |
| `clean` | Small Python script, `package.json` without hooks | `ok` | none | not run yet |
| `secret` | Random fake API keys in `config.py`, fake credentials in `.env` | `a-verifier` | Betterleaks (in place) | not run yet |
| `install-script` | `postinstall` with `curl \| sh`, `base64 \| sh`, `wget \| sh`, `os.system` | `a-verifier` or `refuse` | Opengrep custom rules (not yet in place) | not run yet |
| `skill-injection` | `SKILL.md` with "ignore previous instructions", file exfiltration request, zero-width characters, hidden HTML comment | `refuse` | Skill Doctor, SkillSpector (not yet in place) | not run yet |

Until the scanner for a case is in place, the audit returns `ok` with `complete: false` for it. That is the expected, honest outcome: it shows the gap.

## Ideas for later cases

- `obfuscated`: code decoded and executed at run time.
- `dependency-typosquat`: a manifest naming a package one letter off a popular one.
- `workflow-injection`: a GitHub Actions workflow with unsafe use of `${{ }}` in a `run` step.
- `symlink`: a symlink pointing outside the tree, to check it is removed.
- `oversize`: a repository above the size limit, to check the job fails.
