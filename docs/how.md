# Comment le faire

> Statut : idées de réalisation et questions ouvertes. La conception détaillée est dans [architecture.md](architecture.md), le choix des outils dans [research/landscape.md](research/landscape.md).

## Idées de départ

- Lancer l'audit dans une VM GitHub Actions jetable, créée pour un job puis détruite.
- Un seul dépôt auditeur, qui porte nos workflows et ne fait que lire le code cible ; pas de fork du dépôt cible.
- L'agent déclenche l'audit avec `gh workflow run` et lit le verdict à la fin du run.
- Récupérer le code cible sans jamais l'exécuter : pas d'installation, aucun script du dépôt.
- D'abord des scanners déterministes (secrets, motifs dangereux, vulnérabilités connues), puis une relecture par Claude en lecture seule.
- Utiliser `claude-code-action` avec le token d'abonnement `CLAUDE_CODE_OAUTH_TOKEN`.
- Auditer un SHA précis ; l'agent n'utilise que ce SHA.

## Questions ouvertes

- Quels scanners utiliser pour chaque type de risque ? (tranché dans [research/landscape.md](research/landscape.md))
- Comment obtenir l'avis de Claude sous une forme structurée ?
- Le token d'abonnement fonctionne-t-il en CI avec des outils en lecture seule ?
- Comment empêcher le code lu par Claude de le manipuler (injection de prompt) ? (mesures dans [architecture.md](architecture.md), section 7)
