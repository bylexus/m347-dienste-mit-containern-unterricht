# Einfach: Load-Balancer für Web-App

Erinnern Sie sich noch an die Übung aus Lektion 5 - Load-Balancer für Web-Applikation? In dieser Übung bauen Sie die damals manuell erstellten Dienste als docker-compose-Dienste auf.

## Ziel

Lesen Sie nochmals die Übung "Webseite mit Load-Balancer" aus Lektion 5. Dort haben Sie manuell folgende Architektur aufgebaut:

<img src="./szenario.svg" alt="Load-Balancer-Architektur" width="300">

Ziel ist, dass Sie diese Architektur als Docker-Compose-Umsetzung definieren, sodass die gesamte Infrastruktur mit docker compose gemanagt werden kann.


## Schritt 1: Übung aus Lektion 5 nochmals verinnerlichen

Lesen Sie nochmals die Übung aus Lektion 5 durch - und falls noch nicht geschehen, überlegen Sie sich nochmals, was Sie alles (manuell) tun mussten, um diese Umgebung zu definieren.

## Schritt 2: Definieren der Dienste

Für die Definition dieser Dienste wird ein `docker-compose.yaml`-File benötigt.

Definieren Sie im compose-File (hier mit Stichworten für die Konfigurationsattributen):

- die notwendigen Dienste (`services`) mit:
  - dem verwendeten Image (`image`)
  - ODER einer `build`-Config, um den Container von einem Dockerfile zu bauen
  - den notwendigen Umgebungsvariablen (`environment`)
  - den exponierten Ports (`ports`)
  - den benötigten persistenten Volumes (`volumes`)
  - den notwendigen Abhängigkeiten (`depends_on`)
- die notwendigen service-weiten Netzwerken (`networks`)
- die notwendigen persistenten managed volumes (`volumes`)

1. Erstellen Sie einen neuen Ordner
2. Darin erstellen Sie die Datei `docker-compose.yaml`
3. entwickeln Sie die Dienste darin
4. **Wichtig!** Geben Sie jedem Applikationsserver ein anderes Inhalts-File (z.B. mit "Seite 1", "Seite 2" etc.)! So können Sie sehen, ob der Load-Balancer tatsächlich die Anfragen verteilt!
5. ebenfalls in den Ordner gehören alle benötigten zusätzlichen Dateien wie Dockerfiles, Konfigurationsdateien, Webseiten-Files etc.

**Ziel:**

- Sie können die einzelnen Zeilen / Konfigurationen selbständig erstellen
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

Wenn alles klappt, können Sie die Applikation via Load-Balancer nun über einen Browser erreichen.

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

# genereller Log-Output EINES Dienstes (hier: dienst 'nginx')
docker compose logs nginx

# Live-Nachverfolgung von Logs:
docker compose logs -f nginx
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
* Sie können die Webseite via Load-Balancer aufrufen
* Mehrere Reloads zeigen jeweils andere Webseiten-Inhalte an (da die App-Server unterschiedliche Inhalte konfiguriert haben)

## Abgabe / Artefakte

gesamter Projekt-Ordner mit allen zugehörigen Dateien als zip

## Doku-Pointer

* Manual Docker Compose: <https://docs.docker.com/compose/>
* Compose File Reference: <https://docs.docker.com/reference/compose-file/>
* docker-compose cheatsheet: <https://www.glukhov.org/post/2025/07/docker-compose-cheatsheet/>

