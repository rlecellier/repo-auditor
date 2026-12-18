# Comment construire create-unsafe-test-repo

> Statut : idée. Seulement les idées de réalisation données dans le pitch ; rien n'est encore conçu.
>
> Réponses proposées aux questions ouvertes : voir [decisions.md](decisions.md).

## Idées du pitch

- Passer par le processus de réflexion (ce skill `init-feature-idea`) avant de construire, plutôt que de repartir du skill existant.
- Le skill va lui-même sur GitHub pour créer le dépôt. unverified : le skill existant `create-test-repository` note qu'une session ne peut généralement pas créer de dépôt (l'API GitHub refuse).
- Préfixe commun des dépôts : `unsafe-repo-`, suivi d'un petit nom.

## Questions ouvertes

- Comment choisir, pour chaque défaut, un marqueur sûr que l'audit détecte quand même ? (cœur du sujet selon l'utilisateur)
- Le skill peut-il vraiment créer le dépôt GitHub lui-même, avec quels droits ? unverified
- Le nom (`unsafe-repo-<petit nom>`) est-il choisi par le skill ou par l'utilisateur ? To confirm
