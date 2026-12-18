---
name: landscape-research
description: Survey existing tools, standards and similar projects for a project idea and write docs/research/landscape.md (in English) from a template, scoped by docs/why.md, what.md and how.md. Runs init-project-idea first if one of those files is missing. Use before prototyping or when asked for a landscape, tooling or prior-art survey.
---

# Landscape research

Produce one short, decision-oriented document: `docs/research/landscape.md`, written in English, built from `templates/landscape.md`. `quality.md` (same folder as this file) defines what a good output is. Read it before searching and again before finishing.

## Workflow

1. **Check foundations.** Verify that `docs/why.md`, `docs/what.md` and `docs/how.md` all exist and are not thin. If any is missing or thin, invoke the `init-project-idea` skill first, then come back here. Do not research without them: they are the yardstick.
2. **Derive the research questions.** From the three files extract:
   - one **category** per capability in `what.md` scope (what the project must detect, produce or do);
   - the **open questions** in `how.md`;
   - the **constraints** in `why.md` (non-goals, accepted limits, free or personal-use tooling, and so on).
   Write the categories and questions at the top of the output before searching. Add a `similar projects` category and, if `how.md` has open questions about a platform or service, a `platform behavior` category.
3. **Search, time-boxed.** About 3 to 5 searches per category, 25 in total at most. Prefer primary sources: the project's repository, its official documentation, its latest release. Check the current state of every tool (last release or commit, license, whether it is maintained). Do not rely on memory for any tool's current status.
4. **Fill the template.** One table per category, one row per tool. Every row has a link, a fit statement tied to our needs, and a verdict (`use`, `maybe`, `skip`) with a reason. Record dates.
5. **Decide.** Write the "Decision for v1" section: what we keep, in what order we would integrate it, what we drop. Every kept tool is traceable to a scope item in `what.md`.
6. **Flag gaps.** Say plainly where nothing suitable was found, and which `how.md` open questions remain unanswered by research (they need a prototype).
7. **Check.** Re-read the output against `quality.md`, fix failures, then stop.
8. **Report.** Give the headline of the decision in a few lines and list the changes you suggest to `what.md` or `how.md`. **Do not edit those two files yourself**; propose the changes and let the user decide.

## Rules

- Output language is English, whatever the language of the foundation documents.
- Keep it synthetic: a reader should get the decision from the first screen. Cut anything that does not change what goes into the prototype.
- Every claim about a tool is sourced by a link in the same row. Unverifiable claims are marked `unverified`.
- Do not install or run any tool. This is a survey, not a test.
- Quote nothing at length from sources; summarize in your own words.
