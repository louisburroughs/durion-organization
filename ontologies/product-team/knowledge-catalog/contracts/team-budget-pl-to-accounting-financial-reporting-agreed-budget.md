---
id: pt:catalog/contract/team-budget-pl-to-accounting-financial-reporting-agreed-budget
status: accepted
steward: pt:role/team-finance-steward
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: cross-domain
context_map_link:
  from: pt:subdomain/team-budget-pl
  to: mgmt:subdomain/accounting-financial-reporting
  carries: the team's agreed budget, registered
  maps: [ontologies/product-team/domain-models/context-map.md, ontologies/management/domain-models/context-map.md]
graph_nodes: [pt:subdomain/team-budget-pl, mgmt:subdomain/accounting-financial-reporting]
sources:
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/management/domain-models/context-map.md
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Finance 8)
  - ontologies/management/domain-models/reviews/survey-knock-on/conflicts/OUTCOME.md (conflict 6)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (pt-089)
  - ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (pt2-027)
  - pt:catalog/capability/operating-budget-planning
  - pt:catalog/contract/operating-budget-planning
  - pt:catalog/invariant/consensus-not-voting
---

# Team budget & P&L to Accounting & financial reporting, the team's agreed budget: cross-domain contract

Promises Accounting & financial reporting that a budget a Product Team hands over is the operating budget, or a change to it, that the team agreed by consensus and recorded, so that the books hold it as the one register of the team's budget; and promises the team that what it hands over is registered as agreed, not weighed again. Written for decision pt2-027 of the second open register (10 December 2026), which defines the event and asks for one cross-domain contract on the existing row.

## Context-map link realized

- Product Team context map, Management Team: "Team budget & P&L | The team's agreed budget, registered | Out to the Management Team" (`ontologies/product-team/domain-models/context-map.md`).
- Management context map, Product Teams: "Product Teams | Accounting & financial reporting | The team's agreed budget, registered | Into the Management Team" (`ontologies/management/domain-models/context-map.md`).

## Owner

Team budget & P&L (Product Team, Finance) owns the meaning of what is exposed: the budget the team agreed by its own consensus. Accounting & financial reporting (Management Team, Finance & Investor Relations) receives it in `mgmt:capability/team-and-consolidated-bookkeeping` and keeps it as the one register of the agreed budget, where Payables reads it (conflict 6). (A subdomain says where the responsibility lives; the accountable role is a separate question.)

## Exposed

| What | Kind of fact | Personal data | When it is available |
| --- | --- | --- | --- |
| The agreed budget | The operating budget, or an agreed change to it, as the team recorded it after its consensus (Finance 8). Event `pt:event/operating-budget-planning/agreed-budget-handed-over`, emitted by `pt:operation/operating-budget-planning/hand-over-agreed-budget` | no | Once the team has agreed it by consensus *Proposed:* and the record is approved as matching that agreement |

## Required

| What | Kind of fact | Personal data | When it is needed |
| --- | --- | --- | --- |
| None | The link is one-way in both maps. Actuals come back from the books to Budget tracking and variance on other rows, not on this contract | | |

## Permitted interactions

This is an **agreed message**: the team hands over what it agreed, and the books register it. It is not an approval gate: Accounting & financial reporting does not approve, refuse or change a team's budget.

| Who (subdomain or role) | May | May not |
| --- | --- | --- |
| Team budget & P&L (Product Team) | Hand over the agreed budget, and each agreed change to it | Hand over a draft or a proposed revision; send actuals or a funding request on this link |
| Accounting & financial reporting (Management Team) | Register the agreed budget in the team's books, where Payables and others read it | Approve, refuse or change the team's budget; treat it as agreed before the team hands it over |

## Shared meaning

| Term | Glossary | Note |
| --- | --- | --- |
| Operating budget | Product Team; Management | Both glossaries define the term; whether the two definitions agree is not checked here |
| Agreed budget | none | The operating budget, or a change to it, after the team's consensus; not yet in a glossary |

## Error behaviour

| When | Code | What the other side does next |
| --- | --- | --- |
| *Proposed.* The team has no agreed operating budget to hand over | `pt.not-ready.operating-budget-missing` | Nothing: nothing is handed over |

## Links

- Capability contracts on each side: [`operating-budget-planning.md`](operating-budget-planning.md) (guarantee 10); Management side: [`team-and-consolidated-bookkeeping.md`](../../../management/knowledge-catalog/contracts/team-and-consolidated-bookkeeping.md).
- Specification: [`../specifications/operating-budget-planning.feature`](../specifications/operating-budget-planning.feature)
- Rules: [`consensus-not-voting`](../invariants/consensus-not-voting.md)
- Decisions: Product Team `decisions-steward-survey.md`, Finance 8; conflicts OUTCOME, conflict 6; open register 2, pt2-027.

## Open questions

1. *Settled:* `mgmt:operation/team-and-consolidated-bookkeeping/record-agreed-budget` consumes the event under this contract.
2. Whether the books acknowledge that the budget was registered has no row: both maps show the link one-way.
