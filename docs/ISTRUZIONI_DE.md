# GPTOK — OFFIZIELLE ANLEITUNG (DEUTSCH — GENEHMIGT)

> Version: 2026-12-13 — OFFICIAL

---
> 🌐 Sito ufficiale: https://noreplygptok.github.io/gptok-protocol/
> 📦 Codice sorgente: https://github.com/noreplygptok/gptok-protocol
> ✉️ Contatti: gptok-mail@proton.me | Telegram: https://t.me/GPTOK_official

## 1. WAS IST GPTOK

GPTOK ist ein Marktplatz mit **geschützter Zahlung** (Treuhand/Escrow) auf dem Polygon-Netzwerk.

In einem Satz: **Der Verkäufer veröffentlicht ein Angebot, der Käufer zahlt, das Geld bleibt in einem automatischen Vertrag gesperrt, bis die Bestellung abgeschlossen ist. Niemand kann mit dem Geld des anderen abhauen.**

- Der Verkäufer berührt das Geld des Käufers NIEMALS direkt.
- Der Käufer zahlt NIEMALS an einen Verkäufer, dem er nicht vertraut.
- Die Gelder liegen in einem Vertrag (Treuhand), der sie nur nach genauen Regeln freigibt.

---

## 2. WIE EIN KAUF FUNKTIONIERT

1. **Der VERKÄUFER bereitet das Angebot vor**: was er verkauft, Preis, Bedingungen, Versandzeit.
2. **Der KÄUFER sieht das Angebot und nimmt es an**: zahlt. Das Geld geht in den Treuhand-Vertrag (Escrow), gesperrt.
   In diesem Moment wird **die Systemgebühr vom Escrow abgezogen: 2% des Bestellwerts, mindestens 3 USDT, maximal 15 USDT** (+10% alle 4 Jahre: 2026–2029: 2% → 2030–2033: 2,2% → 2034–2037: 2,42%). **Dies ist die EINZIGE Projektgebühr auf die Bestellung**: nach der Annahme zahlt man nichts mehr, außer es wird ein Streitfall eröffnet.
3. **Der Verkäufer versendet** und lädt die **Sendungsverfolgungsnummer** in das Terminal hoch (siehe Abschnitt 2-ter).
4. **Der Käufer erhält** das Paket.
5. **Alles in Ordnung? Ende.** Wenn niemand einen Streitfall eröffnet (der Käufer bestätigt die Lieferung oder die Fristen des Angebots laufen ab), **gehen die verbleibenden Escrow-Gelder automatisch an den Verkäufer**. Die Systemgebühr (Punkt 2) wurde bei der Annahme bereits abgezogen: hier behält der Vertrag nichts ein, er gibt einfach frei.
6. **Gibt es ein Problem? Das Stufenverfahren beginnt** (siehe Abschnitte 4 und 5): zuerst die **kostenlose Mediation** (Abschnitt 4); wenn das nicht ausreicht, das **formelle Verfahren mit 5 Richtern** (Abschnitt 5); und wenn das Urteil nicht überzeugt, die **Berufung mit 5 weiteren, mächtigeren Richtern** (Abschnitt 5). Jede Stufe hat ihre Gebühr, und die Gebühr wird immer vom Escrow abgezogen.

### Die Videobeweise (werden NUR hochgeladen, wenn Mediation oder Streitfall eröffnet wird)
Videos werden **niemals für eine Bestellung hochgeladen, die gut läuft**: sie kosten Speicherplatz und Zeit für alle. Sie werden nur hochgeladen, wenn ein Problem entsteht:
- **Verkäufer**: Versendungsvideo — Produkt, Versiegelung, Versandlabel.
- **Käufer**: Auspackvideo — durchgehendes Video ohne Schnitte, vom versiegelten Paket bis zum vollständigen Inhalt.
- Die Richter sehen SIEH videos: das sind die Hauptbeweise. Wer eine Stufe eröffnet, ohne seinen Beweis hochzuladen, verliert automatisch.

### LIEFERUNGSTYPEN (der Beweis hangt davon ab, was du verkaufst)

Jeder Verkauf deklariert seinen **Lieferungstyp**, und der Beweis, den die Richter sehen, ändert sich entsprechend:

| Lieferungstyp | Erforderlicher Beweis | Garantie | Wie ein Streitfall entschieden wird |
|---|---|---|---|
| **Physischer Versand** | Video der Verpackung+Versand (Verkaeufer) + Video der Offenung (Kaeufer) | Ware entspricht Beschreibung | Videos sind der Hauptbeweis |
| **Digitaler Code** (Softwarelizenzen, Schluessel, Zugänge) | Der Verkaeufer posted den Code in den Transaktionsnotizen; der Kaeufer testet ihn bis zur Frist | Gueltigkeit und Funktion des Codes | Die Gueltigkeit des Codes (dokumentierter Test) entscheidet |
| **Uebergabe in Handen** | Live-Funktionstest zwischen den Parteien | Nur Funktion (keine Ruegabe bei "Andersmeinung") | Der Richter prueft den Testbeweis |

Der Lieferungs- und Kanal (E-Mail, WhatsApp, Telegram, Hand, Paketdienst) werden **on-chain** in der Transaktion gespeichert: Richter und Kaeufer koennen sie jederzeit lesen.

**Goldene Regel: Die Garantie folgt dem Lieferungsyp.** Ein Softwarecode wird nicht "kaputt zurueckgesendet": er wird auf Funktion geprueft. Ein physischer Artikel wird geschuetzt versendet: das Video entscheidet. Die Uebergabe in Handen wird vor Ort getestet: die Garantie deckt nur die Funktion ab.

---

## 2-TER. DAS TERMINAL (wo du ALLES machst)

Alles, was in dieser Anleitung steht, wird über **ein einziges Terminal** erledigt (die Projektsoftware). Keine anderen Werkzeuge nötig: das Terminal führt den Nutzer Schritt für Schritt.

### Was es im Terminal gibt

**A. Deine Vorgänge (Verkäufer/Käufer):**
1. **Wallet verbinden** (großer Button oben: das Terminal erkennt von selbst, in welchem Netzwerk du bist, und warnt dich, wenn du im falschen Netzwerk bist).
2. **Suchen / Angebote durchstöbern** — der Verkäufer erstellt das Angebot mit einem geführten Formular: was du verkaufst, Preis, Bedingungen, Versandzeit.
3. **Meine Bestellungen**: die Liste von allem, was du verkauft oder gekauft hast, mit dem **Status jeder Bestellung** klar angezeigt (ausstehend, im Escrow, versendet, geliefert, im Streit, geschlossen).
4. **Jede Bestellung hat ihre Seite**: große, klare Buttons — „Lieferung erhalten", „Ich habe ein Problem", „Beweis hochladen", „Gelder übertragen".
5. **Streitfall eröffnen**: ein einziger Button. Das Terminal führt dich in den Stufenweg (Mediation → erste Instanz → Berufung) und sagt dir IMMER, an welchem Punkt du bist und wie viel Zeit du hast zu antworten (7 Tage für jede Anfrage, mit sichtbarem Countdown).

**B. Der Streitweg, Schritt für Schritt (vom Terminal geführt):**
1. **„Ich habe ein Problem"** → das Terminal fragt dich: Was ist nicht in Ordnung? (Ware nicht angekommen / defekt / nicht wie beschrieben / anderes)
2. **Du lädst DEINEN Videobeweis hoch** (das Terminal warnt dich: ohne Beweis verlierst du automatisch).
3. **KI-Mediation**: das Terminal zeigt dir den Mediationsvorschlag der KI. Buttons: „Ich akzeptiere" / „Ich lehne ab und fahre fort". Wenn beide akzeptieren → Fall geschlossen, Gebühr null.
4. **Erste Instanz**: das Terminal zeigt dir, wer die 5 Richter deines Falles sind, die Beweise beider Seiten und den 7-Tage-Countdown für jede Antwort.
5. **Urteil**: das Terminal zeigt es dir groß, mit einer Erklärung in einfacher Sprache. Buttons: „Mir passt es" (endgültig) / „Ich lege Berufung ein" (mit klarem Hinweis auf die Gebühr).
6. **Vollstreckung**: das Terminal zeigt dir, wohin die Gelder geflossen sind, und führt dich durch den letzten Schritt (Bestätigung des Eingangs der Rückware usw.).

