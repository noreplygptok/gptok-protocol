const { ethers } = require('ethers');
const fs = require('fs');
const { execSync } = require('child_process');
const RPC = 'http://127.0.0.1:8545';
const provider = new ethers.JsonRpcProvider(RPC);
const LOG = 'C:\\JARVIS\\sandbox\\e2e_3utenti_log.txt';
const KEYS = {
  deployer: '0xac0974bec39a17e36ba4a6b4d238ff944bacb478cbed5efcae784d7bf4f2ff80',
  A: '0x59c6995e998f97a5a0044966f0945389dc9e86dae88c7a8412f4603b6b78690d',
  B: '0x5de4111afa1a4b94908f83103eb1f1706367c2e68ca870fc3fb9a804cdab365a',
  C: '0x7c852118294e51e653712a81e05800f419141751be58f605c371e15141b007a6',
  extra: '0x47e179ec197488593b187f80a00eb0da91f1b9d0b13f8733639f19c30a34926a',
};
const log = m => { fs.appendFileSync(LOG, m + '\n'); console.log(m); };
function art(name) { return JSON.parse(fs.readFileSync('C:\\JARVIS\\sandbox\\artifacts\\contracts\\' + name + '.sol\\' + name + '.json', 'utf8')); }
async function send(wallet, to, data, value) {
  const nonce = await nextNonce(wallet.address);
  const tx = { to, data, value: value || 0n, nonce, gasLimit: 16000000n, chainId: 31337, maxFeePerGas: 2000000000n, maxPriorityFeePerGas: 2000000000n };
  const signed = await wallet.signTransaction(tx);
  const sent = await provider.broadcastTransaction(signed);
  return await sent.wait();
}
async function deploy(wallet, a, args) {
  const factory = new ethers.ContractFactory(a.abi, a.bytecode, wallet);
  const deployTx = await factory.getDeployTransaction(...args);
  deployTx.nonce = await nextNonce(wallet.address);
  deployTx.chainId = 31337;
  deployTx.maxFeePerGas = 2000000000n;
  deployTx.maxPriorityFeePerGas = 2000000000n;
  deployTx.gasLimit = 16000000n;
  const signed = await wallet.signTransaction(deployTx);
  const sent = await provider.broadcastTransaction(signed);
  const rec = await sent.wait();
  return rec.contractAddress;
}
const fmt = v => (Number(v) / 1e6).toFixed(6) + ' USDC';
let usdcAddr = null, epAddr = null, mrAddr = null;
const usdcIface = new ethers.Interface(['function approve(address,uint256) returns (bool)','function mint(address,uint256)','function balanceOf(address) view returns (uint256)']);
async function bal(addr) { return BigInt(await provider.call({ to: usdcAddr, data: usdcIface.encodeFunctionData('balanceOf', [addr]) })); }
let prev = null;
async function ledger(label) {
  const b = {
    'A (acquirente)': await bal(W.A.address),
    'B (venditore)': await bal(W.B.address),
    'C (arbitro)': await bal(W.C.address),
    'Contratto Escrow': await bal(epAddr),
    'Tesoreria (deployer)': await bal(W.deployer.address),
    'BRUCIATO (dEaD)': await bal('0x000000000000000000000000000000000000dEaD')
  };
  log('--- ' + label + ' ---');
  for (const k in b) {
    const d = prev ? (b[k] - prev[k]) : 0n;
    log('  ' + k.padEnd(22) + ': ' + fmt(b[k]) + (prev ? '   delta: ' + fmt(d) : ''));
  }
  prev = b;
}

