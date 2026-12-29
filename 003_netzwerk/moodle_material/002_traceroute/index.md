# Übung zu IP-Routing

IP-Pakete werden über verschiedene Router durch ein Netzwerk, durch das Internet, geleitet ("geroutet"). Wir können dieses Routing lokal zumindest bedingt sichtbar machen.

## Starten des Netzwerk-Utils-Containers

Für diese Übungen benötigen wir Netzwerk-Tools. Diese stellt das Docker-Image `jonlabelle/network-tools` zur Verfügung.

**Starten Sie einen Container dieses Images mit einer Linux-Shell (bash)**:

```
docker run --rm -ti jonlabelle/network-tools bash
```

Danach haben Sie die notwendigen Tools (`ping`, `traceroute`) zur Verfügung.

## Beantworten Sie folgende Fragen

Die folgenden Fragen können Sie mit den Tools `ping` und `traceroute` beantworten. Informieren Sie sich selbständig via Internet, wie die richtigen Kommandos dazu lauten.
Beantworten Sie die Fragen, und geben Sie als Lösung jeweils die Antwort UND das zugehörige Kommando in der Moodle-Abgabe ab!

1. Welche IP-Adresse hat `www.bztf.ch`? Verwenden Sie zum Beantworten (nur) das Tool `ping`. 

2. Wenn Sie nun eine TCP/IP-Verbindung zu `www.sbb.ch` aufbauen (z.B. die Webseite aufrufen), welche Router "passieren" Ihre IP-Pakete, bis sie am Ziel sind? (Hint: Versuchen Sie `traceroute`)<br>
   Falls Sie im Container nur Sterne (`* * *`) sehen: Verwenden Sie in der **PowerShell** (nicht im Container) das Windows-Kommando `tracert`.

3. Wieviele "Hops" (Router-Passagen) brauchen Sie, bis Sie bei `www.bztf.ch` landen? Und: Wieviele Hops benötigen Sie, um den PC Ihres Nachbarn zu erreichen?

### Bonus

4. Wo (geographisch) liegen diese Zwischen-Router, welche Sie in Aufgabe 2 ermittelt haben, und zu welcher Firma gehören sie? Hinweis: Dazu müssen Sie das Internet befragen...
