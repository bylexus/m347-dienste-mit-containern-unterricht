# Beispiellösung: MySQL + phpMyAdmin mit Docker
# M347 - Dienste mit Containern
# PowerShell Version für Windows

Write-Host "=== Schritt 1: Netzwerk erstellen ===" -ForegroundColor Green
docker network create mysql-net

Write-Host ""
Write-Host "=== Schritt 2: Volumes erstellen ===" -ForegroundColor Green
docker volume create mysql-data
docker volume create phpmyadmin-sessions

Write-Host ""
Write-Host "=== Schritt 3: MySQL-Container starten ===" -ForegroundColor Green
docker run -d `
  --name mysql-server `
  --network mysql-net `
  -e MYSQL_ROOT_PASSWORD=geheim123 `
  -e MYSQL_DATABASE=testdb `
  -e MYSQL_USER=dbuser `
  -e MYSQL_PASSWORD=dbpass `
  -v mysql-data:/var/lib/mysql `
  mysql:8.0

Write-Host ""
Write-Host "=== Warte 10 Sekunden, damit MySQL vollständig startet ===" -ForegroundColor Yellow
Start-Sleep -Seconds 10

Write-Host ""
Write-Host "=== Schritt 4: phpMyAdmin-Container starten ===" -ForegroundColor Green
docker run -d `
  --name phpmyadmin `
  --network mysql-net `
  -e PMA_HOST=mysql-server `
  -e PMA_PORT=3306 `
  -p 8080:80 `
  -v phpmyadmin-sessions:/sessions `
  phpmyadmin:latest

Write-Host ""
Write-Host "=== Setup abgeschlossen! ===" -ForegroundColor Green
Write-Host ""
Write-Host "Zugriff auf phpMyAdmin: http://localhost:8080" -ForegroundColor Cyan
Write-Host "Login:" -ForegroundColor Cyan
Write-Host "  Server: mysql-server"
Write-Host "  Benutzer: root"
Write-Host "  Passwort: geheim123"
Write-Host ""
Write-Host "Oder mit dem erstellten Benutzer:" -ForegroundColor Cyan
Write-Host "  Benutzer: dbuser"
Write-Host "  Passwort: dbpass"
Write-Host ""
Write-Host "Container-Status:" -ForegroundColor Cyan
docker ps --filter "name=mysql-server" --filter "name=phpmyadmin"
