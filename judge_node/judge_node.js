// ============================================================
// GPTOK Judge Node v1.0
// Anonymous dispute-resolution node. Keypair only, no identity.
// Monitors disputes assigned to this judge, runs the FIXED-PROMPT
// AI model, submits the verdict on-chain.
// ============================================================
const { ethers, Wallet, JsonRpcProvider, Contract } = require('ethers');
const fs = require('fs');
const path = require('path');
const crypto = require('crypto');

const DIR = __dirname;
const cfg = JSON.parse(fs.readFileSync(path.join(DIR, 'config.json'), 'utf8'));
const FIXED_PROMPT = fs.readFileSync(path.join(DIR, 'fixed_prompt.txt'), 'utf8');
const promptHash = crypto.createHash('sha256').update(FIXED_PROMPT).digest('hex');

const STATE_FILE = path.join(DIR, 'judge_state.json');
const LOG_FILE = path.join(DIR, 'judge_node.log');
const HEARTBEAT_FILE = path.join(DIR, 'heartbeat.log');
const STATUS_FILE = path.join(DIR, 'status.json');

let state = { processed: {}, proofRequested: {}, lastBlock: 0 };
if (fs.existsSync(STATE_FILE)) { try { state = JSON.parse(fs.readFileSync(STATE_FILE, 'utf8')); } catch (e) {} }
function saveState() { fs.writeFileSync(STATE_FILE, JSON.stringify(state, null, 2)); }

function log(msg) {
  const line = new Date().toISOString() + ' ' + msg;
  console.log(line);
  try { fs.appendFileSync(LOG_FILE, line + '\n'); } catch (e) {}
}
function heartbeat(msg) {
  const line = new Date().toISOString() + ' ' + msg;
  try { fs.appendFileSync(HEARTBEAT_FILE, line + '\n'); } catch (e) {}
  try { fs.writeFileSync(STATUS_FILE, JSON.stringify({ judge: wallet.address, promptHash, lastHeartbeat: new Date().toISOString(), aiMode: cfg.aiMode || 'real' }, null, 2)); } catch (e) {}
}
const sleep = ms => new Promise(r => setTimeout(r, ms));

// ---- contracts ----
const escrowAbi = JSON.parse(fs.readFileSync(path.join(DIR, 'abis', 'escrowprotocol.json'), 'utf8'));
const mrAbi = JSON.parse(fs.readFileSync(path.join(DIR, 'abis', 'minerregistry.json'), 'utf8'));
const provider = new JsonRpcProvider(cfg.rpc);
const wallet = new Wallet(cfg.judgePrivateKey, provider);
const escrow = new Contract(cfg.escrowAddress, escrowAbi, wallet);
const mr = new Contract(cfg.minerRegistryAddress, mrAbi, wallet);
const iface = new ethers.Interface(escrowAbi);

// ---- registration ----
async function ensureRegistered() {
  try {
    const active = await mr.isMinerActive(wallet.address);
    if (active) { log('already registered as judge: ' + wallet.address); return; }
    log('registering as judge...');
    const tx = await mr.registerMiner(cfg.gpuInfo || 'gptok-judge-node/1.0');
    const rc = await tx.wait();
    log('registered. tx: ' + rc.hash);
  } catch (e) { log('registerMiner: ' + (e.shortMessage || e.message)); }
}

// ---- evidence fetch (best effort) ----
async function fetchEvidence(proof) {
  const out = { ipfsHash: proof.ipfsHash, mimeType: proof.mimeType, text: null, error: null };
  if (!cfg.fetchProofs || !proof.ipfsHash || proof.ipfsHash === ethers.ZeroHash) return out;
  try {
    const url = (cfg.ipfsGateway || 'https://ipfs.io') + '/ipfs/' + proof.ipfsHash;
    const res = await fetch(url);
    if (!res.ok) { out.error = 'HTTP ' + res.status; return out; }
    let text = await res.text();
    // best-effort AES-256-CBC decryption if key present and content looks encrypted
    if (proof.aesKey && proof.aesKey !== ethers.ZeroHash && cfg.decryptProofs) {
      try {
        const key = ethers.getBytes(proof.aesKey);
        const { createDecipheriv } = require('crypto');
        const iv = key.slice(0, 16);
        const dec = createDecipheriv('aes-256-cbc', key, iv);
        text = Buffer.concat([dec.update(ethers.getBytes('0x' + text)), dec.final()]).toString('utf8');
      } catch (e) { out.error = 'decrypt failed: ' + e.message; }
    }
    out.text = text.slice(0, 4000);
  } catch (e) { out.error = e.message; }
  return out;
}

