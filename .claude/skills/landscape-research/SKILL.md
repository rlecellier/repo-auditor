---
name: landscape-research
description: Use when a project's docs/why.md, what.md and how.md exist, or a feature's docs/features/<feature-name>/why.md, what.md and how.md exist, and a survey of existing tools, standards and similar projects is needed before design or prototyping, or when asked for a landscape, tooling or prior-art survey. Writes research/landscape.md in English next to those files. Second step of init-project.
---

# Landscape research

This skill never starts `init-project-idea` or any other skill: a missing foundation file is reported and the skill stops.

Produce one short, decision-oriented document: `<base>/research/landscape.md`, written in English, built from `templates/landscape.md`. `quality.md` (same folder as this file) defines what a good output is. Read it before searching and again before finishing.

## Target

The skill runs on one target, named in the request. `<base>` is the folder that holds its `why.md`, `what.md` and `how.md`.

| Target | `<base>` | Metadata file | Context read as constraints |
| --- | --- | --- | --- |
| The project (default) | `docs` | `docs/project.yaml` | none |
| A feature | `docs/features/<feature-name>` | `<base>/feature.yaml` | the project's `docs/why.md`, `what.md` and `how.md` |

For a feature, the project docs are not checked by the entry check: they only add constraints in step 2. A feature's research never edits the project's files.

## Workflow

0. **Already done?** If `<base>/research/landscape.md` exists, never overwrite it and run no search:
   - it passes `quality.md`: verdict `skipped`;
   - it fails: verdict `not-ready`, one `MISSING` line per failure, naming the row or section to fix and the cheapest acceptable fix (`<base>/research/landscape.md: The "Token sharing" row has no source: which page says it, or should it say source: unverified?`). Redo the research only if the user explicitly asks for it; then move the old file aside first.

   Then stop.
1. **Entry check.** Read `<base>/why.md`, `what.md` and `how.md` and apply every criterion below. Do not stop at the first failure: check them all.

   | # | File | Criterion |
   | --- | --- | --- |
   | L1 | all three | The file exists. If not: `<file>: file missing; run init-project-idea (project) or init-feature-idea (feature) first.` |
   | L2 | why.md | The problem names who has it and in which situation. |
   | L3 | what.md | A one-sentence goal. |
   | L4 | what.md | A main use case from trigger to result: who starts it, what happens, what they get. |
   | L5 | what.md | Each input says what it contains (or its form) and who or what provides it. |
   | L6 | what.md | Each output says what it contains (or its form), who uses it, and how they get it (`what.md`, or an idea in `how.md`). "A predefined format" or "accessible to agents" without saying which or how fails. |
   | L7 | what.md | Scope says what the first version includes. If the pitch mixes the first version with later ideas without saying which is which, this fails. |
   | L8 | L2 to L7 | None of these points is marked `To confirm` or `To confirm (not in the pitch)`, and none rests only on a vague word ("etc.", "des choses comme ça"). |

   `how.md` may hold no build idea at all: that alone never fails the check.

   If any criterion fails: **write nothing** (no file, no folder, no metadata change) and run no search. Verdict `not-ready`. Each failure becomes one `MISSING` line: the file to change and a question the user can answer, specific to this project (not "L5 fails"). The report is then the verdict block alone. Then stop.
2. **Derive the research questions.** From the three files extract:
   - one **category** per capability in `what.md` scope;
   - one question per **idea** and per **open question** in `how.md` that names or needs a tool, platform or concept (a tool or concept the user named, such as "LLM Wiki", is checked, not assumed);
   - the **constraints** in `why.md` and `what.md` (non-goals, accepted limits, free or personal-use tooling, and so on), and for a feature, those of the project docs too.
   Write the categories and questions at the top of the output before searching. Add a `similar projects` category and, if `how.md` names a platform or service, a `platform behavior` category.
3. **Search, time-boxed.** About 3 to 5 searches per category, 25 in total at most. Prefer primary sources: the project's repository, its official documentation, its latest release. Check the current state of every tool (last release or commit, license, whether it is maintained). Do not rely on memory for any tool's current status.
4. **Fill the template.** One table per category, one row per tool. Every row has a link, a fit statement tied to our needs, and a verdict (`use`, `maybe`, `skip`) with a reason. Record dates.
5. **Decide.** Write the "Decision for v1" section: what we keep, in what order we would integrate it, what we drop. Every kept tool is traceable to a scope item in `what.md`.
6. **Flag gaps.** Say plainly where nothing suitable was found, and which questions remain unanswered by research (they need a prototype).
7. **Check.** Re-read the output against `quality.md`, fix failures, then stop.
8. **Metadata.** In the target's metadata file, set `status: researched` if it is `idea`; never lower it. If `docs/project.yaml` is missing, create it (`name`, `status`, `created` today), with `status: designed` if `docs/architecture.md` exists, `researched` otherwise. A missing `feature.yaml` is reported, not created.
   `done` means `landscape.md` is written and passes `quality.md`. If the run is interrupted before that, end without a verdict block.
9. **Report.** Give the headline of the decision in a few lines and list the changes you suggest to `what.md` or `how.md`. **Do not edit those two files yourself**; propose the changes and let the user decide. End with the verdict block.

## Verdict block

The report always ends with this block, exactly:

```
STEP: landscape-research
STATUS: done | skipped | not-ready
OUTPUT: <base>/research/landscape.md
MISSING:
- <file>: <question the user can answer>
```

`MISSING` appears only with `not-ready`.

## Rules

- Output language is English, whatever the language of the foundation documents.
- Keep it synthetic: a reader should get the decision from the first screen. Cut anything that does not change what goes into the prototype.
- Every claim about a tool is sourced by a link in the same row. Unverifiable claims are marked `unverified`.
- Do not install or run any tool. This is a survey, not a test.
- Quote nothing at length from sources; summarize in your own words.
- A weak foundation is never a reason to guess and search anyway: the entry check decides, and a guessed scope wastes the search budget on the wrong categories.

## Tests

To re-run the tests, ask a subagent to apply this skill to a fixture in a temporary folder, compare with the fixture's checks, then delete the folder. The chain fixtures are in `../init-project/tests/` (stops here, `not-ready`) and `../architecture-draft/tests/` (`skipped` here).
