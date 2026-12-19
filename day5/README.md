# Jour 5 — Déploiement Moodle 3.5 & WordPress 5.8.20 (Ubuntu 16.04 LTS)

> **Note de sécurité** : Environnement de labo VirtualBox isolé uniquement (Ubuntu 16.04, PHP 7.0, Moodle 3.5 et WordPress 5.8.20 sont en fin de vie).

## Partie 1 : Déploiement Moodle 3.5
1. **Dépendances PHP 7.0 & outils** :
   ```bash
   sudo apt-get install -y php7.0-cli php7.0-common php7.0-curl \
     php7.0-gd php7.0-intl php7.0-json php7.0-mbstring php7.0-mysql \
     php7.0-soap php7.0-xml php7.0-zip graphviz aspell git unzip
   sudo systemctl restart apache2
   ```
2. **Base de données MySQL** (`day5/moodle_db.sql`) :
   ```bash
   sudo mysql -u root -p < day5/moodle_db.sql
   ```
3. **Téléchargement, Permissions & `/var/moodledata`** :
   ```bash
   cd /tmp && sudo git clone -b MOODLE_35_STABLE --depth 1 https://github.com/moodle/moodle.git /var/www/html/moodle
   sudo chown -R root:www-data /var/www/html/moodle
   sudo find /var/www/html/moodle -type d -exec chmod 755 {} \;
   sudo find /var/www/html/moodle -type f -exec chmod 644 {} \;
   sudo mkdir /var/moodledata && sudo chown -R www-data:www-data /var/moodledata && sudo chmod 770 /var/moodledata
   ```
4. **Configurer `/etc/php/7.0/apache2/php.ini`** :
   - `memory_limit = 256M`, `upload_max_filesize = 50M`, `post_max_size = 50M`, `max_execution_time = 300`, `max_input_vars = 5000`
   - `sudo systemctl restart apache2`
   - Ouvrir `http://localhost/moodle`

## Partie 2 : Déploiement WordPress 5.8.20
1. **Dépendances PHP 7.0** :
   ```bash
   sudo apt-get install -y php7.0-mysql php7.0-curl php7.0-gd php7.0-mbstring php7.0-xml php7.0-zip unzip
   sudo systemctl restart apache2
   ```
2. **Base de données MySQL** (`day5/wordpress_db.sql`) :
   ```bash
   sudo mysql -u root -p < day5/wordpress_db.sql
   ```
3. **Téléchargement, Permissions & Lancement** :
   ```bash
   cd /tmp && wget https://wordpress.org/wordpress-5.8.20.zip
   sudo unzip wordpress-5.8.20.zip -d /var/www/html/
   sudo chown -R www-data:www-data /var/www/html/wordpress
   sudo find /var/www/html/wordpress -type d -exec chmod 755 {} \;
   sudo find /var/www/html/wordpress -type f -exec chmod 644 {} \;
   sudo a2enmod rewrite && sudo systemctl restart apache2
   ```
   - Ouvrir `http://localhost/wordpress`