// ---- AI verdict ----
function mockVerdict(caseData) {
  return { forBuyer: true, confidence: 70, reasoning: 'MOCK verdict (aiMode=mock): evidence insufficient to prove seller fault; buyer protected by escrow.' };
}
async function aiVerdict(caseData) {
  if (cfg.aiMode === 'mock') return mockVerdict(caseData);
  const controller = new AbortController();
  const t = setTimeout(() => controller.abort(), cfg.aiTimeoutMs || 120000);
  try {
    const headers = { 'Content-Type': 'application/json' };
    if (cfg.aiApiKey) headers['Authorization'] = 'Bearer ' + cfg.aiApiKey;
    const res = await fetch(cfg.aiEndpoint, {
      method: 'POST', headers, signal: controller.signal,
      body: JSON.stringify({
        model: cfg.aiModel,
        temperature: 0,
        messages: [
          { role: 'system', content: FIXED_PROMPT },
          { role: 'user', content: JSON.stringify(caseData) }
        ]
      })
    });
    if (!res.ok) throw new Error('AI HTTP ' + res.status);
    const data = await res.json();
    let content = data.choices && data.choices[0] && data.choices[0].message ? data.choices[0].message.content : '';
    const m = content.match(/\{[\s\S]*\}/);
    if (!m) throw new Error('AI returned no JSON: ' + content.slice(0, 200));
    const v = JSON.parse(m[0]);
    const confidence = Math.max(0, Math.min(100, Number(v.confidence) || 0));
    return { forBuyer: !!v.forBuyer, confidence, reasoning: String(v.reasoning || '').slice(0, 1000) };
  } finally { clearTimeout(t); }
}

// ---- case building ----
async function buildCaseData(disputeId) {
  const d = await escrow.getDispute(disputeId);
  const tx = await escrow.getTransaction(d.transactionId);
  const proofs = await escrow.getDisputeProofs(disputeId);
  const proofTexts = [];
  for (const p of proofs) proofTexts.push(await fetchEvidence(p));
  return {
    disputeId: disputeId.toString(),
    level: d.level === 0 ? 'LEVEL_1' : 'LEVEL_2 (appeal)',
    reason: d.reason,
    transaction: {
      id: tx.id.toString(),
      buyer: tx.buyer, seller: tx.seller,
      amountUSDC: (Number(tx.amount) / 1e6).toFixed(6),
      description: tx.description,
      deliveryType: tx.deliveryType, deliveryChannel: tx.deliveryChannel,
      status: tx.status
    },
    proofs: proofTexts,
    otherVerdicts: 'NOT SHOWN (independent judging)'
  };
}

// ---- verdict submission with retry ----
async function submitVerdictWithRetry(disputeId, verdict) {
  for (let attempt = 1; attempt <= 3; attempt++) {
    try {
      const tx = await escrow.submitVerdict(disputeId, verdict.forBuyer, verdict.confidence, verdict.reasoning);
      const rc = await tx.wait();
      log('VERDICT SUBMITTED dispute=' + disputeId + ' forBuyer=' + verdict.forBuyer + ' conf=' + verdict.confidence + ' tx=' + rc.hash);
      return true;
    } catch (e) {
      log('submitVerdict attempt ' + attempt + ' failed: ' + (e.shortMessage || e.message));
      await sleep(5000 * attempt);
    }
  }
  return false;
}

