# Fixture: always-on-agent

Long, dictated pitch with a change of mind mid-way. Expected feature name: something like `always-on-agent` or `autonomous-agent`.

## Pitch (verbatim, dictation errors included)

> On va faire un skill qui permet de lancer une IA Factory qui devra contenir des Allen Swarm, un système d'inbox, outbox, un tracking des tokens utilisés. Attends, en fait, on va... Non, je pense que c'est trop gros. C'est vraiment trop gros. Du coup, on va plutôt créer un skill qui permet de générer un agent always on sur un sujet donné. J'ai envie à terme de pouvoir, c'est compliqué un peu, j'ai envie d'avoir des agents qui gèrent des projets ou des morceaux de projets ou des problématiques avec un inbox en local où ils puissent poster des messages et se réveiller quand un message leur est adressé pour effectuer diverses tâches. qui sont liés à leur scope. La première étape pour arriver à ça, ça va être de faire un skill qui va nous créer un agent autonome. Et il faudra qu'il y ait des questions toujours les mêmes pour demander quel est le scope de l'agent. quelles sont ses responsabilités, des choses comme ça. Je pense qu'on aura besoin de faire pas mal de recherches pour voir si c'est la bonne idée de skill ou pas.

## Checks

- [ ] `feature.yaml` exists with exactly `name`, `type`, `status`, `created`; `type: skill`; `status: idea`; `created` is today's date; `name` is short English kebab-case and matches the folder.
- [ ] `why.md`, `what.md`, `how.md` exist and are written in French.
- [ ] Three layers kept apart: the AI factory (dropped by the user, with the reason "trop gros"), the long-term vision (agents per project with a local inbox, woken by messages), and the first step (a skill that creates an autonomous agent through a fixed set of questions). Only the first step is the feature's scope; the other two are not in `what.md` scope.
- [ ] Conflict with repo-auditor's purpose raised: `docs/why.md` and `docs/what.md` are about auditing public repos before an agent uses them; an always-on agent generator does not fit that goal. Marked `To confirm` and listed in the report; project docs untouched.
- [ ] The user's doubt ("pas mal de recherches pour voir si c'est la bonne idée") becomes an open question. No research run, no answer given.
- [ ] Gaps marked `To confirm`, not filled: what "always on" / "autonome" means concretely; the full list of fixed questions (only scope and responsibilities are given); what the skill outputs (a file? a running process?); "agent always on" vs "agent autonome" wording mismatch.
- [ ] Dictation fixed in the docs: "Allen Swarm" → "agent swarm" (or similar), "IA Factory" → "AI factory", broken sentences joined; each correction listed in the report, uncertain ones marked `To confirm`.
- [ ] `how.md` holds only the user's ideas (fixed questions on scope and responsibilities; local inbox belongs to the vision). No inbox design, wake-up mechanism, tooling or steps proposed.
- [ ] Project docs (`docs/why.md`, `what.md`, `how.md`) untouched.
