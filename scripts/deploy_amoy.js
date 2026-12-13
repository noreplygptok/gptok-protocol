// Deploy completo su Amoy — nonce gestito manualmente
const { ethers } = require("ethers");
const fs = require("fs");

const RPC = "https://polygon-amoy.drpc.org";
const DEPLOYER = "process.env.DEPLOYER_KEY";
const MARCO = "0x59c6995e998f97a5a0044966f0945389dc9e86dae88c7a8412f4603b6b78690d";
const LUCA = "0x5de4111afa1a4b94908f83103eb1f1706367c2e68ca870fc3fb9a804cdab365a";

function art(name) {
  return JSON.parse(fs.readFileSync(`artifacts/contracts/${name}.sol/${name}.json`, "utf8"));
}

(async () => {
  const provider = new ethers.JsonRpcProvider(RPC);
  const deployer = new ethers.Wallet(DEPLOYER, provider);
  const marco = new ethers.Wallet(MARCO, provider);
  const luca = new ethers.Wallet(LUCA, provider);
  console.log("deployer:", deployer.address);

  // Contatore nonce esplicito
  let nonce = await provider.getTransactionCount(deployer.address, "pending");
  console.log("nonce iniziale:", nonce);

  const GAS_LIMITS = { MockUSDC: 1500000n, GPTOK: 3000000n, WarrantyPolicy: 1500000n, EscrowProtocol: 4000000n, MinerRegistry: 2000000n, ReferralRegistry: 2000000n };
  async function deploy(name, args = []) {
    const a = art(name);
    const f = new ethers.ContractFactory(a.abi, a.bytecode, deployer);
    const tx = await f.getDeployTransaction(...args);
    tx.nonce = nonce++;
    tx.gasLimit = GAS_LIMITS[name] || 2000000n;
    tx.maxFeePerGas = 65000000000n;
    tx.maxPriorityFeePerGas = 30000000000n;
    const sent = await deployer.sendTransaction(tx);
    console.log(`deploy ${name}:`, sent.hash);
    const receipt = await sent.wait();
    console.log(`  -> ${receipt.contractAddress}`);
    return receipt.contractAddress;
  }

  // Deploy contratti
  const usdcAddr = await deploy("MockUSDC");
  const gptokAddr = await deploy("GPTOK", [deployer.address, deployer.address]);
  const warrantyAddr = await deploy("WarrantyPolicy", [3, 365]);
  const escrowAddr = await deploy("EscrowProtocol", [usdcAddr, gptokAddr, ethers.ZeroAddress]);
  const minerAddr = await deploy("MinerRegistry", [escrowAddr, gptokAddr]);
  const referralAddr = await deploy("ReferralRegistry", [escrowAddr, minerAddr, usdcAddr]);

  // Wiring
  const usdc = new ethers.Contract(usdcAddr, art("MockUSDC").abi, deployer);
  const escrow = new ethers.Contract(escrowAddr, art("EscrowProtocol").abi, deployer);
  try { if (escrow.setMinerRegistry) { await (await escrow.setMinerRegistry(minerAddr)).wait(); console.log("wiring escrow.setMinerRegistry OK"); } } catch (e) { console.log("wiring escrow->miner:", e.shortMessage || e.message); }
  try { if (escrow.setWarrantyPolicy) { await (await escrow.setWarrantyPolicy(warrantyAddr)).wait(); console.log("wiring escrow.setWarrantyPolicy OK"); } } catch (e) { console.log("wiring escrow->warranty:", e.shortMessage || e.message); }
  try { if (escrow.setReferralRegistry) { await (await escrow.setReferralRegistry(referralAddr)).wait(); console.log("wiring escrow.setReferralRegistry OK"); } } catch (e) { console.log("wiring escrow->referral:", e.shortMessage || e.message); }

  // Mint USDC
  try {
    await (await usdc.mint(marco.address, ethers.parseUnits("1000", 6))).wait();
    await (await usdc.mint(luca.address, ethers.parseUnits("1000", 6))).wait();
    console.log("mint 1000 USDC a Marco e Luca OK");
  } catch (e) { console.log("mint:", e.shortMessage || e.message); }

  const out = {
    RPC,
    deployer: deployer.address,
    marco: marco.address,
    luca: luca.address,
    MockUSDC: usdcAddr,
    GPTOK: gptokAddr,
    WarrantyPolicy: warrantyAddr,
    EscrowProtocol: escrowAddr,
    MinerRegistry: minerAddr,
    ReferralRegistry: referralAddr,
  };
  fs.writeFileSync("local_addresses.json", JSON.stringify(out, null, 2));
  console.log("indirizzi salvati in local_addresses.json");
})().catch((e) => { console.error("FATAL:", e.code, e.message); process.exit(1); });
