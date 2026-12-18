---
name: architecture-draft
description: Use when a project has docs/why.md, what.md, how.md and docs/research/landscape.md and needs a first architecture proposal (components, steps with tool, input and output, secrets, security, next steps), or when asked whether the project is ready to be designed. Writes docs/architecture.md. Third step of init-project.
---

# Architecture draft

This skill turns the recorded intent and the landscape decision into a first, untested architecture: `docs/architecture.md`, from `templates/architecture.md`. It designs from its inputs only: it does no research, and it never edits them.

| Input | What it gives |
| --- | --- |
| `docs/why.md` | Problem, constraints, accepted limits |
| `docs/what.md` | Goal, use case, inputs, outputs, scope, non-goals |
| `docs/how.md` | The user's build ideas and open questions |
| `docs/research/landscape.md` | The tools: its "Decision for v1" |

`quality.md` (same folder) is the pass/fail check for the output. Read it before writing and again before finishing.

## Workflow

0. **Already done?** If `docs/architecture.md` exists, never overwrite it:
   - it passes `quality.md`: verdict `skipped`;
   - it fails: verdict `not-ready`, one `MISSING` line per failure, naming the section to fix. Redraft only if the user explicitly asks for it; then move the old file aside first.

   Then stop.
1. **Entry check.** Apply every criterion below. Do not stop at the first failure: check them all.

   | # | File | Criterion |
   | --- | --- | --- |
   | A1 | all four | The file exists. If not: `<file>: file missing; run <init-project-idea or landscape-research> first.` |
   | A2 | why.md | The problem names who has it and in which situation. |
   | A3 | what.md | A one-sentence goal. |
   | A4 | what.md | A main use case from trigger to result: who starts it, what happens, what they get. |
   | A5 | what.md | Each input says what it contains (or its form) and who or what provides it. |
   | A6 | what.md | Each output says what it contains (or its form), who uses it, and how they get it (`what.md`, or an idea in `how.md`). "A predefined format" or "accessible to agents" without saying which or how fails. |
   | A7 | what.md | Scope says what the first version includes. If it mixes the first version with later ideas without saying which is which, this fails. |
   | A8 | why.md or what.md | At least one non-goal, constraint or accepted limit. |
   | A9 | A2 to A8 | None of these points is marked `To confirm` or `To confirm (not in the pitch)`, and none rests only on a vague word ("etc.", "des choses comme ça"). |
   | A10 | landscape.md | A "Decision for v1" with at least one tool or approach row. |

   `how.md` may hold no build idea at all: that alone never fails the check. A `To confirm` elsewhere (a detail, a success criterion) does not block: carry it into *Open*.

   If any criterion fails: **write nothing** (no file, no `project.yaml` change). Verdict `not-ready`. Each failure becomes one `MISSING` line: the file to change and a question the user can answer, specific to this project (not "A5 fails"). The report is then the verdict block alone. Then stop.
2. **List the parts.** From `what.md`: the actors, the trigger, every input and output, every scope capability. From `how.md`: every idea. Each must land in the architecture or in *Open*, with the reason.
3. **Pick the tools.** Each step's tool comes from the landscape "Decision for v1", or from its tables with a `use` or `maybe` verdict (say which). Any other tool, including one the user named in `how.md` and standard glue (CLI, token, runner feature), is marked `unverified`.
4. **Write** `docs/architecture.md` from the template, in the language of the foundation docs (headings included); the markers `untested`, `To confirm` and `unverified` stay in English. Fill every section:
   - an architecture that can be drawn: components and how they talk, from the trigger to the result;
   - steps, each with tool, input and output;
   - authentication and secrets: which credentials, where they live, which component reads them;
   - security measures if the project handles untrusted data or credentials: threat, then measure;
   - *Decided*: each decision with its source (a foundation doc or the landscape);
   - *Open*: your own design choices that no input states (marked `To confirm`), the `To confirm` points carried from the inputs, and questions a prototype must answer;
   - *Research questions*: questions only a targeted search can settle, for a future `landscape-research` pass. Do not search them;
   - ordered next steps, smallest useful step first;
   - status `untested`; snippets are sketches.
5. **Check** against `quality.md`. Fix failures, then stop.
6. **Metadata.** In `docs/project.yaml`, set `status: designed`; never lower it. If the file is missing, create it (`name`, `status: designed`, `created` today).
7. **Report** (format below).

## Rules

- **No research.** No web search or fetch, no reading outside this repository. A question that needs one goes to *Research questions*.
- **Inputs are read-only.** Never edit `why.md`, `what.md`, `how.md`, `README.md` or `landscape.md`. Suggest changes in the report.
- **Mark your own choices.** A design choice no input states (a split into jobs, a file name, a rule) is allowed, but it is marked `To confirm` and listed in *Open*.
- **Short.** About 150 lines or fewer.

## Report

```
Architecture: docs/architecture.md (untested)
Own design choices (To confirm): <choice>
Unverified tools: <tool — why it is not from the landscape>
Research questions: <question>
Suggested changes: <file — change>
```

Omit a line that has nothing. End with the verdict block, exactly:

```
STEP: architecture-draft
STATUS: done | skipped | not-ready
OUTPUT: docs/architecture.md
MISSING:
- <file>: <question the user can answer>
```

`MISSING` appears only with `not-ready`.

## Common mistakes

| Mistake | Instead |
| --- | --- |
| Designing around a gap ("probably a Markdown file") | The gap fails the entry check; ask it in `MISSING` |
| Searching the web to pick a missing tool | `unverified`, plus a research question |
| Using a tool the user named without marking it | `unverified` unless the landscape covers it |
| Moving the architecture into `how.md` | `how.md` stays the user's ideas; the design lives in `docs/architecture.md` |
| Presenting the draft as decided | Status `untested`; own choices `To confirm` |

## Tests

`tests/` holds fixtures with their checks. To run one, ask a subagent to apply this skill (or `init-project`) to the fixture in a temporary folder, compare with the checks, then delete the folder.
