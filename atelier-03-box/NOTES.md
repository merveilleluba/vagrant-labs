# Atelier 03 - Gestion des box

## Commandes
| Commande | Ce qu'elle fait |
|---|---|
| vagrant box list | Liste les box présentes dans le cache Vagrant (nom, provider, version, architecture) |
| vagrant box add <nom> --provider virtualbox | Télécharge une box depuis le catalogue dans le cache, pour le provider VirtualBox |
| vagrant box add <nom> --box-version <v> | Télécharge une version précise d'une box (utile quand la dernière renvoie une erreur) |
| vagrant box repackage <nom> <provider> <version> | Exporte une box du cache en fichier package.box dans le dossier courant (sauvegarde) |
| vagrant box add --name <nom> <fichier.box> | Ajoute une box au cache à partir d'un fichier local, sans Internet (restauration) |
| vagrant box outdated --global | Vérifie si des versions plus récentes de mes box existent dans le catalogue |
| vagrant box remove <nom> | Supprime une box du cache |


## Mes box (téléchargées le 27/12/2026)
| Box | Version | Usage |
|---|---|---|
| ubuntu/jammy64 | 20241002.0.0 | Ubuntu 22.04, dernière box officielle Canonical |
| bento/ubuntu-24.04 | 202510.26.0 | Ubuntu 24.04 |
| bento/debian-12 | 202510.26.0 | Debian 12 |
| bento/rockylinux-9 | 202510.26.0 | Rocky Linux 9 (famille Red Hat) |
| gusztavvargadr/windows-server-2022-standard | 2601.0.0 | Windows Server 2022 (évaluation) |

## Fermeture de HCP Vagrant (31/12/2026)
- Ce qui change : le catalogue public de box ferme. Après le 31/12/2026,
  "vagrant box add <nom>" ne pourra plus télécharger les box depuis le catalogue.
  Le logiciel Vagrant continue de fonctionner. Canonical ne publie plus de box
  officielle depuis Ubuntu 24.04.
- Ce que j'ai fait : téléchargé toutes les box utiles avant la fermeture, puis
  exporté chacune en fichier .box dans C:\vagrant-boxes avec "vagrant box repackage".
- Erreur 404 sur Windows Server 2607.0.0 : la fiche existait, mais le fichier n'était
  plus hébergé. Solution = télécharger la version précédente avec --box-version 2601.0.0.

## Test de restauration
- Commandes : vagrant box remove bento/debian-12, puis
  vagrant box add --name bento/debian-12 C:\vagrant-boxes\bento-debian-12.box
- Résultat : (à compléter : la box revient-elle ? quelle version ? la VM démarre-t-elle ?)
- À retenir : une box ajoutée depuis un fichier affiche la version 0.