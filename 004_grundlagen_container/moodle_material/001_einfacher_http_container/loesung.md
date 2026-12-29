# Lösung - Image vom Dockerhub in Betrieb nehmen - http

Nur für die Lehrperson, nicht in Moodle publizieren.

## Container erstellen

Im Verzeichnis mit der Datei `index.html` ausführen (PowerShell, bash und zsh):

```sh
docker run -d --name webserver -p 8000:80 -v "${PWD}:/usr/local/apache2/htdocs/" httpd
```

* `-p 8000:80`: Host-Port 8000 wird an den Container-Port 80 weitergeleitet
* `-v "${PWD}:/usr/local/apache2/htdocs/"`: Bind Mount des aktuellen Verzeichnisses. Den Container-Pfad finden die Lernenden auf der Dockerhub-Seite von `httpd`.

Test: http://localhost:8000

## Typische Fehler

* Die Datei heisst nicht `index.html`: Der Webserver zeigt ein Verzeichnis-Listing statt der Seite. Die Seite ist nur mit dem Dateinamen in der URL erreichbar.
* Falscher Container-Pfad (z.B. `/var/www/html`): Es erscheint die Standard-Seite "It works!".
* Port 8000 ist bereits belegt, z.B. vom Container aus dem Experiment: `docker ps`, dann `docker stop [container-name]`.

## Diagramm

Siehe [architektur.puml](./architektur.puml). Der Port 8000 gehört zum Docker-Host, der Port 80 zum Container.
