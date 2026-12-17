# Atelier 01 - Installation

## Commandes
- vagrant version : verifier l'installation
- vagrant -h : aide generale
- vagrant list-commands : toutes les commandes

## Problemes rencontres
1. "Box 'base' could not be found" : vagrant init sans nom de box met "base".
   Solution : vagrant init -m ubuntu/jammy64
2. Autocompletion : n'existe pas pour PowerShell.
   Solution : PSReadLine mis a jour + PredictionSource History dans $PROFILE.
