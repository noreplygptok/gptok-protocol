const { ethers } = require("ethers");
const fs = require("fs");
function art(name) { return JSON.parse(fs.readFileSync(`artifacts/contracts/${name}.sol/${name}.json`, "utf8")); }
const RPCS = ["https://polygon-amoy.gateway.tenderly.co", "https://polygon-amoy.drpc.org", "https://polygon-amoy.publicnode.com"];
async function sendRaw(signed) {
  let lastErr = "";
  for (const url of RPCS) {
    try {
      const res = await fetch(url, { method: "POST", headers: { "Content-Type": "application/json" }, body: JSON.stringify({ jsonrpc: "2.0", id: 1, method: "eth_sendRawTransaction", params: [signed] }) });
      const j = await res.json();
      if (j.result) return j.result;
      lastErr = JSON.stringify(j.error || j).slice(0, 120);
      if (lastErr.includes("already known") || lastErr.includes("nonce too low")) return "already-known";
    } catch (e) { lastErr = e.message.slice(0, 80); }
    await new Promise(r => setTimeout(r, 1500));
  }
  throw new Error("broadcast fallito: " + lastErr);
}
(async () => {
  const provider = new ethers.JsonRpcProvider("https://polygon-amoy.gateway.tenderly.co", undefined, { staticNetwork: true });
  const deployer = new ethers.Wallet(process.env.DEPLOYER_KEY, provider);
  const usdcAddr = "0xB79Dc251D1ec4E4a952DE6c07142cd29f8F7CE88";
  const gptokAddr = "0x42d142E747aDDd2088028c5387929b25FdDA946F";
  const ZERO = "0x0000000000000000000000000000000000000000";
  let nonce = await provider.getTransactionCount(deployer.address);
  console.log("nonce:", nonce);
  const out = { RPC: "https://polygon-amoy.gateway.tenderly.co", deployer: deployer.address, MockUSDC: usdcAddr, GPTOK: gptokAddr };
  const jobs = [
    ["WarrantyPolicy", [3, 365], 800000n],
    ["EscrowProtocol", [usdcAddr, gptokAddr, ZERO], 5400000n],
    ["MinerRegistry", [ZERO, ZERO], 1700000n],
  ];
  for (const [name, args, gasLimit] of jobs) {
    const a = art(name);
    const f = new ethers.ContractFactory(a.abi, a.bytecode, deployer);
    const tx = await f.getDeployTransaction(...args);
    tx.nonce = nonce++;
    tx.gasLimit = gasLimit;
    tx.maxFeePerGas = 55000000000n;
    tx.maxPriorityFeePerGas = 25000000000n;
    tx.chainId = 80002;
    const signed = await deployer.signTransaction(tx);
    try {
      const hash = await sendRaw(signed);
      console.log(name, "hash:", hash);
      if (hash === "already-known") continue;
      let rc = null;
      for (let i = 0; i < 30; i++) { rc = await provider.getTransactionReceipt(hash); if (rc) break; await new Promise(r => setTimeout(r, 3000)); }
      if (!rc) { console.log(name, "receipt timeout"); break; }
      console.log(name, "->", rc.contractAddress, "status:", rc.status, "gasUsed:", rc.gasUsed.toString());
      if (rc.status !== 1) { console.log("REVERT su", name); break; }
      out[name] = rc.contractAddress;
      fs.writeFileSync("deploy_amoy_partial.json", JSON.stringify(out, null, 2));
      const bal = await provider.getBalance(deployer.address);
      console.log("  balance residuo:", ethers.formatEther(bal));
      await new Promise(r => setTimeout(r, 3000));
    } catch (e) { console.log(name, "ERRORE:", e.message.slice(0, 150)); break; }
  }
  if (out.EscrowProtocol && out.MinerRegistry) {
    const a = art("ReferralRegistry");
    const f = new ethers.ContractFactory(a.abi, a.bytecode, deployer);
    const tx = await f.getDeployTransaction(out.EscrowProtocol, out.MinerRegistry, usdcAddr);
    tx.nonce = nonce++;
    tx.gasLimit = 1700000n;
    tx.maxFeePerGas = 55000000000n;
    tx.maxPriorityFeePerGas = 25000000000n;
    tx.chainId = 80002;
    const signed = await deployer.signTransaction(tx);
    try {
      const hash = await sendRaw(signed);
      console.log("ReferralRegistry hash:", hash);
      let rc = null;
      for (let i = 0; i < 30; i++) { rc = await provider.getTransactionReceipt(hash); if (rc) break; await new Promise(r => setTimeout(r, 3000)); }
      if (rc) {
        console.log("ReferralRegistry ->", rc.contractAddress, "status:", rc.status, "gasUsed:", rc.gasUsed.toString());
        if (rc.status === 1) { out.ReferralRegistry = rc.contractAddress; fs.writeFileSync("deploy_amoy_partial.json", JSON.stringify(out, null, 2)); }
      }
    } catch (e) { console.log("ReferralRegistry ERRORE:", e.message.slice(0, 150)); }
  }
  console.log("finale:", JSON.stringify(out, null, 2));
})().catch(e => { console.error("FATAL", e.code, e.message); process.exit(1); });
