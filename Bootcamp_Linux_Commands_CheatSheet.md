# Bootcamp Administration Linux 5 Jours — Fiche Récapitulative des Commandes

> Ubuntu 16.04 LTS (Xenial Xerus) • Édition Formateur Deboub Halim  
> Chaque commande est précédée d'un commentaire explicatif (`# ...`).

---

## Jour 1 : Fondamentaux, Arborescence, CLI, Archives, Nano & Vim

### Système, Mémoire, Disque & Temps

```bash
# Afficher l'utilisateur connecté, le nom de la machine, la version du noyau et la distribution Ubuntu
whoami
hostname
uname -r
lsb_release -a

# Afficher l'heure, la durée d'activité (uptime), format lisible (-p) et date du dernier boot (-s)
uptime
uptime -p
uptime -s

# Mesurer le temps d'exécution d'une commande
time ls -la /etc

# Afficher ou modifier l'heure, le fuseau horaire et la synchronisation NTP
date '+%F %T'
timedatectl status
timedatectl list-timezones | grep -i paris
sudo timedatectl set-timezone Africa/Casablanca
sudo timedatectl set-ntp false
sudo timedatectl set-time '2026-12-11 11:30:00'
sudo timedatectl set-ntp true

# Vérifier l'utilisation réelle de la RAM et du Swap (format lisible -h)
free -h

# Vérifier l'espace disque (-h), le type de système de fichiers (-T) et les Inodes (-i)
df -h
df -hT
df -i
```

### Navigation & Manipulation de Fichiers

```bash
# Afficher le répertoire courant et se déplacer dans l'arborescence
pwd
cd /etc
cd ~

# Lister les fichiers (cachés -a, détaillés -l, tailles lisibles -h) et limiter l'affichage
ls -la
ls -lh /var/log
ls -la | head -n 15

# Afficher l'arborescence d'un dossier sur 1 niveau
tree -L 1 /

# Créer une arborescence complète avec dossiers parents (-p) et des fichiers vides
mkdir -p ~/company/{hr,finance,it}/{docs,scripts}
touch ~/company/it/scripts/deploy.sh ~/company/hr/docs/policy.txt

# Copier (-r pour dossier), déplacer/renommer, supprimer un fichier ou un dossier vide
cp ~/company/hr/docs/policy.txt ~/company/hr/docs/policy_v2.txt
mv ~/company/it/scripts/deploy.sh ~/company/it/scripts/deploy_prod.sh
rm -i ~/company/temp.txt
rmdir ~/company/old

# Inspecter le type d'un fichier et ses métadonnées détaillées (permissions, dates, inodes)
file day1/sample_log.txt
stat day1/sample_log.txt
```

### Lecture, Tri, Recherche & Filtrage (`find` & `grep`)

```bash
# Lire un fichier, compter les lignes, afficher le début/la fin et trier sans doublons
cat /etc/passwd
less /etc/passwd
wc -l /etc/passwd
head -n 5 /etc/passwd
tail -n 5 /etc/passwd
sort /etc/shells | uniq

# Rechercher des fichiers .conf dans /etc en ignorant les erreurs d'accès
find /etc -maxdepth 2 -name "*.conf" 2>/dev/null

# Filtrer avec grep : insensible à la casse (-i), numéros de ligne (-n), compter (-c), inverser (-v), regex (-E), récursif mot exact (-rnw)
grep -in "error" day1/sample_log.txt
grep -c WARN day1/sample_log.txt
grep -E "ERROR|WARN" day1/sample_log.txt | wc -l
grep -v "INFO" day1/sample_log.txt
grep -rnw "/etc/ssh" -e "Port"
```

### Archivage & Éditeurs (Nano & Vim)

```bash
# Créer (-c), lister (-t) et extraire (-x) une archive .tar.gz
tar -czvf backup_docs.tar.gz ~/company/hr/docs/
tar -tf backup_docs.tar.gz
tar -xzvf backup_docs.tar.gz -C /tmp/

# Compresser / décompresser un fichier seul (.gz) ou extraire une archive .zip
gzip notes.txt && gunzip notes.txt.gz
unzip wordpress-5.8.20.zip -d /tmp/

# Ouvrir un fichier dans Nano (Ctrl+O sauver, Ctrl+X quitter, Ctrl+W chercher)
nano day1/messy_config.conf

# Ouvrir un fichier dans Vim (i insérer, Échap normal, :%s/ancien/nouveau/g remplacer, dd supprimer ligne, :wq sauver/quitter, :q! forcer)
vim day1/messy_config.conf
```

---

## Jour 2 : Utilisateurs, Groupes, Permissions, APT & Pile LAMP

### Utilisateurs, Groupes & `sudo`

```bash
# Créer un utilisateur interactivement (recommandé) ou avec options (--disabled-password, --system)
sudo adduser alice
sudo adduser --disabled-password --gecos '' bob
sudo adduser --system --no-create-home svc_backup

# Créer, modifier et supprimer un utilisateur en ligne de commande
sudo useradd -m -s /bin/bash alice
sudo usermod -aG sudo,www-data alice
sudo usermod -L alice
sudo usermod -U alice
sudo userdel -r alice

# Lister les utilisateurs, voir l'UID/GID et les groupes d'un utilisateur
cut -d: -f1 /etc/passwd
id alice
groups alice

# Créer, modifier, inspecter et supprimer un groupe
sudo groupadd devteam
getent group devteam
sudo groupmod -n webteam devteam
sudo groupdel webteam

# Éditer /etc/sudoers en toute sécurité (vérifie la syntaxe avant sauvegarde)
sudo visudo
```

