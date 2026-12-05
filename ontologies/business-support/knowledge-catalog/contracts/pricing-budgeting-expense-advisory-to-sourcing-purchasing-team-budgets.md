---
id: bss:catalog/contract/pricing-budgeting-expense-advisory-to-sourcing-purchasing-team-budgets
status: draft
steward: TBD
version: 0.1.0
supersedes:
contract_kind: cross-domain
context_map_link:
  from: bss:subdomain/pricing-budgeting-expense-advisory
  to: bss:subdomain/sourcing-purchasing
  carries: "team budgets"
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
---

# Team budgets to Sourcing & purchasing advice: cross-domain contract

What Sourcing & purchasing advice may expect from Pricing, budgeting & expense advisory so that its sourcing advice works within a team's budget. Most of it is Open: the row is recorded, its content is not.

## Context-map link realized

Business Support context map, section 1 (`ontologies/business-support/domain-models/context-map.md`): `| Pricing, budgeting & expense advisory | Sourcing & purchasing advice | team budgets | Sourcing advice works within the team's budget |`. Both ends are in the Business Support Team, so only this map shows the link.

At domain level the same map gives the pattern: "Financial Advisory → Procurement Advisory | Customer–supplier | Sourcing advice works within the team's budget. The team buys, and the Management Team's Payables pays."

The graph ties the row to a capability: `bss:capability/expense-advice` relates to `bss:subdomain/sourcing-purchasing` as "destination of the team budget, for sourcing advice".

## Owner

**Pricing, budgeting & expense advisory**, Financial Advisory domain, Business Support Team, is the upstream side of the row and governs this contract. **Sourcing & purchasing advice** (Procurement Advisory) is its customer. The budget itself is neither's: it is the team's, held in the team's own Team budget & P&L (Product Team) and decided by the team. Whether the owner of this contract should therefore be the team's side is Open question 1.

## Exposed

| What | Kind of fact | Personal data | When it is available |
| --- | --- | --- | --- |
| Team budget, for sourcing advice | What of the team's budget a sourcing option must work within. Whether that is the whole budget or only what a purchase may cost is Open (Open question 2) | no. Whether a team's budget shows any member's own pay is not recorded (Open question 4) | Open: no source says at what point it is passed on. In `bss:journey/budget-planning-advice` sourcing advice follows the team's budget decision ("Leads to") |

## Required

| What | Kind of fact | Personal data | When it is needed |
| --- | --- | --- | --- |
| That sourcing advice has been asked for by the team | Open: no source says the budget is passed on only when the team has asked for sourcing advice, or only with the team's agreement (Open question 3) | no | Open |

## Permitted interactions

Kind of interface: an **agreed message** between two Business Support domains (customer–supplier). It is not a gate on the team's purchase.

| Who (subdomain or role) | May | May not |
| --- | --- | --- |
| Pricing, budgeting & expense advisory | Pass on the team's budget so that sourcing advice works within it | Decide what the team buys; set or change the team's budget; approve or refuse a purchase (policy `financial-advice-is-advisory`) |
| Sourcing & purchasing advice | Use the team's budget to shape its sourcing advice | Treat the budget as a limit it enforces on the team: the team buys, and the Management Team's Payables pays (context map, domain coupling) |

## Shared meaning

| Term | Glossary | Note |
| --- | --- | --- |
| Operating budget | pt | The row says "team budgets"; no glossary defines "team budget". Whether it means the operating budget is Open question 2 |
| Advice (as opposed to approval) | bss | Governs both sides |

## Error behaviour

Codes are new and listed in this run's notes for [`errors.md`](errors.md).

| When | Code | What the other side does next |
| --- | --- | --- |
| What of the team's budget is passed on, when, and on whose say, is asked for | `bss.undecided.team-budget-handover-to-sourcing` | Open; sourcing advice is given without the budget from this link meanwhile, or the team states its budget itself |

## Links

- Capability contracts on each side: [`expense-advice.md`](expense-advice.md) (Financial Advisory). Procurement Advisory side: none written yet.
- Specifications: [`../specifications/expense-advice.feature`](../specifications/expense-advice.feature). No scenario covers this hand-over.
- Rules: [`../policies/financial-advice-is-advisory.md`](../policies/financial-advice-is-advisory.md)
- Decisions: Business Support domain map, Decisions from review, "Who handles finance transactions?" (the Management Team; so Payables pays)

## Open questions

For the steward:

1. Who owns the meaning of "team budgets" on this row: the upstream subdomain named in the row, or the team whose budget it is. Would change which side governs this contract, not a journey stage.

Parked (Business Support domain map):

2. What "team budgets" covers: the whole operating budget, or only the amount a purchase must fit. Needs agreement from `bss-procurement-advisory`.
3. Whether the budget is passed on only when the team has asked for sourcing advice, and whether the team must agree. Needs agreement from `pt-finance`.
4. Whether a team's budget shows one member's pay; if it does, what is exposed is personal data.
5. Whether the other teams' budgets (Technical, Business Support, Management) pass over this row too.
