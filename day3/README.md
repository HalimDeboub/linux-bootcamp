# Jour 3 — Processus, Signaux, Systemd & Cron

## Labo 1 : Inspecter & Terminer des Processus
1. Lancer : `sleep 300 &`
2. Trouver son PID : `pgrep -a sleep` ou `ps aux | grep sleep`.
3. Arrêter proprement : `kill -15 <PID>`
4. Vérifier sa disparition avec `pgrep sleep`.

## Labo 2 : Expérimenter les Signaux (`sleep 500`)
1. Lancer `sleep 500 &` et noter son PID.
2. Vérifier avec `ps -p <PID>`.
3. Mettre en pause : `kill -STOP <PID>`, puis vérifier `STAT = T` avec `ps -o pid,stat,cmd -p <PID>`.
4. Reprendre : `kill -CONT <PID>`.
5. Terminer proprement : `kill -TERM <PID>` et vérifier `ps -p <PID>`.

## Labo 3 : Gérer le Service SSH avec `systemd`
1. `sudo systemctl status ssh`
2. `sudo systemctl enable ssh`
3. `sudo systemctl reload ssh`
4. `systemctl --failed`

## Labo 4 : Créer un Service `systemd` Personnalisé
1. Copier `day3/bootcamp_startup.sh` vers `/usr/local/bin/bootcamp_startup.sh` et `sudo chmod +x /usr/local/bin/bootcamp_startup.sh`.
2. Copier `day3/bootcamp.service` vers `/etc/systemd/system/bootcamp.service`.
3. Exécuter :
   ```bash
   sudo systemctl daemon-reload
   sudo systemctl enable --now bootcamp.service
   sudo systemctl status bootcamp.service
   cat /tmp/bootcamp_startup.log
   ```

## Labo 5 : Planifier une Sauvegarde avec Cron
1. Copier `day2/backup_home.sh` vers `/usr/local/bin/backup_home.sh` et `sudo chmod +x /usr/local/bin/backup_home.sh`.
2. Ouvrir le crontab root : `sudo crontab -e`
3. Ajouter l'exécution toutes les 2 minutes :
   `*/2 * * * * /usr/local/bin/backup_home.sh`
4. Vérifier avec `sudo crontab -l`, `/var/backups/home_backups/` et `/var/log/home_backup.log`.
