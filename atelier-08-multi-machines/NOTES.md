# Atelier 08 - Multi-machines et boucles

## define ou boucle ?
| | define | boucle (1..N).each |
|---|---|---|
| Quand | Machines aux rôles DIFFÉRENTS : box, RAM, IP ou provisionneurs propres à chacune | Machines IDENTIQUES : même box, même config, seuls le nom et l'IP changent |
| Ajouter une machine | Copier un bloc define complet | Changer un seul chiffre : NB_WEB = 3 |
| Usage réel | Front-end + back-end, serveur + pare-feu | Cluster (ex. 4 workers Kubernetes), ferme de serveurs web |

- On peut combiner les deux dans le même Vagrantfile : une boucle pour les
  serveurs web identiques + un define à part pour db (c'est ce que fait l'atelier 08).
- Dans les deux cas, chaque machine a son propre nom (celui du define),
  à utiliser dans les commandes : vagrant ssh web1, vagrant halt db.

## Commandes multi-machines
| Commande | Effet |
|---|---|
| vagrant up | demarre tous les VM |
| vagrant up db | demarre que la VM db |
| vagrant ssh | erreur (multi-VM) |
| vagrant ssh web1 | accede à la VM web1 |
| vagrant halt db | arrete la VM db |
| vagrant destroy web3 -f | supprime que la VM web3 |
| vagrant provision --provision-with hosts | reaprovision le provisionneur hosts, afin que les autres VM sachent le nom de la nouvelle VM cree |

## Résolution des noms
- Avant le provisionneur hosts : 
- Après : 
- Pourquoi web1 ne connaissait pas web3 : 