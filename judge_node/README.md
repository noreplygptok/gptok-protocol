# GPTOK Judge Node — AI Judge per dispute resolution

## Cosa fa
Monitora le dispute on-chain, chiede prove alle parti, genera un verdetto con un modello AI (prompt fisso, non modificabile) e sottomette il verdetto on-chain.

## Requisiti
- Node.js 18+ (https://nodejs.org)
- Un account con un po' di POL/MATIC per il gas (testnet Amoy o mainnet Polygon)
- Un endpoint AI (OpenAI, Anthropic, locale Ollama, ecc.) — opzionale, puoi usare mock mode per test

## Installazione

```bash
git clone https://github.com/noreplygptok/gptok-protocol.git
cd gptok-protocol/judge_node
npm install
```

## Configurazione

Modifica `config.json`:

```json
{
  "rpc": "https://rpc-amoy.polygon.technology",
  "escrowAddress": "0x...",
  "minerRegistryAddress": "0x...",
  "judgePrivateKey": "0x...",
  "aiMode": "real",
  "aiEndpoint": "https://api.openai.com/v1/chat/completions",
  "aiModel": "gpt-4o-mini",
  "aiApiKey": "sk-...",
  "pollSeconds": 30,
  "heartbeatMinutes": 60,
  "requestProofIfEmpty": true,
  "waitProofHours": 0
}
```

- `rpc`: URL del nodo RPC (Amoy testnet o Polygon mainnet)
- `escrowAddress`: indirizzo del contratto EscrowProtocol
- `minerRegistryAddress`: indirizzo del contratto MinerRegistry
- `judgePrivateKey`: chiave privata del wallet giudice (deve avere POL per il gas)
- `aiMode`: `"mock"` per test senza AI, `"real"` per usare l'endpoint AI
- `aiEndpoint`: URL dell'API AI (OpenAI, Anthropic, Ollama locale, ecc.)
- `aiModel`: nome del modello (es. `gpt-4o-mini`, `claude-3-haiku`, `llama3`)
- `aiApiKey`: chiave API (se richiesta)
- `pollSeconds`: intervallo di scansione in secondi (default 30)
- `heartbeatMinutes`: frequenza heartbeat in minuti (default 60)
- `requestProofIfEmpty`: se true, chiede prove alle parti quando la disputa è vuota
- `waitProofHours`: ore di attesa per le prove prima di deliberare (0 = non attende)

## Avvio

```bash
node judge_node.js
```

Il judge node:
1. Si registra come giudice (se non già registrato)
2. Scansiona i blocchi per eventi `MinerAssigned`
3. Per ogni disputa assegnata: chiede prove (opzionale), attende (opzionale), genera verdetto, sottomette on-chain
4. Scrive heartbeat in `heartbeat.log` e stato in `status.json`

## Prompt fisso

Il prompt AI è in `fixed_prompt.txt` — **non modificabile** per garantire coerenza dei verdetti. L'hash SHA256 del prompt è loggato all'avvio e on-chain.

## Mock mode

Per testare senza AI: imposta `"aiMode": "mock"` nel config. Il judge node genererà verdetti deterministici (sempre `forBuyer=true`, confidence 85).

## Sicurezza

- **Non condividere mai** `judgePrivateKey`
- Il judge node non ha accesso ai fondi, solo alle dispute
- I verdetti sono sottomessi on-chain dal tuo wallet, il gas è a tuo carico
- Usa un wallet separato per il judging, non il wallet principale

## Troubleshooting

- `could not coalesce error`: il wallet giudice non ha POL per il gas
- `registerMiner: could not decode result data`: il contratto non è ancora deployato o l'indirizzo è sbagliato
- `scan error`: controlla che `rpc` sia raggiungibile e `escrowAddress` corretto

## Community

- 📣 Canale Telegram ufficiale: https://t.me/GPTOK_official
- ✉️ Contatti: gptok-mail@proton.me
## Licenza

MIT — vedi LICENSE nel repo principale.