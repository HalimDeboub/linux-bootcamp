# Jour 4 — Journaux, Réseau, OpenSSH & Pare-feu UFW

## Labo 1 : Inspecter la Configuration Réseau
1. Exécuter `ip addr` et `ip route`.
2. Tester la connectivité : `ping -c 3 8.8.8.8`.
3. Tester le DNS : `dig ubuntu.com +short`.
4. Lister les ports en écoute : `ss -tulpn`.

## Labo 2 : Configurer le Serveur OpenSSH
1. Installer : `sudo apt-get update && sudo apt-get install -y openssh-server`
2. Activer & démarrer : `sudo systemctl enable --now ssh`
3. Se connecter depuis une autre machine/VM : `ssh student@<IP_VM>`

## Labo 3 : Authentification par Clé SSH (Ed25519)
1. Générer la clé : `ssh-keygen -t ed25519 -C "bootcamp-lab"`
2. Copier la clé : `ssh-copy-id student@<IP_VM>`
3. Tester la connexion sans mot de passe : `ssh student@<IP_VM>`

## Labo 4 : Configurer le Pare-feu UFW
1. Autoriser SSH **avant** d'activer : `sudo ufw allow OpenSSH`
2. Autoriser HTTP/HTTPS : `sudo ufw allow 80/tcp && sudo ufw allow 443/tcp`
3. Activer : `sudo ufw enable`
4. Vérifier : `sudo ufw status verbose`

## Labo 5 : Inspecter les Ports en Écoute
1. Exécuter `sudo ss -tulpn`.
2. Identifier le processus sur le port `22` (`sshd`).
3. Vérifier que le port `3306` (MySQL/MariaDB) n'est **pas** exposé publiquement.