### Sécurité `/etc/shadow` & Politique d'Expiration (`chage`)

```bash
# Vérifier les permissions strictes de /etc/passwd (644) et /etc/shadow (640 root:shadow)
ls -l /etc/passwd /etc/shadow

# Consulter et configurer l'expiration du mot de passe (max 60j, min 5j, alerte 10j, forcer au prochain login)
sudo chage -l stagiaire
sudo chage -M 60 -m 5 -W 10 stagiaire
sudo chage -d 0 stagiaire
sudo chage -E 2027-12-31 stagiaire

# Verrouiller, déverrouiller et vérifier le statut d'un mot de passe
sudo passwd -l stagiaire
sudo passwd -S stagiaire
sudo passwd -u stagiaire
```

### Permissions & `umask`

```bash
# Afficher ou modifier le masque de création par défaut (0022 défaut, 0027 sécurisé, 0077 privé)
umask
umask 0027

# Appliquer des permissions numériques (755 dossiers/scripts, 644 web, 600 secrets, 2770 setgid collaboratif)
chmod 755 script.sh
chmod 644 index.html
chmod 600 /home/alice/secret.txt
chmod +x script.sh
sudo chown root:devteam /srv/project
sudo chmod 2770 /srv/project

# Exécuter une commande en tant qu'un autre utilisateur
sudo -u alice touch /srv/project/app.txt
```

### Gestion des Paquets (APT & `dpkg`) & Pile LAMP

```bash
# Mettre à jour l'index APT, installer, rechercher, lister et purger (avec configs) un paquet
sudo apt-get update
sudo apt-get upgrade
sudo apt-get install -y tree htop
apt-cache search apache2
dpkg -l | grep apache2
sudo apt-get purge -y tree

# Installer un paquet .deb local et réparer les dépendances manquantes
sudo dpkg -i MonPaquet.deb && sudo apt-get install -f

# Installer toute la pile LAMP (Linux, Apache2, MySQL, PHP 7.0) en une commande
sudo apt-get install lamp-server^ -y
php -v && mysql --version && apache2 -v
```

---

## Jour 3 : Processus, Signaux, `systemd` & `cron`

### Processus & Signaux UNIX

```bash
# Lister tous les processus, filtrer par nom, ou afficher l'arbre hiérarchique
ps aux
ps aux | grep apache2
pgrep -a sshd
pidof sshd
pstree

# Surveiller CPU/RAM en temps réel
top
htop

# Envoyer des signaux : -1 (SIGHUP recharger), -15 (SIGTERM arrêt propre), -9 (SIGKILL forcé), -STOP / -CONT
kill -l
kill -1 <PID>
kill -15 <PID>
kill -9 <PID>
kill -STOP <PID>
kill -CONT <PID>
```

### Gestion des Services (`systemd`)

```bash
# Vérifier l'état, démarrer, arrêter, recharger sans coupure, redémarrer et activer au boot
sudo systemctl status ssh
sudo systemctl start ssh
sudo systemctl stop apache2
sudo systemctl reload apache2
sudo systemctl restart apache2
sudo systemctl enable --now ssh

# Recharger la configuration systemd après ajout d'un fichier .service et lister les services en échec
sudo systemctl daemon-reload
systemctl --failed
systemctl list-units --type=service --state=running
```

### Tâches Planifiées (`cron`)

```bash
# Vérifier le service cron, lister et éditer les tâches planifiées
sudo systemctl status cron
sudo crontab -l
sudo crontab -e

# Exemple de ligne crontab : exécuter backup_home.sh toutes les 2 minutes
*/2 * * * * /usr/local/bin/backup_home.sh

# Vérifier l'exécution des tâches cron dans syslog
grep CRON /var/log/syslog | tail -n 10
```

---

## Jour 4 : Journaux, Réseau, OpenSSH & Pare-feu UFW

### Journaux & Supervision

```bash
# Consulter les journaux systemd (50 dernières lignes, par service, ou en temps réel -f)
journalctl -n 50 --no-pager
journalctl -u ssh -f

# Consulter les messages du noyau et l'espace disque par dossier
dmesg | tail -n 20
du -sh /var/log/*
```

### Réseau & Ports

```bash
# Inspecter les interfaces IP, la table de routage, tester la connectivité et le DNS
ip addr
ip route
hostname -I
ping -c 3 8.8.8.8
dig ubuntu.com +short

# Lister tous les ports TCP/UDP en écoute et leurs processus associés
ss -tulpn
```

### OpenSSH & Authentification par Clés

```bash
# Installer, activer et tester la configuration du serveur OpenSSH
sudo apt-get install -y openssh-server
sudo systemctl enable --now ssh
sudo sshd -t

# Générer une paire de clés Ed25519, copier la clé publique sur le serveur et se connecter
ssh-keygen -t ed25519 -C "bootcamp-lab"
ssh-copy-id student@192.168.56.101
ssh student@192.168.56.101
```

### Pare-feu UFW

```bash
# Toujours autoriser OpenSSH AVANT d'activer UFW, puis ouvrir HTTP/HTTPS et vérifier
sudo ufw allow OpenSSH
sudo ufw allow 80/tcp
sudo ufw allow 443/tcp
sudo ufw enable
sudo ufw status verbose
```

---

## Jour 5 : comming soon ......
