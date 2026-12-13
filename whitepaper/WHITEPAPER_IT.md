# GPTOK — WHITEPAPER
**Versione 1.1 — Dicembre 2026**
Rete: Polygon | Token: GPTOK (supply massima 100.000.000)

## 1. COS'È GPTOK? (La tua protezione)
GPTOK è un marketplace basato sulla **blockchain Polygon come infrastruttura tecnologica** che utilizza un sistema di **pagamento protetto (Escrow)**.
In GPTOK, la sicurezza non dipende dalla buona fede di qualcuno, ma da un **contratto dentro il wallet escrow**.

**Il concetto è semplicissimo:**
1. Il venditore pubblica una proposta con un **periodo di garanzia personalizzato**.
2. L'acquirente paga.
3. **I soldi restano bloccati nel contratto dentro il wallet escrow.**
4. Il venditore consegna la merce: con corriere (tracking number), a mano di persona, oppure con codice-password per le consegne digitali.
5. **Inizia il Periodo di Garanzia:** l'acquirente riceve il pacco (o il contenuto) e ha tutto il tempo necessario per ispezionarlo, testarlo e verificare che sia conforme alla proposta.
6. Solo quando il periodo di garanzia scade (senza contestazioni), **il contratto sblocca i fondi al venditore.**

**Nessuno può scappare con i soldi dell'altro perché i fondi rimangono prigionieri nel contratto finché tutto il processo non è concluso.**

## 2. I TRE PILASTRI DI GPTOK (Perché usarlo)

### 2.1 Libertà e Ispezione Totale
Il venditore ha il potere di impostare il **tempo di garanzia** che ritiene opportuno (es. 3 giorni, 60 giorni, max 1 anno). Questo periodo serve all'acquirente per assicurarsi che il prodotto funzioni, non abbia difetti e sia esattamente come descritto. Il controllo è totale, ma i fondi sono sempre protetti.

### 2.2 Costi Bassissimi e Trasparenti
Non paghi commissioni nascoste. Le uniche spese sono:

