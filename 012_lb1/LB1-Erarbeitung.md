# Prüfung M347 - Dienste mit Containern

## Neu: Durchführung als schriftliche Einzelprüfung auf Papier

Grund: Mittlerweile können die Schüler die Prüfung (Docker-Wissensfragen sowie Docker-Befehle / Docker-Files) einfach von einer LLM generieren lassen.
Die Prüfung ist somit obsolet.

Neu wird die Prüfung schriftlich auf Papier durchgeführt.

**Vorgaben:**

- Zeit: 90min- Planen für 60min (durchschnittlicher Schüler): bessere Schüler sind eher schneller, langsamere haben 90min Zeit.
- Prüfungsfragen können sein:
  - Multiple-Choice (z.B. 2 aus 5 sind richtig)
  - Lückentexte und Lücken-Code (z.B. Docker-Befehl oder Dockerfile, docker-compose-file mit Lücken)
  - Begriffe-Zuordnungen ( Liste mit Konzepten / Fragen, mit richtiger Zuordnung von Begriffen)
  - Freitext-Fragen zu Wissensthemen (z.B. "Was ist der wichtigste Unterschied zwischen einem Container und einem Image")
  - Fragen zu Architektur-Diagrammen: z.B. Erstellen Sie einen Docker-Befehl, der das gezeigte Diagramm umsetzt
  - Diagramme zeichnen / Teildiagramme: Docker-Architektur nach textueller Vorgabe als (Teil-)Diagramm mit korrekter Beschriftung umsetzen
  - Es sollen keine ganzen Dockerfiles / Compose-Files von Hand erstellt werden müssen. Wenn, dann Lückentexte.
- Die Prüfung soll in etwa in folgende Teile aufgeteilt sein:
  - 1. Teil, einfacher: Wissensfragen, als Einstieg
  - 2. Teil: Abfrage von Docker-Konzepten anhand docker-Befehlen und/oder Lücken-Dockerfiles (z.B. Ergänzen von vorgegebenen Teil-Befehlen zum Erstellen von Containern)
  - 3. Teil: Anwenden von Wissen: komplexere Zusammenhänge und Architektur (docker compose, Architekturfragen)
- Prüfungsstoff ist alles Docker-Wissen ab Lektion 004 (Grundlagen Container) bis und mit Lektion 010 (docker compose). Die Lektionen 001-003 dienen als Basiswissen, das vorausgesetzt wird (aber auch mit einbezogen werden darf).

## Nach Lektion 10: Docker Compose

**Dauer:** 90 Minuten verfügbar (ca. 60 Min. Arbeit möglich)  
**Art:** Papierprüfung ohne Unterlagen und Computerzugriff  
**Zielgruppe:** Schüler nach Lektionen 4-10 (Linux, Netzwerk, Docker, Volumes, Dockerfiles, Docker Compose)

---

# Prüfung M347 - Dienste mit Containern

## Aufgabenstellung

Dies ist eine Wissensprüfung, welche Sie mittels **SafeExam-Browser** durchführen.

## Generelle Regelung

* Die Prüfung MUSS im SafeExam-Browser gelöst werden.
* Es sind **keine Unterlagen** erlaubt: **kein Handy, kein Internet, keine Notizen, keine KI/LLM, keine weiteren Nachschlagemöglichkeiten**.
* Ein Nachsehen/Austausch von Informationen auf irgendwelchen Wegen während der Prüfung oder des Abschlusstests hat den sofortigen Abbruch der Prüfung zur Folge. **Die Prüfung wird für Sender/in UND Empfänger/in mit Note 1 bewertet.**

**Gesamtzeit: 2 Lektionen (90min), zählt zu 50% zur Modulnote**

**Bewertung**

60 % richtig = Note 4.0 (Formel: (5*Punktzahl / Gesamtpunktzahl) + 1)

## Testbedingungen:

* Die Prüfung MUSS im SafeExam-Browser gelöst werden.
* Es sind keine Unterlagen erlaubt: kein Handy, kein Internet, keine KI/LLM, keine Notizen, keine weiteren Nachschlagemöglichkeiten.
* Ein Nachsehen/Austausch von Informationen auf irgendwelchen Wegen während der Prüfung oder des Abschlusstests hat den sofortigen Abbruch der Prüfung zur Folge. 
* **Die Prüfung wird für Sender/in UND Empfänger/in mit Note 1 bewertet.**

