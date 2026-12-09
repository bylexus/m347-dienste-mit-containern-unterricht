# Übung - Backup und Zugriff auf MySQL-Managed Volumes

## Ziel, Aufgabe

Sie bauen auf der Übung aus Lektion 006 auf und erweitern Ihr Wissen zum Thema Datenpersistenz:

* Sie nutzen einen **Hilfscontainer**, um auf die Daten eines Managed Volumes zuzugreifen
* Sie erstellen ein **Backup** der MySQL-Datenbank, die Sie in der vorherigen Lektion aufgebaut haben
* Sie sichern die Backup-Datei auf Ihrem lokalen Dateisystem
* Sie dokumentieren, warum dieser Zugriff auf Managed Volumes notwendig ist
* Sie testen die Wiederherstellung aus einem Backup (optional)

## Anforderungen

### Szenario

Sie verfügen über den MySQL-Container und das Managed Volume aus der Lektion 006-Übung:

- **MySQL-Container** mit Managed Volume `mysql_data` (oder ähnlich), in dem Ihre Demo-Datenbank gespeichert ist
- Die Datenbank enthält die Demo-Daten aus der vorherigen Übung
- Problem: Sie können nicht direkt die Daten dieses Volumes zugreifen, um ein Daten-Backup zu machen.

### Teil 1: Inspektion des Managed Volumes

Erstellen Sie einen **Hilfscontainer**, um die Daten im Managed Volume zu inspizieren:

1. Starten Sie einen Hilfscontainer (z.B. basierend auf `debian` oder `busybox`)
2. Binden Sie das MySQL-Managed-Volume darin ein (z.B. unter `/mysql-data`)
3. Inspizieren Sie die Daten im Volume:
   - Führen Sie `ls -la /mysql-data` aus, um die Verzeichnisstruktur anzusehen
4. Können Sie die Daten des Volumes (die MySQL-Daten-Dateien) sehen? Wenn ja, dann hat Ihr Hilfscontainer Zugriff auf dasselbe Volume wie Ihr Datenbank-Container.

### Teil 2: Backup mit Hilfscontainer

Erstellen Sie ein Backup der MySQL-Datenbank mit einem Hilfscontainer:

**Option A: Dump mit mysqldump (empfohlen)**

Nutzen Sie den MySQL-Container selbst als Hilfscontainer, um ein SQL-Dump zu erstellen:

```bash
docker exec [mysql-container-name] mysqldump -u root -p[ROOT_PASSWORT] [DATENBANK_NAME] > backup.sql
```

- `[mysql-container-name]`: Name des MySQL-Containers aus Lektion 006
- `[ROOT_PASSWORT]`: Das Root-Passwort, das Sie in Lektion 006 konfiguriert haben
- `[DATENBANK_NAME]`: Name der Datenbank (z.B. `sakila` oder `world`)
- `backup.sql`: Die lokal gespeicherte Backup-Datei

**Option B: Backup auf Basis von Dateien kopieren**

Alternativ können Sie die Datei-Struktur des Volumes sichern:

```bash
mkdir -p mysql-backup
docker run --rm -it -v [volume-name]:/mysql-data -v "${PWD}/mysql-backup:/backup" debian bash

# Innerhalb des Containers:
tar -czf /backup/mysql-backup.tar.gz /mysql-data/
exit
```

- Alle Daten des Volumes werden in einer komprimierten TAR-Datei gespeichert
- Die TAR-Datei befindet sich im lokalen Verzeichnis `mysql-backup/`

**Achtung:** Sie dürfen kein Datei-Backup eines laufenden Datenbank-Servers machen! Warum nicht? Können Sie sich vorstellen, was das Problem dabei sein könnte?

### Teil 3: Verifizierung des Backups

Überprüfen Sie, ob das Backup erfolgreich erstellt wurde:

1. **Backup-Grösse**: Überprüfen Sie mit `ls -lh backup.sql` oder `ls -lh mysql-backup/`, wie gross das Backup ist
2. **Backup-Inhalt** (nur bei Option A):
   - Öffnen Sie die `backup.sql` mit einem Texteditor und überprüfen Sie:
     - Enthält die Datei SQL-Befehle (CREATE TABLE, INSERT, etc.)?
     - Sind die Datenbanken korrekt exportiert?
3. **Backup-Gültigkeit**: Testen Sie, ob Sie aus dem Backup eine neue Datenbank erstellen können (siehe Teil 4)

