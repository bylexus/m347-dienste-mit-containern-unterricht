# Lösungen - Übung zu IP-Routing

Nur für die Lehrperson, nicht in Moodle publizieren.

1. Welche IP-Adresse hat `www.bztf.ch`? Verwenden Sie zum Beantworten (nur) das Tool `ping`.
   * `ping www.bztf.ch`: Die IP-Adresse steht in der ersten Zeile, auch wenn der Server nicht auf den Ping antwortet.

2. Welche Router "passieren" Ihre IP-Pakete auf dem Weg zu `www.sbb.ch`?
   * Im Container: `traceroute -n -I www.sbb.ch`
   * Falls im Container nur Sterne (`* * *`) erscheinen, in der PowerShell: `tracert -d www.sbb.ch`
   * Einzelne Router antworten nicht und erscheinen immer als Sterne.

3. Wieviele "Hops" brauchen Sie bis `www.bztf.ch`, und wieviele bis zum PC Ihres Nachbarn?
   * `traceroute -n -I www.bztf.ch` bzw. `tracert -d www.bztf.ch`: Anzahl Zeilen bis zum Ziel. Der Wert hängt vom Netzwerk ab.
   * PC des Nachbarn, mit `tracert -d <IP des Nachbarn>` in der PowerShell: 1 Hop, wenn beide PCs im selben Netzwerk sind (kein Router dazwischen).
   * Aus dem Container kommt mindestens ein Hop dazu: Das Docker-Netzwerk hat einen eigenen Router (Gateway).

4. Bonus: Wo (geographisch) liegen die Zwischen-Router, und zu welcher Firma gehören sie?
   * Geo-IP-Lookup, z.B. <https://iplocation.com/>
   * Private Adressen (`10.x.x.x`, `172.16.x.x` - `172.31.x.x`, `192.168.x.x`) gehören zum lokalen Netzwerk und lassen sich nicht nachschlagen.
