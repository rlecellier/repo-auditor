# repo-auditor

Auditer un dépôt GitHub public **avant** de l'utiliser comme skill, outil ou dépendance d'un agent, dans un environnement jetable.

> **Statut : prototype.** Le workflow tourne de bout en bout pour la récupération sans exécution et le scan des secrets, avec un verdict partiel. Les autres scanners et la revue par Claude restent à faire.

## En une phrase

Un agent (par exemple Claude Code) a besoin d'un dépôt public. Au lieu de le cloner et de l'exécuter directement, il déclenche un workflow GitHub Actions de ce dépôt, qui analyse le code cible dans une VM éphémère et rend un verdict sur un **commit précis**. L'agent n'utilise le dépôt cible que si ce verdict est favorable.

## Principe

1. Un agent demande l'audit d'un dépôt (`url` + `sha`) via `gh workflow run`.
2. Le workflow clone la cible **sans jamais exécuter son code**.
3. Des scanners déterministes passent d'abord (secrets, motifs dangereux, vulnérabilités connues).
4. Claude relit le code en **lecture seule** et produit un rapport.
5. Un verdict est publié. L'agent n'utilise que le SHA audité.

## Ce que ce n'est pas

- Ce n'est pas une garantie de sécurité. Un audit réduit le risque, il ne le supprime pas.
- Ce n'est pas un sandbox d'exécution : le code cible est lu, pas lancé.
- Ce n'est pas un fork automatique du dépôt cible (voir [pourquoi](docs/why.md)).

## Documentation

| Document | Contenu |
| --- | --- |
| [docs/why.md](docs/why.md) | Pourquoi ce dépôt existe : le problème et les raisons des choix |
| [docs/what.md](docs/what.md) | Ce que l'on veut réaliser : périmètre, entrées, sorties, non-objectifs |
| [docs/how.md](docs/how.md) | Comment le faire : idées de départ et questions ouvertes |
| [docs/architecture.md](docs/architecture.md) | Architecture : workflow, authentification, verdict, mesures de sécurité |
| [docs/research/landscape.md](docs/research/landscape.md) | Panorama des outils et décision pour la v1 |

## Prérequis prévus

- Un compte GitHub avec les Actions activées sur ce dépôt.
- Un abonnement Claude (Pro, Max ou supérieur) pour générer un token avec `claude setup-token`, stocké dans le secret `CLAUDE_CODE_OAUTH_TOKEN`. Une clé API fonctionne aussi.
- La CLI `gh` côté agent, pour déclencher et suivre les audits.

## Limites connues

- Un LLM qui lit du code non fiable peut être manipulé par ce code (injection de prompt). C'est pourquoi les scanners déterministes passent en premier et le verdict n'est jamais un simple feu vert d'un modèle.
- Le token d'abonnement est personnel : l'usage prévu est celui d'une seule personne.
- Un audit vaut pour un commit donné. Une nouvelle version demande un nouvel audit.
