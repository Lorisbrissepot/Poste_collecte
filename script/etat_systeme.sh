#!/bin/bash

read -r -p "Veuillez entrer un dossier de destination: " dossier
# On lit le dossier de destination proposer et on le range dans la variable dossier

ls $(dossier) #Lance une requête pour voir si le dossier existe
test=$(?) #Récupère le résultat de la requete (réeussi ou non)

if [ "$test" -ne 0 ]; then #Si le test echoue alors on envoie un message d'erreur
echo "ERREUR : ce dossier n'existe pas."
echo "$test" #Renvoie le résultat

else #Sinon
echo "$test" #Renvoie le résultat
fichier="etat_$(date +%Y%m%d_%H%M%S)_.txt" #On donne a la variable fichier le nom du future dossier
touch $(fichier) #On creer un fichier txt du nom contenue dans la variable fichier
echo "$(pwd)/$fichier" #affiche le chemin vers le nouveau dossier

# Le rapport

echo "===RAPPORT DU $(date +%Y%m%d_%H%M%S) ===" > "$fichier"
echo -e "\n" >> "$fichier" #Saute une ligne vide


echo "---Identification---" >> "$fichier"
echo "$(hostname)" >> "$fichier" #écrit le nom du host dans le fichier
echo "$(whoami)" >> "$fichier" #écrit le nom de l'utilisateur dans le fichier
echo "$(date)" >> "$fichier" #écrit la date dans le fichier
echo "$(uname -a)" >> "$fichier" #écrit l'architecture du host dans le fichier
echo -e "\n" >> "$fichier"


echo "---Système---" >> "$fichier"
echo "$(uname -r)" >> "$fichier" #écrit la version du noyau dans le fichier
echo "$(uptime -p)" >> "$fichier" #écrit le temps de fonctionnement dans le fichier
echo -e "\n" >> "$fichier"


echo "---Ressources---" >> "$fichier"
echo "$(df -h /)" >> "$fichier" #écrit l'espace du disque dans le fichier
echo "$(free -h)" >> "$fichier" #écrit l'espace libre dans le fichier
echo -e "\n" >> "$fichier"


echo "---Réseau---" >> "$fichier"
IP_passerelle=$(ip route | grep default | cut -d " " -f3) #recupère uniquement l'adresse de la passerelle
echo "${IP_passerelle}" >> "$fichier" #écrit l'adresse IP de la passerelle dans le fichier
echo "$(ip route)" >> "$fichier"  #écrit l'adresse ip dans le fichiers
echo "$(cat /etc/resolv.conf)" >> "$fichier" #écrit l'IP du serveur DNS dans le fichier
echo -e "\n" >> "$fichier"


echo "---Connectivité---" >> "$fichier"
ping -c 4 $(IP_passerelle) > /dev/null 2>&1 #test la connection a la passerelle
test_passerelle=$(?) #enregistre la réponse dans la variable
if [ "$test_passerelle" -ne 0 ]; then #Si le test échoue affiche le message de test échouer
echo "Test passerelle échouer" >> "$fichier"
else #Sinon affiche que le test est réusi
echo "Test passerelle Validé"  >> "$fichier"
fi

ping -c 4 1.1.1.1 > /dev/null 2>&1 #test la connection internet
test_internet=$(?) #enregistre la réponse dans la variable
if [ "$test_internet" -ne 0 ]; then #Si le test échoue affiche le message de test échouer
echo "Test internet échouer" >> "$fichier"
else #Sinon affiche que le test est réusi
echo "Test internet Validé"  >> "$fichier"
fi

ping -c 4 google.fr > /dev/null 2>&1 #test la connection au DNS
test_dns=$(?) #enregistre la réponse dans la variable
if [ "$test_dns" -ne 0 ]; then #Si le test échoue affiche le message de test échouer
    echo "Test DNS échoué" >> "$fichier"
else #Sinon affiche que le test est réusi
    echo "Test DNS Validé" >> "$fichier"
fi
echo -e "\n" >> "$fichier"


echo "---Processus---" >> "$fichier"
ps aux --sort=-%mem | head -n5 >> "$fichier" #trie les processus dans l'ordre de consommation et resort les 5 plus gourmand


fi #fin de la condition

