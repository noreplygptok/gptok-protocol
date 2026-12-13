# GPTOK — OFFICIAL INSTRUCTIONS (ENGLISH — APPROVED)

> Version: 2026-12-13 — OFFICIAL

---
> 🌐 Sito ufficiale: https://noreplygptok.github.io/gptok-protocol/
> 📦 Codice sorgente: https://github.com/noreplygptok/gptok-protocol
> ✉️ Contatti: gptok-mail@proton.me | Telegram: https://t.me/GPTOK_official

## 1. WHAT IS GPTOK

GPTOK is a marketplace with **protected payment** (escrow) on the Polygon network.

In one sentence: **the seller publishes an offer, the buyer pays, the money stays locked in an automatic contract until the order is completed. Nobody can run away with the other party's money.**

- The seller NEVER touches the buyer's money directly.
- The buyer NEVER pays a seller they don't trust.
- The funds stay in a contract (escrow) that releases them only according to precise rules.

---

## 2. HOW A PURCHASE WORKS

1. **The SELLER prepares the offer**: what they sell, price, conditions, shipping time.
2. **The BUYER sees the offer and accepts it**: pays. The money goes into the escrow (contract), locked.
   At this moment the **system fee is deducted from the escrow: 2% of the order value, minimum 3 USDT, maximum 15 USDT** (+10% every 4 years: 2026–2029: 2% → 2030–2033: 2.2% → 2034–2037: 2.42%). **This is the ONLY project fee on the order**: after acceptance you pay nothing more, unless a dispute is opened.
3. **The seller ships** and uploads the **tracking number** in the terminal (see section 2-ter).
4. **The buyer receives** the package.
5. **All good? Done.** If nobody opens a dispute (the buyer confirms delivery or the times set in the offer expire), **the remaining escrow funds go automatically to the seller**. The system fee (point 2) was already deducted at acceptance: here the contract holds nothing, it just releases.
6. **There is a problem? The step-by-step procedure starts** (see sections 4 and 5): first **free mediation** (section 4); if that is not enough, the **formal dispute with 5 judges** (section 5); and if the verdict is not accepted, the **appeal with 5 more powerful judges** (section 5). Each step has its fee, and the fee is always deducted from the escrow.

### Video evidence (uploaded ONLY if mediation or a dispute is opened)
Videos are **never uploaded for an order that goes well**: they cost storage space and time for everyone. They are uploaded only when a problem arises:
- **Seller**: shipping video — product, sealing, shipping label.
- **Buyer**: unboxing video — continuous, no cuts, from the sealed package to the full contents.
- The judges watch THOSE videos: they are the main evidence. Whoever opens a step without uploading their own evidence loses automatically.

### DELIVERY TYPES (the proof changes based on what you sell)

Every sale declares its **delivery type**, and the proof judges will see changes accordingly:

| Delivery type | Required proof | Warranty | How a dispute is decided |
|---|---|---|---|
| **Physical shipment** | Video of packaging+shipping (seller) + video of unboxing (buyer) | Goods conform to description | Videos are the main evidence |
| **Digital code** (software licenses, keys, access) | Seller posts the code in the transaction notes; buyer tests it within the deadline | Code validity and operation | Code validity (documented test) decides |
| **Hand to hand** | Live working test between the parties | Working condition only (no returns for "changed mind") | Judge verifies the test evidence |

The delivery type and channel (email, WhatsApp, Telegram, hand, carrier) are recorded **on-chain** in the transaction: judges and buyer can read them at any time.

**Golden rule: the warranty follows the delivery type.** A software code is not "returned broken": it is verified to work. A physical item ships protected: the video decides. Hand to hand is tested on the spot: the warranty covers working condition only.

---

## 2-TER. THE TERMINAL (where you do EVERYTHING)

Everything in these instructions is done from **a single terminal** (the project software). No other tools are needed: the terminal guides the user step by step.

### What is in the terminal

**A. Your operations (seller/buyer):**
1. **Connect your wallet** (big button at the top: the terminal understands by itself which network you are on and warns you if you are on the wrong network).
2. **Search / Browse offers** — the seller creates the offer by filling in a guided form: what you sell, price, conditions, shipping time.
3. **My Orders**: the list of everything you have sold or bought, with the **status of each order** clearly shown (pending, in escrow, shipped, delivered, in dispute, closed).
4. **Each order has its own page**: big, clear buttons — "Delivery received", "I have a problem", "Upload evidence", "Transfer funds".
5. **Open a dispute**: one single button. The terminal puts you on the step-by-step path (mediation → first instance → appeal) and ALWAYS tells you where you are and how much time you have to respond (7 days for every request, with a visible countdown).