### Teil 4: Wiederherstellung aus Backup (optional, aber empfohlen)

Testen Sie, ob das Backup funktioniert:

1. **Neue Test-Datenbank erstellen**:
   ```bash
   docker exec -i [mysql-container-name] mysql -u root -p[ROOT_PASSWORT] < backup.sql
   ```

2. **Überprüfung in phpMyAdmin**:
   - Öffnen Sie phpMyAdmin: <http://localhost:8080>
   - Überprüfen Sie, ob eine neue Datenbank wiederhergestellt wurde (oder die bereits existierende aktualisiert wurde)
   - Schauen Sie sich die Tabellen und Daten an, um sicherzustellen, dass alles korrekt wiederhergestellt wurde

**Hinweis**: Sie müssen für diesen Test ggf. einen temporären MySQL-Container mit einem separaten Managed Volume starten.

## Dokumentation und Diagramm

**Dokumentieren Sie** folgendes als Teil der Abgabe:

1. **Warum ist ein Hilfscontainer notwendig?**
   - Was ist der Unterschied zwischen Managed Volumes und Bind Mounts in diesem Kontext?
   - Warum können wir nicht einfach direkt auf das Managed Volume zugreifen?

2. **Backup-Strategien**:
   - Vergleichen Sie die zwei Optionen (mysqldump vs. Dateien-Backup)
   - Welche Vor- und Nachteile haben die beiden Ansätze?
   - In welchen Szenarien würden Sie welche Methode wählen?

3. **Architektur-Diagramm**:
   Ergänzen Sie das in Lektion 6 erstellte **PlantUML-Diagramm**, welches Ihre Datenbank-Architektur aufzeigt, um die neuen Komponenten:
   - Den Hilfscontainer (für Backup/Inspektion)
   - Das lokale Dateisystem mit der Backup-Datei
   - Den Datenfluss: Managed Volume → Hilfscontainer → Lokales Dateisystem

## Test

Prüfen Sie, ob alles funktioniert:

1. **Hilfscontainer läuft**: Der Hilfscontainer kann erfolgreich gestartet werden
2. **Volume ist erreichbar**: Die Daten des Managed Volumes sind im Hilfscontainer sichtbar
3. **Backup ist erstellt**: Die `backup.sql` oder `mysql-backup.tar.gz` Datei existiert auf Ihrem lokalen System
4. **Backup ist valide**: Die Datei enthält sinnvolle Daten (SQL-Befehle oder komprimierte Dateien)
5. **Wiederherstellung funktioniert** (optional): Sie können aus dem Backup eine neue Datenbank erstellen

## Abgabe

Laden Sie folgende Dateien in die Moodle-Aufgabe hoch:

* **Docker-Befehle**: Alle notwendigen Kommandos (Hilfscontainer starten, Backup erstellen, Wiederherstellung) als Text-Datei
* **Dokumentation**: Beantwortung der Fragen zur Notwendigkeit von Hilfscontainern und zum Vergleich der Backup-Strategien im Abgabetext
* **PlantUML-Diagramm**: Das Architektur-Diagramm als **Bild** (PNG oder SVG), nicht als Quelltext

## Tipps

* **Hilfscontainer**: Sie können jeden beliebigen Container als Hilfscontainer verwenden (debian, ubuntu, busybox, etc.). Der Hilfscontainer muss nicht lange laufen - Sie können ihn nach der Inspektion wieder löschen.
* **Volume-Name**: Nutzen Sie `docker volume ls` um den Namen Ihres Managed Volumes aus Lektion 006 zu überprüfen
* **Passwort in Kommandos**: Das Root-Passwort wird direkt im Kommando mitgesendet (z.B. `-pMeinPasswort`). Achten Sie darauf, dass niemand über Ihre Schulter schaut oder die Kommandos in den Terminal-Logs sichtbar sind!
* **Automatisches Löschen**: Mit `docker run --rm ...` wird der Hilfscontainer automatisch gelöscht, wenn er beendet wird (saubere Umgebung)
* **Backup-Pfade**: Nutzen Sie `${PWD}` oder absolute Pfade bei `-v`, um sicherzustellen, dass die lokalen Pfade korrekt gemappt werden
* **Dateigrössen**: Managed Volumes können gross werden. Ein SQL-Dump ist meist kleiner als eine Datei-basierte Sicherung
* **Wiederholung**: Führen Sie die Schritte mehrmals durch, bis Sie das Vorgehen sicher beherrschen
