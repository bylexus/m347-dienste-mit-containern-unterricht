# Übung zu TCP-Ports

TCP-Dienste werden unter so genannten "Ports" (TCP-Ports) angeboten: Ein Programm kann auf einem TCP-Port eine Verbindung zur Verfügung stellen, welche dann über das Netzwerk erreicht werden kann:

Eine TCP-Anfrage / TCP-Paket wird über IP an einen Dienst-Port geleitet.

Wir wollen die TCP-Dienste etwas genauer anschauen.

## Starten des Netzwerk-Utils-Containers

Für diese Übungen benötigen wir Netzwerk-Tools. Diese stellt das Docker-Image `jonlabelle/network-tools` zur Verfügung.

**Starten Sie einen Container dieses Images mit einer Linux-Shell (bash)**:

```
docker run --rm -ti jonlabelle/network-tools bash
```

Danach haben Sie die notwendigen Tools (`nmap`, `nc` = netcat) zur Verfügung.

## Beantworten Sie folgende Fragen

Die folgenden Fragen können Sie mit den Tools `nmap` und `nc` (netcat) beantworten. Informieren Sie sich selbständig via Internet, wie die richtigen Kommandos dazu lauten.
**Hinweis**: Bei dieser Übung müssen Sie nichts abgeben - sie dient dem Experimentieren.

1. Offene Ports: `nmap` ist ein Netzwerk-Scanner, der ganz unterschiedliche "Dinge" über Netzwerk-Dienste herausfinden kann. Unter anderem kann er bei einem Server "abklappern", welche TCP-Ports geöffnet sind (also hinter welchem TCP-Port ein Programm auf Verbindung wartet).

    **Wichtig:** Scannen Sie nur Hosts, für die Sie eine **Erlaubnis** haben! Fremde Server ohne Erlaubnis zu scannen kann rechtliche Folgen haben. Der Host `scanme.nmap.org` wird von den nmap-Entwicklern extra zum Üben angeboten (max. ein Dutzend Scans pro Tag: machen Sie diesen Scan darum **nur einmal, zu zweit**).

    Mit `nmap -sT -n [hostname/IP]` ermittelt nmap die gängigen, offenen TCP-Ports eines Hosts. Ermitteln Sie die offenen Ports von:

	- `scanme.nmap.org`
	- Ihre lokale IP-Adresse
	- Die IP-Adresse Ihres Nachbarn/Ihrer Nachbarin (fragen Sie zuerst um Erlaubnis)

2. TCP-Ports nutzen / bedienen:
   
    Sie können TCP-Port-Dienste auch direkt "verbinden", und, wenn Sie das Protokoll kennen, damit Daten austauschen. Gut geeignet dafür ist das HTTP-Protokoll (Web-Requests), da das Protokoll auch für Menschen les- und schreibbar ist.

	Versuchen Sie, mittels `nc` (netcat) den TCP-Port eines HTTP-Servers zu verbinden (Port 80), und dann eine Webseite abzuholen!

	```
	# Verbinden auf TCP-Port:
	nc www.bztf.ch 80

	# dann können Sie Daten hin- und herschicken:
	GET / HTTP/1.1
	Host: www.bztf.ch
	(2x enter)
	```

	Frage: Was antwortet der Server? Erhalten Sie die Webseite? Warum (nicht)?

	Frage: Versuchen Sie dasselbe auf den https-Port (443). Warum klappt dies nicht?

