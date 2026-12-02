#!/bin/bash

read -r -p "Veuillez entrer un dossier de destination: " dossier


ls $dossier
test=$?

if [ "$test" -ne 0 ]; then
echo "ERREUR : ce dossier n'existe pas."


else
fichier="etat_$(date +%Y%m%d_%H%M%S)_.txt"
touch $fichier
echo "$(pwd)/$fichier"

# Le rapport

echo "===RAPPORT DU $(date +%Y%m%d_%H%M%S) ===" > "$fichier"
echo -e "\n" >> "$fichier"
echo "---Identification---" >> "$fichier"
echo "$(hostname)" >> "$fichier"
echo "$(whoami)" >> "$fichier"
echo "$(date)" >> "$fichier"
echo "$(uname -a)" >> "$fichier"
echo -e "\n" >> "$fichier"
echo "---Système---" >> "$fichier"
echo "$(uname -r)" >> "$fichier"
echo "$(uptime -p)" >> "$fichier"
echo -e "\n" >> "$fichier"
echo "---Ressources---" >> "$fichier"
echo "$(df -h /)" >> "$fichier"
echo "$(free -h)" >> "$fichier"
echo -e "\n" >> "$fichier"
echo "---Réseau---" >> "$fichier"
echo "$(hostname -I)" >> "$fichier"
echo "$(ip route)" >> "$fichier"
echo "$(cat /etc/resolv.conf)" >> "$fichier"
echo -e "\n" >> "$fichier"
echo "---Connectivité---" >> "$fichier"
echo "$()" >> "$fichier"
echo "$()" >> "$fichier"
echo "$()" >> "$fichier"
echo -e "\n" >> "$fichier"
echo "---Processus---" >> "$fichier"
echo "$()" >> "$fichier"


fi

echo "$test"
