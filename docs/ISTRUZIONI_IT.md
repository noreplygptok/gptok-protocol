# GPTOK — ISTRUZIONI UFFICIALI (ITALIANO — APPROVATO)

> Versione: 2026-12-13 — UFFICIALE — contiene TUTTE le correzioni concordate in chat.

---
> 🌐 Sito ufficiale: https://noreplygptok.github.io/gptok-protocol/
> 📦 Codice sorgente: https://github.com/noreplygptok/gptok-protocol
> ✉️ Contatti: gptok-mail@proton.me | Telegram: https://t.me/GPTOK_official

## 1. COS'È GPTOK

GPTOK è un marketplace con **pagamento protetto** (escrow) sulla rete Polygon.

In una frase: **chi vende pubblica una proposta, chi compra paga, i soldi restano bloccati in un contratto automatico finché l'ordine non è completato. Nessuno può scappare con i soldi dell'altro.**

- Il venditore NON tocca mai i soldi del compratore direttamente.
- Il compratore NON paga mai un venditore di cui non si fida.
- I fondi stanno in un contratto (escrow) che li sblocca solo secondo regole precise.

---

## 2. COME FUNZIONA UN ACQUISTO

1. **Il VENDITORE prepara la proposta**: cosa vende, prezzo, condizioni, tempo di spedizione.
2. **L'ACQUIRENTE vede la proposta e la accetta**: paga. I soldi finiscono nell'escrow (contratto), bloccati.
   In questo momento viene **detratta dall'escrow la fee di sistema: 2% del valore dell'ordine, minimo 3 USDT, massimo 15 USDT** (+10% ogni 4 anni: 2026–2029: 2% → 2030–2033: 2,2% → 2034–2037: 2,42%). **È l'unica fee del progetto sull'ordine**: dopo l'accettazione non si paga più nulla, a meno che non entrino dispute.
