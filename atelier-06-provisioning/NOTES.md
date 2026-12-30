# Atelier 06 - Dossiers partagés et provisionnement Shell

## Structure du projet
atelier-06-provisioning => Vagrantfile
atelier-06-provisioning => config/motd                  # message d'accueil (provisionneur File)
atelier-06-provisioning => scripts/install_nginx.sh     # script d'installtion (provisionneur shell)
atelier-06-provisioning => site/index.html              # site, partagé avec la VM (synced_folder)

## Dossier partagé
- Directive : config.vm.synced_folder "site", "/srv/site"

## Provisionneurs
| Nom | Type | Ce qu'il fait | Pourquoi |
|---|---|---|---|
| motd-copie | file | Copie config/motd vers /tmp/motd | Le provisionneur File copie en tant que "vagrant", qui ne peut pas écrire dans /etc |
| motd-install | shell inline | deplace /tmp/motd vers /etc/motd | Le Shell s'exécute en root, il peut écrire dans /etc |
| nginx | shell path | Exécute scripts/install_nginx.sh | Script complet, plus lisible et réutilisable qu'une commande inline |

- inline : courte commande écrite directement dans le Vagrantfile.
- path :  script dans un fichier séparé, pour plusieurs commandes ou de la logique.
- /etc/motd = "message of the day", affiché à chaque connexion SSH.

## Quand les provisionneurs s'exécutent
| Commande | Provisionne ? | Quand l'utiliser |
|---|---|
| vagrant up (1re fois) | oui | Création de la VM |
| vagrant up (VM déjà créée) | non | Rallume une VM éteinte |
| vagrant reload | non | Changement de RAM, CPU, réseau, dossier partagés |
| vagrant reload --provision | oui | Changement du Vagrantfile et des scripts |
| vagrant provision | oui (tous) | Script modifié, sans redémarrer la VM |
| vagrant provision --provision-with <nom> | oui (un seul) | Rejouer un seul provisionneur, par son nom | 

## Idempotence
- Définition : une tâche idempotente donne le même résultat qu'on la lance
  1 fois ou 10 fois, sans erreur ni doublon (comme un bouton d'ascenseur).

## Pièges
- Fins de ligne CRLF/LF : un script .sh en CRLF (Windows) donne
  "$'\r': command not found" sous Linux. Mettre LF dans VS Code (en bas à droite)
- Permission refusée dans /etc avec le provisionneur File : copier dans /tmp,
  puis deplacer avec un provisionneur Shell (root).
- sendfile et dossiers partagés : Nginx sert une ancienne version
  du fichier, mettre sendfile off.