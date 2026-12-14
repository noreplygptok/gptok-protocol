# GPTOK — WHITEPAPER

**Version 1.0 — December 2026**
Network: Polygon | Token: GPTOK (max supply 100,000,000)

---

## 1. THE PROBLEM

In online marketplaces the buyer must trust blindly: they pay in advance and hope the goods arrive as described. The seller, meanwhile, faces unprotected disputes. Existing systems only partially solve this:

- **Centralized escrow** (PayPal and similar) is controlled by a single company: it can freeze funds, apply opaque rules, lock accounts.
- **Manual disputes** are slow, subjective and costly for both parties.
- Nobody puts the **automatic contract** at the center, with rules that no one can change after the fact.

## 2. THE SOLUTION: GPTOK

GPTOK is a marketplace with **contract-protected payment (on-chain escrow)** on the Polygon network.

In one sentence: **the seller publishes a proposal, the buyer pays, the funds stay locked in an automatic contract until the order is completed. Nobody can run away with the other party's money.**

Founding principles:

1. **The seller never directly touches the buyer's money.** Funds live in the contract.
2. **The buyer never pays a seller they don't trust.** They pay the contract.
3. **Rules live in the contract, not in a company's hands.** Fees, deadlines, verdicts: all on-chain and public.
4. **Fees are always deducted from escrow.** The seller never fronts anything from their own wallet; the buyer pays a single system fee upon acceptance.

## 3. THE PURCHASE FLOW

1. The **seller** publishes a proposal: what they sell, price, conditions, shipping time.
2. The **buyer** accepts and pays: funds enter escrow. The **system fee is deducted: 2% of the order value, minimum 3 USDC, maximum 15 USDC** (+10% every 4 years: 2026–2029: 2% → 2030–2033: 2.2% → 2034–2037: 2.42%). This is the project's only fee on the order.
3. The seller **ships** and uploads the tracking number in the terminal.
4. The buyer **receives** the package.
5. If no dispute is opened (buyer confirmation or deadline expiry), **remaining funds go automatically to the seller**.
6. If there is a problem, the **step-by-step procedure** starts: free mediation → first instance (5 judges) → appeal (5 judges). Each step has its fee, always deducted from escrow.

### Video evidence

Videos are uploaded **only** when a problem arises:

- **Seller**: shipping video (product, sealing, label).
- **Buyer**: continuous unboxing video, no cuts, from sealed package to full contents.

Who opens a step without uploading their evidence **loses automatically**.

## 4. DEADLINES (mandatory for everyone)

| What | Maximum time | If expired |
|------|--------------|------------|
| Respond to a request | **7 days** | Funds go to the other party |
| Close a dispute | **60 days** | Automatic closure, funds follow last verdict |
| Respond to appeal | **15 days** (within the 60 total) | First-instance verdict becomes final |

**Golden rule: silence costs.**

## 5. THE JUDGE SYSTEM

Judges are community members who lend their own GPU. Registering as a judge is free.

- **Selection**: the system draws 5 judges at random, weighted by **objective reputation** (confirmed vs overturned verdicts). The losing party's emotional vote does not count.
- **First instance**: 5 judges running an 8B AI model (e.g. Llama 3 8B / Mistral 7B). Majority verdict wins.
- **Appeal**: another 5 judges with a ~27B model. The appeal verdict is **final**.
- **Judge prompt**: fixed, written in the software, unchangeable by anyone.
- **Rewards**: 10 USD split among the 5 first-instance judges (2 USD each); 25 USD for appeal: judges are drawn again and the AI model used is more powerful (~27B); the appeal verdict is final.

## 6. GPTOK TOKEN ECONOMICS

| Parameter | Value |
|-----------|-------|
| Max supply | 100,000,000 GPTOK |
| Reference launch price | 0.10 USDC (cap 10M USDC) |
| System fee | 2% (min 3, max 15 USDC), +10% every 4 years |
| Fee destination | 50% BURNED (scarcity → value) + 50% TREASURY |
| Founder | 15% of supply, on-chain vesting: max 5%/year unlockable |

