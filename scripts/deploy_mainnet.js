// GPTOK — Deploy Polygon MAINNET (chainId 137)
// Uso: set DEPLOYER_KEY=0x...  poi:  node deploy_mainnet.js
// Richiede: artifacts compilati (npx hardhat compile) nella cartella del progetto
const { ethers } = require("ethers");
const fs = require("fs");

const RPC = process.env.POLYGON_RPC || "https://polygon-rpc.com";
const CHAIN_ID = 137n;
const USDC = "0x3c499c542cEF5E3811e1192ce70d8cC03d5c3359"; // USDC nativo Circle su Polygon mainnet
const ZERO = "0x0000000000000000000000000000000000000000";
const PRICE_010 = 100000n; // 0.10 USD per GPTOK (6 dec)

function art(name) {
  return JSON.parse(fs.readFileSync(`artifacts/contracts/${name}.sol/${name}.json`, "utf8"));
}

async function sendAndWait(provider, deployer, txReq, label, out) {
  txReq.nonce = await provider.getTransactionCount(deployer.address, "pending");
  txReq.chainId = CHAIN_ID;
  const signed = await deployer.signTransaction(txReq);
  const hash = await provider.broadcastTransaction(signed);
  console.log(label, "hash:", hash);
  const rc = await hash.wait();
  console.log(label, "->", rc.contractAddress || "(tx)", "status:", rc.status, "gasUsed:", rc.gasUsed.toString());
  if (rc.status !== 1) throw new Error("REVERT su " + label);
  return rc;
}

(async () => {
  const key = process.env.DEPLOYER_KEY;
  if (!key || !/^0x[0-9a-fA-F]{64}$/.test(key)) {
    console.error("ERRORE: imposta DEPLOYER_KEY (chiave privata 0x+64hex) come variabile d'ambiente. MAI nel codice.");
    process.exit(1);
  }
  const provider = new ethers.JsonRpcProvider(RPC, undefined, { staticNetwork: true });
  const deployer = new ethers.Wallet(key, provider);
  const bal = await provider.getBalance(deployer.address);
  console.log("deployer:", deployer.address, "| balance:", ethers.formatEther(bal), "POL");
  if (bal === 0n) { console.error("ERRORE: wallet vuoto, serve POL per il gas"); process.exit(1); }

  const out = { network: "polygon-mainnet", chainId: 137, rpc: RPC, deployer: deployer.address, usdc: USDC };
  fs.writeFileSync("deploy_mainnet_partial.json", JSON.stringify(out, null, 2));

  // 1. GPTOK token
  const g = art("GPTOK");
  const gptokAddr = (await sendAndWait(provider, deployer, {
    ...new ethers.ContractFactory(g.abi, g.bytecode, deployer).getDeployTransaction(deployer.address, deployer.address),
    gasLimit: 3000000n,
  }, "GPTOK", out)).contractAddress;
  out.GPTOK = gptokAddr;

  // 2. PriceOracle (0.10 USD/GPTOK)
  const po = art("PriceOracle");
  const oracleAddr = (await sendAndWait(provider, deployer, {
    ...new ethers.ContractFactory(po.abi, po.bytecode, deployer).getDeployTransaction(PRICE_010),
    gasLimit: 1500000n,
  }, "PriceOracle", out)).contractAddress;
  out.PriceOracle = oracleAddr;

  // 3. EscrowProtocol (minerRegistry collegato dopo, step 5)
  const ep = art("EscrowProtocol");
  const escrowAddr = (await sendAndWait(provider, deployer, {
    ...new ethers.ContractFactory(ep.abi, ep.bytecode, deployer).getDeployTransaction(USDC, gptokAddr, ZERO),
    gasLimit: 6000000n,
  }, "EscrowProtocol", out)).contractAddress;
  out.EscrowProtocol = escrowAddr;

  // 4. MinerRegistry (escrow collegato dopo, step 5)
  const mr = art("MinerRegistry");
  const minerAddr = (await sendAndWait(provider, deployer, {
    ...new ethers.ContractFactory(mr.abi, mr.bytecode, deployer).getDeployTransaction(ZERO, gptokAddr),
    gasLimit: 2000000n,
  }, "MinerRegistry", out)).contractAddress;
  out.MinerRegistry = minerAddr;

  // 5. Wiring incrociato
  const wiring = [
    ["EscrowProtocol.setMinerRegistry", escrowAddr, ep.abi, [minerAddr]],
    ["MinerRegistry.setEscrowProtocol", minerAddr, mr.abi, [escrowAddr]],
  ];
  for (const [label, addr, abi, args] of wiring) {
    const c = new ethers.Contract(addr, abi, deployer);
    const fn = label.split(".")[1];
    const tx = await c[fn](...args);
    console.log(label, "tx:", tx.hash);
    const rc = await tx.wait();
    console.log(label, "status:", rc.status);
    if (rc.status !== 1) throw new Error("REVERT wiring " + label);
  }

  // 6. ReferralRegistry (poi oracle)
  const rr = art("ReferralRegistry");
  const referralAddr = (await sendAndWait(provider, deployer, {
    ...new ethers.ContractFactory(rr.abi, rr.bytecode, deployer).getDeployTransaction(escrowAddr, minerAddr, USDC, gptokAddr),
    gasLimit: 2500000n,
  }, "ReferralRegistry", out)).contractAddress;
  out.ReferralRegistry = referralAddr;

  const rrC = new ethers.Contract(referralAddr, rr.abi, deployer);
  const txO = await rrC.setPriceOracle(oracleAddr);
  console.log("ReferralRegistry.setPriceOracle:", txO.hash, "status:", (await txO.wait()).status);

  // 7. StakingPool
  const sp = art("StakingPool");
  const stakingAddr = (await sendAndWait(provider, deployer, {
    ...new ethers.ContractFactory(sp.abi, sp.bytecode, deployer).getDeployTransaction(gptokAddr),
    gasLimit: 2000000n,
  }, "StakingPool", out)).contractAddress;
  out.StakingPool = stakingAddr;

  // 8. WarrantyPolicy + collegamento all'escrow
  const wp = art("WarrantyPolicy");
  const warrantyAddr = (await sendAndWait(provider, deployer, {
    ...new ethers.ContractFactory(wp.abi, wp.bytecode, deployer).getDeployTransaction(3, 365),
    gasLimit: 2000000n,
  }, "WarrantyPolicy", out)).contractAddress;
  out.WarrantyPolicy = warrantyAddr;

  const epC = new ethers.Contract(escrowAddr, ep.abi, deployer);
  const txW = await epC.setWarrantyPolicy(warrantyAddr);
  console.log("EscrowProtocol.setWarrantyPolicy:", txW.hash, "status:", (await txW.wait()).status);

  fs.writeFileSync("deploy_mainnet_addresses.json", JSON.stringify(out, null, 2));
  console.log("=== DEPLOY COMPLETO ===");
  console.log(JSON.stringify(out, null, 2));
  console.log("Verifica su: https://polygonscan.com/address/" + deployer.address);
})().catch(e => { console.error("FATAL", e.code || "", e.message); process.exit(1); });
