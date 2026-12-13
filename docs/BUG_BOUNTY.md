# GPTOK — Programma Bug Bounty (Testnet Amoy)

> **Stato: IN PREPARAZIONE** — il bounty diventa ATTIVO quando i contratti nuovi
> (GPTOK vesting, MinerRegistry, EscrowProtocol) saranno deployati su Polygon Amoy.
> Gli indirizzi verranno aggiunti qui sotto dopo il deploy.

## 1. Cos'è
Programma di ricompense per chi trova vulnerabilità nei contratti GPTOK
prima del passaggio a mainnet. La rete è **testnet (Polygon Amoy)**:
nessun valore reale è in gioco, ma il codice che trovi ora è quello che
poi gestirà fondi veri su mainnet.

## 2. Avvertenza legale (leggere prima di partecipare)
- GPTOK **NON è un'assicurazione** né un prodotto finanziario regolamentato.
- I token su Amoy **non hanno valore commerciale**: sono per test.
- Partecipando accetti che ogni bug segnalato diventa pubblico (transparency)
  e che le ricompense, espresse in GPTOK, saranno pagabili solo dopo il
  lancio mainnet (o in GPTOK mainnet quando esistente).

## 3. Scope (cosa cercare)
| Contratto | Focus |
|---|---|
| GPTOK (ERC20Votes + AccessControl) | Vesting founder, clawback mensile, cap supply 1 miliardo, ruoli |
| EscrowProtocol | Blocco/sblocco fondi, dispute, reentrancy, overflow importi |
| MinerRegistry | Double-payment reward, registrazione miner, bonus pionieri |
| WarrantyPolicy | Emissione/polizza garanzia, abusi dei rimborsi |
| ReferralRegistry | Double-claim commissioni referral |

**Fuori scope:** bug su siti di terzi, social engineering del team,
attacchi alla rete Amoy stessa, problemi di centralizzazione dichiarati
(owner multisig in mainnet).

## 4. Severità e ricompense (proposte)
| Severità | Esempio | Ricompensa |
|---|---|---|
| Critica | Furto/perdita fondi, bypass vesting | fino a 1.000.000 GPTOK* |
| Alta | Blocco fondi, dispute irrisolvibili | fino a 250.000 GPTOK* |
| Media | DoS economicamente sostenibile | fino a 50.000 GPTOK* |
| Bassa | Bug cosmetici, gas optimization | fino a 5.000 GPTOK* |

\* I valori sono in GPTOK testnet durante la fase Amoy; al lancio mainnet
la tabella verrà ricalibrata e pubblicata. Nessun pagamento in valuta reale
nella fase di test.

## 5. Come segnalare
1. Riproduci il bug su Amoy (RPC pubblico, chainId 80002).
2. Invia: descrizione, passi di riproduzione, tx di esempio, impatto stimato.
3. Canale: **gptok-mail@proton.me** (email ufficiale del progetto, anonima) | Telegram: https://t.me/GPTOK_official
4. Risposta del team entro 72 ore; triage entro 7 giorni.

## 6. Regole
- Non sfruttare i bug contro utenti terzi o distruggere stato on-chain condiviso.
- Divulgazione responsabile: 90 giorni dalla segnalazione prima della pubblicazione.
- Un bug per segnalazione; duplicati = prima segnalazione vince.

## 7. Indirizzi contratti (da completare dopo deploy)
```
GPTOK:            0x782280D4ACad30941dB0CB6dFAccCE1c7CE7d72f (nuovo, con vesting)
MinerRegistry:    0x26E7bE597b4AB0368A0F720Ff12dB5d0d06e9864
EscrowProtocol:   0xF2e5aFd269218B438A1eF9EdD41B467Bd4390e0B
WarrantyPolicy:   0x707C4418032D185906CC83e6F7C3b73eABAA2764 (attivo)
ReferralRegistry: 0x8f4417ef3d5781Fb96B6dBDF6c8DA06Bc19433B3 (attivo)
MockUSDC:         0x83672fA86deCA6049Bc697D8D1e397437fEd97bc (attivo)
```