- **Burn**: 50% of fees is destroyed on-chain (dead address). Fewer GPTOK in circulation = scarcer token.
- **Treasury**: 50% funds development, marketing and liquidity.
- **Founder vesting**: written in the contract. The founder wallet can unlock at most 5% of supply per year — the contract technically forbids more. Full transparency, all public and on-chain verifiable.
- **Utility**: GPTOK is the rewards token (judges, referral, bug bounty) and the staking asset.

## 7. GPTOK STAKING

Those who lock their GPTOK in the **StakingPool** earn rewards proportional to time and stake weight ("reward per share" mechanics, industry standard):

- The user stakes, rewards accrue every second (rewardRate adjustable by multisig).
- **Claim** rewards only, or **withdraw** which pays matured rewards in the same transaction.
- **Security**: the contract has no function to withdraw user funds. The owner can only adjust the rewardRate and fund the reward pool. Matured rewards remain owed forever.

## 8. REFERRAL

- Refer a new user with your referral code.
- **5 USD in GPTOK** when the invitee completes their first transaction.
- **3% of the value of each of the invitee's first 10 orders** (max 15 USD reward per order), converted to GPTOK at the exchange rate of the moment.
- Anti-fraud: one referrer per invitee, no self-referral.

## 9. BUG BOUNTY

Before mainnet launch, anyone who finds a vulnerability in the contracts is rewarded in GPTOK:

| Severity | Reward |
|----------|--------|
| Critical | 10,000 USD in GPTOK |
| High | 2,500 USD in GPTOK |
| Medium | 1,000 USD in GPTOK |
| Low | 100 USD in GPTOK |

Payable only after mainnet launch.

## 10. SECURITY & VERIFICATION

- Contracts tested end-to-end on a local network (Hardhat) before every deploy: escrow, 2-level disputes, staking.
- All fees are deducted **from escrow**, never from the honest party's wallet.
- Contract addresses are public and verifiable on PolygonScan.
- The frontend is open and every address can be verified by the user.

## 11. ROADMAP (indicative)

1. **Phase 1** — Amoy testnet: full E2E, public bug bounty. ✅ (in progress)
2. **Phase 2** — Polygon mainnet deploy: GPTOK, EscrowProtocol, StakingPool, liquidity seed.
3. **Phase 3** — Community launch: volunteer judges, referral, first real transactions.
4. **Phase 4** — Advanced utility: public staking, growing reward pool, fee-driven burn.

---


*The rules described in this whitepaper are the ones enforced by the on-chain contracts. In case of discrepancy between this document and the deployed code, the code prevails.*

## 12. LIVE CONTRACTS ON POLYGON MAINNET (chainId 137)

Verifiable at https://polygonscan.com/address/<address>

| Contract | Address |
|---|---|
| GPTOK Token | 0xec91f30468c86ceeae324876162c08ce32f76dc1 |
| EscrowProtocol | 0x7Cb1d990Be1Fe1e61A177c477694EaC480f9e1EA |
| PriceOracle | 0x56e36AA4B3D1E04A84968f2F69493ed004Ee8302 |
| MinerRegistry | 0x707a4007db78eDCFd4df9BE85376fD5D65282EB7 |
| ReferralRegistry | 0xCd44Ca777f09eb840ef339A1Ae361db9dCfe180E |
| StakingPool | 0x8D33a2014e3223C2C7809a0F15EE206DC530fCbd |
| WarrantyPolicy | 0x674A8FeBd28F5d080AbF53a4873ba6a1965d5EcE |

Escrow currency: native Circle USDC (0x3c499c542cEF5E3811e1192ce70d8cC03d5c3359).
Frontend: https://noreplygptok.github.io/gptok-protocol/frontend/