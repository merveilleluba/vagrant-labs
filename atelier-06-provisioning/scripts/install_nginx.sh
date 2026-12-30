#!/usr/bin/env bash
# Installe Nginx et lui fait servir le dossier partage /srv/site
set -euo pipefail

echo "==> Mise a jour de la liste des paquets"
apt-get update -qq

echo "==> Installation de Nginx"
DEBIAN_FRONTEND=noninteractive apt-get install -y -qq nginx

echo "==> Nginx sert le dossier partage /srv/site"
sed -i 's|root /var/www/html;|root /srv/site;|' /etc/nginx/sites-available/default

echo "==> Desactivation de sendfile (bug connu avec les dossiers partages VirtualBox)"
sed -i 's|sendfile on;|sendfile off;|' /etc/nginx/nginx.conf

echo "==> Verification de la configuration et redemarrage"
nginx -t
systemctl enable nginx
systemctl restart nginx

echo "==> Installation d'outils utiles"
DEBIAN_FRONTEND=noninteractive apt-get install -y -qq tree htop

echo "==> Termine : $(hostname) sert /srv/site"