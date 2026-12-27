# Atelier 02 - Cycle de vie d'une VM

## Commandes
| Commande | Ce qu'elle fait | État après |
|---|---|---|
| vagrant up | Crée et lance la VM | running |
| vagrant status | Vérifie l'état de la VM | |
| vagrant ssh | Pour se connecter à distance sur la VM | |
| vagrant halt | Arrete la VM | poweroff |
| vagrant suspend | Sauvegarde, mets en pause la VM | saved |
| vagrant resume | Remet en marche la VM | running |
| vagrant global-status | Voir l'état de tous les VM faites avec vagrant | |
| vagrant destroy -f | Arrete puis supprime la VM | not created |

## Observé dans la VM
- Utilisateur : vagrant
- IP NAT : ip de la VM
- Port SSH côté Windows : 2222
- Dossier partagé : /vagrant (= dossier contenant le Vagrantfile sur windows)

## Erreur testée
- "A Vagrant environment or target machine is required" : erreur observer parce qu'on se trouvait en dehors du dossier contenant le Vagrantfile

