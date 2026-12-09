# Projekt mit Docker-Compose (LBV 50%)

## Ziel

Sie erstellen in den nächsten 3 Einheiten ein eigenes Projekt mit Docker Compose: Ziel ist, dass Sie einen selbstgewählten Dienst konfigurieren, erstellen und orchestrieren können. Eine **Dokumentation** dazu geben Sie ebenfalls mit ab, welche auch bewertet wird.

## Vorgaben

* Wählen Sie ein Projekt, ein Dienst Ihrer Wahl
* Es müssen **mind. 2 Docker-Container** dafür konfiguriert werden (es dürfen aber auch mehr sein).
* Die Dokumentation soll **ebenfalls als zusätzlicher Dienst** (zu den >= 2 Diensten dazu) angeboten werden: Wählen Sie selber, mit welchem Tool Sie die Dokumentation umsetzen wollen! Sie haben jetzt schon einige Beispiele kennen gelernt.
* die Dienste müssen mit `docker compose` erstellt und orchestriert werden. Sie dürfen bestehende Images vom Dockerhub nutzen, ABER:
* **mind. 1 Container muss mittels Dockerfile erstellt/angepasst/konfiguriert werden** (also nicht einfach 2 fertige Images "zusammenstöpseln")
* Sie erstellen eine kleine Dokumentation dazu:
  * **Siehe unten**, ausführliche Beschreibung und Bewertung der Dokumentation

Das Projekt muss so gewählt werden, dass Sie in 3 Einheiten fertig werden!

## Abgabe, Präsentation

**Abgabe ist nach der letzen Lektion der Projektarbeit, am Abend!** Ich werde am Tag darauf mit Korrigieren beginnen.

Sie geben das ganze Projekt als zip-File mit allen notwendigen Dateien ab. Die Dokumentation (siehe unten, ebenfalls im zip) ist ebenfalls als Dienst Teil der Abgabe.

Ich werde Ihr Projekt folgendermassen starten:

```
unzip /pfad/zu/ihrem/zip
cd /pfad/zu/ihrem/projekd
docker compose up
```

Danach müssen alle Ihre Dienste ohne weitere Konfiguration funktionieren!


## Ideen

Hier ein paar Ideen, was Sie implementieren _könnten_ (Aber Sie dürfen / sollen gerne auch eigene Ideen umsetzen):

