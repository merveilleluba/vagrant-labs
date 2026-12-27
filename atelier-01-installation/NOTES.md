# Atelier 01 - Installation

## Commandes
- vagrant version : verifier l'installation
- vagrant -h : aide generale
- vagrant list-commands : toutes les commandes

## Problemes rencontres
1. "Box 'base' could not be found" : vagrant init sans nom de box met "base".
   Solution : vagrant init -m ubuntu/jammy64

## Validation
- Box : image d'OS prête à l'emploi, téléchargée depuis le catalogue (ex. ubuntu/jammy64).
- Provider : l'hyperviseur qui fait tourner la VM (VirtualBox chez moi).
- Vagrantfile : fichier de configuration (Ruby) qui décrit la VM. Les commandes lisent
  le Vagrantfile du dossier courant, donc il faut être dans ce dossier.
- vagrant init -m <box> : crée un Vagrantfile minimal.
- vagrant up : crée et démarre la VM.
- vagrant validate : vérifie la syntaxe et les fichiers, sans démarrer la VM.
