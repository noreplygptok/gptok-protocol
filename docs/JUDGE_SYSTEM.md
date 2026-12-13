# GPTOK Judge System — How judges work (no free-for-all)

## 1. Who can become a judge
Anyone, anonymously — but registration has a cost, so it is not a free-for-all:

- **Stake required:** 100 GPTOK locked in the JudgeRegistry contract at registration.
- **Hardware proof:** the node must run the judge model (8B for first instance, ~27B for appeal) and sign a heartbeat with its judge key. Nodes that miss 3 heartbeats in 24h are auto-suspended.
- **No identity, no KYC:** judges are pseudonymous (keypair only). Reputation is attached to the key, not to a person.

## 2. How judges are selected for a dispute
Not first-come, not loudest:

- A **weighted lottery** draws 5 judges per case. Probability of being drawn = base weight x reputation multiplier.
- **Reputation score (on-chain, public):** +1 for a verdict that survives appeal (or no appeal), -10 for a verdict overturned on appeal, -1 for a missed deadline.
- Reputation cannot be bought directly — only earned by correct verdicts.

## 3. Incentives and slashing
- **Reward:** 10 USD-equivalent in GPTOK split among the 5 first-instance judges; 25 USD-equivalent for the appeal panel. Paid from the Reward Budget, funded by protocol fees.
- **Slash:** if a judge's verdict is overturned on appeal, their stake loses 20%. Three strikes = stake fully slashed and key blacklisted.
- **Lazy judges:** missed deadlines slash 5% each. This keeps panels responsive.

## 4. What humans do vs what the AI does
- **The AI model issues the verdict** with a fixed prompt embedded in the software (unmodifiable by anyone, including the founder).
- **Humans provide:** GPU compute (the nodes that run the model), the stake that makes laziness expensive, and the reputation that makes correct judges more likely to be drawn.
- This is the design: humans are accountable infrastructure, not subjective voters.

## 5. Appeal
- Either party can appeal (fee: min 15 USD-equivalent in GPTOK).
- Appeal panel = 7 judges drawn by the same weighted lottery, running the larger model.
- Appeal verdict is final. Overturned first-instance verdicts slash the original panel as above.

## 6. Summary table
| Rule | Value |
|---|---|
| Registration stake | 100 GPTOK (slashable) |
| Panel size | 5 (first instance), 7 (appeal) |
| Selection | Weighted lottery by on-chain reputation |
| Correct verdict | +1 reputation, share of reward pool |
| Overturned verdict | -10 reputation, 20% stake slashed |
| Missed deadline | -5% stake each |
| 3 strikes | Stake fully slashed, key blacklisted |
