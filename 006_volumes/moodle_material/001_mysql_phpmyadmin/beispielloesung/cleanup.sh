#!/bin/bash
# Cleanup-Script: Entfernt alle Container, Netzwerke und Volumes

echo "=== Container stoppen und entfernen ==="
docker stop mysql-server phpmyadmin 2>/dev/null
docker rm mysql-server phpmyadmin 2>/dev/null

echo ""
echo "=== Netzwerk entfernen ==="
docker network rm mysql-net 2>/dev/null

echo ""
echo "=== Volumes entfernen ==="
echo "ACHTUNG: Dies löscht alle Datenbank-Daten!"
read -p "Volumes wirklich löschen? (j/N): " -n 1 -r
echo
if [[ $REPLY =~ ^[Jj]$ ]]; then
    docker volume rm mysql-data phpmyadmin-sessions 2>/dev/null
    echo "Volumes gelöscht."
else
    echo "Volumes behalten."
fi

echo ""
echo "=== Cleanup abgeschlossen ==="
