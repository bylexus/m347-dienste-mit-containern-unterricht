# Lösung - Image vom Dockerhub in Betrieb nehmen - php

Nur für die Lehrperson, nicht in Moodle publizieren.

## Container erstellen

Im Verzeichnis mit den Dateien `test.php` und `php-logo.png` ausführen (PowerShell, bash und zsh):

```sh
docker run -d --name phpserver -p 8000:80 -v "${PWD}:/var/www/html/" php:8.5-apache
```

* `-p 8000:80`: Host-Port 8000 wird an den Container-Port 80 weitergeleitet
* `-v "${PWD}:/var/www/html/"`: Bind Mount des aktuellen Verzeichnisses. Der Container-Pfad ist anders als beim Image `httpd`.

Test: http://localhost:8000/test.php

## Typische Fehler

* URL ohne `test.php`: "403 Forbidden", da es keine `index.php` gibt und das Verzeichnis-Listing ausgeschaltet ist.
* Image `php` ohne `-apache`: Dieses Image enthält keinen Webserver.
* "port is already allocated": Der Container der http-Übung läuft noch.

## Bonus: beide Container gleichzeitig

Nur Name und Host-Port ändern. Der Container-Port bleibt bei beiden 80:

```sh
# im Verzeichnis der http-Übung:
docker run -d --name webserver -p 8000:80 -v "${PWD}:/usr/local/apache2/htdocs/" httpd

# im Verzeichnis der php-Übung:
docker run -d --name phpserver -p 8001:80 -v "${PWD}:/var/www/html/" php:8.5-apache
```

## Diagramm

Siehe [architektur.puml](./architektur.puml). Der Port 8000 gehört zum Docker-Host, der Port 80 zum Container.
