# SlimPHP Dev-Container - Schritt für Schritt

In dieser Anleitung erstellen Sie einen PHP-Entwicklungscontainer mit Bind Mounts. Dies ermöglicht es Ihnen, lokal im Code-Editor zu programmieren und den Code im Container zu testen.

## Schritt 1: Verzeichnis für das Projekt erstellen

Erstellen Sie auf Ihrem lokalen Rechner ein neues Verzeichnis für das PHP-Projekt:

```bash
mkdir phpprojekt
cd phpprojekt
```

## Schritt 2: Docker-Container starten

Starten Sie einen neuen Container vom Image `php:8.4-apache` mit einem Bind Mount:

```bash
docker run -d --name slimtest -ti -p 8888:80 -v "${pwd}/phpprojekt:/var/www/html" php:8.4-apache
```

**Erklärung der Parameter:**
- `-d`: Container läuft im Hintergrund
- `--name slimtest`: Name des Containers
- `-ti`: Interaktiver Modus (für späteren Zugriff)
- `-p 8888:80`: Port-Mapping (localhost:8888 → Container:80)
- `-v "${pwd}/phpprojekt:/var/www/html"`: Bind Mount (lokales Verzeichnis → Container-Webroot)
- `php:8.4-apache`: Das verwendete Docker-Image

## Schritt 3: Test - Verbindung prüfen

Erstellen Sie im lokalen Verzeichnis `phpprojekt` eine Test-Datei:

**Datei: `phpprojekt/test.php`**
```php
<?php
// Datei: phpprojekt/test.php
echo "<h1>Hello World!</h1>";
```

Öffnen Sie nun im Browser: `http://localhost:8888/test.php`

Sie sollten die Meldung "Hello World!" sehen. Das Bind Mount funktioniert!

## Schritt 4: In den Container gehen und Dependencies installieren

Öffnen Sie eine interaktive Shell im Container:

```bash
docker exec -it slimtest bash
```

Sie sind jetzt innerhalb des Containers. Führen Sie die folgenden Befehle aus:

### 4a: Notwendige Tools installieren

```bash
apt update
apt install git unzip
```

### 4b: Apache rewrite-Modul aktivieren

```bash
a2enmod rewrite
service apache2 reload
```

Dies ermöglicht "sprechende URLs" in SlimPHP (z.B. `/api/users` statt `/index.php?route=api/users`).

### 4c: PHP Composer installieren

Composer ist der Paketmanager für PHP. Installieren Sie ihn:

```bash
php -r "copy('https://getcomposer.org/installer', 'composer-setup.php');"
php composer-setup.php
php -r "unlink('composer-setup.php');"
mv composer.phar /usr/local/bin/composer
```

### 4d: SlimPHP installieren

Installieren Sie das Slim-Framework und die benötigten Abhängigkeiten:

```bash
composer require slim/slim:"4.*"
composer require guzzlehttp/psr7 "^2"
```

Danach können Sie die Shell mit `exit` verlassen:

```bash
exit
```

## Schritt 5: SlimPHP-Anwendung erstellen

Erstellen Sie im lokalen Verzeichnis `phpprojekt` folgende zwei Dateien:

### 5a: `.htaccess` (Achtung: Der Punkt am Anfang ist wichtig!)

**Datei: `phpprojekt/.htaccess`**
```
RewriteEngine On
RewriteCond %{REQUEST_FILENAME} !-f
RewriteCond %{REQUEST_FILENAME} !-d
RewriteRule ^ index.php [QSA,L]
```

Diese Datei leitet alle Anfragen, die keine existierenden Dateien oder Verzeichnisse sind, an `index.php` weiter.

### 5b: `index.php` mit SlimPHP-App

**Datei: `phpprojekt/index.php`**
```php
<?php

use Psr\Http\Message\ResponseInterface as Response;
use Psr\Http\Message\ServerRequestInterface as Request;
use Slim\Factory\AppFactory;

require __DIR__ . '/vendor/autoload.php';

$app = AppFactory::create();

$app->get('/', function (Request $request, Response $response, $args) {
	$response->getBody()->write("<h1>Hello world!</h1>");
	return $response;
});

$app->run();
```

## Schritt 6: Anwendung testen

Öffnen Sie im Browser: `http://localhost:8888/`

Sie sollten die Meldung "Hello world!" sehen. Ihre erste SlimPHP-Applikation ist am Laufen!

## Schritt 7: Entwicklung - lokale Änderungen

Sie können nun lokal im Verzeichnis `phpprojekt` Änderungen vornehmen. Der Container wird die Dateien sofort ausliefern:

1. Öffnen Sie `index.php` im lokalen Code-Editor (VS Code, PhpStorm, etc.)
2. Ändern Sie den Text von "Hello world!" zu etwas anderem
3. Speichern Sie die Datei
4. Laden Sie `http://localhost:8888/` im Browser neu
5. Ihre Änderung wird sofort sichtbar sein!

## Zusammenfassung

Sie haben sich einen Entwicklungs-Container mit PHP und Apache aufgebaut und können nun:

✓ Lokal im Code-Editor programmieren  
✓ Code im Container testen  
✓ Schnelle Feedback-Schleifen haben  
✓ Eine standardisierte Entwicklungsumgebung nutzen  

Dies erspart Ihnen Installationen und Konfigurationen einer lokalen Entwicklungsumgebung mit PHP auf dem lokalen Rechner und ermöglicht einfaches Sharing von Entwicklungsumgebungen mit anderen Entwicklern.

## Hilfreiche Befehle

```bash
# Container stoppen
docker stop slimtest

# Container wieder starten
docker start slimtest

# Container löschen
docker rm slimtest

# Container-Logs ansehen
docker logs slimtest

# In den Container gehen
docker exec -it slimtest bash
```

## Nächste Schritte

In der nächsten Lektion werden wir diesen Prozess mit einem **Dockerfile automatisieren**, damit Sie nicht jedesmal diese Befehle manuell eingeben müssen.
