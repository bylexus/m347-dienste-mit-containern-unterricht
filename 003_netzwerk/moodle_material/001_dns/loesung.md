# Lösungen - Übung zu DNS

Nur für die Lehrperson, nicht in Moodle publizieren. IP-Adressen und Server-Namen: Stand 29.12.2026.

1. Welche IP-Adresse hat der Host `www.bztf.ch`?
   * `nslookup www.bztf.ch` (oder `dig www.bztf.ch`)
   * `161.78.10.25`
   * `www.bztf.ch` ist nur ein **Alias** (`CNAME`-Eintrag) auf `www.tg.ch`. Die Ausgabe zeigt darum zuerst den Alias, und danach die IP-Adresse von `www.tg.ch`.

2. Von welchem DNS-Server erhalten Sie (direkt) die Information, welche IP-Adresse `www.bztf.ch` hat?
   * Im Output von `nslookup` ist der lokale DNS-Server (Docker-DNS) ersichtlich (Zeile `Server:`).

3. Achtung, Unterschied zu Frage 2:<br>
   welcher DNS-Server hat diese Zuweisung (www.bztf.ch --> IP-Adresse) gespeichert?
   * `dig +trace www.bztf.ch`, oder direkt: `dig bztf.ch NS +short`
   * Zuständig für `bztf.ch` sind die Azure-DNS-Server, z.B. `ns1-05.azure-dns.com`. Dort ist der Alias auf `www.tg.ch` gespeichert.
   * Die IP-Adresse selbst ist bei den DNS-Servern von `tg.ch` gespeichert (`dig tg.ch NS +short`): `ns1.ip-plus.net`, `scsnms.switch.ch`

4. Bonus: Welcher Server (IP des Servers) empfängt Mails für die Domain `bztf.ch`?
   * Schritt 1, Name des Mail-Servers: `dig bztf.ch MX +short` --> `bztf-ch.mail.protection.outlook.com`
   * Schritt 2, IP-Adresse dazu: `dig bztf-ch.mail.protection.outlook.com +short` --> mehrere Adressen, z.B. `52.101.68.29` (ändern sich)

5. Bonus: Wie heissen die 13 "höchsten" Root-DNS-Server?
   * `dig . NS +short`
   * `a.root-servers.net` bis `m.root-servers.net`