3. **Il venditore spedisce** e carica il **tracking number** nel terminale (vedi sezione 2-ter).
4. **L'acquirente riceve** il pacco.
5. **Tutto bene? Fine.** Se nessuno apre una disputa (l'acquirente conferma la consegna oppure scadono i tempi previsti dalla proposta), **i fondi rimasti nell'escrow vanno automaticamente al venditore**. La fee di sistema (punto 2) è già stata detratta al momento dell'accettazione: qui il contratto non trattiene nulla, sblocca e basta.
6. **C'è un problema? Parte la procedura a gradini** (vedi sezione 4 e 5): prima la **mediazione gratuita** (sezione 4); se non basta, il **contenzioso formale con 5 giudici** (sezione 5); e se il verdetto non convince, l'**appello con altri 5 giudici più potenti** (sezione 5). Ogni gradino ha la sua fee, e la fee esce sempre dall'escrow.

### Le prove video (si caricano SOLO se si apre mediazione o disputa)
I video **non si caricano mai per un ordine che va bene**: costano spazio e tempo a tutti. Si caricano solo quando nasce un problema:
- **Venditore**: video della spedizione — prodotto, sigillaggio, etichetta della spedizione.
- **Acquirente**: video dell'apertura del pacco — video continuo, senza tagli, dal pacco sigillato al contenuto completo.
- I giudici guardano QUEI video: sono la prova principale. Chi apre il passaggio senza caricare la propria prova perde in automatico.

### I TIPI DI CONSEGNA (la prova cambia in base a cosa vendi)

Ogni vendita dichiara il **tipo di consegna**, e la prova che i giudici vedranno cambia di conseguenza:

| Tipo di consegna | Prova richiesta | Garanzia | Come decide una disputa |
|---|---|---|---|
| **Spedizione fisica** | Video dell'imballo+spedizione (venditore) + video dell'apertura (acquirente) | Merce conforme alla descrizione | I video sono la prova principale |
| **Codice digitale** (licenze software, chiavi, accessi) | Il venditore pubblica il codice nelle note della transazione; l'acquirente lo testa entro la scadenza | Validità e funzionamento del codice | La validità del codice (test documentato) decide |
| **Consegna a mano** | Test di funzionamento dal vivo tra le parti | Solo il funzionamento (niente resi per "ho cambiato idea") | Il giudice verifica la prova del test |

Il tipo di consegna e il canale (email, WhatsApp, Telegram, a mano, corriere) sono registrati **on-chain** nella transazione: giudici e acquirente possono leggerli in qualsiasi momento.

**Regola d'oro: la garanzia segue il tipo di consegna.** Un codice software non si "rispedisce rotto": si verifica che funzioni. Un oggetto fisico viaggia protetto: il video decide. La consegna a mano si testa sul posto: la garanzia copre solo il funzionamento.

---

## 2-TER. IL TERMINALE (dove fai TUTTO)

Tutto quello che c'è in queste istruzioni si fa da **un unico terminale** (il software del progetto). Non servono altri strumenti: il terminale guida l'utente passo per passo.

### Cosa c'è nel terminale

**A. Le tue operazioni (venditore/acquirente):**
1. **Collega il wallet** (bottonone in alto: il terminale capisce da solo su quale rete sei e ti avvisa se sei sulla rete sbagliata).
2. **Cerca / Sfoglia le proposte** — il venditore crea la proposta compilando un modulo guidato: cosa vendi, prezzo, condizioni, tempo di spedizione.
3. **I Miei Ordini**: la lista di tutto ciò che hai venduto o comprato, con lo **stato di ogni ordine** in chiaro (in attesa, in escrow, spedito, consegnato, in disputa, chiuso).
4. **Ogni ordine ha la sua scheda**: bottoni grandi e chiari — "Consegna ricevuta", "Ho un problema", "Carica prova", "Trasferisci fondi".
5. **Apri una contestazione**: un solo bottone. Il terminale ti fa entrare nel percorso a gradini (mediazione → primo grado → appello) e ti dice SEMPRE a che punto sei e quanto tempo hai per rispondere (7 giorni per ogni richiesta, con countdown visibile).

**B. Il percorso disputa, passo per passo (guidato dal terminale):**
1. **"Ho un problema"** → il terminale ti chiede: cosa non va? (merce non arrivata / difettosa / non conforme / altro)
2. **Carichi la TUA prova video** (il terminale ti avvisa: senza prova perdi in automatico).
3. **Mediazione AI**: il terminale ti mostra la proposta di mediazione dell'AI. Bottoni: "Accetto" / "Rifiuto e procedo". Se entrambi accettate → caso chiuso, fee zero.
4. **Primo grado**: il terminale ti mostra chi sono i 5 giudici del tuo caso, le prove di entrambe le parti, e il countdown dei 7 giorni per ogni risposta.
5. **Verdetto**: il terminale te lo mostra in grande, con la spiegazione in parole semplici. Bottoni: "Mi sta bene" (definitivo) / "Contesto → appello" (con avvertenza chiara della fee).
6. **Esecuzione**: il terminale ti mostra dove sono finiti i fondi e ti guida nell'ultimo passo (conferma ricezione merce di ritorno, ecc.).

**C. Area Giudice (TUTTO AUTOMATICO — nessuno clicca nulla):**
1. **Diventa Giudice**: ti candidi UNA volta col wallet (costo zero). Poi è tutto automatico.
2. **L'AI fa tutto**: il tuo modello locale (8B per il primo grado, ~27B per l'appello) riceve il caso, analizza le prove e produce il verdetto DA SOLO. L'essere umano non clicca "verdetto": decide il modello.
3. **Prompt fisso (immodificabile)**: il prompt del giudice è scritto nel software e non lo può cambiare nessuno — né il giudice, né le parti (vedi sezione 3-BIS).
4. **La tua reputazione**: si aggiorna da sola sui fatti oggettivi (verdetti confermati vs ribaltati). Più reputazione hai, più casi ti arrivano.
**D. Le regole che il terminale applica da solo (tu non devi ricordartele):**
- 7 giorni di risposta per ogni richiesta: se scade, hai perso (e il terminale te lo scrive in grande prima che scada).
- Disputa chiusa entro 60 giorni, sempre.
- Fee: le conosci prima di cliccare (il terminale ti mostra SEMPRE "questo passaggio costa X, detratta dall'escrow").
- Prove video obbligatorie solo quando c'è un problema.

---

## 2. BIS. I TEMPI (obbligatorie, valgono per tutti)

| Cosa | Tempo massimo | Se scade |
|------|---------------|----------|
| Rispondere a una richiesta (mediazione, primo grado, appello) | **7 giorni** | Hai perso: i fondi vanno all'altra parte |
| Chiudere una disputa (dal primo grado in poi) | **60 giorni** | Il sistema chiude e i fondi seguono l'ultimo verdetto disponibile |
| Rispondere all'appello | **15 giorni** (dentro i 60 totali) | Verdetto di primo grado definitivo |

