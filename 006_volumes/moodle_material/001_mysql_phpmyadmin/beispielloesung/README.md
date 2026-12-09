# Beispiellösung: MySQL + phpMyAdmin

Diese Beispiellösung zeigt eine einfache, funktionierende Implementierung der Übungsaufgabe.

## Dateien

- `befehle.sh` - Bash-Script für Linux/macOS zum Starten der Container
- `befehle_windows.ps1` - PowerShell-Script für Windows
- `cleanup.sh` - Script zum Aufräumen (Container, Netzwerk, Volumes entfernen)
- `architektur.puml` - PlantUML-Diagramm der Architektur
- `architektur.png` - Exportiertes Diagramm als Bild

## Architektur-Übersicht

```
Client (Browser)
    |
    | HTTP (Port 8080)
    v
phpMyAdmin Container
    |
    | MySQL Protocol (Port 3306)
    v
MySQL Server Container
    |
    v
mysql-data Volume (Persistenz)
```

## Einzelne Befehle

### 1. Netzwerk erstellen

```bash
docker network create mysql-net
```

### 2. Volumes erstellen

```bash
docker volume create mysql-data
docker volume create phpmyadmin-sessions
```

### 3. MySQL-Container starten

```bash
docker run -d \
  --name mysql-server \
  --network mysql-net \
  -e MYSQL_ROOT_PASSWORD=geheim123 \
  -e MYSQL_DATABASE=testdb \
  -e MYSQL_USER=dbuser \
  -e MYSQL_PASSWORD=dbpass \
  -v mysql-data:/var/lib/mysql \
  mysql:8.0
```

**Erklärung der Parameter:**
- `--name mysql-server` - Container-Name (wird von phpMyAdmin verwendet)
- `--network mysql-net` - Verbindung zum Netzwerk
- `-e MYSQL_ROOT_PASSWORD=geheim123` - Root-Passwort (erforderlich!)
- `-e MYSQL_DATABASE=testdb` - Erstellt automatisch eine Datenbank
- `-e MYSQL_USER=dbuser` - Erstellt einen zusätzlichen Benutzer
- `-e MYSQL_PASSWORD=dbpass` - Passwort für den zusätzlichen Benutzer
- `-v mysql-data:/var/lib/mysql` - Persistiert die Datenbank-Daten
- Kein Port-Mapping! Der Container ist nur intern erreichbar

### 4. phpMyAdmin-Container starten

```bash
docker run -d \
  --name phpmyadmin \
  --network mysql-net \
  -e PMA_HOST=mysql-server \
  -e PMA_PORT=3306 \
  -p 8080:80 \
  -v phpmyadmin-sessions:/sessions \
  phpmyadmin:latest
```

**Erklärung der Parameter:**
- `--name phpmyadmin` - Container-Name
- `--network mysql-net` - Verbindung zum gleichen Netzwerk wie MySQL
- `-e PMA_HOST=mysql-server` - Hostname des MySQL-Servers (Container-Name!)
- `-e PMA_PORT=3306` - MySQL-Port (Standard)
- `-p 8080:80` - Port-Mapping: localhost:8080 → Container:80
- `-v phpmyadmin-sessions:/sessions` - Optional: persistiert Sessions

## Zugriff

1. Browser öffnen: http://localhost:8080
2. Login-Daten:
   - **Server**: `mysql-server` (oder leer lassen)
   - **Benutzer**: `root` oder `dbuser`
   - **Passwort**: `geheim123` (root) oder `dbpass` (dbuser)

## Demo-Datenbank importieren

### Option 1: Sakila Database (empfohlen)

1. Download von: https://dev.mysql.com/doc/index-other.html
2. Entpacken Sie das ZIP-Archiv
3. In phpMyAdmin: Neue Datenbank "sakila" erstellen
4. "Importieren" wählen und `sakila-schema.sql` hochladen
5. Dann `sakila-data.sql` hochladen

### Option 2: World Database (einfacher)

1. Download von: https://dev.mysql.com/doc/index-other.html
2. In phpMyAdmin: "Importieren" wählen
3. Die `world.sql` Datei hochladen

## Persistenz testen

```bash
# Container stoppen und löschen
docker stop mysql-server phpmyadmin
docker rm mysql-server phpmyadmin

# Container neu starten (gleiche Befehle wie oben)
# Die Datenbank ist immer noch da!
```

## Aufräumen

```bash
# Container stoppen und entfernen
docker stop mysql-server phpmyadmin
docker rm mysql-server phpmyadmin

# Netzwerk entfernen
docker network rm mysql-net

# Volumes entfernen (ACHTUNG: Daten werden gelöscht!)
docker volume rm mysql-data phpmyadmin-sessions
```

Oder verwenden Sie das `cleanup.sh` Script.

## Troubleshooting

### phpMyAdmin kann sich nicht mit MySQL verbinden

```bash
# Prüfen Sie, ob beide Container im gleichen Netzwerk sind:
docker network inspect mysql-net

# Prüfen Sie die MySQL-Logs:
docker logs mysql-server

# Testen Sie die Verbindung:
docker exec phpmyadmin ping mysql-server
```

### MySQL startet nicht

```bash
# Logs prüfen:
docker logs mysql-server

# Häufige Ursache: Volume-Daten beschädigt
# Lösung: Volume löschen und neu starten
docker volume rm mysql-data
```

### Port 8080 bereits belegt

Ändern Sie das Port-Mapping beim phpMyAdmin-Container:
```bash
-p 8888:80  # Statt 8080:80
```

## Warum Managed Volumes?

- **mysql-data**: Die Datenbank-Daten sind nur für MySQL relevant, wir müssen nicht direkt darauf zugreifen
- **phpmyadmin-sessions**: Sessions sind temporäre Daten, die phpMyAdmin intern verwaltet
- Managed Volumes sind schneller und einfacher zu handhaben als Bind Mounts
- Bei Bind Mounts müssten wir uns um Dateiberechtigungen kümmern (vor allem unter Linux)