**Name:** ____________________________  **Datum:** ____________________________

**Zeit:** 90 Minuten
**Erlaubte Hilfsmittel:** Keine

---

## Teil 1: Wissensfragen

### Aufgabe 1.1: Multiple Choice (Total 21 Pt.)

**Kreuzen Sie die korrekten Aussagen an. Pro Frage können eine oder mehrere Antworten richtig sein.**

**a) Welche Aussagen zu Containern vs. Virtuellen Maschinen sind korrekt? (5 Punkte)**

[ ] Container emulieren eine komplette Hardware-Umgebung
[ ] Container teilen sich den Kernel des Host-Betriebssystems
[ ] Virtuelle Maschinen benötigen einen Hypervisor
[ ] Container benötigen zwingend ein eigenes Betriebssystem pro Container
[ ] Container sind in der Regel ressourcenintensiver als VMs

**b) Welche der folgenden Komponenten gehören zur Docker-Architektur? (6 Punkte)**

[ ] Hypervisor
[ ] Container-Runtime
[ ] Image
[ ] Virtual Machine
[ ] Container
[ ] BIOS

**c) Was passiert beim Befehl `docker run nginx`? (5 Punkte)**

[ ] Es wird automatisch ein neues Image namens "nginx" erstellt
[ ] Falls das Image lokal nicht vorhanden ist, wird es vom Docker Hub heruntergeladen
[ ] Ein neuer Container wird basierend auf dem nginx-Image erstellt und gestartet
[ ] Der Container wird automatisch im Vordergrund mit interaktiver Shell (bash) gestartet
[ ] Das nginx-Image wird zur Erstellung eines Containers im lokalen Cache gesucht. Wird es nicht gefunden, wird eine Fehlermeldung angezeigt.

**d) Wann bzw. warum benötige ich ein Docker-Network? (5 Punkte)**

[ ] Damit Container untereinander über ihre Container-Namen kommunizieren können (DNS-Auflösung)
[ ] Damit Container Zugriff auf das Internet erhalten
[ ] Um Container voneinander zu isolieren und nur gezielt miteinander kommunizieren zu lassen
[ ] Damit Container auf dem Host-System sichtbar werden und per Port-Mapping erreichbar sind
[ ] Damit Docker-Images aus dem Docker Hub heruntergeladen werden

---

### Aufgabe 1.2: Begriffe-Zuordnung (6 Punkte)

**Ordnen Sie die Begriffe (A-F) den passenden Beschreibungen (1-6) zu.**

| Begriff               | Beschreibung                                                                        |
| --------------------- | ----------------------------------------------------------------------------------- |
| A) Image              | 1) Speichert Daten persistent, von Docker verwaltet, ohne direkten Host-Zugriff     |
| B) Container          | 2) Unveränderliche Vorlage mit allen Dateien und Konfigurationen für eine Anwendung |
| C) Docker Hub         | 3) Ermöglicht die Namensauflösung zwischen Containern                               |
| D) Bind Mount         | 4) Laufende Instanz eines Images mit isolierter Umgebung                            |
| E) Managed Volume     | 5) Verbindet ein lokales Host-Verzeichnis mit einem Container-Pfad                  |
| F) Docker Network DNS | 6) Zentrale Registry zum Speichern und Teilen von Images                            |

**Ihre Zuordnung:**

| Begriff | Beschreibung-Nr. |
| ------- | ---------------- |
| A)      | ____             |
| B)      | ____             |
| C)      | ____             |
| D)      | ____             |
| E)      | ____             |
| F)      | ____             |

---

### Aufgabe 1.3: Freitext-Fragen (Total 9 Pt)

**a) Erklären mit je einem Satz: Was ist ein Image? Was ist ein Container? Wie hängen diese zusammen? (3 Punkte)**

____________________________________________________________________________

____________________________________________________________________________

____________________________________________________________________________

**b) Nennen Sie zwei Vorteile von Docker Networks gegenüber dem Default-Netzwerk. (4 Punkte)**

1) ________________________________________________________________________

2) ________________________________________________________________________

**c) Wann würden Sie einen Bind Mount verwenden und wann ein Managed Volume? Nennen Sie je ein Beispiel-Szenario. (4 Punkte)**

