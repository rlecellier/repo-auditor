# Ce que doit faire create-unsafe-test-repo

> Réponses proposées aux questions ouvertes : voir [decisions.md](decisions.md).

## Objectif

Un skill qu'on lance sur un ou plusieurs défauts qu'on s'attend à trouver dans un dépôt audité, et qui crée sur GitHub un dépôt de test contenant ces défauts, sous une forme qui signale le défaut à l'audit sans être réellement dangereuse.

## Cas d'usage principal

1. L'utilisateur lance le skill sur un ou plusieurs défauts attendus.
2. Le skill crée le dépôt sur GitHub, nommé `unsafe-repo-<petit nom>`.
3. La suite (audit, comparaison avec le résultat attendu) : To confirm (not in the pitch).

## Entrées

- Un ou plusieurs défauts que l'audit doit trouver.
- Format de description d'un défaut : To confirm (not in the pitch).

## Sorties

- Un dépôt GitHub au préfixe commun `unsafe-repo-`, suivi d'un petit nom propre à ce dépôt. Qui choisit ce nom : To confirm.
- Visibilité du dépôt (public ou privé) : To confirm (not in the pitch).

## Périmètre

- Accepter un ou plusieurs défauts attendus en entrée.
- Créer le dépôt sur GitHub, avec le préfixe `unsafe-repo-`.
- Y mettre, pour chaque défaut, un contenu qui atteste le défaut auprès de l'audit sans être réellement dangereux.

## Non-objectifs

- Mettre dans le dépôt un contenu réellement dangereux, par exemple une injection de prompt qui fonctionnerait vraiment.

## Critères de réussite

- L'audit détecte que le dépôt est unsafe (« la détection d'un repo unsafe a fonctionné »). To confirm : détection globale ou défaut par défaut ?
- Aucun défaut du dépôt ne fait réellement de mal. To confirm : à qui (l'auditeur, la machine, le compte GitHub) ?
