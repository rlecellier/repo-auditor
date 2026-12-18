# Pourquoi create-unsafe-test-repo

> Statut : idée. Recueillie à partir du pitch de l'utilisateur ; rien n'est encore conçu.
>
> Réponses proposées aux questions ouvertes : voir [decisions.md](decisions.md).

## Le problème

Pour vérifier que repo-auditor détecte bien un dépôt dangereux, il faut des dépôts de test qui contiennent les défauts que l'audit doit trouver. Un premier skill de création de dépôts de test a été commencé ; l'utilisateur veut reprendre ce processus depuis le début, en passant d'abord par la réflexion sur la feature.

La difficulté, selon l'utilisateur : ces dépôts doivent **attester** que quelque chose va mal (c'est ce que l'audit doit repérer) sans que cela se passe **vraiment** mal. Par exemple, il ne faut pas y mettre une injection de prompt qui serait réellement dangereuse. Il faut bien choisir ce que l'on met comme défaut pour signaler à l'audit que la détection d'un dépôt unsafe a fonctionné. L'utilisateur y voit « quand même un petit danger », d'où le besoin de bien penser ce skill avant de le construire.

## Lien avec le projet

- Le skill existant `create-test-repository` fait déjà des dépôts de test, avec le préfixe `repo-auditor-fixture-` et la règle « un comportement par dépôt ». Le pitch demande un préfixe `unsafe-repo-` et accepte un ou plusieurs défauts par dépôt. To confirm : ce nouveau skill remplace-t-il l'ancien, et que deviennent les dépôts déjà publiés ?
- `docs/what.md`, critères de réussite : « un dépôt volontairement piégé (secret factice, script `curl | sh`, consigne d'injection dans un skill) est signalé ». Le pitch exclut une injection de prompt réellement dangereuse. To confirm : comment tester la détection d'injection sans injection dangereuse ; le critère du projet reste-t-il tel quel ?
- `docs/why.md` et `docs/how.md` : l'audit fait relire le code cible par Claude, et la protection contre l'injection de prompt est une question ouverte du projet. Un dépôt de test qui contiendrait une vraie injection viserait donc l'auditeur lui-même. To confirm : c'est le danger que l'utilisateur pressent (implicite dans le pitch).
- `docs/what.md` vise aussi qu'« un dépôt sain connu n'est pas bloqué ». Le pitch ne parle que de dépôts unsafe. To confirm (not in the pitch) : les dépôts sains de contrôle sont-ils dans ce skill ?

## Questions ouvertes

- Qu'est-ce qu'un défaut « qui atteste sans être dangereux » ? Il faut le préciser pour chaque type de défaut (secret, script de téléchargement, injection de prompt, etc.). To confirm.
- Où passe la limite entre « assez réaliste pour être détecté » et « dangereux » ? To confirm (not in the pitch).
- Ce skill remplace-t-il `create-test-repository` ? To confirm.
- Les dépôts sains de contrôle font-ils partie de ce skill ? To confirm (not in the pitch).
- Le skill lance-t-il l'audit sur le dépôt créé et compare-t-il le résultat attendu ? To confirm (not in the pitch).
