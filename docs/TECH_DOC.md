# GPTOK — Documentazione Tecnica (Testnet Amoy)

## Rete
| Voce | Valore |
|---|---|
| Network | Polygon Amoy |
| chainId | 80002 (0x13982) |
| RPC | https://rpc-amoy.polygon.technology |
| Explorer | https://amoy.polygonscan.com |
| Gas minimo | ~56 gwei (base fee ~30 + tip 25) |
| Currency nativa | POL (testnet, senza valore) |

## Wallet di progetto
- Deployer/founder: `0x505E0acE87D00627DaF7DB536c66a73Fbf42590A`
- Chiave privata: `C:\JARVIS\sandbox\amoy_wallet.txt` (NON condividere)

## Contratti (stato 2026-12-07, deploy vecchio — in attesa del nuovo GPTOK con vesting)
| Contratto | Indirizzo |
|---|---|
| MockUSDC | 0x83672fA86deCA6049Bc697D8D1e397437fEd97bc |
| GPTOK | 0x782280D4ACad30941dB0CB6dFAccCE1c7CE7d72f |
| MinerRegistry | 0x26E7bE597b4AB0368A0F720Ff12dB5d0d06e9864 |
| WarrantyPolicy | 0x707C4418032D185906CC83e6F7C3b73eABAA2764 |
| EscrowProtocol | 0xF2e5aFd269218B438A1eF9EdD41B467Bd4390e0B |
| ReferralRegistry | 0x8f4417ef3d5781Fb96B6dBDF6c8DA06Bc19433B3 |

## Tokenomics GPTOK (contratto nuovo, in attesa di deploy)
- Supply fisso: 1.000.000.000 GPTOK
- Premine founder: 100M (25M subito + 75M vesting lineare 24 mesi, clawback mensile permissionless)
- Mining pool: 400M (ricompense a giudici-minatori che risolvono dispute)
- Community: 300M
- Liquidità: 200M

## Come collegarsi (per sviluppatori/bounty hunter)
```js
// ethers v6
const provider = new ethers.JsonRpcProvider('https://rpc-amoy.polygon.technology');
// oppure MetaMask: wallet_addEthereumChain con chainId 0x13982
```

## Flusso di test E2E (già validato on-chain)
1. Mint GPTOK (se openMint attivo) o ricevere dal founder
2. approve EscrowProtocol su MockUSDC
3. createTransaction → apre escrow
4. openDispute → escalate
5. registerMiner → bonus pionieri 3000 GPTOK (prima tx: 0xb9d260...7b02a)

## File progetto
- Contratti: `C:\JARVIS\sandbox\contracts\*.sol`
- Script deploy: `deploy_gptok_vesting_amoy.js` (pronto, in attesa di gas)
- Test locali: `test_gptok_vesting.js` (8/8 PASS), `test_warranty.js` (9 PASS)
- Frontend di test: `test_frontend.html` (aprire nel browser con MetaMask)
- Bug bounty: `BUG_BOUNTY.md`
