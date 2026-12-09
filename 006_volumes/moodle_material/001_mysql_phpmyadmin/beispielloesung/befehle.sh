#!/bin/bash
# Beispiellösung: MySQL + phpMyAdmin mit Docker
# M347 - Dienste mit Containern

echo "=== Schritt 1: Netzwerk erstellen ==="
docker network create mysql-net

echo ""
echo "=== Schritt 2: Volumes erstellen ==="
docker volume create mysql-data
docker volume create phpmyadmin-sessions

echo ""
echo "=== Schritt 3: MySQL-Container starten ==="
docker run -d \
  --name mysql-server \
  --network mysql-net \
  -e MYSQL_ROOT_PASSWORD=geheim123 \
  -e MYSQL_DATABASE=testdb \
  -e MYSQL_USER=dbuser \
  -e MYSQL_PASSWORD=dbpass \
  -v mysql-data:/var/lib/mysql \
  mysql:8.0

echo ""
echo "=== Warte 10 Sekunden, damit MySQL vollständig startet ==="
sleep 10

echo ""
echo "=== Schritt 4: phpMyAdmin-Container starten ==="
docker run -d \
  --name phpmyadmin \
  --network mysql-net \
  -e PMA_HOST=mysql-server \
  -e PMA_PORT=3306 \
  -p 8080:80 \
  -v phpmyadmin-sessions:/sessions \
  phpmyadmin:latest

echo ""
echo "=== Setup abgeschlossen! ==="
echo ""
echo "Zugriff auf phpMyAdmin: http://localhost:8080"
echo "Login:"
echo "  Server: mysql-server"
echo "  Benutzer: root"
echo "  Passwort: geheim123"
echo ""
echo "Oder mit dem erstellten Benutzer:"
echo "  Benutzer: dbuser"
echo "  Passwort: dbpass"
echo ""
echo "Container-Status:"
docker ps --filter "name=mysql-server" --filter "name=phpmyadmin"
