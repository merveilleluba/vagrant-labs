# Atelier 04 - Personnaliser le Vagrantfile

## Mon Vagrantfile
(colle ici ton Vagrantfile final)

## Paramètres
| Paramètre | Où (config.vm ou vb) | Rôle |
|---|---|---|
| config.vm.box | config.vm | l'image de la box |
| config.vm.box_check_update | config.vm | ne pas chercher les màj en ligne |
| config.vm.hostname | config.vm | le nom de la machine |
| vb.name | dans vb | le nom affiché dans VirtualBox |
| vb.memory | dans vb | la memoire RAM en Mo |
| vb.cpus | dans vb | le nombre de processeurs |
| vb.linked_clone | dans vb | utiliser le disque de la box au lieu de copier |

## Commandes
| Commande | Quand l'utiliser |
|---|---|
| vagrant validate | vérifier le contenu de Vagrantfile |
| vagrant reload | après modification de Vagrantfile (etteindre, reconfigurer et réalumer) |
| vagrant ssh -c "commande" | afficher ce qu'on veut sans entrer dans la machine |

## Clone lié (vb.linked_clone = true)
- Vagrant crée une VM maître "(base)" éteinte, importée une seule fois par box.

## Erreur rencontrée
- "Virtualbox" (V majuscule) dans config.vm.provider : bloc ignoré sans erreur,
  la VM garde les valeurs par défaut de la box (2 CPU, ~3 Go).
- vagrant validate n'a pas detecté l'erreur.