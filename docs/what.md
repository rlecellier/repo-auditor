# Ce que l'on veut réaliser

## Objectif

Fournir à un agent un moyen simple et automatique de faire auditer un dépôt GitHub public avant de s'en servir, et d'obtenir un verdict exploitable.

## Cas d'usage principal

Un agent a besoin d'un skill, d'un outil ou d'une bibliothèque hébergé dans un dépôt public. Avant tout clonage ou installation sur la machine de travail :

1. il demande un audit du dépôt à un commit donné ;
2. il attend le verdict ;
3. s'il est favorable, il utilise exactement ce commit ; sinon, il s'arrête et signale le problème.

## Entrées

| Entrée | Description |
| --- | --- |
| `repo_url` | URL du dépôt public à auditer (github.com uniquement au départ) |
| `ref` | Branche, tag ou commit demandé |
| `profile` | Type de ressource : `skill`, `outil-cli`, `bibliotheque`, `mcp`. Il adapte ce que l'audit cherche |

Le workflow résout `ref` en SHA complet et travaille uniquement sur ce SHA.

## Sorties

- **Un verdict** : `ok`, `a-verifier` ou `refuse`.
- **Le SHA audité**, pour que l'agent utilise exactement cette version.
- **Un rapport lisible** : constats, gravité, fichiers concernés, et ce qui n'a pas pu être vérifié.
- **Les résultats bruts des scanners**, en artefacts du run.

L'agent lit le verdict et le SHA dans `verdict.json`, artefact du run (ou dans la ligne `VERDICT_JSON` du journal). Le rapport lisible est aussi un artefact du run : l'agent le lit, et le transmet à l'humain quand il s'arrête et signale le problème.

## Ce que l'audit doit chercher

Première version : tout ce qui suit, sur des dépôts publics github.com (voir les non-objectifs pour ce qui en est exclu).

- Secrets en clair et fichiers sensibles.
- Scripts d'installation ou de build qui téléchargent et exécutent du code (`curl | sh`, hooks `postinstall`, etc.).
- Code obfusqué ou encodé, accès réseau injustifié, collecte ou envoi de données.
- Pour un skill ou un fichier d'instructions : consignes qui demandent de désactiver des protections, d'ignorer des règles, d'exfiltrer des données, ou qui contiennent du texte caché.
- Dépendances avec vulnérabilités connues ou noms suspects.
- Workflows CI du dépôt cible qui manipulent des secrets de manière risquée.

## Non-objectifs

- Exécuter le code cible, même pour le tester.
- Garantir l'absence de vulnérabilité.
- Auditer des dépôts privés ou des gros monorepos (hors périmètre de la première version).
- Surveiller dans la durée un dépôt déjà validé.
- Servir plusieurs utilisateurs avec un seul token d'abonnement.

## Critères de réussite

- Un agent peut lancer un audit et récupérer le verdict sans intervention humaine.
- Le code cible n'est jamais exécuté pendant l'audit.
- Un dépôt volontairement piégé (secret factice, script `curl | sh`, consigne d'injection dans un skill) est signalé.
- Un dépôt sain connu n'est pas bloqué sans raison.
- Le verdict est lié à un SHA et reste traçable.