* [Wordpress](https://de.wordpress.org/download/)-Installation mit MySQL-Datenbank
* [Nextcloud](https://hub.docker.com/_/nextcloud/)-Instanz
* [Mediawiki](https://www.mediawiki.org/wiki/Manual:Installing_MediaWiki): Erstellen Sie Ihre eigene Wikipedia-Instanz!
* YOURLS URL Shortener: <https://hub.docker.com/_/yourls>
* Bildergalerie mit HomeGallery: <https://github.com/xemle/home-gallery>
* Issue-Tracking-System "Redmine": <https://hub.docker.com/_/redmine/>
* Minecraft-Server (Java)

... und so weiter! Weitere Inspirationen finden Sie auch hier: <https://awesome-docker-compose.com/>

## Vorgaben und Bewertung, Dokumentation

Diese Projektarbeit zählt zu **50% zur Modulnote**.

### Anmerkung zum Einsatz von LLMs

Sie dürfen LLM-Tools zur Hilfe beiziehen, ABER:

1. Passen Sie auf, dass Sie nicht in die Lern-Falle tappen: Mit KI kann man schnell Konfigurationen generieren lassen, **aber Sie lernen nichts dabei!**
2. Sie **müssen** verstehen, was Sie machen!
3. Ich möchte keine KI-generierten Kommentare / Dokumentationen  sehen: Schreiben Sie die Kommentare selber! Sollte ich das Gefühl haben, KI-generierte Inhalte zu lesen, werde ich Abzüge machen!
4. Im Zweifel behalte ich mir vor, Sie mündlich punktuell zu prüfen / zu befragen! Sie müssen Auskunft geben können über die technischen Aspekte, die Sie abgegeben haben!

### technische Vorgaben

* Alle Dienste müssen als Docker-Dienst mittels docker-compose umgesetzt werden
* keine zusätzliche Konfiguration notwendig: `docker compose up` muss genügen
* mind 1 Dienst muss mit einem eigenen Dockerfile definiert / konfiguriert werden
* Sie schreiben die Dokumentation im Dienst Ihrer Wahl. Bevorzugt wird ein Dienst, in dem Sie Markdown (.md) schreiben können (bsp: `docsify`). Dieser ist ebenfalls Teil der docker-compose-Konfiguration. Der Dokumentationsdienst **muss auf TCP-Port 10000** zur Verfügung stehen

### Dokumentation: Inhaltliche Vorgaben

* kurze Beschreibung, was Ihr Dienst anbietet, was er macht
* How-to: Beschreibung der Kommandos zum Starten/Stoppen/Builden/Löschen des Dienstes
* Beschreibung der Architektur
  * Komponentendiagramm der Dienste inkl. Container, Ports, Netzwerke, Volumes, und wie diese zusammenhängen
  * textuelle Beschreibung der einzelnen Dienste: Was machen sie, welche Rolle haben sie im Projekt?
* Kommentieren der eigenen Dockerfiles:
  * Vorgabe ist, dass Sie einen der Dienst-Container mittels eigenem Dockerfile erstellen
  * nennen Sie den Container, das Dockerfile dazu
  * erklären Sie Schritt für Schritt, Zeile für Zeile, was in dem Dockerfile passiert.
* Kommentieren des Docker-Compose-Files:
  * erklären Sie Schritt für Schritt, Zeile für Zeile, was im Compose-File definiert ist (was macht die Konfiguration, warum haben Sie diese so konfiguriert)
* **Umfang**: Ca. 2-3 A4-Seiten

### Abgabe

* Projektdateien als .zip-File: Ich extrahiere das zip, und starte `docker compose up` im extrahierten Verzeichnis - dann muss alles laufen
* Dokumentation als Teil / als Dienst erreichbar unter TCP Port 10000

### Bewertung

Bewertet wird nach folgendem Raster:

* 100% der Punkte = Perfekt gelöst, lässt keine Wünsche offen
* 66% der Punkte = Gut gelöst, könnte aber ausführlicher / besser gemacht werden / es fehlen Kleinigkeiten
* 33% der Punkt = Mangelhaft, nicht vollständig, nicht korrekt
* 0 Punkte = Nicht vorhanden

| **Bewertungspunkt**                                                     | **max. Punkte** | **erreicht** |
| ----------------------------------------------------------------------- | --------------- | ------------ |
| **Dokumentation**                                                       |                 |              |
| auf Port 10000, läuft                                                   | 1               |              |
| Projektbeschreibung vorhanden und verständlich                          | 2               |              |
| Howto vorhanden und durchführbar                                        | 2               |              |
| Architekturdiagramm korrekt und Vollständig, entspricht der Abgabe      | 3               |              |
| Architekturbeschreibung vorhanden, entspricht und ergänzt das Diagramm  | 2               |              |
| Dockerfile-Erklärung vorhanden, vollständig, korrekt                    | 3               |              |
| Compose-File-Erklärung vorhanden, vollständig, korrekt                  | 3               |              |
| **Dienste**                                                             |                 |              |
| Umfang erfüllt                                                          | 2               |              |
| ein Dienst mittels Dockerfile erstellt                                  | 3               |              |
| Security: Dienste exponieren nur, was notwendig ist                     | 3               |              |
| alle Konfigurationsfiles sauber und verständlich kommentiert            | 2               |              |
| Dienste definieren alle Abhängigkeiten untereinander und Persistenzen   | 4               |              |
| Dienste können mittels `docker compose up` ohne Fehler gestartet werden | 4               |              |
| **Zusätzlich**                                                          |                 |              |
| Alles sauber abgegeben, gute Rechtschreibung, Formalitäten erfüllt      | 1               |              |
| **Total**                                                               | **35**          |              |


