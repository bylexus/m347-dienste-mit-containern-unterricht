# Projektarbeit M347 – Diskussion: PCA-Auswahl und Lab-Registry (SJ 26/27)

* Stand: 09.12.2026 (Diskussionsphase, noch nichts umgesetzt)
* Semester: Februar – Juli 2027, **17 Einheiten à 90 min** (bisher 18)
* Grundlage: Kompetenzmatrix `004_Unterrichts-Unterlagen/M347-Kompetenzmatrix.pdf`, Projektarbeit-Auftrag `moodle_material/lb2-compose-projekt/index.md`, Bewertungsvorlage `bewertungsvorlage.md`

## Ausgangslage

* Kompetenzen C1/C2 (Containerdienstleister auswählen) und E1 (Praxis beim Public-Cloud-Anbieter) wurden bisher vernachlässigt.
* Die bestehende Projektarbeit (Compose-Stack, ≥ 2 Dienste, 1 eigenes Dockerfile, Doku auf Port 10000) ist mit KI-Tools relativ einfach umsetzbar.
* Ziel: C1/C2 (und eventuell E1) in die Projektarbeit (Einheiten 014–016) einbauen.
* Einheit 018 (Bonus) fällt weg. Einheit 017 bleibt für die Präsentation der Projekte.

## Entscheide

| Thema | Entscheid |
|---|---|
| C1 (B/I/A) | **Pflicht**-Kapitel in der Projekt-Doku: benötigte Dienste für den eigenen Stack, Vergleich von ≥ 3 PCA, Entscheidungsmatrix mit Kostenschätzung |
| Registry (D2I, C2A/C2B) | **Pflicht**: mind. 1 eigenes Image auf die **Lab-Registry** pushen. Das Image ist ein Abgabe-Artefakt und wird kontrolliert. |
| E1 (Deployment beim PCA) | **Fällt ganz weg.** Das ist eine bekannte Lücke. |
| Public Cloud für Schüler | Keine. Die Schüler brauchen kein Konto bei einem PCA. |
| Bewertungsraster | Wird neu gemacht (Inhalt und Punkte). Entwurf siehe unten. |

## Gründe gegen E1 (Deployment beim PCA)

* **Alter und Konto:** Schüler im 1. Lehrjahr sind meist 15–17 Jahre alt.
  * Azure for Students gilt offiziell für Studierende an „degree-granting institutions“.
  * AWS und GCP verlangen für Free Tier oder Trial eine Kreditkarte.
  * Render verlangt in vielen Fällen trotz „Free Tier“ eine Karte.
* **Datenschutz:** Personendaten von Minderjährigen kommen zu US-Anbietern.
* **Kosten:** Ressourcen, die niemand löscht. Keine Budget-Kontrolle.
* **Compose ≠ PCA:** Die meisten PaaS-Anbieter starten nur einzelne Container. Persistenz (DB) ist bei Free Tiers schwierig. (Cloud Run kann `gcloud run compose up`.)
* **Zeit:** 3 × 90 min sind schon knapp.
* **E1B verlangt mehr als ein Deployment:** sicheren Zugriff auf den PCA konfigurieren (IAM, MFA, Token) **und** eine Storage-Variante konfigurieren. E1I und E1A sind in dieser Zeit nicht realistisch.

## Zuordnung zur Kompetenzmatrix

| Kompetenz | Inhalt (kurz) | Abdeckung | Wie |
|---|---|---|---|
| C1B | Benötigte Dienste des Containerdienstleisters für die eigene Zielapplikation | ✓ | Doku-Kapitel, aus dem eigenen Compose-Stack |
| C1I | Vor- und Nachteile von PCA gegenüberstellen | ✓ | Recherche, Vergleich von ≥ 3 PCA |
| C1A | Entscheidungsmatrix mit relevanten Kriterien | ✓ | Doku-Kapitel. Mit KI schwer zu fälschen, weil es mit dem eigenen Projekt verbunden ist. |
| C2B | Merkmale von Registries, Beispiele | ✓ | Login, Namespace, Tag, Push und Pull selbst ausführen |
| C2I | Technologien für Orchestrierung | ~ | Input in 013 oder Frage in der LB |
| C2A | Public vs. private Registry | ✓ | Docker Hub vs. Lab-Registry, Frage in der Doku |
| D2I | Eigene Images in einer Registry dokumentieren und publizieren | ✓ | Push auf die Lab-Registry, Digest dokumentiert |
| E1B/I/A | Praxis beim PCA | ✗ | Fällt weg |

## Lab-Registry: Eigenschaften und Folgen