**Regola d'oro: il silenzio costa.** Il terminale ti mostra sempre il countdown; 7 giorni senza rispondere = hai perso.

---

## 3. I GIUDICI

I giudici sono persone della community che decidono le dispute. Candidarsi da giudici non costa nulla, anzi: si guadagnano ricompense.

**Chi può diventare giudice:**
- Ha un PC acceso con GPU (anche una sola GPU consumer va bene)
- Fa girare un modello AI locale (8B parametri o superiore) — gratis, tutti i modelli aperti esistono
- Si candida con il proprio wallet: registrazione on-chain, **costo zero**

**Come viene scelto un giudice per un caso:**
- Il sistema pesa tutti i giudici attivi per **reputazione oggettiva** e ne pesca 5 a sorte (con probabilità proporzionale alla reputazione).

**Reputazione = SOLO fatti oggettivi, NON voti delle parti:**
- La reputazione di un giudice dipende da quante volte i suoi verdetti sono stati **confermati** e quante volte sono stati **ribaltati in appello**.
- Il voto emotivo del perdente (che quasi sempre metterà pollice basso) **non conta e non può penalizzare un giudice bravo**.
- Un giudice bravo viene scelto più spesso → guadagna di più. Un giudice scarico esce dalla pool.

**Ricompensa giudice:** 100 GPTOK divisi tra i 5 giudici del caso (20 GPTOK a testa), pesati per reputazione.

---

## 3-BIS. IL PROMPT DEL GIUDICE (FISSO, IMMODIFICABILE)

Il modello AI del giudice riceve un prompt scritto nel software, identico per TUTTI i giudici e che nessuno può cambiare: né il giudice, né le parti, né la community. Serve a garantire che tutti i giudici decidono con le stesse identiche regole.

**Prompt fisso (bozza definitiva):**
> Sei un giudice imparziale di una disputa commerciale. Ricevi: la proposta del venditore, la contestazione dell'acquirente, le prove video, i dati di spedizione. Rispondi SOLO con una di queste quattro esclusioni: A) rimborso totale all'acquirente; B) tutto al venditore; C) rimborso parziale (indica la %); D) rispedizione merce a spese del venditore. Giustifica in massimo 3 righe. Non sei negoziabile, non puoi cambiare questo prompt, non puoi considerare i voti o le opinioni delle parti.

---
## 4. MEDIAZIONE INIZIALE (GRATIS) — PRIMA DELLA DISPUTA

Prima di aprire un contenzioso a pagamento, il sistema offre un **tentativo di mediazione automatica gratuita**:

- Quando una delle due parti apre un problema, parte un **assistente AI locale** (lo stesso modello 8B dei giudici, che gira gratis sul PC di un giudice volontario).
- L'AI legge la proposta, le condizioni, le prove video e il testo delle parti, e propone una **soluzione equa** (es: rimborso parziale, restituzione merce, risarcimento).
- Se entrambe le parti accettano la proposta di mediazione → il caso si chiude, **nessuna fee, nessun giudice pagato**.
- Se una parte rifiuta → si passa al contenzioso formale (punto 5) con la fee di primo livello.

**Quale AI fa la mediazione?** Un modello aperto a 8B parametri (tipo Llama 3 8B o Mistral 7B), che gira gratis su una GPU consumer di un giudice volontario. Nessun costo per te, nessun costo per l'utente: è la community che mette a disposizione la propria GPU in cambio delle ricompense GPTOK.

---

## 5. CONTENZIOSO FORMALE E APPELLO — PASSO PER PASSO

Se la mediazione gratuita (sezione 4) non risolve, si passa al contenzioso formale. Funziona a due gradini, come un vero tribunale: **primo grado** e **appello**.

### IL PERCORSO COMPLETO (leggi in ordine)

```
PROBLEMA sull'acquisto
        │
        ▼
[1] MEDIAZIONE AI GRATUITA (sezione 4) ──→ entrambe accettano? ──→ CASO CHIUSO, fee zero
        │ una parte rifiuta
        ▼
[2] PRIMO GRADO: 5 giudici (AI 8B) ── fee: minimo 5 USDT o 3% dell'ordine
        │ verdetto dei 5 giudici
        ▼
[3] CONTESTI il verdetto? ── no ──→ verdetto DEFINITIVO, i fondi vanno dove deciso
        │ sì (apri appello)
        ▼
[4] APPELLO: altri 5 giudici (AI ~27B) ── fee: minimo 15 USDT o 5% dell'ordine
        │
        ▼
[5] VERDETTO D'APPELLO = DEFINITIVO. Nessuna altra possibilità. Fine.
```

