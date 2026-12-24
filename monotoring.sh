
#!/bin/bash

# =====================================
#       LINUX SYSTEM MONITORING
# =====================================

echo "====================================="
echo "      LINUX SYSTEM MONITORING"
echo "====================================="

echo "Date       : $(date)"
echo "Serveur    : $(hostname)"
echo "Utilisateur: $(whoami)"

echo
echo "========== CPU / LOAD ==============="
uptime

echo
echo "========== MEMOIRE RAM =============="
free -h

echo
echo "========== ESPACE DISQUE ============"
df -h

echo
echo "========== ETAT APACHE =============="
if systemctl is-active --quiet httpd; then
    echo "Apache : RUNNING"
else
    echo "Apache : STOPPED"
fi

echo
echo "========== PORTS EN ECOUTE =========="
ss -lnt

echo
echo "========== FIN MONITORING ==========="
echo "Monitoring terminé."