| Eigenschaft | Folge | Massnahme |
|---|---|---|
| Keine Authentifizierung | Jeder kann jedes Image überschreiben. Ein Tag beweist nicht, was der Schüler abgegeben hat. | Der Schüler gibt den **Digest** (`sha256:…`) mit ab, im README oder im Compose-File (`image: …@sha256:…`). Kontrolle mit `docker pull <image>@sha256:…`. |
| Löschen eventuell möglich | Ein Image kann vor der Korrektur verschwinden. | Prüfen, ob `REGISTRY_STORAGE_DELETE_ENABLED` aus ist. Oder zum Abgabetermin einen Snapshot vom Registry-Volume machen. |
| Unsicher (http / self-signed) | Docker verweigert den Push ohne Konfiguration. | `insecure-registries` setzen. Docker Desktop: *Settings → Docker Engine*. Linux: `/etc/docker/daemon.json`, dann Neustart. Auch auf der Maschine für die Korrektur. |
| Zugang über WireGuard | Jeder Schüler braucht eine Client-Konfiguration. | Konfigurationen in Einheit 013 verteilen und testen (`docker pull`/`push` mit Test-Image). |
| Namespace frei wählbar | – | Vorgabe: `$registry/m347/<schueler>/<image>:<tag>`. Festes Tag, nicht `latest`. |

**Lerninhalt:** Die Lab-Registry ist ein Gegenbeispiel für C2A und F1I. Frage in der Doku: *„Welche Risiken hat die Lab-Registry? Was ist bei Docker Hub, GHCR oder Azure ACR anders?“*

### Technische Umsetzung (Vorschlag)

```yaml
services:
  app:
    build: ./app
    image: <lab-registry>/m347/<schueler>/<app>:1.0
```

* Push mit `docker compose build` und `docker compose push`.
* Kontrolle mit `docker compose pull` (oder Pull mit dem Digest).

## Entwurf Bewertungsraster

| Bereich | Bewertungspunkt | Pkt. | Matrix |
|---|---|---|---|
| **Dienste** | Umfang erfüllt (≥ 2 Dienste plus Doku-Dienst) | 2 | D1I |
| | Eigenes Dockerfile, sinnvoll | 3 | D1I |
| | Security: exponiert nur, was nötig ist | 3 | F1I |
| | Abhängigkeiten und Persistenz definiert | 3 | B1I |
| | `docker compose up` läuft ohne Fehler | 4 | D1I |
| | Config-Files sauber kommentiert | 1 | – |
| **Registry** | Image(s) in Lab-Registry, Namespace und Tag gemäss Vorgabe, Digest in Abgabe dokumentiert | 3 | D2I |
| | Compose referenziert das Registry-Image, Pull funktioniert | 2 | D2I |
| | Doku: Push-Ablauf, public vs. private, Risiken der Lab-Registry | 2 | C2A/C2B |
| **PCA-Auswahl** | Benötigte Dienste für den eigenen Stack aufgezählt | 2 | C1B |
| | Vergleich von ≥ 3 PCA, Vor- und Nachteile | 2 | C1I |
| | Entscheidungsmatrix: Kriterien, Gewichtung, Kostenschätzung, Begründung | 4 | C1A |
| **Doku** | Auf Port 10000, Beschreibung, Howto | 3 | – |
| | Architekturdiagramm und Beschreibung | 4 | B2A |
| | Erklärung von Dockerfile und Compose-File | 4 | D1B |
| **Formales** | Abgabe, Rechtschreibung | 1 | – |
| **Total** | | **43** | |

**Gewichtung:**

| Bereich | Punkte | Anteil |
|---|---|---|
| Dienste | 16 | ca. 37 % |
| Registry | 7 | ca. 16 % |
| PCA-Auswahl | 8 | ca. 19 % |
| Doku und Formales | 12 | ca. 28 % |

**Änderungen gegenüber 2026:** weniger Punkte für Dockerfile- und Compose-Erklärung (6 → 4) und für Kommentare (2 → 1).

## Zeitplan (Vorschlag)

| Einheit | Inhalt |
|---|---|
| 013 | Testing/QS, Info Projektarbeit, **ca. 30 min Input**: Demo Push auf die Lab-Registry, Setup WireGuard und `insecure-registries` testen, Kriterien für die PCA-Auswahl, Beispiel Entscheidungsmatrix |
| 014–016 | Projektarbeit |
| 017 | Präsentation der Projekte (mit Fragen zur Entscheidungsmatrix) |
| 018 | entfällt |

## Nächste Schritte (offen)

* [ ] Jahresplan 2027 (`index.html`) für 17 Einheiten
* [ ] Auftrag Projektarbeit (`moodle_material/lb2-compose-projekt/index.md`) anpassen: Registry, PCA-Kapitel
* [ ] Bewertungsvorlage (`bewertungsvorlage.md`) und `bewertung_ki_prompt.md` an das neue Raster anpassen
* [ ] Input für Einheit 013 vorbereiten (Folien, Vorlage Entscheidungsmatrix)
* [ ] Lab-Registry prüfen: Delete aus? Snapshot zum Abgabetermin?
* [ ] WireGuard-Konfigurationen für die Schüler vorbereiten

## Quellen

* [Azure for Students – Angebot](https://azure.microsoft.com/en-us/pricing/offers/students/)
* [Azure Education Hub FAQ](https://learn.microsoft.com/azure/education-hub/faq)
* [Cloud Run – Deploy services using Compose](https://docs.cloud.google.com/run/docs/deploy-run-compose)
* [Render – Free tier 2026](https://render.com/articles/platforms-with-a-real-free-tier-for-developers-in-2026)
* [Render Community – Free tier credit card](https://community.render.com/t/web-service-free-tier-credit-card/33811)