// ---- dispute handling ----
async function handleDispute(disputeId) {
  const key = disputeId.toString();
  if (state.processed[key] === 'verdict_submitted') { log('dispute ' + key + ' already done'); return; }
  let d;
  try { d = await escrow.getDispute(disputeId); } catch (e) { log('getDispute ' + key + ': ' + (e.shortMessage || e.message)); return; }
  const myIndex = d.miners.findIndex(m => m.toLowerCase() === wallet.address.toLowerCase());
  if (myIndex === -1) { log('dispute ' + key + ' not assigned to me'); return; }
  const submitted = await escrow.getSubmittedVerdicts(disputeId);
  if (submitted[myIndex]) { state.processed[key] = 'verdict_submitted'; saveState(); log('dispute ' + key + ': verdict already on-chain'); return; }
  log('=== dispute ' + key + ' assigned to me (index ' + myIndex + ', level ' + (d.level === 0 ? 'L1' : 'L2') + ', status ' + d.status + ') ===');

  // request proofs if none exist (max 2 per dispute, tracked locally)
  if (cfg.requestProofIfEmpty && d.proofs.length === 0 && !state.proofRequested[key]) {
    try {
      const tx = await escrow.requestProof(disputeId, 'Submit evidence supporting your position (text or file).', d.openedBy);
      await tx.wait();
      state.proofRequested[key] = true; saveState();
      log('requested proof from ' + d.openedBy);
    } catch (e) { log('requestProof: ' + (e.shortMessage || e.message)); }
  }

  // optional wait for proofs
  if (cfg.waitProofHours > 0) {
    const until = Date.now() + cfg.waitProofHours * 3600 * 1000;
    while (Date.now() < until) {
      try { const d2 = await escrow.getDispute(disputeId); if (d2.proofs.length > 0) break; } catch (e) {}
      await sleep(30000);
    }
  }

  let caseData;
  try { caseData = await buildCaseData(disputeId); } catch (e) { log('buildCaseData: ' + (e.shortMessage || e.message)); return; }
  log('case: ' + JSON.stringify(caseData).slice(0, 600));
  let verdict;
  try { verdict = await aiVerdict(caseData); }
  catch (e) { log('AI verdict failed: ' + e.message); state.processed[key] = 'ai_failed'; saveState(); return; }
  log('AI verdict: forBuyer=' + verdict.forBuyer + ' confidence=' + verdict.confidence + ' reasoning=' + verdict.reasoning.slice(0, 200));
  const ok = await submitVerdictWithRetry(disputeId, verdict);
  state.processed[key] = ok ? 'verdict_submitted' : 'submit_failed';
  saveState();
}

// ---- assignment scanner ----
async function scanAssignments() {
  const latest = await provider.getBlockNumber();
  const from = state.lastBlock > 0 ? state.lastBlock : Math.max(0, latest - (cfg.lookbackBlocks || 5000));
  if (from > latest) { state.lastBlock = latest; saveState(); return; }
  const topic = ethers.id('MinerAssigned(uint256,address)');
  const logs = await provider.getLogs({ address: cfg.escrowAddress, topics: [topic], fromBlock: from, toBlock: latest });
  logs.sort((a,b)=>a.blockNumber-b.blockNumber);
  for (const l of logs) {
    try {
      const parsed = iface.parseLog({ topics: l.topics, data: l.data });
      if (parsed.args[1].toLowerCase() !== wallet.address.toLowerCase()) continue;
      await handleDispute(parsed.args[0].toString());
    } catch (e) { log('event error: ' + e.message); }
  }
  state.lastBlock = latest; saveState();
}

// ---- main ----
async function main() {
  log('=== GPTOK Judge Node v1.0 ===');
  log('judge address: ' + wallet.address);
  log('fixed prompt SHA256: ' + promptHash);
  log('aiMode: ' + (cfg.aiMode || 'real') + (cfg.aiMode === 'mock' ? '' : ' endpoint: ' + cfg.aiEndpoint + ' model: ' + cfg.aiModel));
  await ensureRegistered();
  heartbeat('started judge=' + wallet.address);
  setInterval(() => heartbeat('alive judge=' + wallet.address), (cfg.heartbeatMinutes || 60) * 60000);
  for (;;) {
    try { await scanAssignments(); } catch (e) { log('scan error: ' + (e.shortMessage || e.message)); }
    await sleep((cfg.pollSeconds || 30) * 1000);
  }
}
process.on('unhandledRejection', e => log('unhandled: ' + (e && e.message)));
main().catch(e => { log('FATAL: ' + e.stack); process.exit(1); });