Bind Mount: _________________________________________________________________

____________________________________________________________________________

Managed Volume: _____________________________________________________________

____________________________________________________________________________

---

## Teil 2: Docker-Befehle und Dockerfiles

### Aufgabe 2.1: Lückentext Docker-Befehle (12 Punkte, 1 Pt. pro Lücke)

**Ergänzen Sie die fehlenden Teile der Docker-Befehle.**

**a) Einen nginx-Container im Hintergrund starten, mit dem Namen "webserver" und Port-Mapping des Container-Ports 80 auf den Host-Port 8080:**

```
docker _______ -d --name _____________ -p _______:_______ nginx
```

**b) Alle laufenden UND gestoppten Container anzeigen:**

```
docker ____  _______
```

**c) Ein neues Docker-Netzwerk namens "backend-net" erstellen:**

```
docker _____________    ____________  backend-net
```

**d) Einen Container mit dem Netzwerk "backend-net" und einem Managed Volume "db-data" starten, das im Container unter /var/lib/mysql gemountet wird:**

```
docker run -d --name mysql-db \

    --______________=_____________ \

    -v _____________:____________ \
    mysql:latest
```

---

### Aufgabe 2.2: Dockerfile mit Lücken (12 Punkte)

**Das folgende Dockerfile erstellt ein PHP-Entwicklungsimage. Ergänzen Sie die fehlenden Anweisungen.**

```dockerfile
# Basis-Image: PHP 8.5 mit Apache Webserver

_____________ php:8.5-apache

# Ausführen eines Befehls beim Bauen des Images: Installieren von git und unzip mittels apt

_____________ apt update && apt install -y git unzip

# Lokale Datei composer.phar ins Image kopieren nach /usr/local/bin/composer

_____________ composer.phar /usr/local/bin/composer

# Arbeitsverzeichnis auf /var/www/html setzen

_____________ /var/www/html

# Umgebungsvariable APP_MODE auf "development" setzen

_____________ APP_MODE=development

# beim Start des Containers den Befehl `httpd-foreground` ausführen

_____________ ["httpd-foreground"]
```

---

### Aufgabe 2.3: Docker-Befehl anhand Diagramm (12 Punkte)

**Betrachten Sie das folgende Architektur-Diagramm und schreiben Sie den passenden `docker run`-Befehl für einen im Hintergrund laufenden Container:<br/> Gehen Sie davon aus, dass die abhängigen Ressourcen bereits vorhanden sind: Es ist NUR der eine "docker run"-Befehl als Lösung abzugeben:**
![](./aufgabe_2.3.png)

```
┌─────────────────────────────────────────────────────────┐
│                     Docker Host                          │
│                                                          │
│   ┌─────────────────────────────────────────────────┐   │
│   │            Container: "php-dev"                  │   │
│   │            Image: php:8.5-apache                 │   │
│   │                                                  │   │
│   │   Container-Port: 80  ◄──────  Host-Port: 8888  │   │
│   │                                                  │   │
│   │   /var/www/html  ◄──────  C:\webprojekt         │   │
│   │   (Bind Mount)                                   │   │
│   │                                                  │   │
│   │   Netzwerk: dev-network                          │   │
│   └─────────────────────────────────────────────────┘   │
│                                                          │
└─────────────────────────────────────────────────────────┘
```

**Schreiben Sie den vollständigen docker run Befehl:**

```
docker run ________________________________________________________________

___________________________________________________________________________

___________________________________________________________________________
```

---

## Teil 3: Docker Compose und Architektur (33 Punkte)

### Aufgabe 3.1: Docker Compose Lückentext (12 Punkte)

**Ergänzen Sie das folgende docker-compose.yaml für eine Webapplikation mit PHP und MySQL:**

Exponiert werden soll der Port 80 des Webserver-Containers auf Port 8080 des Hosts:

```yaml
# Definition der Services

_____________:

  # PHP Webserver Service
  webserver:
    # verwendetes Image definieren:
    _____________: php:8.5-apache

    # Port-Mapping:
    _____________:
      - "____________"

    # Bind-Volume von lokalem Folder:
    _____________:
      - ./src:/var/www/html

    # Abhängig von Datenbank-Container:
    _____________:
      - database

    # verwendetes gemeinsames Netzwerk:
    networks:
      - _______________

  # MySQL Datenbank Service
  database:

    _____________: mysql:8.0
    environment:
      MYSQL_ROOT_PASSWORD: secret123
      MYSQL_DATABASE: myapp

    # verwendetes DB-Data-Volume
    _____________:

      - _____________:/var/lib/mysql

    # verwendetes gemeinsames Netzwerk:
    _____________: 
      - app-network

# Definition der Netzwerke
networks:
  app-network: {}

# Definition der Volumes

_____________:
  db-data: {}
```

