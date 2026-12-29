# Lektion 4 - Grundlagen Container

## Themen

- Was sind Container? Was ist Docker?
- Architektur-Übersicht
- Konzepte: Container, Ports, Bind Mounts (Networks und Volumes nur kurz, Vertiefung in Lektionen 5-7)
- Docker-Hub, erste Images nutzen (docker run, Management-Kommandos)

## Ziele

- Sie wissen, was 'Linux Container' sind
- Sie kennen die grundlegende Architektur von Containern
- Sie kennen den Unterschied zu virtuellen Maschinen
- Sie können selber bestehende Images vom Docker Hub laden und in Betrieb nehmen

## Unterrichts-Ablauf

1. Experiment: `httpd`-Container ohne und mit Port Mapping
2. Theorieblock: Container, Docker, Architektur, Konzepte
3. Praxis: Docker-Hub, bestehende Images laufen lassen:
   1. welcome-to-docker, wichtige Kommandos
   2. Apache Web-Server für statische Seite: Schüler sollen
      selber herausfinden, wie ihre Seite von einem Apache-Image angezeigt werden kann:
      - Apache HTTP Image in Betrieb nehmen
      - Port Mapping
      - Bind Mount
      - Container-Start
   3. Dokumentieren mittels PlantUML-Diagramm

## Material

- Moodle-Übungen: `moodle_material/`, Lösungen jeweils in `loesung.md` und `architektur.puml` (nicht publizieren)

## Detailplan

Dauer: 90min

| Dauer | Task                                                                                        | Sozialform                 |
| ----- | ------------------------------------------------------------------------------------------- | -------------------------- |
| 10min | Ziele, Experiment: `httpd` ohne / mit `-p 8000:80`. Zuerst vermuten, dann testen            | Partnerarbeit              |
| 15min | Virtualisierung, Container (Folien, 7min). Danach Vor-/Nachteile VM vs. Container:          | Vortrag, dann Think-Pair-Share |
|       | zu zweit notieren (5min), mit der Folie vergleichen (3min)                                  |                            |
| 10min | Docker-Architektur, Ressourcen, Port Mapping (Bezug zum Experiment), Bind Mounts            | Vortrag, mit Schülerfragen |
| 10min | welcome-to-docker, wichtige Docker-Kommandos: alle tippen mit                               | Interaktiv, zusammen       |
| 35min | Moodle-Aufgaben, inkl. PlantUML-Diagramm:                                                   | Einzelarbeit, Moodle       |
|       | - Pflicht: Apache-HTTP-Container mit eigener Seite                                          |                            |
|       | - Erweiterung: PHP-Container mit Beispiel-Script                                            |                            |
|       | - Bonus: beide gleichzeitig, Ports 8000 und 8001                                            |                            |
|       | Schüler erarbeiten Wissen selbständig aus Internet                                          |                            |
|       | Notwendiges Wissen: Bind Mount, Port Mapping, Container-Start                               |                            |
| 10min | Review: Schüler zeigen und erklären ihre Lösung (Kommando, Diagramm)                        | Plenum                     |
|       | Ziel: alle Schüler können eine eigene Seite mit dem httpd-Image als Container bereitstellen |                            |