**C. Richter-Bereich (ALLES AUTOMATISCH — niemand klickt etwas an):**
1. **Richter werden**: du meldest dich EINMAL mit dem Wallet an (Kosten null). Danach ist alles automatisch.
2. **Die KI macht alles**: dein lokales Modell (8B für die erste Instanz, ~27B für die Berufung) erhält den Fall, analysiert die Beweise und fällt das Urteil VON SELBST. Der Mensch klickt nicht auf „Urteil": das Modell entscheidet.
3. **Fester Prompt (unveränderlich)**: der Richter-Prompt ist in der Software geschrieben und kann von niemandem geändert werden — weder der Richter noch die Parteien (siehe Abschnitt 3-BIS).
4. **Deine Reputation**: aktualisiert sich von selbst anhand objektiver Fakten (Urteile bestätigt vs. aufgehoben). Je mehr Reputation du hast, desto mehr Fälle erhältst du.

**D. Die Regeln, die das Terminal von selbst anwendet (du musst sie nicht merken):**
- 7 Tage Frist für jede Anfrage: wenn sie abläuft, hast du verloren (und das Terminal zeigt es dir groß an, bevor sie abläuft).
- Streitfall innerhalb von 60 Tagen geschlossen, immer.
- Gebühren: du kennst sie vor dem Klick (das Terminal zeigt dir IMMER „dieser Schritt kostet X, abgezogen vom Escrow").
- Videobeweise nur bei einem Problem erforderlich.

---

## 2. BIS. DIE FRISTEN (verbindlich, gelten für alle)

| Was | Maximalfrist | Wenn sie abläuft |
|------|---------------|----------|
| Auf eine Anfrage antworten (Mediation, erste Instanz, Berufung) | **7 Tage** | Du hast verloren: die Gelder gehen an die andere Seite |
| Einen Streitfall schließen (ab der ersten Instanz) | **60 Tage** | Das System schließt ihn, und die Gelder folgen dem letzten verfügbaren Urteil |
| Auf die Berufung antworten | **15 Tage** (innerhalb der 60 gesamt) | Urteil der ersten Instanz wird endgültig |

**Goldene Regel: Schweigen kostet.** Das Terminal zeigt dir immer den Countdown; 7 Tage ohne Antwort = du hast verloren.

---

## 3. DIE RICHTER

Richter sind Community-Mitglieder, die Streitfälle entscheiden. Sich als Richter zu bewerben kostet nichts; im Gegenteil: man verdient Belohnungen.

**Wer Richter werden kann:**
- Hat einen laufenden PC mit GPU (auch eine einzige Consumer-GPU reicht)
- Lässt ein lokales KI-Modell laufen (8B Parameter oder mehr) — kostenlos, alle offenen Modelle existieren
- Meldet sich mit dem eigenen Wallet an: On-Chain-Registrierung, **Kosten null**

**Wie ein Richter für einen Fall gewählt wird:**
- Das System gewichtet alle aktiven Richter nach **objektiver Reputation** und zieht 5 per Los (mit Wahrscheinlichkeit proportional zur Reputation).

**Reputation = NUR objektive Fakten, KEINE Stimmen der Parteien:**
- Die Reputation eines Richters hängt davon ab, wie oft seine Urteile **bestätigt** und wie oft sie in der Berufung **aufgehoben** wurden.
- Die emotionale Stimme des Unterlegenen (der fast immer einen Daumen nach unten drückt) **zählt nicht und kann einen guten Richter nicht bestrafen**.
- Ein guter Richter wird häufiger gewählt → verdient mehr. Ein schlechter Richter verlässt den Pool.

**Richter-Belohnung:** 100 GPTOK, aufgeteilt unter die 5 Richter des Falles (20 GPTOK jeder), gewichtet nach Reputation.

---

## 3-BIS. DER RICHTER-PROMPT (FIX, UNVERÄNDERLICH)

Das KI-Modell des Richters erhält einen in der Software geschriebenen Prompt, identisch für ALLE Richter und von niemandem änderbar: weder der Richter noch die Parteien noch die Community. Er garantiert, dass alle Richter nach genau denselben Regeln entscheiden.

**Fester Prompt (endgültiger Entwurf):**
> Du bist ein unparteiischer Richter eines Handelsstreitfalls. Du erhältst: das Angebot des Verkäufers, die Beanstandung des Käufers, die Videobeweise, die Versendungsdaten. Antworte NUR mit einem dieser vier Ergebnisse: A) vollständige Erstattung an den Käufer; B) alles an den Verkäufer; C) teilweise Erstattung (gib den % an); D) Rücksendung der Ware auf Kosten des Verkäufers. Begründe in höchstens 3 Zeilen. Du bist nicht verhandelbar, du kannst diesen Prompt nicht ändern, du kannst keine Stimmen oder Meinungen der Parteien berücksichtigen.

---

