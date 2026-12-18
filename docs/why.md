# Pourquoi ce dépôt

## Le problème

Un agent de code est de plus en plus amené à aller chercher lui-même des ressources externes : un skill, un outil en ligne de commande, un serveur MCP, une bibliothèque. Ces ressources vivent dans des dépôts publics que personne n'a relus.

Utiliser un tel dépôt revient à exécuter du code tiers, et souvent avec les droits de l'agent : accès aux fichiers, au réseau, aux secrets de la machine. Un skill est en plus du texte que l'agent suit comme une instruction, ce qui ouvre la porte à l'injection de prompt.

Aujourd'hui, la vérification se fait à la main ou pas du tout. Si l'on veut des agents autonomes, il faut que la vérification le soit aussi, sans pour autant tourner sur la machine que l'on cherche à protéger.

## Pourquoi un environnement jetable

Une VM GitHub Actions est créée pour un job puis détruite. Elle ne contient ni nos fichiers personnels, ni notre infrastructure, ni d'autres secrets que ceux qu'on y injecte volontairement. Si l'analyse tourne mal, la perte est limitée à cette VM.

## Pourquoi pas un fork du dépôt cible

L'idée de départ était de forker le dépôt public chez soi et d'y lancer l'audit. Cette approche pose trois problèmes :

- **Les secrets ne sont pas copiés dans un fork.** Il faudrait réinjecter le token à chaque fork.
- **Les Actions sont désactivées par défaut sur un fork.** Il faudrait les réactiver à chaque fois.
- **Un fork embarque les workflows du dépôt cible.** Ils pourraient s'exécuter chez nous, à côté de nos secrets, ce qui est l'inverse de l'objectif.

D'où le choix d'**un seul dépôt auditeur**, dont les workflows sont les nôtres, et qui ne fait que lire le code cible.

## Pourquoi mélanger scanners et LLM

- Les scanners (secrets, motifs de code dangereux, vulnérabilités connues) sont déterministes, rapides, et ne se laissent pas convaincre par un commentaire dans le code.
- Un LLM repère ce que les règles ne voient pas : une intention douteuse, un script d'installation étrange, un skill qui demande de contourner les protections. Mais il peut être trompé par le contenu qu'il lit.

On combine donc les deux, et un verdict ne repose jamais sur le LLM seul.

## Pourquoi auditer un commit précis

Un dépôt peut changer après l'audit. Valider une branche ne valide rien. On audite un SHA, et l'agent n'utilise que ce SHA.

## Pourquoi un abonnement Claude

Pour un usage personnel, cela évite d'ouvrir et de facturer un compte API à part. L'action officielle `claude-code-action` accepte un token d'abonnement (`CLAUDE_CODE_OAUTH_TOKEN`). Ce token est lié à une personne, ce qui limite l'usage à un cadre individuel. Pour un usage partagé ou en équipe, une clé API serait préférable.

## Ce que l'on accepte comme limite

Aucun audit automatique ne prouve qu'un dépôt est sûr. L'objectif est de filtrer les cas évidents et les motifs connus, de rendre l'agent moins naïf, et de laisser une trace lisible de ce qui a été vérifié. Un verdict favorable veut dire « rien de détecté sur ce commit », pas « sûr ».
