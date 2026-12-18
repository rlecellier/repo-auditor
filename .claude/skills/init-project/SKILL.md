---
name: init-project
description: Use when the user wants to initialize a project end to end from a pitch (record the idea, survey the landscape, draft the architecture), or to resume that initialization after fixing what a previous run reported as missing.
---

# Init project

This skill chains three skills in order and stops at the first one that is not ready. It judges nothing itself: each skill runs its own checks and ends its report with a verdict block; this skill only reads that block.

| Order | Skill | Output | Runs |
| --- | --- | --- | --- |
| 1 | `init-project-idea` | `README.md`, `docs/why.md`, `docs/what.md`, `docs/how.md`, `docs/project.yaml` | here, with the pitch from the conversation |
| 2 | `landscape-research` | `docs/research/landscape.md` | in a subagent, so search results stay out of this context |
| 3 | `architecture-draft` | `docs/architecture.md` | here |

Every step runs every time. A step whose output already exists and passes its `quality.md` reports `skipped` on its own; one whose output exists but fails reports `not-ready` with the fixes, and never overwrites it. So a new run after a fix resumes where the last one stopped.

## Verdict block

Each skill ends its report with:

```
STEP: <skill>
STATUS: done | skipped | not-ready
OUTPUT: <files>
MISSING:
- <file>: <question the user can answer>
```

## Workflow

1. **Capture.** Invoke `init-project-idea` with the pitch from the conversation (or none, if the user only asked to resume). Read its verdict block.
2. **Landscape.** Dispatch a subagent with this brief, filled in:

   > Apply the `landscape-research` skill (read `<path to .claude/skills>/landscape-research/SKILL.md` and follow it) to the project at `<project root>`. Do not start any other skill. Return only: its suggested changes to `what.md` and `how.md`, the decision headline in at most three lines, and its verdict block, unchanged.

   Read the verdict block it returns. If no subagent tool is available, invoke the skill here and say so in the report.
3. **Architecture.** Invoke `architecture-draft`. Read its verdict block.

After each step:

- `done` or `skipped`: go to the next step.
- `not-ready`: stop. Do not run the next steps.
- No verdict block, or a status not in the list: stop, and report the step as `error` with its last lines.

Never fix a missing point yourself, never answer a `MISSING` question in the user's place, and never edit the docs between steps.

## Report

```
| Step | Status |
| --- | --- |
| init-project-idea | <status> |
| landscape-research | <status, or "not run"> |
| architecture-draft | <status, or "not run"> |

Stopped at: <step>   (omit if all ran)

To answer before the next run:
- <file>: <question>   (the MISSING lines, grouped by file, unchanged)

Suggested changes: <from each step's report>
Quality warnings: <failures a step listed in existing files, with the step>
Notes: <"landscape-research ran inline: no subagent tool", if so>
Next: <"answer the questions in the files above, then run init-project again" | "review docs/architecture.md">
```

## Common mistakes

| Mistake | Instead |
| --- | --- |
| Deciding a step can be skipped by reading its output | Run it; it reports `skipped` itself |
| Running landscape-research inline and pasting its search results | Subagent; keep only the verdict and headline |
| Continuing after `not-ready` "to show progress" | Stop; the report is the progress |
| Rephrasing or merging the `MISSING` questions | Copy them, grouped by file |

## Tests

`tests/` holds fixtures with their checks; `../architecture-draft/tests/` holds the "ready" case. To run one, ask a subagent to apply this skill to the fixture in a temporary folder, compare with the checks, then delete the folder.