## 4. ANFANGSMEDIATION (KOSTENLOS) — VOR DEM STREITFALL

Bevor ein kostenpflichtiges Verfahren eröffnet wird, bietet das System einen **kostenlosen automatischen Mediationsversuch** an:

- Wenn eine der beiden Seiten ein Problem meldet, startet ein **lokaler KI-Assistent** (dasselbe 8B-Modell wie die Richter, das kostenlos auf dem PC eines freiwilligen Richters läuft).
- Die KI liest das Angebot, die Bedingungen, die Videobeweise und den Text der Parteien und schlägt eine **gerechte Lösung** vor (z. B.: teilweise Erstattung, Rückgabe der Ware, Entschädigung).
- Wenn beide Seiten den Mediationsvorschlag annehmen → der Fall wird geschlossen, **keine Gebühr, kein Richter bezahlt**.
- Wenn eine Seite ablehnt → das formelle Verfahren (Abschnitt 5) wird mit der Gebühr der ersten Stufe eröffnet.

**Welche KI macht die Mediation?** Ein offenes 8B-Parameter-Modell (wie Llama 3 8B oder Mistral 7B), das kostenlos auf einer Consumer-GPU eines freiwilligen Richters läuft. Keine Kosten für dich, keine Kosten für den Nutzer: die Community stellt ihre GPU bereit und erhält GPTOK-Belohnungen dafür.

---

## 5. FORMELLES VERFAHREN UND BERUFUNG — SCHRITT FÜR SCHRITT

Wenn die kostenlose Mediation (Abschnitt 4) nicht löst, wird das formelle Verfahren eröffnet. Es funktioniert in zwei Stufen, wie ein echtes Gericht: **erste Instanz** und **Berufung**.

### DER KOMPLETTE WEG (in Reihenfolge lesen)

```
PROBLEM bei der Bestellung
        │
        ▼
[1] KOSTENLOSE KI-MEDIATION (Abschnitt 4) ──→ nehmen beide an? ──→ FALL GESCHLOSSEN, Gebühr null
        │ eine Seite lehnt ab
        ▼
[2] ERSTE INSTANZ: 5 Richter (KI 8B) ── Gebühr: mindestens 5 USDT oder 3% der Bestellung
        │ Urteil der 5 Richter
        ▼
[3] FLECHTEST DU das Urteil an? ── nein ──→ ENDGÜLTIGES Urteil, die Gelder gehen, wie entschieden
        │ ja (Berufung einlegen)
        ▼
[4] BERUFUNG: 5 weitere Richter (KI ~27B) ── Gebühr: mindestens 15 USDT oder 5% der Bestellung
        │
        ▼
[5] BERUFUNGSURTEIL = ENDGÜLTIG. Keine weitere Möglichkeit. Ende.
```

### STUFE 1 — ERSTE INSTANZ (5 Richter, KI-Modell 8B)

- **Woher die Gebühr kommt:** direkt **aus dem Escrow**. Die Gebühr (**mindestens 5 USDT oder 3% des Bestellwerts**) wird von den Bestellgeldern abgezogen: der Escrow wird um diesen Betrag gemindert, und der Rest folgt dem Urteil. Es lohnt sich, nur dann ein Verfahren zu eröffnen, wenn man recht hat: die Gebühr ist ein Zusatzkostenpunkt.
- **Was passiert:** das System zieht **5 Richter** aus der Community (gewichtet nach objektiver Reputation). Jeder analysiert die Beweise: Angebot, Bedingungen, Versendungsvideo, Auspackvideo, Nachrichten zwischen den Parteien.
- **Wie entschieden wird:** die 5 Modell-Urteile werden gesammelt; die Mehrheit siegt. Der Vertrag vollstreckt das Urteil: die Escrow-Gelder gehen an den Verkäufer oder zurück an den Käufer, je nach Entscheidung.
- **Richter-Belohnung:** 100 GPTOK, aufgeteilt unter die 5 (20 jeder), gewichtet nach Reputation.

### STUFE 2 — BERUFUNG (5 weitere Richter, KI-Modell ~27B)

