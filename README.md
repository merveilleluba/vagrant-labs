# vagrant-labs

Apprentissage de **Vagrant** pour automatiser la création et la configuration
d'infrastructures de test, en Infrastructure as Code (VirtualBox, Shell, Ansible).

8 ateliers progressifs, chacun avec son `Vagrantfile`, ses scripts et mes notes
(commandes, observations, erreurs rencontrées et solutions).

## Ateliers

| # | Sujet | Notions clés | Statut |
|---|-------|--------------|--------|
| 01 | [Installation](./atelier-01-installation/) | Vagrant, VirtualBox, box, provider, Vagrantfile | ✅ Fait |
| 02 | [Cycle de vie d'une VM](./atelier-02-cycle-de-vie/) | up, ssh, halt, suspend, resume, destroy, global-status | ✅ Fait |
| 03 | [Gestion des box](./atelier-03-box/) | Cache local, sauvegarde `.box`, restauration hors ligne | ✅ Fait |
| 04 | [Personnalisation du Vagrantfile](./atelier-04-vagrantfile/) | hostname, RAM, CPU, clone lié, `reload` | ✅ Fait |
| 05 | [Réseau](./atelier-05-reseau/) | NAT + redirection de port, host-only, bridge | ✅ Fait |
| 06 | [Dossiers partagés et provisionnement Shell](./atelier-06-provisioning/) | synced_folder, provisionneurs File et Shell, idempotence | ✅ Fait |
| 07 | [Provisionnement avec Ansible](./atelier-07-ansible/) | Playbook, modules, variables, facts, templates, handlers | ✅ Fait |
| 08 | [Multi-machines et boucles](./atelier-08-multi-machines/) | define, boucle Ruby, inventaire, /etc/hosts | ✅ Fait |

## Compétences mises en œuvre

- **Infrastructure as Code** : environnements décrits dans un fichier versionné,
  recréés à l'identique avec `vagrant destroy -f && vagrant up`.
- **Virtualisation** : VirtualBox, box Debian 12, Ubuntu 22.04 / 24.04,
  Rocky Linux 9 et Windows Server 2022, clones liés.
- **Réseau** : NAT et redirection de ports, réseau privé host-only
  (192.168.56.0/24), accès par pont (bridge), résolution de noms entre VM,
  diagnostic de conflit de port (`netstat`, `vagrant port`).
- **Administration Linux** : apt / dnf, systemd, Nginx, droits (root / utilisateur),
  fichiers système (/etc/hosts, /etc/motd).
- **Automatisation** : scripts Bash idempotents (`set -euo pipefail`), Ansible
  en mode `ansible_local` (apt, lineinfile, template Jinja2, copy, service, handlers).
- **Git** : dépôt structuré, `.gitignore` (exclusion de `.vagrant/` et des box),
  `.gitattributes` (fins de ligne LF pour les scripts Linux).

## Structure du dépôt

    vagrant-labs/
    ├── atelier-01-installation/
    ├── atelier-02-cycle-de-vie/
    ├── ...
    ├── atelier-08-multi-machines/
    │   ├── Vagrantfile
    │   └── NOTES.md
    ├── .gitignore
    ├── .gitattributes
    └── README.md

## Lancer un atelier

Prérequis : [VirtualBox](https://www.virtualbox.org/) et
[Vagrant](https://developer.hashicorp.com/vagrant/install).

    cd atelier-07-ansible
    vagrant validate
    vagrant up
    vagrant ssh
    vagrant destroy -f

## Note : fermeture du catalogue de box (31/12/2026)

HashiCorp a fermé HCP Vagrant, le catalogue public de box, le 31 décembre 2026.
Avant la fermeture, j'ai téléchargé les box nécessaires et je les ai exportées
en fichiers `.box` (`vagrant box repackage`). Je les réutilise en local avec
`vagrant box add --name <nom> <fichier.box>`. Les fichiers `.box` ne sont pas
versionnés dans ce dépôt (taille).

## Environnement

- Windows 11, PowerShell, VS Code
- Vagrant 2.4.9, VirtualBox
- Ansible (installé dans les VM, mode `ansible_local`)

## Suite

Projet de mise en situation d'entreprise : **LogiNord**, un environnement de
recette reproductible (load balancer, 2 serveurs web, MariaDB, supervision),
dans un dépôt dédié.