---

### Aufgabe 3.2: Architektur-Fragen (9 Punkte)

**a) Erklären Sie, warum im obigen docker-compose.yaml der Webserver vom Database-Service abhängig ist (depends_on). Was bewirkt dies? (3 Punkte)**

____________________________________________________________________________

____________________________________________________________________________

____________________________________________________________________________

**b) Im docker-compose.yaml wird für die Datenbank ein Volume "db-data" verwendet. Warum ist dies wichtig? Was würde passieren, wenn dieses Volume fehlen würde? (3 Punkte)**

____________________________________________________________________________

____________________________________________________________________________

____________________________________________________________________________

**c) Beide Services sind im Netzwerk "app-network" definiert. Wie kann der PHP-Container die Datenbank erreichen? Welchen Hostnamen verwendet er? (3 Punkte)**

____________________________________________________________________________

____________________________________________________________________________

---

### Aufgabe 3.3: Diagramm zeichnen (12 Punkte)

**Zeichnen Sie ein Architektur-Diagramm für folgende Beschreibung:**

Ein Dienst besteht aus 2 Docker-Containern:
- Container "nginx-proxy" (Image: nginx): nginx fungiert als Reverse-Proxy für den App-Server, und hört auf den TCP-Port 80 (im Container). Der Port soll gegen aussen exponiert sein.
- Container "app-server" (Image: node:18): Dies ist der Applikationsserver, der vom Reverse-Proxy angefragt wird. Er soll von aussen nicht direkt erreichbar sein (hört auch auf Port 80)
- Der App-Container startet die Datei "/app/server.js", welche über einen Bind-Mount vom Host eingebunden wird.
- Die beiden Container sind mit einem dedizierten Docker-Netzwerk verbunden
- Der Container "app-server" speichert seine Logfiles unter /app/logs. Diese Logs sollen vom Container-Host aus ebenfalls gelesen werden können.

**Zeichnen Sie das Diagramm mit allen Komponenten und Beschriftungen. Ergänzen Sie Werte, welche im Text nicht explizit angegeben wurden, mit einer eigenen Wahl!**

```
┌──────────────────────────────────────────────────────────────────────────┐
│                                                                            │
│                                                                            │
│                                                                            │
│                                                                            │
│                                                                            │
│                                                                            │
│                                                                            │
│                                                                            │
│                                                                            │
│                                                                            │
│                                                                            │
│                                                                            │
│                                                                            │
│                                                                            │
│                                                                            │
└──────────────────────────────────────────────────────────────────────────┘
```

---

## Punkteübersicht

| Teil      | Aufgabe                 | Punkte möglich | Punkte erreicht |
| --------- | ----------------------- | -------------- | --------------- |
| 1         | 1.1 Multiple Choice     | 21             |                 |
| 1         | 1.2 Begriffe-Zuordnung  | 6              |                 |
| 1         | 1.3 Freitext-Fragen     | 11             |                 |
| 2         | 2.1 Lückentext Befehle  | 12             |                 |
| 2         | 2.2 Dockerfile Lücken   | 12             |                 |
| 2         | 2.3 Befehl aus Diagramm | 12             |                 |
| 3         | 3.1 Compose Lückentext  | 12             |                 |
| 3         | 3.2 Architektur-Fragen  | 9              |                 |
| 3         | 3.3 Diagramm zeichnen   | 12             |                 |
| **Total** |                         | **107**        |                 |

**Note:** ________________ (5*Pt / Total + 1)

---

## Lösungen (für Lehrperson)

### Teil 1

**1.1 Multiple Choice:**
- a) Container teilen sich den Kernel des Host-Betriebssystems; Virtuelle Maschinen benötigen einen Hypervisor
- b) Container Runtime; Image; Container
- c) Falls das Image lokal nicht vorhanden ist, wird es vom Docker Hub heruntergeladen; Ein neuer Container wird basierend auf dem nginx-Image erstellt und gestartet
- d) Damit Container untereinander über ihre Container-Namen kommunizieren können (DNS-Auflösung); Um Container voneinander zu isolieren und nur gezielt miteinander kommunizieren zu lassen

