# Eigene Images bauen

## Ziel

Sie sollen in den nächsten 2 Lektionen kleine Applikationen als Docker-Images mit Dockerfiles umsetzen. Sie finden hier ein paar Projekte, zu denen es das Programm / Installationsanleitungen gibt. Sie sollen daraus eine "dockerisierte" Applikation bauen.

**Suchen Sie sich ein Projekt aus, das Sie interessiert!** Oder finden Sie sogar ein eigenes Projekt! Ziel ist,
dass Sie eine bestehende Software in ein Docker-Image "verpacken" können - NICHT ein bestehendes Image anwenden!

## Generelle Vorgabe

- Nutzen Sie KEINE bestehende, fertigen Images der jeweiligen Applikation (das wäre witzlos), sondern bauen Sie jeweils eigene Dockerfiles.
- Optimalerweise laden Sie benötigte Pakete (zip-Files, Installationsfiles etc.) gleich als Teil des Build-Vorgangs vom Netz - Stichwort `RUN curl`...

## Mögliche Projekte: Einfach

Folgende Projekte bestehen jeweils nur aus einem Container, und sind relativ einfach zum Umsetzen.

### statische Webseite aus M293

Im M293 (Web-Modul) bauen Sie eine Webseite mit 11ty. Bauen Sie daraus einen fix-fertigen Container:

1. das Image soll einen einfachen Webserver starten (z.B. mit Apache HTTP, nginx)
2. Ihr Image soll die fertig gebaute Webseite aus M293 (gebuildet mit 11ty) beinhalten (statische HTML-files)
3. Das Image soll OHNE Volume-Mount auskommen
4. Die Webseite soll zum Zeitpunkt des Image-Bauens aus Ihren 11ty-Quellen gebaut werden
5. **Verbesserung:** Das Image "baut" auch gleich die Webseite mit 11ty - d.h. Sie müssen nicht mal mehr die fertigen Webseiten liefern.

Das finale Image soll somit ohne Volume-Abhängigkeiten einen Webserver anbieten, der Ihre fertige Seite ausliefert.

### Docsify

Das Projekt [docsify](https://docsify.js.org/) ist eine kleine Dokumentations-Applikation, mit der Sie ganz einfach mit Markdown-Files eine Dokumentations-Webseite anbieten können.

1. Bauen Sie ein Dockerfile, welches Docsify als Webdienst anbietet
2. Die Dateien / Dokumentationen werden als volume bind eingebunden
3. Das Image können Sie nutzen, um Ihre Markdown-Notizen anzuzeigen. Sie können damit sogar "inline" PlantUML-Diagramme rendern: <https://github.com/imyelo/docsify-plantuml>
4. Erstellen Sie einen ersten Beispiel-Artikel, der das Dockerfile und das Setup des Images erklärt.


### Dokuwiki

[Dokuwiki](https://www.dokuwiki.org/) ist eine einfache
Wiki-Plattform, welche ohne Datenbank auskommt.

1. Bauen Sie ein Dockerfile, welches Docsify als Webdienst anbietet
2. Die Dateien / Dokumentationen werden als volume bind eingebunden
3. Erstellen Sie einen ersten Beispiel-Artikel, der das Dockerfile und das Setup des Images erklärt.

### Etherpad

[Etherpad](https://github.com/ether/etherpad-lite) ist ein kollaborativer Echtzeit-Editor, in dem mehrere User gleichzeitig Dokumente erstellen können.

Dazu gibt es, wie von vielen Tools, bereits fertige Docker-Images. Sie sollen sich aber an die manuelle Installation halten und ein eigenes Dockerfile / Image bauen:

<https://github.com/ether/etherpad-lite?tab=readme-ov-file#windows-macos-linux>

1. Konfigurieren Sie ein eigenes Dockerfile, welches ein Image für Etherpad konfiguriert
2. Bringen Sie Etherpad zum Laufen, so dass die Daten persistiert werden ( volumes ?)

### Jellyfin

[Jellyfin](https://jellyfin.org/) ist eine Mediencenter-Software, welches Ihnen eine ausgefeilte Web-Oberfläche anbietet.

Von Jellyfin gibt es bereits fertige Docker-Images. Als Übung können Sie Jellyfin jedoch auch selber in einem Docker-Image installieren:

<https://jellyfin.org/docs/general/installation/advanced/manual#portable-linux-install>


## Mögliche Projekte: komplexer, mehrere Dienste

Die unten vorgestellten Tools sind _etwas_ komplexer, was die Umsetzung als Docker-Image angeht. Wenn Sie Dockerfiles schon kennen, dann empfehle ich Ihnen, eines dieser Projekte umzusetzen.

Es gilt bei allen:

- erstellen Sie das oder die Dockerfiles, um das Applikations-Image zu bauen
- Bringen Sie Ihr eigenes Image zum Laufen, so dass die darin erstellten Daten persistiert werden
- Dokumentieren Sie kurz das Erstellen des Images (how-to) sowie das Erzeugen / Konfigurieren eines Containers damit


* **Piwigo**: Bildergalerie mit Mysql-DB: <https://de.piwigo.org/>
* **Lychee**: moderne Bildergalerie mit DB: <https://github.com/electerious/Lychee>
* **URL Shortener**: <https://yourls.org/>
* **Eigene Idee?**: Gerne dürfen Sie auch einen selbstgewählten Dienst als Dockerfile / Image umsetzen!

## Abgabe

Gilt für alle Projekte:

1. Sie geben das / die Dockerfiles sowie allenfalls notwendige Zusatzdateien alles zusammen **als .zip** in der Übung ab
2. Sie dokumentieren im Textfeld jeweils:
   1. wie das Image zu erstellen ist
   2. wie daraus ein Container erstellt und konfiguriert wird
   3. allfällige Zusatzinformationen