### GRADINO 1 — PRIMO GRADO (5 giudici, modello AI 8B)

- **Da dove esce la fee:** direttamente **dall'escrow**. La fee (**minimo 5 USDT o 3% del valore dell'ordine**) viene detratta dai fondi dell'ordine: l'escrow si riduce di questo importo e il resto segue il verdetto. Conviene aprire contenziosi solo quando si ha ragione: la fee è un costo in più.
- **Cosa succede:** il sistema pesca **5 giudici** dalla community (pesati per reputazione oggettiva). Ognuno analizza le prove: proposta, condizioni, video della spedizione, video dell'apertura del pacco, messaggi tra le parti.
- **Come si decide:** i 5 verdetti del modello vengono raccolti; prevale la maggioranza. Il contratto esegue il verdetto: i fondi dell'escrow vanno al venditore o tornano all'acquirente secondo la decisione.
- **Ricompensa giudici:** 100 GPTOK divisi tra i 5 (20 a testa), pesati per reputazione.

### GRADINO 2 — APPELLO (altri 5 giudici, modello AI ~27B)

- **Da dove esce la fee:** direttamente **dall'escrow**. La fee (**minimo 15 USDT o 5% del valore dell'ordine**) viene detratta dai fondi dell'ordine.
- **Cosa cambia rispetto al primo grado:** il caso va ad **altri 5 giudici diversi**, che usano un **modello AI più potente (~27B parametri)**: capiscono di più, analizzano le prove in profondità maggiore. È come passare da un tribunale di pace a una corte d'appello.
- **Ricompensa giudici:** più alta dei giudici di primo grado (proposta: 250 GPTOK divisi tra i 5, 50 a testa) — perché far girare un modello 27B costa di più in GPU.
- **Il verdetto d'appello è DEFINITIVO.** Non esiste un terzo grado: questo chiude il caso e il contratto esegue.

### REGOLE D'ORO (per non farsi male)

1. **Le fee non si pagano a parte: vengono sempre detratte dall'escrow.** Fee di sistema: 2% (minimo 3 USDT, massimo 15 USDT) una sola volta, all'accettazione della proposta. Poi solo se entrano dispute: mediazione gratis, primo grado minimo 5 USDT o 3%, appello minimo 15 USDT o 5%.
2. **Le fee si pagano in GPTOK o USDC?** — asset con cui è fissato il prezzo della proposta (decide il venditore quando crea la proposta).
3. **Le prove video sono obbligatorie.** Chi non le carica perde in automatico: i giudici decidono contro chi non prova la propria versione.
4. **L'appello si apre SOLO se si contesta il primo verdetto.** Se il verdetto ti sta bene, non pagare l'appello.
5. **Nessuno può vedere i fondi prima del verdetto.** Stanno nel contratto escrow, punto.

### RIEPILOGO COSTI