// --- nonce manager: un solo nonce sequenziale per wallet, niente doppie spedizioni ---
const nonces = {};
async function nextNonce(addr) {
  if (!(addr in nonces)) nonces[addr] = await provider.getTransactionCount(addr, 'pending');
  return nonces[addr]++;
}
const W = {}; for (const k in KEYS) W[k] = new ethers.Wallet(KEYS[k], provider);
(async () => {
  fs.writeFileSync(LOG, '');
  log('=== 0. Clean compile ===');
  try {
    fs.rmSync('C:\\JARVIS\\sandbox\\artifacts', { recursive: true, force: true });
    fs.rmSync('C:\\JARVIS\\sandbox\\cache', { recursive: true, force: true });
    execSync('npx hardhat compile', { cwd: 'C:\\JARVIS\\sandbox', stdio: 'pipe' });
    log('Clean compile OK');
  globalThis.epIface = new ethers.Interface(art('EscrowProtocol').abi);
  } catch(e) { log('compile ERR: ' + e.message.substring(0, 300)); return; }

  log('=== 1. Deploy stack ===');
  usdcAddr = await deploy(W.deployer, art('MockUSDC'), []);
  const gpAddr = await deploy(W.deployer, art('GPTOK'), [W.deployer.address, W.deployer.address]);
  const wpAddr = await deploy(W.deployer, art('WarrantyPolicy'), [1, 365]);
  mrAddr = await deploy(W.deployer, art('MinerRegistry'), [ethers.ZeroAddress, gpAddr]);
  epAddr = await deploy(W.deployer, art('EscrowProtocol'), [usdcAddr, gpAddr, mrAddr]);
  await send(W.deployer, mrAddr, new ethers.Interface(['function setEscrowProtocol(address)']).encodeFunctionData('setEscrowProtocol', [epAddr]));
  const poAddr = await deploy(W.deployer, art('PriceOracle'), [100000]); // 0.10 USD/GPTOK (6 dec)
  const rrAddr = await deploy(W.deployer, art('ReferralRegistry'), [epAddr, mrAddr, usdcAddr, gpAddr]);
  try { await send(W.deployer, rrAddr, new ethers.Interface(['function setPriceOracle(address)']).encodeFunctionData('setPriceOracle', [poAddr])); log('PriceOracle collegato a ReferralRegistry'); } catch(e) { log('setPriceOracle ERR: ' + e.message.substring(0,80)); }
  const epSetIface = new ethers.Interface(['function setWarrantyPolicy(address)','function setReferralRegistry(address)']);
  for (const [fn, a] of [['setWarrantyPolicy', wpAddr], ['setReferralRegistry', rrAddr]]) {
    try { await send(W.deployer, epAddr, epSetIface.encodeFunctionData(fn, [a])); } catch(e) {}
  }
  // ISTRUZIONI opzione C: 50% fee bruciate + 50% tesoreria. Tesoreria = deployer (owner)
  try { await send(W.deployer, epAddr, new ethers.Interface(['function setTreasury(address)']).encodeFunctionData('setTreasury', [W.deployer.address])); log('Treasury impostata = deployer'); } catch(e) { log('setTreasury ERR: ' + e.message.substring(0,80)); }
  log('Stack deployato. Escrow: ' + epAddr);

  log('=== 2. Registra 5 giudici (C = arbitro principale) ===');
  const mrIface = new ethers.Interface(['function registerMiner(string)','function activateMiner()','function getActiveMinerCount() view returns (uint256)','function isMiner(address) view returns (bool)']);
  for (const name of ['deployer','A','B','C','extra']) {
    const w = W[name];
    const isM = await provider.call({ to: mrAddr, data: mrIface.encodeFunctionData('isMiner', [w.address]) });
    if (!ethers.AbiCoder.defaultAbiCoder().decode(['bool'], isM)[0]) {
      try { await send(w, mrAddr, mrIface.encodeFunctionData('registerMiner', ['judge-' + name])); } catch(e) { log('registerMiner ' + name + ' ERR: ' + e.message.substring(0,120)); }
    }
    try { await send(w, mrAddr, mrIface.encodeFunctionData('activateMiner', [])); } catch(e) { log('activateMiner ' + name + ' ERR: ' + e.message.substring(0,120)); }
  }
  const cnt = await provider.call({ to: mrAddr, data: mrIface.encodeFunctionData('getActiveMinerCount', []) });
  log('Giudici attivi: ' + BigInt(cnt));

  log('=== 3. Mint iniziale: A=200, B=100, C=50 ===');
  for (const [name, amt] of [['A','200'],['B','100'],['C','50']]) {
    try { await send(W[name], usdcAddr, usdcIface.encodeFunctionData('mint', [W[name].address, ethers.parseUnits(amt, 6)])); } catch(e) { log('mint ' + name + ' ERR: ' + e.message.substring(0,80)); }
  }
  await ledger('PASSO 0: saldi iniziali');

  log('=== 4. B (venditore) crea proposta 100 USDC ===');
  await send(W.B, epAddr, epIface_encode('createProposal', [W.A.address, ethers.parseUnits('100', 6), 30, 'Test 3 utenti GPU', 1, 1, 'telegram']));
  const pCount = await provider.call({ to: epAddr, data: epIface_encode('proposalCount', []) });
  const proposalId = BigInt(pCount) - 1n;
  log('proposalId: ' + proposalId);

  log('=== 5. A approva USDC al contratto ===');
  await send(W.A, usdcAddr, usdcIface.encodeFunctionData('approve', [epAddr, ethers.parseUnits('1000', 6)]));
  await ledger('PASSO 1: A approva (nessun movimento USDC atteso)');

  log('=== 6. A (acquirente) accetta proposta: paga SOLO 100 (fee 2% min3 max15 detratta dall\'escrow: 50% burn + 50% tesoreria) ===');
  const recA = await send(W.A, epAddr, epIface_encode('acceptProposal', [proposalId]));
  let txId = null;
  for (const lg of recA.logs) { try { const p = epIface.parseLog(lg); if (p.name === 'ProposalAccepted') { txId = p.args[1].toString(); break; } } catch(e) {} }
  log('txId: ' + txId);
  try { const dt = await provider.call({ to: epAddr, data: epIface_encode('getTransaction', [txId]) }); const txObj = epIface.decodeFunctionResult('getTransaction', dt)[0]; log('deliveryType on-chain: ' + txObj.deliveryType + ' | channel: ' + txObj.deliveryChannel); } catch(e) { log('lettura deliveryType ERR: ' + e.message.substring(0,80)); }
  await ledger('PASSO 2: A paga 100; escrow trattiene fee accettazione (atteso: A -100, escrow +100 poi -fee, burn +fee/2, tesoreria +fee/2)');
  if (txId === null) { log('FERMO: txId non trovato'); return; }

  log('=== 7. A apre disputa: fee primo grado (min 5 o 3%) DTRATTA DALL\'ESCROW (wallet A non cambia) ===');
  const recD = await send(W.A, epAddr, epIface_encode('openDispute', [txId, 'NOT_CONFORM', [], [], []]));
  let disputeId1 = null;
  for (const lg of recD.logs) { try { const p = epIface.parseLog(lg); if (p.name === 'DisputeOpened') { disputeId1 = p.args[0].toString(); break; } } catch(e) {} }
  log('disputeId1: ' + disputeId1);
  await ledger('PASSO 3: fee primo grado dall\'escrow (atteso: A invariato, escrow -fee, burn +fee/2, tesoreria +fee/2)');
  if (disputeId1 === null) { log('FERMO'); return; }
  await send(W.A, epAddr, epIface_encode('triggerAssignment', [disputeId1]));
  log('triggerAssignment OK');

  log('=== 8. 5 giudici votano per A (acquirente) ===');
  for (const name of ['deployer','A','B','C','extra']) {
    const w = W[name];
    const isM = await provider.call({ to: mrAddr, data: mrIface.encodeFunctionData('isMiner', [w.address]) });
    if (ethers.AbiCoder.defaultAbiCoder().decode(['bool'], isM)[0]) {
      try { await send(w, epAddr, epIface_encode('submitVerdict', [disputeId1, true, 85, 'Giudice ' + name])); } catch(e) { log('verdetto ' + name + ' ERR: ' + e.message.substring(0, 60)); }
    }
  }
  const d1Raw = await provider.call({ to: epAddr, data: epIface_encode('getDispute', [disputeId1]) });
  const d1 = epIface.decodeFunctionResult('getDispute', d1Raw)[0];
  log('LIVELLO 1: status=' + d1.status + ' winner=' + d1.winner + ' finalized=' + d1.finalized);
  log('  winner atteso = A ' + W.A.address);
  await ledger('PASSO 4: 5 verdetti inviati (VERDICT_PENDING)');

  log('=== 9. B (venditore perdente) contesta: fee appello (min 15 o 5%) DTRATTA DALL\'ESCROW (wallet B non cambia) ===');
  await send(W.B, usdcAddr, usdcIface.encodeFunctionData('approve', [epAddr, ethers.parseUnits('1000', 6)]));
  const recC = await send(W.B, epAddr, epIface_encode('contestVerdict', [disputeId1, 'UNFAIR_VERDICT', [], [], []]));
  let disputeId2 = null;
  for (const lg of recC.logs) { try { const p = epIface.parseLog(lg); if (p.name === 'DisputeOpened') { disputeId2 = p.args[0].toString(); break; } } catch(e) {} }
  log('contestVerdict OK -> disputeId2: ' + disputeId2);
  await ledger('PASSO 5: fee appello dall\'escrow (atteso: B invariato, escrow -fee, burn +fee/2, tesoreria +fee/2)');
  if (disputeId2 === null) { log('FERMO: contest fallito'); return; }
  await send(W.B, epAddr, epIface_encode('triggerAssignment', [disputeId2]));

  log('=== 10. 5 giudici votano per B (venditore) al livello 2 ===');
  for (const name of ['deployer','A','B','C','extra']) {
    const w = W[name];
    const isM = await provider.call({ to: mrAddr, data: mrIface.encodeFunctionData('isMiner', [w.address]) });
    if (ethers.AbiCoder.defaultAbiCoder().decode(['bool'], isM)[0]) {
      try { await send(w, epAddr, epIface_encode('submitVerdict', [disputeId2, false, 85, 'Giudice ' + name + ' L2'])); } catch(e) { log('verdetto2 ' + name + ' ERR: ' + e.message.substring(0, 60)); }
    }
  }
  const d2Raw = await provider.call({ to: epAddr, data: epIface_encode('getDispute', [disputeId2]) });
  const d2 = epIface.decodeFunctionResult('getDispute', d2Raw)[0];
  log('LIVELLO 2: status=' + d2.status + ' winner=' + d2.winner + ' finalized=' + d2.finalized);
  await ledger('PASSO 6: FINALIZZAZIONE (vincitore riceve amount - fee totali)');
  log('=== E2E 3 UTENTI COMPLETATO ===');
})().catch(e => { log('FATALE: ' + e.message.substring(0, 300)); });
function epIface_encode(fn, args) { return new ethers.Interface(JSON.parse(require('fs').readFileSync('C:\\JARVIS\\sandbox\\artifacts\\contracts\\EscrowProtocol.sol\\EscrowProtocol.json','utf8')).abi).encodeFunctionData(fn, args); }
