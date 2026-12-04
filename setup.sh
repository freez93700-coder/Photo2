#!/bin/bash

GREEN='\033[0;32m'
RED='\033[0;31m'
NC='\033[0m'

echo -e "${GREEN}[+] Début de l'installation pour Debian/Ubuntu...${NC}"

if [ "$EUID" -ne 0 ]; then
  echo -e "${RED}[!] Lance ce script avec sudo (ex: sudo ./setup.sh)${NC}"
  exit 1
fi

# 1. Mise à jour
echo -e "${GREEN}[+] Mise à jour des dépôts...${NC}"
apt-get update -y

# 2. Installation des paquets système
echo -e "${GREEN}[+] Installation de Node.js, npm, curl et fswebcam...${NC}"
apt-get install -y nodejs npm curl fswebcam

# 3. Installation des modules Node.js
echo -e "${GREEN}[+] Installation des modules Node.js (axios, form-data, node-webcam)...${NC}"
cd "$(dirname "$0")"
npm install node-webcam axios form-data

echo -e "${GREEN}[+] Installation terminée avec succès !${NC}"