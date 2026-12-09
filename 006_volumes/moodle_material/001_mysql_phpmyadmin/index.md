# Übung - MySQL-Server mit phpMyAdmin

## Ziel, Aufgabe

Sie bauen einen vollständigen Datenbank-Dienst auf, wie er in vielen Web-Projekten zum Einsatz kommt:

* Ein **MySQL-Datenbank-Server** als Backend
* Ein **phpMyAdmin** als Web-Oberfläche zur Verwaltung der Datenbank
* Die beiden Container kommunizieren über ein gemeinsames Netzwerk
* Die Daten der Datenbank werden **persistent** gespeichert (überleben den Container-Neustart)
* Sie importieren eine Demo-Datenbank und testen den Zugriff

<img src="../../mysqlphpmyadmin.png" alt="MySQL + phpMyAdmin" width="300px">

## Anforderungen

### Container

Erstellen Sie folgende Container:

1. **MySQL-Container**
   - Image: [`mysql:8.0`](https://hub.docker.com/_/mysql)
   - **Recherchieren Sie selbständig** in der Dokumentation des Images, welche Umgebungsvariablen Sie setzen müssen (Root-Passwort, evtl. Datenbank-Name, User, etc.)
   - Dokumentation: <https://hub.docker.com/_/mysql>
   - Der Container soll **NICHT** nach aussen exponiert werden (kein Port-Mapping nötig)

2. **phpMyAdmin-Container**
   - Image: [`phpmyadmin:latest`](https://hub.docker.com/_/phpmyadmin)
   - **Recherchieren Sie selbständig** in der Dokumentation des Images, wie Sie die Verbindung zum MySQL-Server konfigurieren
   - Dokumentation: <https://hub.docker.com/_/phpmyadmin>
   - Der Container soll über Port `8080` erreichbar sein

### Netzwerk

* Erstellen Sie ein **benutzerdefiniertes Netzwerk** (z.B. `mysql-net`)
* Verbinden Sie beide Container mit diesem Netzwerk
* Die Container sollen sich über ihren **Container-Namen** erreichen können

### Volumes / Persistenz

Stellen Sie sicher, dass folgende Daten persistent gespeichert werden:

* **MySQL-Daten**: Recherchieren Sie, unter welchem Pfad MySQL seine Daten im Container speichert (Hinweis: `/var/lib/mysql`)
  * Erstellen Sie dafür ein **Managed Volume** (mit `docker volume create`)
* **phpMyAdmin-Sessions** (optional): Falls phpMyAdmin persistente Daten unterstützt, erstellen Sie auch dafür ein Volume

**Warum Managed Volume und nicht Bind Mount?**
Überlegen Sie sich, welche Persistierungs-Methode für welchen Zweck sinnvoll ist (siehe Theorie aus dem Unterricht).

## Demo-Datenbank importieren

Laden Sie eine der folgenden kostenlosen Demo-Datenbanken herunter und importieren Sie diese über phpMyAdmin:

**Option 1: Sakila Database** (empfohlen)
* Eine Demo-Datenbank von MySQL für einen DVD-Verleih
* Download: <https://dev.mysql.com/doc/index-other.html> (suchen Sie nach "sakila database")
* Enthält Tabellen für Filme, Kunden, Verleih, etc.

**Option 2: World Database**
* Eine einfache Datenbank mit Ländern, Städten und Sprachen
* Download: <https://dev.mysql.com/doc/index-other.html> (suchen Sie nach "world database")


### Import-Anleitung

1. Öffnen Sie phpMyAdmin im Browser: <http://localhost:8080>
2. Loggen Sie sich mit den konfigurierten Credentials ein
3. Erstellen Sie eine neue Datenbank (oder nutzen Sie eine bereits erstellte)
4. Wählen Sie die Datenbank aus und klicken Sie auf "Importieren"
5. Laden Sie die heruntergeladene `.sql`-Datei hoch
6. Prüfen Sie nach dem Import, ob die Tabellen sichtbar sind und Daten enthalten

## Dokumentation mit PlantUML

Erstellen Sie ein **PlantUML-Diagramm**, welches die gesamte Architektur dokumentiert. Das Diagramm soll folgendes zeigen:

* Die beiden Container (MySQL, phpMyAdmin)
* Das Netzwerk, welches die Container verbindet
* Die Port-Mappings (welcher Container exponiert welchen Port?)
* Die Volumes (welcher Container nutzt welches Volume?)
* Den Datenfluss vom Client (Browser) über phpMyAdmin zur Datenbank

**Tipp:** Orientieren Sie sich an den PlantUML-Diagrammen aus früheren Übungen. Überlegen Sie sich, wie Sie Volumes und Netzwerke visuell darstellen können (z.B. mit Rechtecken, Datenbanken, Komponenten, etc.).

## Test

Prüfen Sie, ob alles funktioniert:

1. **Zugriff auf phpMyAdmin**: <http://localhost:8080> sollte die phpMyAdmin-Oberfläche zeigen
2. **Login funktioniert**: Sie können sich mit den konfigurierten Credentials einloggen
3. **Datenbank sichtbar**: Die importierte Demo-Datenbank ist sichtbar und enthält Daten
4. **Persistenz**: Stoppen und löschen Sie beide Container, erstellen Sie sie neu - die Datenbank sollte weiterhin vorhanden sein

## Abgabe

Laden Sie folgende Dateien in die Moodle-Aufgabe hoch:

* **Docker-Kommandos**: Alle notwendigen Befehle (Netzwerk erstellen, Volumes erstellen, Container starten) als Text-Datei oder direkt in das Textfeld
* **PlantUML-Diagramm**: Als **Bild** (PNG oder SVG), **nicht** als Quelltext
* **Screenshot**: Ein Screenshot von phpMyAdmin mit der importierten Datenbank (zeigt, dass der Import erfolgreich war)

## Tipps

* Arbeiten Sie Schritt für Schritt: Erst Netzwerk, dann Volumes, dann Container
* Nutzen Sie `docker logs [containername]` um Fehler zu analysieren
* Achten Sie auf die korrekten Container-Namen beim Verbinden der Services
* Testen Sie die Verbindung zwischen den Containern, bevor Sie phpMyAdmin starten
* Dokumentieren Sie Ihre Befehle von Anfang an, damit Sie diese später wieder verwenden können