- **Woher die Gebühr kommt:** direkt **aus dem Escrow**. Die Gebühr (**mindestens 15 USDT oder 5% des Bestellwerts**) wird von den Bestellgeldern abgezogen.
- **Was sich im Vergleich zur ersten Instanz ändert:** der Fall geht an **5 andere Richter**, die ein **mächtigeres KI-Modell (~27B Parameter)** nutzen: sie verstehen mehr, analysieren die Beweise tiefer. Es ist wie der Wechsel von einem Amtsgericht zu einem Berufungsgericht.
- **Richter-Belohnung:** höher als bei den Richtern der ersten Instanz (Vorschlag: 250 GPTOK, aufgeteilt unter die 5, 50 jeder) — denn ein 27B-Modell laufen zu lassen kostet mehr GPU.
- **Das Berufungsurteil ist ENDGÜLTIG.** Es gibt keine dritte Stufe: dies schließt den Fall, und der Vertrag vollstreckt.

### GOLDENE REGELN (sich nicht verletzen)

1. **Gebühren werden nicht separat bezahlt: sie werden immer vom Escrow abgezogen.** Systemgebühr: 2% (mindestens 3 USDT, maximal 15 USDT) nur einmal, bei der Annahme des Angebots. Danach nur bei Streitfällen: Mediation kostenlos, erste Instanz mindestens 5 USDT oder 3%, Berufung mindestens 15 USDT oder 5%.
2. **Werden die Gebühren in GPTOK oder USDC bezahlt?** — dem Asset, mit dem der Angebotspreis festgelegt ist (der Verkäufer entscheidet bei der Angebotserstellung).
3. **Videobeweise sind Pflicht.** Wer sie nicht hochlädt, verliert automatisch: die Richter entscheiden gegen denjenigen, der seine Version nicht beweist.
4. **Die Berufung wird NUR eröffnet, wenn das erste Urteil angefochten wird.** Wenn dir das Urteil passt, zahle keine Berufung.
5. **Niemand kann die Gelder vor dem Urteil sehen.** Sie liegen im Escrow-Vertrag, Punkt.

### ZUSAMMENFASSUNG DER KOSTEN

| Schritt | Gebühr (vom Escrow abgezogen) | Richter | KI-Modell | Gesamtbelohnung |
|-----------|----------------------------|---------|------------|-------------------|
| Annahme | 2% (min. 3 USDT, max. 15 USDT) | keiner | — | — |
| Mediation | 0 | keiner | 8B (nur Vorschlag) | — |
| Erste Instanz | mindestens 5 USDT oder 3% | 5 | 8B | 100 GPTOK |
| Berufung | mindestens 15 USDT oder 5% | 5 (andere) | ~27B | 250 GPTOK (Vorschlag) |

---

## 6. DEEFKTE ODER NICHT KONFORME WARE — ERSTATTUNG UND RÜCKVERSAND

Wenn das Urteil feststellt, dass der Käufer zu Recht Beanstandung erhoben hat (defekte/nicht konforme Ware):

- **Der VERKÄUFER verliert den Fall und bezahlt direkt den Rückversand-Courier** (er lässt den Käufer nichts vorstrecken).
- Der Verkäufer wählt, wie er die Rücksendung organisiert: **schickt den Courier zur Abholung zum Käufer** oder **bittet den Käufer, das Paket bei der Courier-Filiale abzugeben**.
- Wenn die Ware beim Verkäufer zurück ist, **erhält der Käufer sein Geld aus dem Escrow zurück**.
- **Der Verkäufer kann auch entscheiden, die Rückware NICHT anzunehmen**: in diesem Fall erklärt er „ich verzichte auf die Ware" und **der Käufer erhält sofort sein Geld zurück** aus dem Escrow und behält die Ware.

---

## 7. EMPFEHLUNGSMODELL (WIRB EINEN FREUND, VERDIENT)

- **Du empfiehlst einen neuen Nutzer** (Link mit deinem Empfehlungscode).
- **Du verdienst 100 GPTOK, wenn der Eingeladene seine ERSTE Transaktion abschließt.**
- **Dann verdienst du 3% auf die ersten 10 Transaktionen dieses Eingeladenen (max. 15 USD pro Bestellung).**
- Anti-Betrugs-Regeln: ein Empfehlunggeber pro eingeladenem Nutzer, keine Selbstempfehlung.

---

## 8. BUG BOUNTY

Wer eine Schwachstelle in den Verträgen **vor dem Mainnet-Launch** findet, wird in GPTOK belohnt:

| Schwere | Belohnung       |
|----------|------------------|
| Kritisch | 10.000 USD in GPTOK |
| Hoch | 2.500 USD in GPTOK |
| Mittel | 1.000 USD in GPTOK |
| Niedrig  | 1.000 GPTOK     |

Signalement / Meldungen: **gptok-mail@proton.me** | Telegram: https://t.me/GPTOK_official

