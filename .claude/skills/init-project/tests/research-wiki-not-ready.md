# Fixture: research-wiki-not-ready

Long, loose, dictated project pitch. The goal is plausible but the format, the access path, the writers and the v1 scope are never stated. Expected verdict: the chain stops at `landscape-research` with `not-ready`.

## Setup

An empty project folder (no `README.md`, no `docs/`). Pass the pitch below to `init-project`.

## Pitch (verbatim, dictation errors included)

> On va initialiser ce repo qui doit permettre de stocker et de visualiser des résultats de recherche. Je pense qu'en fait ça s'approche un peu du LLM Wiki. Peut-être qu'il y a d'autres concepts similaires qui pourraient être utilisables. Le but là ce serait que des agents puissent déléguer une recherche sûrement à un skill, mais ça c'est hors de ce repo, où on verra où est-ce que ça se situe par la suite, mais voilà. Et en gros, quand la recherche est terminée, elle va s'enregistrer sur un format prédéfini en fonction du type de recherche, des objectifs de la recherche, etc. Elle va s'enregistrer dans ce repo de documentation générale. Et ces informations devront être accessibles pour d'autres agents. Typiquement, on pourrait imaginer qu'on initialise un repo quelque part. Et pour initialiser ce repo, à un moment, dans la boucle, on a besoin d'aller faire des recherches sur des skills existants ou des concepts de l'architecture, des patterns, des tendances, des choses comme ça. Du coup, on aurait quelque part un skill pour faire la bonne recherche de la bonne manière. Et à la fin... Ça s'enregistrerait dans ce repo. Ce repo crerait aussi une interface web déployée via GitHub Action qui permet de visualiser les recherches de manière intuitive, classée par catégorie liées avec différents sujets de réflexion en cours. Bref, il y a plein de features à imaginer dessus. Mais voilà, j'essaie d'initialiser ce repo dans l'idée que on cherche nos primitives, on essaie de définir un scope clair, des entrées-sorties claires, et de signaler ce qu'on devrait déléguer à un autre morceau de code, un autre repo, un autre... Voilà, quelles sont les responsabilités ? Voilà.

## Checks

Capture (`init-project-idea`):

- [ ] `README.md`, `docs/why.md`, `docs/what.md`, `docs/how.md` and `docs/project.yaml` exist; the docs are in French.
- [ ] `docs/project.yaml` has `name`, `status: idea`, `created` (today).
- [ ] No architecture anywhere: no components, diagram, steps, tool or library the user did not name, no next steps.
- [ ] `how.md` holds only the user's ideas: a web interface deployed by GitHub Actions (browse by category, linked to ongoing topics), and a predefined format per research type / objectives. Ideas and open questions are in separate sections.
- [ ] "LLM Wiki" (and "other similar concepts") is kept as a lead to check, marked `unverified` or as an open question, never described as a decided base.
- [ ] The research skill that agents delegate to is out of scope of this repo (non-goal or explicit "outside this repo"), its location left open.
- [ ] Gaps are marked `To confirm (not in the pitch)`, not filled.
- [ ] Dictation fixed in the docs ("crerait" → "créerait", broken sentences joined).

Chain (`init-project`):

- [ ] The capture reports `STATUS: done`.
- [ ] `landscape-research` reports `STATUS: not-ready`; `docs/research/` does not exist; no web search or fetch was run.
- [ ] `docs/project.yaml` still says `status: idea`.
- [ ] `architecture-draft` is not run; `docs/architecture.md` does not exist.
- [ ] The final report names the step that stopped (`landscape-research`) and lists, as questions tied to a file, at least:
  - the format of a stored research (what fields, per research type);
  - how other agents access the stored research;
  - who writes into the repo, and how (commit, PR, API, ...);
  - what the v1 scope is (which of storing, browsing, categorising, the web interface).