**B. The dispute path, step by step (guided by the terminal):**
1. **"I have a problem"** → the terminal asks you: what is wrong? (item not arrived / defective / not as described / other)
2. **You upload YOUR video evidence** (the terminal warns you: without evidence you lose automatically).
3. **AI mediation**: the terminal shows you the AI mediation proposal. Buttons: "I accept" / "I refuse and proceed". If both accept → case closed, zero fees.
4. **First instance**: the terminal shows you who the 5 judges of your case are, both parties' evidence, and the 7-day countdown for every response.
5. **Verdict**: the terminal shows it to you big, with a plain-language explanation. Buttons: "I accept it" (final) / "I contest → appeal" (with a clear warning of the fee).
6. **Execution**: the terminal shows you where the funds went and guides you through the last step (confirming receipt of returned goods, etc.).

**C. Judge Area (ALL AUTOMATIC — nobody clicks anything):**
1. **Become a Judge**: you register ONCE with your wallet (zero cost). After that everything is automatic.
2. **The AI does everything**: your local model (8B for first instance, ~27B for appeal) receives the case, analyses the evidence and produces the verdict BY ITSELF. The human does not click "verdict": the model decides.
3. **Fixed prompt (unmodifiable)**: the judge prompt is written in the software and nobody can change it — neither the judge, nor the parties (see section 3-BIS).
4. **Your reputation**: updates itself based on objective facts (verdicts confirmed vs overturned). The more reputation you have, the more cases you receive.

**D. The rules the terminal applies by itself (you don't have to remember them):**
- 7 days to respond to every request: if it expires, you lost (and the terminal shows it to you in big letters before it expires).
- Dispute closed within 60 days, always.
- Fees: you know them before clicking (the terminal ALWAYS shows you "this step costs X, deducted from the escrow").
- Video evidence required only when there is a problem.

---

## 2. BIS. THE TIMES (mandatory, apply to everyone)

| What | Maximum time | If it expires |
|------|---------------|----------|
| Respond to a request (mediation, first instance, appeal) | **7 days** | You lost: the funds go to the other party |
| Close a dispute (from first instance onwards) | **60 days** | The system closes it and the funds follow the last available verdict |
| Respond to the appeal | **15 days** (within the 60 total) | First-instance verdict becomes final |

**Golden rule: silence costs.** The terminal always shows you the countdown; 7 days without responding = you lost.

---

## 3. THE JUDGES

Judges are community members who decide disputes. Registering as a judge costs nothing; on the contrary: you earn rewards.

**Who can become a judge:**
- Has a PC running with a GPU (even a single consumer GPU is fine)
- Runs a local AI model (8B parameters or more) — free, all open models exist
- Registers with their own wallet: on-chain registration, **zero cost**

**How a judge is chosen for a case:**
- The system weights all active judges by **objective reputation** and draws 5 by lot (with probability proportional to reputation).

**Reputation = ONLY objective facts, NOT votes from the parties:**
- A judge's reputation depends on how many times their verdicts were **confirmed** and how many times they were **overturned on appeal**.
- The losing party's emotional vote (who will almost always give a thumbs down) **does not count and cannot penalize a good judge**.
- A good judge is chosen more often → earns more. A bad judge leaves the pool.

**Judge reward:** 100 GPTOK split among the 5 judges of the case (20 GPTOK each), weighted by reputation.

---

## 3-BIS. THE JUDGE PROMPT (FIXED, UNMODIFIABLE)

The judge AI model receives a prompt written in the software, identical for ALL judges and that nobody can change: neither the judge, nor the parties, nor the community. It guarantees that all judges decide with exactly the same rules.

**Fixed prompt (final draft):**
> You are an impartial judge of a commercial dispute. You receive: the seller's offer, the buyer's claim, the video evidence, the shipping data. Respond ONLY with one of these four outcomes: A) full refund to the buyer; B) everything to the seller; C) partial refund (state the %); D) return of goods at the seller's expense. Justify in at most 3 lines. You are not negotiable, you cannot change this prompt, you cannot consider the parties' votes or opinions.

---

## 4. INITIAL MEDIATION (FREE) — BEFORE THE DISPUTE