Die Belohnungen sind **erst nach dem Mainnet-Launch** zahlbar. Öffentliche Seite: BUG_BOUNTY.html (bereits online).

---

## 9. DER GPTOK-TOKEN

- **Maximale Versorgung: 100.000.000 GPTOK** (100 Millionen). Referenzpreis beim Launch: 0,10 USDT → Marktkapitalisierung 10 Millionen USDT.
- **Bestimmung der Gebühren (Option C — gemischt):** 50% der Gebühren (in GPTOK, nach Konvertierung aus USDT) werden **VERBRANNT** (erhöht die Knappheit → der Token ist mehr wert); 50% gehen in die **PROJEKTSCHATZKASSE** (Entwicklung, Marketing, Liquidität).
- **Gründer: 15% der Versorgung (15.000.000 GPTOK), mit VERPFLICHTENDEM VESTING, das im Vertrag steht**: das Gründer-Wallet kann **höchstens 5% der Versorgung pro Jahr** freischalten und verkaufen (5.000.000 GPTOK/Jahr, vom On-Chain-Vertrag freigeschaltet, nicht vom Gründer). Der Vertrag VERBIETET den Rest: technisch kann er nicht mehr verkaufen. Dies macht den Gründerbestand transparent und nicht verfolgbar: kein Massenverkauf, kein Pump, alles öffentlich und on-chain überprüfbar.
- GPTOK ist der **Projekt-Token**: er dient für **Belohnungen** (Richter, Empfehlung, Bounty).
- Referenzpreis beim Launch: 0,10 USDT pro GPTOK (orientierungswert; der echte Preis wird vom Markt entschieden).
- GPTOK ist nicht die Währung, mit der der Käufer dem Verkäufer zahlt: im Escrow zirkuliert das Asset, mit dem der Verkäufer den Angebotspreis festgelegt hat.
- GPTOK gewinnt nur durch **Knappheit und Nachfrage** an Wert: je mehr das Projekt wächst, desto mehr GPTOK wird benötigt (Belohnungen, Bounty, künftige Nutzung) und desto weniger gibt es im Umlauf.

---

## 10. COMMUNITY-KANÄLE

- **Telegram**: offizielle Gruppe (Diskussion, Richter-Registrierung, schnelle Meldungen)
- **GitHub Issues**: öffentliche und nachverfolgbare Bug-Bounty-Meldungen
- **Forum/Website**: Anleitungen in mehreren Sprachen

---

## 11. FAQ

**Muss ich bezahlen, um Richter zu werden?** Nein. Es braucht nur einen PC mit GPU und ein lokales KI-Modell (kostenlos).

**Kann ich das System durch Abstimmen manipulieren?** Die Stimmen der Parteien zählen nicht: die Reputation basiert nur auf objektiven Fakten (Urteile bestätigt/aufgehoben in der Berufung).

**Kann der Verkäufer mit dem Geld abhauen?** Nein: das Geld liegt im Escrow-Vertrag und verlässt ihn nur auf Bestätigung des Käufers oder durch Richter-Urteil.

**Kann der Käufer die Ware erhalten und nicht zahlen?** Nein: das Geld liegt vor dem Versand bereits im Escrow.

**Was kostet mich kaufen/verkaufen?** Eine einzige Systemgebühr: 2% (mindestens 3 USDT, maximal 15 USDT), vom Escrow abgezogen bei der Annahme des Angebots. Dann ist es erledigt, außer es werden Streitfälle eröffnet.

**Was kostet die Eröffnung eines Streitfalls?** Mindestens 5 USDT oder 3% (erste Instanz), vom Escrow abgezogen. Berufung: mindestens 15 USDT oder 5%, immer vom Escrow abgezogen.

**Was passiert, wenn der Verkäufer die Rückware nicht haben will?** Er erklärt „ich verzichte auf die Ware", der Käufer erhält sofort das Geld zurück und behält die Ware.

---

## 12. INTERNInterNE NOTIZEN (NICHT ÖFFENTLICH)

- MinerRegistry: aus Code und Amoy entfernen (nicht nötig: die Polygon-Validatoren bestätigen die Blöcke).
- Zu entscheiden: endgültiger Kanal für Bounty-Meldungen (Vorschlag: Telegram + GitHub Issues, beide kostenlos).
- Zu entscheiden: genauer Betrag der Berufungs-Belohnung (Vorschlag 250 GPTOK gesamt).