# GPTOK — Marketplace con pagamento protetto (Escrow) su Polygon

GPTOK è un marketplace basato su blockchain Polygon con pagamento protetto tramite contratti escrow: la sicurezza non dipende dalla buona fede di nessuno, ma dal codice.

## Struttura del repo

- [contracts/](contracts/) — Contratti Solidity: [EscrowProtocol](contracts/EscrowProtocol.sol), [GPTOK](contracts/GPTOK.sol), [StakingPool](contracts/StakingPool.sol), [ReferralRegistry](contracts/ReferralRegistry.sol), [PriceOracle](contracts/PriceOracle.sol), [MinerRegistry](contracts/MinerRegistry.sol), [WarrantyPolicy](contracts/WarrantyPolicy.sol)
- [frontend/](frontend/) — Terminale web single-file ([index.html](frontend/index.html), 8 lingue)
- [whitepaper/](whitepaper/) — Whitepaper ufficiale: [ITALIANO](whitepaper/WHITEPAPER_IT.md) | [ENGLISH](whitepaper/WHITEPAPER_EN.md)
- [docs/](docs/) — Istruzioni utente ([IT](docs/ISTRUZIONI_IT.md) / [EN](docs/ISTRUZIONI_EN.md) / [ES](docs/ISTRUZIONI_ES.md) / [FR](docs/ISTRUZIONI_FR.md) / [DE](docs/ISTRUZIONI_DE.md)), [Bug Bounty](docs/BUG_BOUNTY.md), [Tech Doc](docs/TECH_DOC.md)
- [scripts/](scripts/) — Deploy e test E2E

## Contratti

| Contratto | Funzione |
| --- | --- |
| [EscrowProtocol](contracts/EscrowProtocol.sol) | Escrow con fee a 3 livelli (accettazione, primo grado, appello), burn 50% + tesoreria 50% |
| [GPTOK](contracts/GPTOK.sol) | Token ERC-20 (supply max 100.000.000) |
| [StakingPool](contracts/StakingPool.sol) | Staking GPTOK, meccanica "reward per share", no lock |
| [ReferralRegistry](contracts/ReferralRegistry.sol) | Programma referral: welcome 5 USD, 3% sulle prime 10 transazioni (max 15 USD/ordine) |
| [PriceOracle](contracts/PriceOracle.sol) | Prezzo GPTOK/USD configurabile (default 0,10 USD) |
| [MinerRegistry](contracts/MinerRegistry.sol) | Registro giudici (min 5 attivi per dispute) |
| [WarrantyPolicy](contracts/WarrantyPolicy.sol) | Garanzie sugli ordini |

## Deploy su Polygon mainnet

1. Installa dipendenze: `npm install ethers @openzeppelin/contracts`
2. Imposta la chiave del deployer in una variabile d'ambiente (MAI nel codice):
   - Windows: `set DEPLOYER_KEY=0x...`
   - Linux/Mac: `export DEPLOYER_KEY=0x...`
3. Esegui `node scripts/deploy_mainnet.js` con RPC `https://polygon-rpc.com`
4. Verifica i contratti su Polygonscan e annota gli indirizzi in `frontend/index.html`

## Test E2E

```
npx hardhat node        (terminale 1)
node scripts/e2e_3utenti.js   (terminale 2)
```

## Documentazione

- Whitepaper: [WHITEPAPER_IT.md](whitepaper/WHITEPAPER_IT.md) | [WHITEPAPER_EN.md](whitepaper/WHITEPAPER_EN.md)
- Istruzioni utente: [IT](docs/ISTRUZIONI_IT.md) · [EN](docs/ISTRUZIONI_EN.md) · [ES](docs/ISTRUZIONI_ES.md) · [FR](docs/ISTRUZIONI_FR.md) · [DE](docs/ISTRUZIONI_DE.md)
- Bug bounty: [BUG_BOUNTY.md](docs/BUG_BOUNTY.md)
- Tech doc: [TECH_DOC.md](docs/TECH_DOC.md)

## Community

- 📣 Canale Telegram ufficiale: https://t.me/GPTOK_official
- ✉️ Contatti: gptok-mail@proton.me
## Licenza

MIT