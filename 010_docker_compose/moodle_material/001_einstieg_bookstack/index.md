# Einstieg: Compose-Übung: PHP+MariaDB-App: BookStack

Diese Übung dient dazu, Ihnen das notwendige Wissen rund um docker compose, also die Dienstorchestrierung, beizubringen.
Sie ist als **Einstieg** gedacht und führt Sie Schritt-für-Schritt durch den Aufbau.

## Ziel

Sie erstellen einen Dienst, der [BookStack](https://www.bookstackapp.com/), eine selbst-hostbare Wiki-Plattform, bestehend aus einer PHP-Web-Applikation und einer MariaDB-Datenbank (Fork von MySQL, kompatibel), anbietet.


## Schritt 1: Architektur

Bookstack besteht aus zwei Diensten:

* der **PHP-Webserver** liefert die Applikation und dient als Oberfläche / User-Interface.
  Sie bietet einen **HTTP-Dienst** an (default: TCP-Port 80), welche von Browsern aufgerufen werden kann.
  Der Webserver benötigt ein Bound Volume für Konfigurationsdaten.
* Die Daten / Inhalte werden in einer **MariaDB-Datenbank** gespeichert. Dies ist ein MariaDB-Server, der auf Port 3306 läuft.
* Der Web-Server muss mit der Datenbank über ein Docker-Netzwerk kommunizieren können.
* Die Datenbank soll NICHT erreichbar sein von aussen (Clients haben keinen Zugriff)

Die Architektur sieht also ziemlich genau so aus, wie in den Unterrichtsfolien gezeigt:

<img src="./php-db.drawio.png" alt="Architektur" width="400">

Überlegen Sie sich, welche Dienste, Volumes, Netzwerk, Port-Freigaben Sie für diese Architektur benötigen!

## Schritt 2: Definieren der Dienste

Für die Definition dieser Dienste wird ein `docker-compose.yaml`-File benötigt. Damit Sie dies nicht selber erfinden müssen, nehmen wir das Beispiel von Bookstack.

1. Erstellen Sie einen neuen Ordner
2. Darin erstellen Sie die Datei `docker-compose.yaml`
3. Nehmen Sie das Beispiel von <https://codeberg.org/bookstack/devops/src/branch/main/config/lsio-docker/docker-compose.yml>,
   und **passen dies nach Ihren Bedürfnissen an**

**Ziel:**

- Sie verstehen die einzelnen Zeilen / Konfigurationen
- Sie recherchieren selbständig das fehlende Wissen:
  - Manual Docker Compose: <https://docs.docker.com/compose/>
  - compose File Reference: <https://docs.docker.com/reference/compose-file/>
  - docker-compose cheatsheet: <https://www.glukhov.org/post/2025/07/docker-compose-cheatsheet/>

## Schritt 3: Starten der Dienste und Konfiguration

Starten Sie nun die Dienste, welche Sie im compose-File definiert haben:

In einem (Powershell-)Terminal führen Sie aus:

```
cd /pfad/zu/Ihrem/Projektordner
docker compose up -d
```

Docker compose baut/holt nun die notwendigen Docker-Images, konfiguriert Volumes und Netzwerke,
und startet die konfigurierten Container - alles "automatisch"!

Wenn alles klappt, können Sie die Applikation bereits im Browser aufrufen. **Wie lautet das Standard-Login nach dem Erstsetup? Recherchieren Sie dies in der offiziellen Bookstack-Doku!**

## Schritt 4: Debugging, Dienst-Management

In diesem Kapitel lernen Sie, wie Sie diese Dienste nun inspizieren und verwalten.

### Inspektion: logging

Sollte der Start im letzten Kapitel nicht geklappt haben, oder müssen Sie einem Container-Problem auf den Grund gehen, ist es wichtig, dass Sie an die Container-Logs herankommen: Alle Container loggen (mehr oder weniger sinnvolles) Informationen, die für die Fehlersuche wichtig sein können.

**Inspizieren Sie die Logs des Web-Containers**

gehen Sie dazu wieder im Terminal in Ihren Projektordner:

```
cd /pfad/zu/Ihrem/Projektordner

# genereller Log-Output ALLER Dienstes:
docker compose logs

# genereller Log-Output EINES Dienstes (hier: dienst 'bookstack')
docker compose logs bookstack

# Live-Nachverfolgung von Logs:
docker compose logs -f bookstack
```

### starten, stoppen, status

Mit docker compose können Sie die gesamte Infrastruktur managen. Probieren Sie folgende Kommandos:

```
# Stoppen aller Dienste, Entfernen aller container und Entfernen aller Ressourcen:
# (Volumes bleiben bestehen):
docker compose down

# alles wieder erstellen, starten:
# '-d' bedeutet: "daemon mode" --> im Hintergrund starten
docker compose up -d

# Container stoppen/starten, aber OHNE sie zu zerstören:
docker compose stop
docker compose start

# Was läuft gerade?
docker compose ps

# Live-Statistiken zu den Diensten:
docker compose stats

# Hilfe zu Kommandos:
docker compose help
docker compose [sub-kommando] help
```

**Spielen Sie etwas mit den Kommandos! Machen Sie sich mit deren Funktionsweise vertraut!**

## Tests

* Sie können alle Dienste mittels `docker compose up -d` starten
* Sie können die Web-Oberfläche von Bookstack aufrufen und sich einloggen
* Die Daten bleiben persistent, auch nach `down / up`

## Abgabe / Artefakte

* `docker-compose.yaml` 
* weitere zugehörige Dateien, falls notwendig

... alles zusammen schön gezippt!

## Doku-Pointer

* Manual Docker Compose: <https://docs.docker.com/compose/>
* Compose File Reference: <https://docs.docker.com/reference/compose-file/>
* docker-compose cheatsheet: <https://www.glukhov.org/post/2025/07/docker-compose-cheatsheet/>

