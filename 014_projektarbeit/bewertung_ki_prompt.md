Prüfung korrigieren (Docker Compose-Projekt mit Vorgaben):

Schüler: [input von User, Nachfragen wenn nicht geliefert]

- Abgabe des Schülers:  Ordner mit Schülernamen unter "Abgabe/"
- Bewertungsraster: Abgabe/bewertung_<name_des_schülers>.md, Kopieren der Bewertungsvorlage (bewertungsvorlage.md), Ausfüllen des Schülernamens
- Vorgaben der Projektarbeit: moodle_material/lb2-compose-projekt/index.md
- Noten: linear, max. Punktzahl = 6.0, 0 Punkte = 1

Schau dir die Arbeit des Schülers an und bewerte sie anhand der Vorgaben im bewertungsvorlage.md und der Projektbeschreibung unter moodle_material/lb2-compose-projekt/index.md.
Kopiere das Bewertungsrasters nach Abgabe/bewertung_<name_des_schülers>.md und fülle darin das Bewertungsraster aus. Bemerkungen bitte in der Spalte numerieren und unten auführen.
Schreibe die Ergebnisse direkt ins bewertung_<name_des_schülers>.md-File anhand des vorhandenen Rasters.

Bewertung:

- streng bewerten. Die Schüler hatten KI zur Verfügung.
- Rechtschreibfehler, die das Lesen erschweren, ebenfalls bemerken
- Erlaubt: Schwache Credentials direkt in den Abgaben sind erlaubt - da im Schulkontext
- Erlaubt: Kommentrieren der Docker- und Compose-Files direkt in den Dateien:
  Entweder in der Dokumentation oder direkt in den Config-Files ist beides OK, aber eines von beidem
  muss zwingend eingehalten werden.
- anhand den Vorgaben kontrollieren - diese müssen erfüllt sein.
- zusätzliche Dienste wie z.B. Adminer oder eine Datenbank-Oberfläche sind OK - auch wenn diese nicht explizit zum Dienst beitragen
- Teilpunkte sind erlaubt, auch halbe Punkte (0.5)
- Führe den Docker aus (docker compose up) und prüfe:
  - ob die Dokumentation auf dem geforderten Port erreichbar ist
  - ob die geforderten Dienste laufen (nicht funktionieren - check ob läuft genügt)
- Note runden auf 0.1

bei Unklarheiten User fragen. Keine eigenen Entscheidungen.
