---
id: bss:catalog/contract/pricing-budgeting-expense-advisory-to-sourcing-purchasing-team-budgets
status: accepted
steward: bss:role/pricing-and-budget-advisor
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: cross-domain
context_map_link:
  from: bss:subdomain/pricing-budgeting-expense-advisory
  to: bss:subdomain/sourcing-purchasing
  carries: "only the budget line and amount a team shares with its request for sourcing advice; nothing automatically"
  maps:
    - ontologies/business-support/domain-models/context-map.md
graph_nodes:
  - bss:subdomain/pricing-budgeting-expense-advisory
  - bss:subdomain/sourcing-purchasing
sources:
  - ontologies/business-support/domain-models/context-map.md
  - ontologies/business-support/domain-models/domain-map.md
  - ontologies/business-support/knowledge-graph/graph.yaml
  - bss:catalog/capability/expense-advice
  - bss:catalog/specification/expense-advice
  - bss:catalog/policy/financial-advice-is-advisory
  - ontologies/management/domain-models/reviews/open-register-3/FINAL-SET.md (bss3-034)
---

# Team budgets to Sourcing & purchasing advice: cross-domain contract

What Sourcing & purchasing advice may expect from Pricing, budgeting & expense advisory so that its sourcing advice works within a team's budget. It was decided on 10 December 2026 (third open register, bss3-034) that nothing of a team's budget passes automatically: Sourcing & purchasing advice gets only the budget line and amount the team shares with its request.

## Context-map link realized

Business Support context map, section 1 (`ontologies/business-support/domain-models/context-map.md`): `| Pricing, budgeting & expense advisory | Sourcing & purchasing advice | only the budget line and amount a team shares with its request for sourcing advice; nothing automatically | Sourcing advice works within the team's budget; nothing of a team's budget passes on its own (open register 3, bss3-034) |`. Both ends are in the Business Support Team, so only this map shows the link.

At domain level the same map gives the pattern: "Financial Advisory → Procurement Advisory | Customer–supplier | Sourcing advice works within the team's budget. The team buys, and the Management Team's Payables pays."

The graph ties the row to a capability: `bss:capability/expense-advice` relates to `bss:subdomain/sourcing-purchasing` as "destination of the team budget, for sourcing advice".

## Owner

**Pricing, budgeting & expense advisory**, Financial Advisory domain, Business Support Team, is the upstream side of the row and governs this contract. **Sourcing & purchasing advice** (Procurement Advisory) is its customer. The budget itself is neither's: it is the team's, held in the team's own Team budget & P&L (Product Team) and decided by the team; the team chooses what of it to share (bss3-034).

## Exposed

| What | Kind of fact | Personal data | When it is available |
| --- | --- | --- | --- |
| The budget line and amount the team shared | Only the budget line and amount the team shares with its request for sourcing advice; nothing else of the team's budget (bss3-034) | *Proposed:* no. Whether a budget line can show any member's own pay is not recorded (Open question 3) | Only when the team has asked for sourcing advice and shared them with its request |

## Required

| What | Kind of fact | Personal data | When it is needed |
| --- | --- | --- | --- |
| The team's request for sourcing advice, with the budget line and amount it chooses to share | That the team has asked and what it shares | no | Always: nothing passes without it (bss3-034) |

## Permitted interactions

Kind of interface: an **agreed message** between two Business Support domains (customer–supplier). It is not a gate on the team's purchase.

| Who (subdomain or role) | May | May not |
| --- | --- | --- |
| Pricing, budgeting & expense advisory | Nothing on this link: the team carries its own budget line and amount with its request to Procurement Advisory, and nothing is passed on from Financial Advisory (Financial Advisory 7; The Board, 16 December 2026, round 6 B4) | Pass on anything of the team's budget automatically or beyond what the team shared; decide what the team buys; set or change the team's budget; approve or refuse a purchase (policy `financial-advice-is-advisory`) |
| Sourcing & purchasing advice | Use the shared budget line and amount to shape its sourcing advice | Treat the amount as a limit it enforces on the team: the team buys, and the Management Team's Payables pays (context map, domain coupling) |

## Shared meaning

| Term | Glossary | Note |
| --- | --- | --- |
| Operating budget | pt | The row says "team budgets"; what passes is a budget line and an amount from it (bss3-034) |
| Advice (as opposed to approval) | bss | Governs both sides |

## Error behaviour

No error is raised on this link. `bss.undecided.team-budget-handover-to-sourcing` retires (third open register, bss3-034): what passes, when and on whose say is decided. A request with no budget line shared simply passes nothing; sourcing advice is then given without one, or the team states it itself.

## Links

- Capability contracts on each side: [`expense-advice.md`](expense-advice.md) (Financial Advisory, guarantee 10). Procurement Advisory side: [`sourcing-options-advice.md`](sourcing-options-advice.md) and [`budget-and-limit-guidance.md`](budget-and-limit-guidance.md) (input "The team's budget"); both record the retired code as retired (bss3-034).
- Specifications: [`../specifications/expense-advice.feature`](../specifications/expense-advice.feature), scenario "Only what the team shares of its budget reaches sourcing advice".
- Rules: [`../policies/financial-advice-is-advisory.md`](../policies/financial-advice-is-advisory.md)
- Decisions: Business Support domain map, Decisions from review, "Who handles finance transactions?" (the Management Team; so Payables pays); third open register, bss3-034.

## Open questions

1. Who owns the meaning of "team budgets" on this row: the upstream subdomain named in the row, or the team whose budget it is. Would change which side governs this contract, not a journey stage.

Parked (Business Support domain map):

2. *Decided 10 December 2026 (bss3-034):* what passes (only the budget line and amount the team shares), when (with its request), and on whose say (the team's).
3. Whether a budget line shows one member's pay; if it does, what is exposed is personal data.
4. Whether the other teams' budgets (Technical, Business Support, Management) pass over this row too.
