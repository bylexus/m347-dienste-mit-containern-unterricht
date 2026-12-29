# Eigenes Image bauen - PHP Webserver mit composer

Diese Übung fasst die Unterrichts-Folien nochmals zusammen, sodass Sie dies nachvollziehen können.

## Ziel

Sie haben in eine der letzten Lektionen einen PHP-Web-Container mit Composer manuell konfiguriert.
Damit Sie oder andere Entwickler dies künftig nicht mehr "von Hand" machen müssen, bauen Sie Ihr eigenes Image, welches die notwendigen Tools bereits installiert und konfiguriert haben.

Sie haben am Schluss ein Docker-Image, von dem Sie eigene Container starten können. Das Image stellt bereit:

- einen Apache-Webserver mit PHP-Modul
- den Paketmanager `composer` vorinstalliert und ausführbar

## 1. Das Dockerfile

Erstellen Sie einen neuen Ordner, und erstellen Sie dort das File `Dockerfile` (ohne Endung, grosses D):

```Dockerfile
# 
# Das Basis-Image: Wir starten mit dem bestehenden PHP-Image mit Apache Webserver:
FROM php:8.5-apache

# Installieren der notwendigen Pakete:
RUN apt update
RUN apt install -y git unzip

# Aktivieren des Apache-Moduls "rewrite" (für "sprechende" URLs)
RUN a2enmod rewrite

# Installieren von php composer, dem Paketmanager für PHP:
# Ich habe das Paket vorgängig von Hand heruntergeladen:
# (siehe https://getcomposer.org/download/)
# Wir kopieren das lokale File in das Image:
COPY composer.phar /usr/local/bin/composer
# ... und fügen "Executable"-Rechte hinzu, damit man composer einfach starten kann:
RUN chmod +x /usr/local/bin/composer

######################################################
##### Ooooder Sie führen die Anweisungen unter https://getcomposer.org/download/ direkt als
##### RUN-Kommandos aus! Dann müsssen Sie das File nicht manuell herunterladen!
######################################################

# Warum können wir die slimphp-Library nicht gleich hier
# installieren?
# RUN composer require  slim/slim:"4.*"
# RUN composer require guzzlehttp/psr7 "^2"

# Wir brauchen auch keine CMD-Anweisung: Dies übernimmt das Basis-Image
# (Starten des Webservers) schon für uns.
```

Wir machen hier (fast) dasselbe, wie wir letztes Mal schon manuell via Kommandozeile gemacht haben.<br>
Sie sehen, dass wir hier `composer.phar` vom lokalen Folder kopieren - Laden Sie also das notwendige File dazu hier herunter:<br>
<https://getcomposer.org/download/>

**Alternativ / Besser:**

Führen Sie die in der composer-Anleitung beschriebenen Befehle **DIREKT ALS RUN-Kommandos** im Dockerfile aus: So müssen Sie nicht mal mehr das `composer.phar` herunterladen!

## 2. Bau des Images

Im Folder mit dem Dockerfile führen Sie folgendes aus:

```sh
cd /pfad/zu/Ihrem/Ordner
(so siehts darin aus)
.
├── composer.phar (optional, wenn Sie dies manuell heruntergeladen haben)
└── Dockerfile

docker build -t php-composer-dev ./  # <--- "." ist das aktuelle Verzeichnis
```

Damit bauen Sie Ihr eigenes Image, namens `php-composer-dev`.

Nach Abschluss des Builds können Sie dies prüfen:

```sh
docker images

REPOSITORY             TAG       IMAGE ID       CREATED             SIZE
php-composer-dev       latest    1b84c97b279c   1 minute ago        600MB
```

Sie sehen, dass automatisch der Tag "latest" gesetzt wurde. Wenn Sie mehrere Versionen Ihres Images erstellen wollen,
können Sie den Tag beim Build angeben:

```sh
docker build -t php-composer-dev:v1.2.0 ./
```

Danach sehen Sie 2 verschiedene Versionen:

```sh
docker images

REPOSITORY                                  TAG               IMAGE ID       CREATED             SIZE
php-composer-dev                            latest            1b84c97b279c   1 minute ago        600MB
php-composer-dev                            v1.2.0            28c77fa0a8e1   1 minute ago        600MB
```

## 3. Erstellen eines Containers mit unserem Image

Nun da wir ein eigenes Image haben, können wir ganz einfach einen Container starten, und
unsere SlimPHP-App damit ausliefern:

```sh
docker run -d --name slimtest -ti -p 8888:80 -v "${pwd}/phpprojekt:/var/www/html" php-composer-dev
```

Die manuellen Schritte wie beim ersten Mal entfallen, wir haben nun bereits ein fix-fertig "montiertes" Image!

Sie können genau so wie beim vorherigen Image darin weitere Kommandos ausführen:

```sh
PS> docker exec -ti slimtest bash

sh> composer require slim/slim:"4.*"
sh> composer require guzzlehttp/psr7 "^2"
```

**Warum führen wir die beiden Composer-Befehle erst jetzt, im laufenden Container aus, und nicht schon zur Zeit des Image-Builds?**

## Zusammenfassung

Diese Aufgabe führt Sie Schritt-für-Schritt durch das Erstellen eines Dockerfiles und das Bauen eines Images damit durch. Überlegen Sie sich:

* Haben Sie alle Schritte verstanden?
* Wenn nicht: FRAGEN SIE! Diese Konzepte sind wichtig / grundlegend für das weitere Verständnis des Moduls.
