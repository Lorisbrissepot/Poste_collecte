#GUIDE D'INSTALLATION

1. Préparer la carte SD
- Insérer la carde SD dans le PC
- Lancer Raspberry Pi Imager
- choisir le modèle de carte
- choisir le système d'exploitation "Raspberry Pi OS"
- choississez la carte SD pour stockage
- Faire "Suivant" puis "modifier les réglages"

Dans générale:
- choisir un nom d'hote, creer un utilisateur et choississé un mot de passe
- entrer le SSID (si non reliez par un cable), le mot de passe et le pays
- choississez le réseaux horaire europe/paris et le clavier fr
Dans service :
- cocher "activer ssh" et "utiliser l'authentification par mot de passe"

- enregistrer le tout

2. Premier démarrage

- Insérez la carte SD dans le Raspberry Pi.
- Reliez le Raspberry Pi au réseau
- Branchez l’alimentation.
- Attendre une à deux minutes le démarrage du système.

3. Connexion au Raspberry
- dans un terminal powershell taper "ssh projet-2@projet-2.local"
- Rentrer le mot de passe (password)

4. Connexion en ssh 

- copier la clé publique de votre ordinateur dans le fichier "authorized_key"
- les prochaines connexions ne demanderons plus de mot de passe

5. Clone du Script
- Installer git ave -> "sudo apt install -y git"
- cloner le projet via github
- le rendre exécutable
- creer le dossier "rapports_systeme"
- lancer le script en choisissant "rapports_systeme" comme dossier de destination pour les rapport générer.