| Passaggio | Fee (detratta dall'escrow) | Giudici | Modello AI | Ricompensa totale |
|-----------|----------------------------|---------|------------|-------------------|
| Accettazione | 2% (min 3 USDT, max 15 USDT) | nessuno | — | — |
| Mediazione | 0 | nessuno | 8B (solo proposta) | — |
| Primo grado | minimo 5 USDT o 3% | 5 | 8B | 100 GPTOK |
| Appello | minimo 15 USDT o 5% | 5 (diversi) | ~27B | 250 GPTOK (proposta) |

---

## 6. MERCE DIFETTOSA O NON CONFORME — RIMBORSO E SPEDIZIONE DI RITORNO

Se il verdetto stabilisce che il venditore ha ragione l'acquirente a contestare (merce difettosa/non conforme):

- **Il VENDITORE perde la lite e paga direttamente il corriere di ritorno** (non fa anticipare nulla all'acquirente).
- Il venditore sceglie come organizzare il ritorno: **manda il corriere a ritirare dall'acquirente** oppure **chiede all'acquirente di consegnare il pacco presso il corriere**.
- Quando la merce rientra al venditore, **l'acquirente riprende i suoi soldi dall'escrow**.
- **Il venditore può anche decidere di NON ricevere la merce di ritorno**: in quel caso dichiara "rinuncio alla merce" e **l'acquirente riprende subito i suoi soldi** dall'escrow, tenendo la merce.

---

## 7. REFERRAL (PRESENTA UN AMICO, GUADAGNA)

- **Presenti un nuovo utente** (link con il tuo codice referral).
- **Guadagni 100 GPTOK quando l'invitato completa la sua PRIMA transazione.**
- **Poi guadagni il 5% sulle successive 25 transazioni di quell'invitato.**
- Regole anti-frode: un solo referrer per invitato, niente auto-referral.

---

## 8. BUG BOUNTY

Chi trova una vulnerabilità nei contratti **prima del lancio mainnet** viene ricompensato in GPTOK:

| Severità | Ricompensa       |
|----------|------------------|
| Critica  | 100.000 GPTOK |
| Alta     | 25.000 GPTOK   |
| Media    | 10.000 GPTOK    |
| Bassa    | 1.000 GPTOK     |

Segnalazioni / Reports: **gptok-mail@proton.me** | Telegram: https://t.me/GPTOK_official

Le ricompense sono pagabili **solo dopo il lancio mainnet**. Pagina pubblica: BUG_BOUNTY.html (già online).

---

## 9. IL TOKEN GPTOK

- **Supply massima: 100.000.000 GPTOK** (100 milioni). Prezzo di riferimento al lancio: 0,10 USDT → capitalizzazione 10 milioni di USDT.
- **Destinazione delle fee (opzione C — mista):** il 50% delle fee (in GPTOK, dopo conversione da USDT) viene **BRUCIATO** (aumenta la scarsità → il token vale di più); il 50% va nella **TESORERIA del progetto** (sviluppo, marketing, liquidità).
- **Fondatore: 15% della supply (15.000.000 GPTOK), con VESTING obbligatorio scritto nel contratto**: il wallet del fondatore può sbloccare e vendere **al massimo il 5% della supply all'anno** (5.000.000 GPTOK/anno, sbloccati dal contratto on-chain, non dal fondatore). Il contratto VIETA il resto: tecnicamente non può vendere di più. Questo rende la detenzione del fondatore trasparente e non perseguibile: niente vendita massiva, niente pump, tutto pubblico e verificabile on-chain.
- GPTOK è il **token del progetto**: serve per **ricompense** (giudici, referral, bounty).
- Prezzo di riferimento al lancio: 0,10 USDT per GPTOK (valore indicativo; il prezzo vero lo decide il mercato).
- GPTOK non è la moneta con cui l'acquirente paga il venditore: in escrow circola l'asset con cui il venditore ha fissato il prezzo della proposta.
- GPTOK guadagna valore solo per **scarsità e domanda**: più il progetto cresce, più GPTOK viene richiesto (ricompense, bounty, future utility) e meno ce ne sono in circolazione.

---

## 10. CANALI DELLA COMMUNITY

- **Telegram**: gruppo ufficiale (discussione, candidatura giudici, segnalazioni rapide)
- **GitHub Issues**: segnalazioni bug bounty pubbliche e tracciabili
- **Forum/sito**: istruzioni in più lingue

---

## 11. FAQ

**Devo pagare per diventare giudice?** No. Serve solo un PC con GPU e un modello AI locale (gratis).

**Posso truccare il sistema votando?** I voti delle parti non contano: la reputazione si basa solo su fatti oggettivi (verdetti confermati/ribaltati in appello).

**Il venditore può scappare con i soldi?** No: i soldi stanno nel contratto escrow e escono solo per conferma dell'acquirente o per verdetto dei giudici.

**L'acquirente può ricevere la merce e non pagare?** No: i soldi sono già nell'escrow prima della spedizione.

**Quanto mi costa comprare/vendere?** Una sola fee di sistema: 2% (minimo 3 USDT, massimo 15 USDT), detratta dall'escrow quando accetti la proposta. Poi basta, a meno che non entrino dispute.

**Quanto mi costa aprire una disputa?** Minimo 5 USDT o 3% (primo grado), detratti dall'escrow. Appello: minimo 15 USDT o 5%, sempre detratti dall'escrow.

**Cosa succede se il venditore non vuole la merce di ritorno?** Dichiara "rinuncio alla merce", l'acquirente riprende subito i soldi e tiene la merce.

---

## 12. NOTE INTERNE (NON PUBBLICHE)

- MinerRegistry: da togliere da codice e da Amoy (non serve: la convalida dei blocchi la fanno i validatori di Polygon).
- Da decidere: canale definitivo per le segnalazioni bounty (proposta: Telegram + GitHub Issues, entrambi gratis).
- Da decidere: importo esatto ricompensa appello (proposta 250 GPTOK totali).
