#!/bin/bash
# Script de exemplo para instalar Certbot e obter certificado (Debian/Ubuntu, nginx)

if [ "$EUID" -ne 0 ]; then
  echo "Execute como root: sudo ./setup_ssl.sh"
  exit 1
fi

DOMAIN="cuidadoradanialves.com.br"
WWW="www.cuidadoradanialves.com.br"

apt update
apt install -y software-properties-common
add-apt-repository universe -y
apt update
apt install -y certbot python3-certbot-nginx

# Ajuste nginx para ter server_name configurado antes de rodar
certbot --nginx -d "$DOMAIN" -d "$WWW" --non-interactive --agree-tos -m "danielecuidadaradtna@gmail.com"

# Teste de renovação
certbot renew --dry-run

echo "Instalação concluída. Verifique logs do certbot para erros."