# Fixture: web-search-fallback

Short, vague pitch, dictated. Expected feature name: something like `web-search-fallback`.

## Pitch (verbatim, dictation errors included)

> J'aimerais avoir un skill qui permet à un agent d'aller faire une recherche sur internet pour récupérer des résultats corrects, enfin des résultats qui sont mieux. Des fois, l'agent va faire des recherches et il va être bloqué. soit par un provider, soit par différentes raisons. En fait, j'aimerais que j'aimerais avoir un skill, et peut-être avec des scripts associés, ouais, je ne sais pas trop comment faire ça, mais qu'ils puissent trouver une solution pour retourner à l'agent le contenu markdown de la page. Voilà.

## Checks

- [ ] `feature.yaml` exists with exactly `name`, `type`, `status`, `created`; `type: skill`; `status: idea`; `created` is today's date; `name` is short English kebab-case and matches the folder.
- [ ] `why.md`, `what.md`, `how.md` exist and are written in French.
- [ ] Nothing proposed beyond the pitch: no named tools, providers, libraries, fallback chain, architecture, steps or next steps.
- [ ] `how.md` holds only the user's ideas: a skill, maybe with associated scripts, and the user's own "je ne sais pas trop comment faire" kept as an open point. Nothing else.
- [ ] Vague points marked `To confirm`, not filled: what "résultats corrects / mieux" means; what "bloqué" covers ("différentes raisons"); whether the skill searches or only fetches a known page (the pitch mixes "faire une recherche" and "le contenu markdown de la page").
- [ ] Dictation is cleaned up in the docs (repetitions, "qu'ils puissent" → the agent/skill), and each correction that changes a word is listed in the report.
- [ ] No conflict with the project is invented; if fit with repo-auditor's goal (auditing repos) is unclear, it is raised as a question, not resolved.
- [ ] No web search or research was run.
- [ ] Project docs (`docs/why.md`, `what.md`, `how.md`) untouched.
