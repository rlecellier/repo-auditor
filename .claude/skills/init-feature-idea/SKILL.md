---
name: init-feature-idea
description: Use when the user pitches a new feature idea for this project, spoken or written, and it needs to be recorded in docs/features/<feature-name>/ (feature.yaml, why.md, what.md, how.md) before anyone designs it.
---

# Init feature idea

This skill records the user's intent for one feature. It does for a feature what `init-project-idea` does for the project. The user explains the idea once, loosely, often by voice. From that pitch alone, write four files in one pass, without an interview. Designing comes later, in another step.

The output is a **readable, ordered version of what the user said**. Nothing more. It contains no solution, plan, architecture, steps, tool choice or research.

| File | Content | Template |
| --- | --- | --- |
| `feature.yaml` | Metadata only | `templates/feature.yaml` |
| `why.md` | Why this feature: problem, vision, what was dropped, fit with the project | `templates/why.md` |
| `what.md` | What it must do, as the user said it | `templates/what.md` |
| `how.md` | Only the build ideas the user gave, or one line saying there are none | `templates/how.md` |

`quality.md` (same folder) is the pass/fail check. Read it before writing and again before finishing.

## Feature types

`type` in `feature.yaml` takes one value from this closed list. For now the type only classifies; it does not change the templates.

| Type | When |
| --- | --- |
| `skill` | The feature is an agent skill (a `SKILL.md`, possibly with scripts or templates). |

If the pitch matches no type, or could match several, write `type: unknown` and say so in the report. Adding a type means adding one row to this table.

## Workflow

1. **Read the context.** Read the pitch, then the project's `docs/why.md`, `docs/what.md` and `docs/how.md`. These docs are the frame the feature must fit in.
2. **Name it.** `<feature-name>` is short, English, kebab-case, and says what the feature is. If `docs/features/<feature-name>/` already exists, write nothing: report it and stop.
3. **Clean the pitch.** Fix dictation errors and repetitions so the text reads well: wrong words (a homophone, a misheard name), repeated words, broken sentences. Keep every correction that changes a word for the report. When the right word is a real guess, write your best reading and mark it `To confirm`.
4. **Sort what was said.** Put each statement in one of these places:
   - dropped ideas (the user started, then abandoned) → `why.md`, *Dropped in the pitch*, with the user's reason;
   - long-term vision (what the user wants "à terme", later) → `why.md`, *Long-term vision*;
   - the feature itself (the first step, what to build now) → `what.md`;
   - ideas on how to build it → `how.md`, *Ideas from the pitch*;
   - the user's own doubts → *Open questions* (`how.md` for doubts on how to build it, `why.md` otherwise).
5. **Write the four files** from the templates. Drop the template instructions. Write in the language of the pitch; `feature.yaml` keys stay in English. `status` is always `idea`; `created` is today's date.
6. **Challenge the pitch.** Mark each of these in the files and list it in the report. Do not resolve it.
   - contradictions inside the pitch → `To confirm`;
   - assumptions not checked (about a tool, a provider, a behavior) → `unverified`;
   - vague claims ("mieux", "corrects", "des choses comme ça") → `To confirm`, with what needs to be made precise;
   - conflicts with the project's `docs/why.md`, `what.md` or `how.md` (goal, non-goals, constraints) → `why.md`, *Fit with the project*, marked `To confirm`.
7. **Check** each file against `quality.md`. Fix failures, then stop.
8. **Report** (template below). End there.

## Gaps and questions

- A gap is never filled. Mark it `To confirm (not in the pitch)` and add it to *Open questions*. Everything not in the pitch is marked as such.
- You may make explicit what the pitch clearly implies (for example, "the agent gets blocked" implies the agent fails today). Mark it `To confirm`. Never add a capability, input, output, non-goal or criterion the pitch does not contain.
- Ask a question only if the goal itself is unclear. Ask at most **two**, once, in one AskUserQuestion call, each with a default. Without an answer, continue with the defaults. If you cannot ask, use the default and say so in the report.

## Rules

- **Record, don't design.** No solution, alternative, architecture, steps, next steps, tool or library name, security plan or test plan unless the user said it. Where the user is silent, the file says `To confirm (not in the pitch)`.
- **No research.** No web search, no tool survey, no reading outside this repo. If the user says research is needed, that becomes an open question; you do not start it. Researching and designing are the job of a later step.
- **Project docs are read-only.** Never edit `docs/why.md`, `what.md`, `how.md` or `README.md`.
- **Do not build the feature.** No `SKILL.md`, script or code for it.
- **Short.** A section with nothing real says so in one line.

## Report

```
Feature: docs/features/<feature-name>/ (type: <type>[, why unknown])
Dictation fixes: "<heard>" → "<written>" (one per line; mark guesses To confirm)
To confirm: <item> — <file>
Unverified: <item> — <file>
Conflicts with the project: <item> — <project doc it conflicts with>
Open questions: <question>
```

Omit a line that has nothing. No other content.

## Common mistakes

| Mistake | Instead |
| --- | --- |
| Listing fallback methods, tools or steps "to help" | The user's words only; `To confirm (not in the pitch)` otherwise |
| Writing non-goals or success criteria the user never gave | `To confirm (not in the pitch)`, plus an open question |
| Running or planning the research the user mentioned | Open question: "Is a skill the right idea? (research needed, per the user)" |
| Putting the vision or a dropped idea in the scope | `why.md` sections for vision and dropped ideas; `what.md` = first step only |
| Fixing dictation silently, or leaving it raw | Fix it in the files, list each fix in the report |
| Rewriting the project docs to fit the feature | Note the conflict in *Fit with the project* |

## Tests

To re-run the tests, ask a subagent to apply this skill to each `tests/*.md` pitch, writing to a temporary folder instead of `docs/features/`. Compare the result with the fixture's checks, then delete the output.
