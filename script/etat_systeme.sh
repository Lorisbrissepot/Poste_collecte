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
echo "()"
echo "(whoami)"
echo "(date)"
echo "()"

echo "---Système---" >> "$fichier"


echo "---Ressources---" >> "$fichier"


echo "---Réseau---" >> "$fichier"


echo "---Connectivité---" >> "$fichier"


echo "---Processus---" >> "$fichier"

