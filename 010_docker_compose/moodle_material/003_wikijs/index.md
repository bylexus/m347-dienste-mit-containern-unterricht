# Komplex: Compose-Übung: WikiJS + MariaDB

Diese Übung baut auf dem Wissen aus der Bookstack-Übung auf. Sie sollen nun **weitgehend selbständig** eine Docker-Compose-Infrastruktur für WikiJS aufbauen.

## Ziel

Sie erstellen einen Dienst, der [Wiki.js](https://js.wiki/) zur Verfügung stellt. Wiki.js ist eine moderne, leistungsstarke Wiki-Software, geschrieben in Nodejs. Die Infrastruktur besteht aus:

* **Wiki.js** - Die Wiki-Applikation
* **MariaDB** - Datenbank-Backend für die Datenspeicherung
* **PHP Adminer** - Web-Interface zur Inspektion und Verwaltung der Datenbank, in einem einzelnen PHP-File

## Schritt 1: Recherche der Images

WikiJS kann auf verschiedenste Art installiert / betrieben werden. Recherchieren Sie auf **WikiJS** (<https://js.wiki/>), wie Sie die Applikation mit Docker Compose in Betrieb nehmen.

* **Wiki.js + MariaDB**: Suchen Sie in der Dokumentation nach den Installations / Konfigurationsanleitungen
* **Adminer**: Sie erstellen ein eigenes Dockerfile, welches Adminer konfiguriert, und binden dies dann als Compose-Dienst ein. Recherchieren Sie, wie Sie dies machen! (Tipp: Sie benötigen das offizielle PHP-Docker-Image dazu)

**Tipp:** Lesen Sie die Dokumentation der Images auf Docker Hub sorgfältig - dort finden Sie wichtige Hinweise zu:
- benötigten Umgebungsvariablen
- Port-Konfigurationen
- Volume-Mount-Points

## Schritt 2: Architektur

**Planen Sie die Architektur Ihrer Infrastruktur.** Beantworten Sie folgende Fragen:

* Welche Container benötigen Sie?
* Welche Ports müssen von aussen erreichbar sein?
* Welche Dienste müssen untereinander kommunizieren können?
* Welche Volumes werden für persistente Daten benötigt?
* Soll die Datenbank von aussen direkt erreichbar sein?

**Erstellen Sie ein Architektur-Diagramm**, das folgendes zeigt:
- Container
- Port-Mappings (Host → Container)
- Docker-Netzwerke und welche Container daran hängen
- Volumes und ihre Mount-Points

**Abgabe als Bild**


## Schritt 3: Compose-File erstellen

Erstellen Sie ein `docker-compose.yaml`-File in einem neuen Projektordner.

### Anforderungen

Ihr Compose-File soll folgende Dienste definieren:

#### wikijs-Service
- Image: Das recherchierte Wiki.js-Image
- Umgebungsvariablen: Konfiguration für Datenbankverbindung (Host, Port, User, Passwort, Datenbank-Name)
- Port-Mapping: Wiki.js soll von aussen erreichbar sein
- Netzwerk: Zugriff auf die Datenbank
- **Recherchieren Sie die benötigten Umgebungsvariablen in der Wiki.js-Dokumentation!**

#### db-Service (MariaDB)
- Image: MariaDB
- Umgebungsvariablen: Root-Passwort, Datenbank-Name, User, Passwort
- Volume: Persistente Speicherung der Datenbank-Daten
- Netzwerk: Zugriff für Wiki.js und Adminer
- Port: **NICHT** von aussen erreichbar machen (Sicherheit!)

#### Adminer-Service
- Image: Adminer
- Umgebungsvariablen: Konfiguration für Datenbankserver-Verbindung bereits vorkonfiguriert
- Port-Mapping: Adminer soll vom Browser erreichbar sein
- Netzwerk: Zugriff auf den Datenbank-Dienst

### Hilfreiche Ressourcen

- Docker Compose File Reference: <https://docs.docker.com/reference/compose-file/>
- Wiki.js Docker-Installation: <https://docs.requarks.io/install/docker>
- Docker Hub: <https://hub.docker.com/>

## Schritt 4: Starten und Testen

1. Starten Sie Ihre Infrastruktur:
   ```bash
   docker compose up -d
   ```

2. Überprüfen Sie, ob alle Container laufen:
   ```bash
   docker compose ps
   ```

3. Bei Problemen: Logs inspizieren
   ```bash
   docker compose logs [service-name]
   docker compose logs -f [service-name]  # Live-Verfolgung
   ```

## Schritt 5: Konfiguration und Verifikation

### Wiki.js einrichten

1. Öffnen Sie Wiki.js im Browser (welcher Port?)
2. Durchlaufen Sie das Setup
3. Erstellen Sie einen Admin-Account
4. Legen Sie eine Test-Seite an

### Adminer testen

1. Öffnen Sie Adminer im Browser
2. Die Datenbank sollte bereits vorkonfiguriert sein
3. Verifizieren Sie, dass die Wiki.js-Datenbank existiert und Tabellen enthält

### Persistenz testen

1. Stoppen Sie die gesamte Infrastruktur:
   ```bash
   docker compose down
   ```

2. Starten Sie erneut:
   ```bash
   docker compose up -d
   ```

3. Prüfen Sie: Sind Ihre Wiki-Daten noch vorhanden?

## Tests / Akzeptanzkriterien

✓ Alle drei Dienste starten erfolgreich mit `docker compose up -d`  
✓ Wiki.js ist im Browser erreichbar und funktionsfähig  
✓ Adminer ist im Browser erreichbar und zeigt die Wiki.js-Datenbank  
✓ Die Datenbank ist NICHT direkt von aussen erreichbar  
✓ Nach `docker compose down` und erneutem `up` bleiben die Daten persistent  
✓ Logs zeigen keine kritischen Fehler  

## Troubleshooting-Tipps

Falls etwas nicht funktioniert:

* **Container startet nicht:** `docker compose logs [service-name]` prüfen
* **Verbindungsfehler:** Netzwerk-Konfiguration und Service-Namen prüfen (Service-Namen sind die Hostnamen im Docker-Netzwerk!)
* **Daten gehen verloren:** Volume-Konfiguration überprüfen
* **Port bereits belegt:** Andere Port-Mappings wählen

## Abgabe / Artefakte

* Architektur-Diagramm (Schritt 2)
* `docker-compose.yaml`
* Screenshot: Funktionierendes Wiki.js mit mindestens einer Test-Seite
* Screenshot: Adminer mit sichtbarer Wiki.js-Datenbank

## Weiterführende Ressourcen

* Wiki.js Dokumentation: <https://docs.requarks.io/>
* Docker Compose Dokumentation: <https://docs.docker.com/compose/>
* MariaDB Docker Image: <https://hub.docker.com/_/mariadb>
* Adminer Docker Image: <https://hub.docker.com/_/phpmyadmin>
