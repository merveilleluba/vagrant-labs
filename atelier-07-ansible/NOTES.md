# Atelier 07 - Provisionnement avec Ansible

## Pourquoi ansible_local
- Ansible ne fonctionne pas nativement sous Windows.
- Avec ansible_local, Ansible est installé DANS la VM, et c'est la VM qui
  exécute le playbook sur elle-même.
- Le playbook reste sur mon PC et arrive dans la VM par le dossier partagé
  /vagrant (atelier 06).
- Ansible est installé par un provisionneur Shell (apt, dépôts Debian),
  puis `ansible.install = false` dit à Vagrant de ne pas le réinstaller.

## Lire un playbook
| Élément | Rôle |
|---|---|
| hosts | La ou les machines cibles où appliquer la config (ici : all = la VM) |
| become | Exécute en root (comme sudo) : plus besoin de passer par /tmp |
| vars | Mes variables (site_titre, site_version) |
| tasks | La liste des états voulus, chacun avec un name lisible |
| module (apt, copy, template, service, lineinfile) | Outil qui sait gérer un type de chose : apt = paquets, copy = fichier, template = fichier avec variables, service = démarrer/activer un service, lineinfile = une ligne dans un fichier |
| notify / handlers | notify déclenche un handler SEULEMENT si la tâche a changé quelque chose. Ici : redémarrer Nginx si nginx.conf est modifié |

## Variables, facts, templates
- Variable : valeur définis dans le playbook (vars:), ex. site_version: 1.
  Je la change à un seul endroit, elle s'applique partout où elle est utilisée.
- Fact (ex. ansible_hostname) : information qu'Ansible collecte TOUT SEUL sur
  la machine au début (TASK [Gathering Facts]) : hostname, OS, version, IP...
  Je ne la définis pas, je la lis.
- Template (.j2) : fichier modèle (format Jinja2) où {{ ... }} est remplacé
  par la valeur des variables et des facts, puis copié sur le serveur.

## PLAY RECAP observés
| Lancement | changed= | Pourquoi |
|---|---|---|
| 1er vagrant up | 5 | Tout vient d'être installé et configuré (paquets, nginx.conf, page, motd + handler) |
| 2e provision sans rien changer | 0 | Tout était déjà dans l'état voulu, Ansible n'a rien touché (idempotence) |
| Après site_version: 2 | 1 | Le contenu de la page générée par le template a changé, seule cette tâche est "changed" |
| Après arrêt manuel de Nginx | 1 | État réel (arrêté) différent de l'état voulu (started) : Ansible a redémarré le service |

## Script Shell vs Ansible
| | Script Shell (atelier 06) | Ansible (atelier 07) |
|---|---|---|
| On décrit | Les COMMANDES à exécuter, dans l'ordre (impératif) | L'ÉTAT voulu du serveur (déclaratif) : "Nginx présent, démarré" |
| Idempotence | À gérer soi-même (if, grep -q...) | Intégrée : chaque module vérifie avant d'agir |
| Fichiers dans /etc | Provisionneur File vers /tmp, puis mv en root | Directement avec become: true |
| Rapport | Logs de commandes, pas de bilan | PLAY RECAP : ok / changed / failed par machine |
| Réparer une panne | Ne vérifie pas l'état, rejoue les commandes | Compare réel et voulu, ne corrige que l'écart |

## Pièges
- YAML : indentation avec des ESPACES uniquement (jamais de tabulation).
  Un décalage d'un espace casse le fichier.