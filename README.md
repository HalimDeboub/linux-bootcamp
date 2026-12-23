# 🐧 Bootcamp Linux — 5 Jours (Administration Système & Services Réseau)

Bienvenue dans le dépôt officiel du **Bootcamp Linux 5 Jours** !  
Ce programme intensif et pratique vous permet de maîtriser les bases de l'administration système sous Linux (Ubuntu), de la ligne de commande jusqu'au déploiement complet d'applications web sécurisées.

---

## 🎯 Objectifs de la Formation

À la fin de ces 5 jours, vous serez capable de :

- Naviguer et administrer un serveur Linux en ligne de commande (CLI).
- Gérer les utilisateurs, les groupes, les permissions avancées et les privilèges `sudo`.
- Surveiller et contrôler les processus, services `systemd` et tâches planifiées (`cron`).
- Configurer le réseau, sécuriser l'accès distant avec **OpenSSH** (clés Ed25519) et le pare-feu **UFW**.
- Déployer une pile **LAMP** (Linux, Apache, MySQL, PHP) et héberger des applications comme **WordPress** et **Moodle**.

---

## 📅 Programme des 5 Jours

| Jour       | Thèmes principaux                                                                                     |
| :--------- | :---------------------------------------------------------------------------------------------------- |
| **Jour 1** | Fondamentaux Linux, arborescence (`/`), CLI, éditeurs `nano` & `vim`, redirections et `grep`          |
| **Jour 2** | Utilisateurs & groupes, permissions (`chmod`, `chown`, `2770`), paquets `apt` & pile LAMP             |
| **Jour 3** | Processus (`ps`, `top`, `kill`), signaux, services `systemd` et automatisation avec `cron`            |
| **Jour 4** | Journaux système (`/var/log`), diagnostic réseau (`ip`, `ss`, `curl`, `wget`), OpenSSH & pare-feu UFW |
| **Jour 5** | Déploiement complet de **Moodle** et **WordPress**, dépannage et sécurisation finale                  |

---

## 💻 Prérequis Techniques

- **VirtualBox** ou **VMware** installé sur votre machine.
- Une machine virtuelle **Ubuntu Server** (environnement de labo standardisé).
  > ⚠️ _Note : Les labos utilisent historiquement Ubuntu 16.04 LTS pour sa légèreté en VM, mais 95 % des commandes sont identiques sur Ubuntu 22.04 / 24.04 LTS. N'utilisez jamais une version en fin de vie (EOL) en production._
- **Règle d'or avant de commencer** : Créez un **Snapshot** (`Clean-Base`) de votre VM juste après l'installation !

---

## 🚀 Bonnes Pratiques pendant le Bootcamp

1. **Ne restez jamais connecté en `root`** : utilisez `sudo <commande>`.
2. **Lisez les messages d'erreur** : vérifiez toujours `/var/log/syslog` ou `/var/log/apache2/error.log`.
3. **Utilisez `man <commande>` ou `--help`** avant de chercher sur Internet.
4. **Testez et cassez des choses** : votre VM est faite pour ça !

---

## Formateurs

**Deboub Halim** && **Charik Abdessamie** && **Nekaa Abdelkader**— Bootcamp Administration Système Linux  
Bon apprentissage à toutes et à tous ! 🚀
