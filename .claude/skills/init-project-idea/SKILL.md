---
name: init-project-idea
description: Use when the user pitches a new project idea, spoken or written, and README.md, docs/why.md, docs/what.md, docs/how.md and docs/project.yaml must be recorded from it, or when one of these files is missing. First step of init-project.
---

# Init project idea

This skill records the user's intent for a project. The user explains the idea once, loosely, often by voice. From that pitch alone, write the foundation files in one pass, without an interview.

The output is a **readable, ordered version of what the user said**. Nothing more. It holds no architecture, step, tool choice, security plan, next step or research. Judging whether the intent is clear enough is the job of the next steps (`landscape-research`, `architecture-draft`), not this one.

| File | Content | Template |
| --- | --- | --- |
| `README.md` | Entry point: what it is, status, doc index | `templates/README.md` |
| `docs/why.md` | Problem, current practice, alternatives, limits, vision, dropped ideas | `templates/why.md` |
| `docs/what.md` | Goal, use case, inputs, outputs, scope, non-goals, criteria, as the user said them | `templates/what.md` |
| `docs/how.md` | Only the build ideas the user gave, and the open questions | `templates/how.md` |
| `docs/project.yaml` | Metadata only | `templates/project.yaml` |

`quality.md` (same folder) is the pass/fail check. Read it before writing and again before finishing.

## Workflow

1. **Inventory.** Check which files exist.
   - None of the four docs is missing: write nothing (except a missing `project.yaml`, see step 6). Verdict `skipped`. If an existing doc fails `quality.md`, list its failures in the report; the next steps' entry checks decide whether that blocks them.
   - Some docs are missing and there is no pitch in the conversation: write nothing. Verdict `not-ready`, with `pitch: What is the project? (no pitch given)`.
   - Otherwise write the **missing** files only. Verdict `done`.

   **Never rewrite an existing file**, even one that fails `quality.md` or looks thin: the user may have edited it.
2. **Clean the pitch.** Fix dictation errors and repetitions: misheard words, repeated words, broken sentences. Keep each correction that changes a word for the report. When the right word is a guess, write your best reading and mark it `To confirm`.
3. **Sort what was said.**
   - ideas the user started then abandoned → `why.md`, *Dropped in the pitch*, with the user's reason;
   - what the user wants later, "à terme", or "plein de features à imaginer" → `why.md`, *Long-term vision*;
   - the project itself, what to build now → `what.md`;
   - things the user puts outside this project → `what.md`, *Non-goals*, as the user said them;
   - ideas on how to build it → `how.md`, *Ideas from the pitch*;
   - the user's doubts and questions, and what the user wants this initialization to settle ("define the scope", "who is responsible for what") → *Open questions* (`how.md` for how to build it, `why.md` otherwise);
   - in `what.md` *Scope*, what the user says is the first version; if the pitch does not separate the first version from later ideas, write `First version: To confirm (not in the pitch)`.
4. **Write** from the templates, in the language of the pitch; `project.yaml` keys stay in English. The markers `To confirm`, `To confirm (not in the pitch)` and `unverified` stay in English as written: the next steps search for them. Drop the template instructions.
5. **Mark, don't fill.**
   - A section the pitch says nothing about: `To confirm (not in the pitch)`, and an open question if it matters.
   - Something the pitch clearly implies, made explicit: `To confirm`.
   - A named tool, concept or product the user mentions ("LLM Wiki", a provider): keep it as the user's lead, marked `unverified`. Say nothing about what it is.
   - Contradictions and vague words ("des choses comme ça", "mieux"): `To confirm`, with what must be made precise.
6. **Metadata.** If `docs/project.yaml` is missing, write it from the template with `created` today and the status of the furthest output that exists: `designed` if `docs/architecture.md` exists, `researched` if `docs/research/landscape.md` exists, `idea` otherwise. If it exists, leave it.
7. **Check** each written file against `quality.md`. Fix failures, then stop.
8. **Report** (format below). Do not start any other skill.

## Rules

- **Record, don't design.** No component, diagram, step, tool, library, security measure, secret storage, test plan or next step unless the user said it. A quality criterion never justifies adding one: `quality.md` checks the capture, not a design.
- **No research.** No web search, no reading outside this repository. If the pitch says research is needed, that is an open question.
- **No questions to the user.** Gaps are marked, not asked.
- **Short.** A section with nothing real says so in one line.

## Report

```
Files written: <list>   (existing files left as they were: <list>)
Quality failures in existing files: <file — criterion>   (one per line)
Dictation fixes: "<heard>" → "<written>"
To confirm: <item> — <file>
Unverified: <item> — <file>
Open questions: <question>
```

Omit a line that has nothing. End with the verdict block, exactly:

```
STEP: init-project-idea
STATUS: done | skipped | not-ready
OUTPUT: README.md, docs/why.md, docs/what.md, docs/how.md, docs/project.yaml
MISSING:
- <file>: <question the user can answer>
```

`MISSING` appears only with `not-ready`.

## Common mistakes

| Mistake | Instead |
| --- | --- |
| Drawing the architecture because the pitch names parts ("a web UI", "a GitHub Action") | Each part goes in `how.md` as the user's idea, in the user's words |
| Adding a security section because the data looks untrusted | `To confirm (not in the pitch)` at most, as an open question |
| "Outil : à décider" steps to fill a structure | No steps at all; the question goes to *Open questions* |
| Rewriting an existing `how.md` that "looks thin" | Leave it; list the failure in the report |
| Describing a concept the user named (what LLM Wiki is) | Keep the name as a lead, `unverified` |
| Asking whether the goal is clear | Mark the gap; the next step judges readiness |

## Tests

The fixtures are in `../init-project/tests/`: each holds a pitch and the checks for this step. To run one, ask a subagent to apply this skill to the pitch in an empty temporary folder, compare with the checks, then delete the folder.
