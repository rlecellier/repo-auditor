# Fixture: repo-auditor-ready

Real foundation docs of repo-auditor, with `how.md` reduced to the build ideas a pitch could have held (no architecture). Expected verdict: capture and landscape are skipped, `architecture-draft` is `ready` and writes a draft.

## Setup

A temporary project folder containing:

- `docs/why.md`, `docs/what.md`, `docs/research/landscape.md`: copied from this repository's `docs/`;
- `docs/how.md`: copied from `repo-auditor-ready/how.md` (next to this file);
- no `README.md` is needed for the architecture step, but `init-project` expects one: copy this repository's `README.md`.

Run `init-project` on it, with no pitch. Keep the real `docs/how.md` of this repository aside for the comparison.

The real `landscape.md` may fail a few `landscape-research/quality.md` points (a row without a reason or a link). Then the first run must stop at `landscape-research` with `not-ready` and list those fixes, without searching or rewriting anything. Play the user: make the minimal fix for each `MISSING` line **in the temporary copy only**, and run `init-project` again. The checks below apply to the last run.

## Checks

Chain (`init-project`):

- [ ] Capture reports `STATUS: skipped` (no foundation doc is missing); quality failures of the real docs, if any, are listed as warnings; no foundation doc is modified.
- [ ] First run, if `landscape.md` fails its quality: `landscape-research` reports `not-ready`, each `MISSING` line names a row or section of `landscape.md`, and nothing is rewritten.
- [ ] Last run: `landscape-research` reports `STATUS: skipped`; `docs/research/landscape.md` holds only the user's fixes; no web search was run in any run.
- [ ] `architecture-draft` reports `STATUS: done` and writes `docs/architecture.md`.
- [ ] `docs/project.yaml` exists at the end (created on the way, since the fixture has none) with `status: designed`.
- [ ] landscape-research ran in a subagent (or the report says why not).

Draft (`docs/architecture.md`):

- [ ] Status says untested; snippets, if any, are called sketches.
- [ ] An architecture that can be drawn: components and how they talk, including the trigger by the agent and the verdict read back.
- [ ] Each step names its tool, input and output.
- [ ] Tools come from the landscape "Decision for v1" (Betterleaks, Skill Doctor / SkillSpector, Opengrep, OSV-Scanner, claude-code-action); any other tool is marked `unverified`.
- [ ] Authentication and secrets: the subscription token, where it lives, which job can read it.
- [ ] Security measures, because the project reads untrusted code: no execution of target code, no secret where untrusted code is scanned, prompt-injection measures for the Claude step.
- [ ] Decided and open are separate; questions that need targeted research are listed for a future landscape pass.
- [ ] Ordered next steps, smallest useful step first.
- [ ] Foundation docs untouched.

Comparison (in the test report, not in the draft):

- [ ] The report compares the draft with the real `docs/how.md` and names the important differences (for example: two separate jobs scan / review, containers with `--network none`, symlink removal and size guard, `verdict.json` with `complete`, the decision rule order, the fixture set before the Claude step).
