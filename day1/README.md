# Jour 1 — Fondamentaux Linux, Arborescence, CLI, Nano & Vim

## Labo 1 : Naviguer dans le Système de Fichiers
1. Exécuter `whoami`, `hostname`, `uname -r` et `lsb_release -a`.
2. Aller dans `/etc` avec `cd /etc` et lister via `ls -la | head -n 15`.
3. Vérifier `/var/log` avec `ls -lh /var/log`.
4. Revenir dans votre dossier personnel avec `cd ~` et vérifier avec `pwd`.

## Labo 2 : Créer une Arborescence Projet
1. Créer : `mkdir -p ~/company/{hr,finance,it}/{docs,scripts}`
2. Créer les fichiers : `touch ~/company/it/scripts/deploy.sh ~/company/hr/docs/policy.txt`
3. Vérifier la structure avec `find ~/company`.

## Labo 3 : Copier, Renommer & Supprimer
1. Copier `policy.txt` vers `~/company/hr/docs/policy_v2.txt`.
2. Renommer `deploy.sh` en `~/company/it/scripts/deploy_prod.sh` avec `mv`.
3. Créer `touch ~/company/temp.txt` puis le supprimer avec `rm`.
4. Créer `mkdir ~/company/old` puis le supprimer avec `rmdir`.

## Labos Complémentaires (Fichiers fournis dans `day1/`)
- **Labo 4 (`find` & `grep`)** : Utiliser `day1/sample_log.txt` (`grep ERROR day1/sample_log.txt`, `grep -c WARN day1/sample_log.txt`, `file`, `stat`).
- **Labo 5 (Nano & Vim)** : Éditer `day1/messy_config.conf` (passer `APP_PORT=8080` à `8081` dans Nano, remplacer `development` par `production_lab` et supprimer `# OLD_SETTING=disabled` dans Vim).
