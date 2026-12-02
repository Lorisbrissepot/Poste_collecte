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

fi

echo "$test"



# Le rapport

echo "===RAPPORT DU $(date +%Y%m%d_%H%M%S) ===" > "$fichier"

echo "---Identification---" >> "$fichier"
echo "$(hostname)" >> "$fichier"
echo "$(whoami)" >> "$fichier"
echo "$(date)" >> "$fichier"
echo "$(uname -a)" >> "$fichier"

echo "---Système---" >> "$fichier"
echo "$(uname -r)" >> "$fichier"
echo "$(uptime -p)" >> "$fichier"

echo "---Ressources---" >> "$fichier"
echo "$(df -h /)" >> "$fichier"
echo "$(free -h)" >> "$fichier"

echo "---Réseau---" >> "$fichier"
echo "$()" >> "$fichier"
echo "$()" >> "$fichier"
echo "$()" >> "$fichier"

echo "---Connectivité---" >> "$fichier"
echo "$()" >> "$fichier"
echo "$()" >> "$fichier"
echo "$()" >> "$fichier"

echo "---Processus---" >> "$fichier"
echo "$()" >> "$fichier"

