---
id: mgmt:review/open-register-2-confirm-round-2-bss-financial-advisory
status: draft
owner: bss-financial-advisory
---

# Round 2: `bss-financial-advisory` (10 December 2026)

Responses to the items [`../ROUND-2.md`](../ROUND-2.md) lists for this agent: Q-014, Q-047, Q-053, Q-054, Q-089, Q-090, Q-091, Q-093, Q-095, Q-126, Q-130. Scope: Product economics & profit participation, and Pricing, budgeting & expense advisory only. No figures, limits, periods or rule text. "SS" means a team's `domain-models/decisions-steward-survey.md`.

**Objections: none.**

| Item | Response | Note |
| --- | --- | --- |
| Q-014 | Stand aside | Not a Financial Advisory code. Not a team question; it stays for The Board. One line of position: whether every member has a stake in a profit-share split is not a calculation question, and the calculation in Product economics & profit participation is the same whatever the answer. |
| Q-047 | Stand aside | None of the codes is a Financial Advisory code. |
| Q-053 | Can live with the candidate wording | Including the counterpart change it asks of this agent: `bss:event/pricing-advice/pricing-options-given` gets the counterpart `pt:subdomain/pricing-subscriptions` (exact id to be checked against the Product Team graph), consumed by `pt:capability/price-setting` on an operation `pt-go-to-market` names, on a `conditional` input, never a precondition (`financial-advice-is-advisory`). This follows Q-089(b). |
| Q-054 | Can live with the candidate wording | Answer to `tech-team-management`'s question: yes. The same event, `bss:event/profit-participation-calculation/profit-participation-issued`, is issued for the Technical Team's share, one per team per period; the domain calculates each team's profit participation under the Management Team's rules (Business Support `domain-map.md`, Product economics & profit participation). No second event id. Until the format point (one event naming more than one cross-domain contract) is settled, the emitter's fields keep naming the Product Team contract, as the candidate wording says. Stand aside on the three method events and `hiring-decision-escalated`. |
| Q-089 | Can live with the candidate wording, (a) and (b) | My own round-1 position. (a) still needs `pt-product-evolution`'s agreement as the receiving subdomain. Knock-on for the apply: Business Support `context-map.md` line 231 ("... Profit participation allocation and Pricing & subscriptions read it there") drops "Pricing & subscriptions" once (b) draws the own row. |
| Q-090 | Can live with the candidate wording | My own round-1 position (Proposal, extension of SS Business Support Financial Advisory 5). Needs `pt-customer-experience` as reader of the advice. |
| Q-091 | Can live with the candidate wording | Including the rename Proposal in my round-1 file (`bss.not-ready.cost-allocation-method-not-in-force`, replacing `bss.undecided.cost-allocation-method-not-defined` with "replaced by"). If The Board prefers to keep the old id with the narrowed meaning, I can live with that too. |
| Q-093 | Can live with: already settled | As cited (Strategy & Governance 5; `FINAL-SET.md` row pt-022). `bss.undecided.credit-or-refund-outside-pricing-limit` retires with that source. Financial Advisory's advice states the effect and that the credit is above the limit, nothing more. `pt-customer-experience`'s #43 (`pt.undecided.credit-or-refund-against-pricing-limit`, the measure) is a different, P, question and stays open (Q-130). |
| Q-095 | Can live with the candidate wording | Wide reading; `pt-finance`'s change of position means the round-1 conflict no longer arises. Knock-on for the apply: Business Support `context-map.md` line 266 ("Dispute of a figure that feeds pay, from Team budget & P&L") is narrower than Financial Advisory 9 under the wide reading; widen it to "Dispute of a figure in an explained P&L, from Team budget & P&L" with its Product Team mirror (cartographer). |
| Q-126 | Stand aside | No Financial Advisory code. |
| Q-130 | Stand aside | No Financial Advisory code. Financial Advisory's own doubtful codes (`corporate-budget-procedures-not-defined`, `p-l-view-readers`, `team-budget-handover-to-sourcing`, `results-explanation-for-other-teams`) are in no item of this round and stay open. |

## Cross-team conflicts

None left. Q-095 (with `pt-finance`) was settled when `pt-finance` changed its position. It changes no journey stage, owner or specification outcome.
