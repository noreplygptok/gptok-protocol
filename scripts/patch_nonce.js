const fs = require('fs');
const path = 'C:/JARVIS/sandbox/e2e_3utenti.js';
let t = fs.readFileSync(path, 'utf8');

// 1) nonce manager per wallet
const nonceMgr = `
// --- nonce manager: un solo nonce sequenziale per wallet, niente doppie spedizioni ---
const nonces = {};
async function nextNonce(addr) {
  if (!(addr in nonces)) nonces[addr] = await provider.getTransactionCount(addr, 'pending');
  return nonces[addr]++;
}
`;

const anchor = "const W = {}; for (const k in KEYS) W[k] = new ethers.Wallet(KEYS[k], provider);";
if (!t.includes('nonce manager')) {
  t = t.replace(anchor, nonceMgr + anchor);
}

// 2) send() usa nextNonce
const oldSend = "const nonce = await provider.getTransactionCount(wallet.address, 'pending');";
if (t.includes(oldSend)) {
  t = t.replace(oldSend, "const nonce = await nextNonce(wallet.address);");
}

// 3) deploy() usa nextNonce
const oldDeploy = "deployTx.nonce = await provider.getTransactionCount(wallet.address, 'pending');";
if (t.includes(oldDeploy)) {
  t = t.replace(oldDeploy, "deployTx.nonce = await nextNonce(wallet.address);");
}

fs.writeFileSync(path, t, 'utf8');

// verifica
const t2 = fs.readFileSync(path, 'utf8');
console.log('nonce manager presente:', t2.includes('nonce manager'));
console.log('send usa nextNonce:', t2.includes('const nonce = await nextNonce'));
console.log('deploy usa nextNonce:', t2.includes('deployTx.nonce = await nextNonce'));
console.log('nonce residui pending:', (t2.match(/getTransactionCount\(wallet.address, 'pending'\)/g) || []).length);