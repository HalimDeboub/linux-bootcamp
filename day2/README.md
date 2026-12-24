# Jour 2 — Utilisateurs, Groupes, Permissions, APT & LAMP

## Lab Pratique : Audit `/etc/shadow` & Politique `chage`
1. Tester l'accès normal : `cat /etc/shadow` (doit échouer) et `ls -l /etc/shadow`.
2. Créer un utilisateur test `stagiaire` : `sudo useradd -m stagiaire && sudo passwd stagiaire`.
3. Inspecter son état : `sudo chage -l stagiaire`.
4. Imposer expiration 60j, min 5j, alerte 10j : `sudo chage -M 60 -m 5 -W 10 stagiaire`.
5. Forcer le changement à la prochaine connexion : `sudo chage -d 0 stagiaire`.
6. Verrouiller / déverrouiller : `sudo passwd -l stagiaire` puis `sudo passwd -u stagiaire`.

## Labo 1 : Créer Utilisateurs, Groupes & Dossier Partagé (`setgid 2770`)
1. Créer le groupe `devteam` (`sudo groupadd devteam`) et les utilisateurs `alice` et `bob` (`sudo adduser alice`, `sudo adduser bob`).
2. Ajouter `alice` et `bob` à `devteam` (`sudo usermod -aG devteam alice`, `sudo usermod -aG devteam bob`).
3. Créer `/srv/project` : `sudo mkdir -p /srv/project`, `sudo chown root:devteam /srv/project`, `sudo chmod 2770 /srv/project`.
4. Tester la collaboration : créer `/srv/project/app.txt` avec `alice` et `/srv/project/config.txt` avec `bob` (`sudo -u alice touch /srv/project/app.txt`).
5. Protéger `/home/alice/secret.txt` avec `chmod 600`.

## Labo 2 : Installer & Supprimer des Paquets (APT)
1. `sudo apt-get update`
2. `sudo apt-get install -y tree`
3. Vérifier : `tree ~/company` et `dpkg -l | grep tree`
4. Purger : `sudo apt-get purge -y tree`

## Fichier fourni
- `day2/backup_home.sh` : Script de sauvegarde `/home` utilisé au Jour 3 (Labo 5 Cron).