**Fee di sistema (sull'ordine):**
- **2% del valore dell'ordine, con un minimo di 3 USDT e un massimo di 15 USDT.**
- Esempio: su un ordine da 100 USDT il 2% sarebbe 2 USDT, ma poiché il minimo è 3 USDT, pagherai **3 USDT**. Su un ordine da 1.000 USDT il 2% sarebbe 20 USDT, ma poiché il massimo è 15 USDT, pagherai **15 USDT**.
- Dove finiscono: **PRIMI 1000 CONTRATTI 100% IN TESORERIA**, poi **50% BRUCIATO** (token distrutto on-chain, meno GPTOK in circolazione = più valore) + **50% TESORERIA** (sviluppo, marketing, liquidità, ricompense).

**Fee di disputa (solo se apri una contestazione):**
- **Primo grado:** 3% del valore dell'ordine, con un minimo di 5 USDT.
- **Appello:** 3% del valore dell'ordine, con un minimo di 15 USDT.
- Anche queste fee vengono detratte **dal contratto dentro il wallet escrow** e seguono la stessa destinazione: **PRIME 1000 DISPUTE 100% IN TESORERIA**, poi 50% bruciato, 50% tesoreria.

### 2.3 Giustizia Incontestabile (Il Sistema a 3 Livelli)
Se durante il periodo di garanzia scopri un problema, il sistema ti tutela:
1. **Mediazione AI (Gratis):** un primo tentativo automatico per risolvere tutto subito senza costi.
2. **Primo Grado (5 Giudici):** se la mediazione fallisce, 5 giudici della community decidono basandosi sulle prove.
3. **Appello (Revisione Totale):** se non sei soddisfatto, puoi chiedere un secondo verdetto da altri 5 giudici pescati di nuovo, con un modello AI più potente (~27B). **Il verdetto dell'appello è definitivo.**

## 3. IL TERMINALE: Tutto in un unico posto
Tutto si fa da un **unico Terminale intuitivo** che ti guida passo dopo passo.

**Cosa puoi fare nel Terminale:**
- **Gestione Wallet:** colleghi il tuo wallet e il terminale ti avviserà se sei sulla rete corretta (Polygon).
- **Ricerca e Proposte:** sfogli le proposte, controlli i prezzi e la **durata della garanzia** scelta dal venditore.
- **Monitoraggio Ordini:** una lista chiara dei tuoi acquisti/vendite con lo stato in tempo reale (In attesa, Spedito, In ispezione, In disputa, Chiuso).
- **Gestione Dispute:** se durante l'ispezione trovi un difetto, premi un solo tasto **"Ho un problema"**. Il terminale ti guiderà nel caricamento delle prove e ti mostrerà il countdown dei giorni rimanenti per rispondere.

## 4. LE REGOLE D'ORO (Per non perdere mai)
1. **Le Prove sono la tua armatura:**
   - **Prodotti fisici → prova VIDEO:** il venditore carica il video della spedizione/consegna (prodotto e sigillo); l'acquirente carica il video dell'apertura (senza tagli, dal pacco sigillato al contenuto).
   - **Prodotti digitali (codici, licenze, password) → prova di consegna: screenshot datato + hash + log.** Cos'è, spiegato semplice: lo **screenshot datato** è la foto della conversazione (email, WhatsApp, chat) dove hai inviato o ricevuto il codice; l'**hash** è l'impronta digitale del file — una stringa di lettere e numeri che cambia se anche solo una virgola del file cambia, e dimostra matematicamente quale file esatto è stato consegnato, senza dover credere a nessuno sulla parola; il **log** è la traccia tecnica di sistema (data, ora, indirizzo) che conferma l'invio. Il Terminale calcola l'hash per te automaticamente: tu devi solo caricare lo screenshot.
   - Nota: se apri una disputa senza caricare la tua prova (video per il fisico, screenshot+hash per il digitale), il sistema ti assegna la sconfitta automatica.
2. **Il Silenzio Costa:**
   Ogni richiesta dopo aver aperto una disputa ha un tempo limite (solitamente 7 giorni). Se non rispondi, il **contratto dentro il wallet escrow** assegna i fondi all'altra parte. Il Terminale ti mostrerà sempre un **countdown visibile**. Le fee già prelevate restano alla loro destinazione (tesoreria, poi 50/50): il silenzio non fa risparmiare, fa perdere i fondi.

## 5. TIPI DI CONSEGNA E PROVE (adattati all'oggetto venduto)

Ogni transazione dichiara il **tipo di consegna**, e la prova cambia di conseguenza:

| Tipo di consegna | Prova richiesta | Garanzia | Come decide una disputa |
|---|---|---|---|
| **Spedizione fisica** | Video dell'imballo e della spedizione (venditore) + video dell'apertura (acquirente) | Merce conforme alla descrizione | I video sono la prova principale |
| **Codice digitale** (licenze software, chiavi, accessi) | Il venditore pubblica il codice nelle note escrow; l'acquirente lo testa entro la scadenza | Validità e funzionamento del codice | La validità del codice (test documentato) decide |
| **Consegna a mano** | Test di funzionamento dal vivo tra le parti | Solo il funzionamento (niente resi per "ideali") | Il giudice verifica la prova del test |

Regola d'oro: **la garanzia segue il tipo di consegna**. Un codice software non si "rispedisce rotto": si verifica che funzioni. Un oggetto fisico viaggia protetto: il video decide. La consegna a mano si testa sul posto: la garanzia copre solo il funzionamento.

## 6. IL SISTEMA DEI GIUDICI (chi decide)
I giudici sono persone della community che mettono a disposizione la propria GPU per far girare i modelli AI che valutano le dispute. Candidarsi costa zero.

- **Selezione:** il sistema pesca 5 giudici a sorte per ogni disputa, con probabilità proporzionale alla **reputazione oggettiva** (quanti verdetti ti sono stati confermati e quanti ribaltati in appello). Il voto emotivo del perdente non conta: conta solo la storia dei tuoi verdetti, pubblica e verificabile on-chain.
- **Primo Grado:** 5 giudici con modello AI 8B (es. Llama 3 8B / Mistral 7B). Prevale la maggioranza dei verdetti.
- **Appello:** altri 5 giudici pescati di nuovo, con modello AI più potente (~27B). Il verdetto d'appello è **definitivo**.
- **Prompt del giudice:** fisso, scritto nel software, immodificabile da chiunque — nemmeno dal fondatore. Il giudice non decide "a sentimento": risponde a un questionario tecnico sulle prove caricate.
- **Ricompense:** 10 USD divisi tra i 5 giudici di primo grado (2 USD a testa); 25 USD per l'appello. Le ricompense sono **espresse in USD** e pagate in GPTOK convertite al cambio corrente: se il token sale di valore, ne vengono pagati meno, e il costo reale resta sempre lo stesso. Più la tua reputazione è alta, più spesso vieni pescato e più guadagni nel tempo.
- **Da dove vengono i GPTOK dei giudici:** dal **Budget Ricompense** (vedi Sezione 11), che a sua volta si riempie con le fee del marketplace. Più transazioni → più fee → più tesoreria → più giudici pagati.

## 7. PROGRAMMA REFERRAL (Porta un amico, guadagna GPTOK)
Vuoi far crescere la community e guadagnare? Usa il tuo codice referral!
- **Premio Benvenuto:** guadagni **5 USD in GPTOK** quando l'amico che hai invitato completa la sua prima transazione (il numero di token viene calcolato al cambio del momento).
- **Guadagno Continuo:** guadagnerai il **3% del valore di ogni ordine delle sue prime 10 transazioni** (pagato in USDC: valore reale e stabile, senza oscillazioni del token).
- Anti-frode: un solo referrer per invitato, niente auto-referral.

## 8. BUG BOUNTY (Difendiamo insieme il codice)
La sicurezza di GPTOK è la nostra priorità. Se trovi una vulnerabilità nei nostri contratti prima del lancio ufficiale, ti premiamo con GPTOK:

| Severità | Ricompensa |
|----------|------------|
| **Critica** (Rischio furto fondi) | **10.000 USD in GPTOK** |
| **Alta** (Errore logico grave) | **2.500 USD in GPTOK** |
| **Media** (Problema di funzionamento) | **1.000 USD in GPTOK** |
| **Bassa** (Piccolo errore estetico/testuale) | **100 USD in GPTOK** |

Segnalazioni: **gptok-mail@proton.me** (email ufficiale del progetto). | Telegram: https://t.me/GPTOK_official

## 9. ECONOMIA E SICUREZZA (GPTOK Token)
- **Deflazione (Burn):** il 50% delle fee prelevate dal **contratto dentro il wallet escrow** viene **distrutto (bruciato)**. Meno token in circolazione = più valore.
- **Trasparenza Totale:** il 50% delle fee va nella Tesoreria per lo sviluppo. Il vesting del fondatore è scritto on-chain e non può essere manipolato.
- **Utility:** GPTOK serve per le ricompense (giudici, referral, bug bounty) e per lo staking.

## 10. STAKING GPTOK (Blocca e guadagna)
Chi blocca i propri GPTOK nella **StakingPool** guadagna ricompense proporzionali al tempo e al peso dello stake (meccanica "reward per share", standard di settore):
- **Stake**: metti in stake i GPTOK, le ricompense maturano ogni secondo (rewardRate regolabile dal multisig).
- **Claim** solo le ricompense, oppure **withdraw** che paga le ricompense mature nella stessa transazione. Puoi ritirare lo stake in tutto o in parte, **senza lock**: i fondi restano sempre tuoi.
- **Sicurezza**: il contratto NON ha alcuna funzione per toccare gli stake degli utenti. Il multisig può solo regolare il rewardRate e finanziare la reward pool. Le ricompense mature restano dovute per sempre.
- **Da dove vengono le ricompense:** dalla reward pool finanziata dalla Tesoreria con i GPTOK delle fee del marketplace (vedi Sezione 11).

## 11. COME SI MUOVONO I SOLDI: USDT, GPTOK, TESORERIA E BUDGET RICOMPENSE
Questa sezione risponde alla domanda: "come si trasformano gli USDT in GPTOK e cosa succede se finiscono le ricompense?"

**Le tre parole, spiegate semplice:**
- **On-chain** = tutto quello che sta sulla blockchain Polygon: il "luogo" dove vivono contratti, token e transazioni. È pubblico, verificabile su PolygonScan, e nessuno può cancellarlo.
- **Tesoreria** = un indirizzo di wallet (meglio multisig: servono più firme per muovere i fondi) che sta dentro la blockchain. È la "cassa del progetto": custodisce le fee e finanzia le ricompense.
- **Budget Ricompense** = un contatore scritto dentro il contratto (una variabile tipo rewardBudget = 1.000.000 USD). Dice al contratto quanto può ancora distribuire come ricompense **misurato in USD**; il pagamento avviene in GPTOK convertite al cambio corrente. Non è una tasca: è un numero che il contratto controlla da solo.

**Il flusso reale di ogni ordine:**
1. L'acquirente paga 100 USDT → i soldi entrano nel contratto dentro il wallet escrow.
2. La fee di sistema (2%, min 3, max 15) viene detratta dall'escrow: prime 1000 transazioni 100% in tesoreria, poi 50% bruciato + 50% tesoreria.
3. Il venditore riceve i restanti USDT direttamente sul suo wallet. **Gli USDT non diventano mai GPTOK per gli utenti normali.**

**Da dove vengono i GPTOK delle ricompense (giudici, referral, bug bounty, staking)?**
Sempre e solo dal **Budget Ricompense**, finanziato dalla Tesoreria. La Tesoreria si riempie con le fee del marketplace. Il circolo è vizioso (in bene): più utenti → più fee → più tesoreria → più giudici pagati → più dispute risolte → più fiducia → più utenti.

**Perché le ricompense sono in USD e non in GPTOK?**
Perché il valore del token può cambiare nel tempo. Se una ricompensa fosse "50 GPTOK" e il token valgesse 100 USD, il costo reale sarebbe 5.000 USD: il budget esploderebbe. Esprimendo le ricompense in USD e convertendo in GPTOK al cambio corrente (tramite un oracolo di prezzo scritto on-chain, aggiornato dal multisig entro limiti di sicurezza), il costo reale di ogni ricompensa resta **sempre lo stesso**, qualunque sia il prezzo del token.

**Cosa succede se il Budget Ricompense arriva a zero?**
- Il contratto **rifiuta** di pagare nuove ricompense: la transazione viene rifiutata on-chain. Il sistema NON crasha e NON perde fondi.
- Il giudice ha comunque fatto il suo dovere: il suo verdetto resta pubblico, on-chain e conta per la sua reputazione. **La reputazione è l'incentivo principale, i GPTOK sono il bonus.**
- Il multisig del progetto può **alzare il budget** quando il volume di transazioni lo giustifica. Il budget non è scolpito nella pietra: è una variabile regolabile dal multisig.
- **La supply massima resta 100.000.000 GPTOK per sempre:** le ricompense non vengono mai "coniate dal nulla", escono solo dal budget autorizzato.

## 12. SUPPLY E PREZZO DI RIFERIMENTO
| Parametro | Valore |
|-----------|--------|
| Supply massima | 100.000.000 GPTOK |
| Prezzo di riferimento al lancio | 0,10 USDT (cap. 10M USDT) |
| Fee di sistema | 2% (min 3, max 15 USDT) |
| Fee primo grado | 3% (min 5 USDT) |
| Fee appello | 3% (min 15 USDT) |
| Destinazione fee | Prime 1000 transazioni/dispute 100% tesoreria, poi 50% bruciato + 50% tesoreria |
| Budget Ricompense iniziale | 1.000.000 USD (equivalenti a 10.000.000 GPTOK al cambio di lancio 0,10), regolabile dal multisig |

## 13. VESTING DEL FONDATORE (Trasparenza totale)
- Il fondatore detiene il **15% della supply** (15.000.000 GPTOK).
- Il vesting è scritto **on-chain**: il wallet del fondatore può sbloccare al massimo il **5% della supply all'anno** (5.000.000 GPTOK/anno). Il contratto vieta tecnicamente il resto — non è una promessa, è codice.
- Tutto pubblico e verificabile su PolygonScan: chiunque può controllare in tempo reale quanto il fondatore ha sbloccato e quanto gli resta.

## 14. ROADMAP (indicativa)
1. **Fase 1** — Testnet Amoy: E2E completo, bug bounty pubblico. ✅ (in corso)
2. **Fase 2** — Deploy mainnet Polygon: GPTOK, contratto di pagamento protetto, StakingPool, liquidità seed.
3. **Fase 3** — Lancio community: giudici volontari, referral, prime transazioni reali.
4. **Fase 4** — Utility avanzate: staking pubblico, reward pool crescente, burn da fee.

*Le regole descritte in questo whitepaper sono quelle applicate dai contratti on-chain. In caso di discrepanza tra questo documento e il codice deployato, fa fede il codice.*