**1.2 Begriffe-Zuordnung:**
A=2, B=4, C=6, D=5, E=1, F=3

**1.3 Freitext-Fragen:**
- a) Ein Image ist eine unveränderliche Vorlage/Blaupause, die alle Dateien und Konfigurationen enthält. Ein Container ist eine laufende Instanz eines Images, in der die Anwendung tatsächlich ausgeführt wird. Aus einem Image können mehrere Container erstellt werden.
- b) 1) DNS-Namensauflösung: Container können sich gegenseitig über Container-Namen erreichen. 2) Netzwerk-Isolation: Container in verschiedenen Netzwerken können nicht miteinander kommunizieren (Sicherheit).
- c) Bind Mount: Für Entwicklungsumgebungen, wenn Code lokal editiert und im Container ausgeführt werden soll. Managed Volume: Für Datenbankdaten, die persistent sein müssen aber keinen direkten Host-Zugriff benötigen.

### Teil 2

**2.1 Lückentext Docker-Befehle:**
- a) `docker run -d --name webserver -p 8080:80 nginx`
- b) `docker ps -a`
- c) `docker network create backend-net`
- d) `--network=backend-net` und `-v db-data:/var/lib/mysql`

**2.2 Dockerfile:**
```dockerfile
FROM php:8.5-apache
RUN apt update && apt install -y git unzip
COPY composer.phar /usr/local/bin/composer
WORKDIR /var/www/html
ENV APP_ENV=development
CMD | ENTRYPOINT ["httpd-foreground"]
```

**2.3 Docker-Befehl:**
```
docker run -d --name php-dev -p 8888:80 -v C:\webprojekt:/var/www/html --network=dev-network php:8.5-apache

je 2 Pt für:

-d
--name
-p
-v
--network
image
```

### Teil 3

**3.1 Docker Compose:**
```yaml
# Definition der Services
services:

  # PHP Webserver Service
  webserver:
    # verwendetes Image definieren:
    image: php:8.5-apache

    # Port-Mapping:
    ports:
      - "8080:80"

    # Bind-Volume von lokalem Folder:
    volumes:
      - ./src:/var/www/html

    # Abhängig von Datenbank-Container:
    depends_on:
      - database

    # verwendetes gemeinsames Netzwerk:
    networks:
      - app-network

  # MySQL Datenbank Service
  database:
    image: mysql:8.0
    environment:
      MYSQL_ROOT_PASSWORD: secret123
      MYSQL_DATABASE: myapp

    # verwendetes DB-Data-Volume
    volume:
      - db-data:/var/lib/mysql

    # verwendetes gemeinsames Netzwerk:
    networks: 
      - app-network

# Definition der Netzwerke
networks:
  app-network: {}

# Definition der Volumes
volumes:
  db-data: {}
```

**3.2 Architektur-Fragen:**
- a) depends_on stellt sicher, dass der Database-Container vor dem Webserver-Container gestartet wird. Der Webserver benötigt die Datenbank, um korrekt zu funktionieren.(depends_on bewirkt Startreihenfolge: 1pt. webserver braucht db: 2pt, depneds_on weiss NICHT, wann die DB wirklich "ready" ist.)
- b) Das Volume sorgt für Persistenz der Datenbank-Daten. Ohne Volume würden alle Daten beim Löschen/Neuerstellen des Containers verloren gehen.
- c) Der PHP-Container kann die Datenbank über den Service-Namen "database" erreichen. Docker Compose stellt automatisch DNS-Auflösung bereit.

**3.3 Diagramm:** (Bewertungskriterien)
- Docker Host als äusserer Rahmen (2 Pt)
- Beide Container mit korrekten Namen und Images (4 Pt)
- Port-Mapping bei nginx-proxy, beide Ports innen/aussen korrekt (2 Pt)
- Netzwerk mit Benennung mit beiden Containern verbunden (2 Pt)
- Volume als bind-mount in lokales Dir korrekt beim app-server (4 Pt: Bind mount, lokales dir, remote-dir, richtiger Container)