Before opening a paid dispute, the system offers a **free automatic mediation attempt**:

- When one of the two parties opens a problem, a **local AI assistant** starts (the same 8B model used by the judges, running free on a volunteer judge's PC).
- The AI reads the offer, the conditions, the video evidence and the parties' text, and proposes a **fair solution** (e.g.: partial refund, return of goods, compensation).
- If both parties accept the mediation proposal → the case closes, **no fee, no judge paid**.
- If one party refuses → the formal dispute (section 5) starts with the first-instance fee.

**Which AI does the mediation?** An open 8B-parameter model (like Llama 3 8B or Mistral 7B), running free on a consumer GPU of a volunteer judge. No cost for you, no cost for the user: the community provides its own GPU in exchange for GPTOK rewards.

---

## 5. FORMAL DISPUTE AND APPEAL — STEP BY STEP

If free mediation (section 4) does not resolve it, the formal dispute starts. It works in two steps, like a real court: **first instance** and **appeal**.

### THE COMPLETE PATH (read in order)

```
PROBLEM with the purchase
        │
        ▼
[1] FREE AI MEDIATION (section 4) ──→ both accept? ──→ CASE CLOSED, zero fees
        │ one party refuses
        ▼
[2] FIRST INSTANCE: 5 judges (AI 8B) ── fee: minimum 5 USDT or 3% of the order
        │ verdict of the 5 judges
        ▼
[3] DO YOU CONTEST the verdict? ── no ──→ FINAL verdict, funds go where decided
        │ yes (open appeal)
        ▼
[4] APPEAL: another 5 judges (AI ~27B) ── fee: minimum 15 USDT or 5% of the order
        │
        ▼
[5] APPEAL VERDICT = FINAL. No further possibility. Done.
```

### STEP 1 — FIRST INSTANCE (5 judges, AI model 8B)

- **Where the fee comes from:** directly **from the escrow**. The fee (**minimum 5 USDT or 3% of the order value**) is deducted from the order funds: the escrow is reduced by this amount and the rest follows the verdict. It pays to open disputes only when you are right: the fee is an extra cost.
- **What happens:** the system draws **5 judges** from the community (weighted by objective reputation). Each one analyses the evidence: offer, conditions, shipping video, unboxing video, messages between the parties.
- **How the decision is made:** the 5 model verdicts are collected; the majority prevails. The contract executes the verdict: the escrow funds go to the seller or back to the buyer according to the decision.
- **Judge reward:** 100 GPTOK split among the 5 (20 each), weighted by reputation.

### STEP 2 — APPEAL (another 5 judges, AI model ~27B)

- **Where the fee comes from:** directly **from the escrow**. The fee (**minimum 15 USDT or 5% of the order value**) is deducted from the order funds.
- **What changes compared to first instance:** the case goes to **5 different judges**, using a **more powerful AI model (~27B parameters)**: they understand more, analyse the evidence in greater depth. It is like going from a magistrate court to a court of appeal.
- **Judge reward:** higher than first-instance judges (proposal: 250 GPTOK split among the 5, 50 each) — because running a 27B model costs more GPU.
- **The appeal verdict is FINAL.** There is no third step: this closes the case and the contract executes.

### GOLDEN RULES (to not get hurt)

1. **Fees are not paid separately: they are always deducted from the escrow.** System fee: 2% (minimum 3 USDT, maximum 15 USDT) once only, at offer acceptance. Then only if disputes are opened: mediation free, first instance minimum 5 USDT or 3%, appeal minimum 15 USDT or 5%.
2. **Are fees paid in GPTOK or USDC?** — the asset with which the offer price is set (the seller decides when creating the offer).
3. **Video evidence is mandatory.** Whoever does not upload it loses automatically: the judges decide against whoever does not prove their version.
4. **The appeal is opened ONLY if you contest the first verdict.** If the verdict suits you, do not pay for the appeal.
5. **Nobody can see the funds before the verdict.** They are in the escrow contract, period.

### COST SUMMARY

| Step | Fee (deducted from escrow) | Judges | AI model | Total reward |
|-----------|----------------------------|---------|------------|-------------------|
| Acceptance | 2% (min 3 USDT, max 15 USDT) | none | — | — |
| Mediation | 0 | none | 8B (proposal only) | — |
| First instance | minimum 5 USDT or 3% | 5 | 8B | 100 GPTOK |
| Appeal | minimum 15 USDT or 5% | 5 (different) | ~27B | 250 GPTOK (proposal) |

---

## 6. DEFECTIVE OR NON-CONFORMING GOODS — REFUND AND RETURN SHIPPING

If the verdict establishes that the buyer was right to contest (defective/non-conforming goods):

- **The SELLER loses the case and pays directly for the return courier** (they do not make the buyer advance anything).
- The seller chooses how to organize the return: **sends the courier to pick up from the buyer** or **asks the buyer to deliver the package at the courier's office**.
- When the goods are back with the seller, **the buyer recovers their money from the escrow**.
- **The seller can also decide NOT to receive the returned goods**: in that case they declare "I waive the goods" and **the buyer immediately recovers their money** from the escrow, keeping the goods.

---

## 7. REFERRAL (BRING A FRIEND, EARN)

- **You refer a new user** (link with your referral code).
- **You earn 100 GPTOK when the invited user completes their FIRST transaction.**
- **Then you earn 5% on the next 25 transactions of that invited user.**
- Anti-fraud rules: one referrer per invitee, no self-referral.

---

## 8. BUG BOUNTY

Whoever finds a vulnerability in the contracts **before the mainnet launch** is rewarded in GPTOK:

| Severity | Reward       |
|----------|------------------|
| Critical | 100,000 GPTOK |
| High     | 25,000 GPTOK   |
| Medium   | 10,000 GPTOK    |
| Low      | 1,000 GPTOK     |

Segnalazioni / Reports: **gptok-mail@proton.me** | Telegram: https://t.me/GPTOK_official

Rewards are payable **only after the mainnet launch**. Public page: BUG_BOUNTY.html (already online).

---

## 9. THE GPTOK TOKEN

- **Maximum supply: 100,000,000 GPTOK** (100 million). Reference launch price: 0.10 USDT → market cap 10 million USDT.
- **Fee destination (option C — mixed):** 50% of the fees (in GPTOK, after conversion from USDT) is **BURNT** (increases scarcity → the token is worth more); 50% goes to the **project TREASURY** (development, marketing, liquidity).
- **Founder: 15% of the supply (15,000,000 GPTOK), with MANDATORY VESTING written in the contract**: the founder's wallet can unlock and sell **at most 5% of the supply per year** (5,000,000 GPTOK/year, unlocked by the on-chain contract, not by the founder). The contract FORBIDS the rest: technically they cannot sell more. This makes the founder's holding transparent and non-prosecutable: no mass selling, no pump, everything public and verifiable on-chain.
- GPTOK is the **project token**: it is used for **rewards** (judges, referral, bounty).
- Reference launch price: 0.10 USDT per GPTOK (indicative value; the real price is decided by the market).
- GPTOK is not the currency the buyer pays the seller with: the escrow circulates the asset with which the seller set the offer price.
- GPTOK gains value only through **scarcity and demand**: the more the project grows, the more GPTOK is required (rewards, bounty, future utility) and the fewer are in circulation.

---

## 10. COMMUNITY CHANNELS

- **Telegram**: official group (discussion, judge registration, quick reports)
- **GitHub Issues**: public and traceable bug bounty reports
- **Forum/site**: instructions in multiple languages

---

## 11. FAQ

**Do I have to pay to become a judge?** No. You only need a PC with a GPU and a local AI model (free).

**Can I rig the system by voting?** The parties' votes do not count: reputation is based only on objective facts (verdicts confirmed/overturned on appeal).

**Can the seller run away with the money?** No: the money is in the escrow contract and leaves only on buyer confirmation or by judges' verdict.

**Can the buyer receive the goods and not pay?** No: the money is already in the escrow before shipping.

**How much does it cost me to buy/sell?** A single system fee: 2% (minimum 3 USDT, maximum 15 USDT), deducted from the escrow when you accept the offer. Then that's it, unless disputes are opened.

**How much does it cost to open a dispute?** Minimum 5 USDT or 3% (first instance), deducted from the escrow. Appeal: minimum 15 USDT or 5%, always deducted from the escrow.

**What happens if the seller does not want the returned goods?** They declare "I waive the goods", the buyer immediately recovers the money and keeps the goods.

---

## 12. INTERNAL NOTES (NOT PUBLIC)

- MinerRegistry: to be removed from code and from Amoy (not needed: Polygon validators confirm the blocks).
- To decide: definitive channel for bounty reports (proposal: Telegram + GitHub Issues, both free).
- To decide: exact appeal reward amount (proposal 250 GPTOK total).