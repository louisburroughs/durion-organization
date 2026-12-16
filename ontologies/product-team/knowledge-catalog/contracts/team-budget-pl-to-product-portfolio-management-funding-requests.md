---
id: pt:catalog/contract/team-budget-pl-to-product-portfolio-management-funding-requests
status: accepted
steward: pt:role/team-finance-steward
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: cross-domain
context_map_link:
  from: pt:subdomain/team-budget-pl
  to: mgmt:subdomain/product-portfolio-management
  carries: funding requests; the decision back
  maps: [ontologies/product-team/domain-models/context-map.md, ontologies/management/domain-models/context-map.md]
graph_nodes: [pt:subdomain/team-budget-pl, mgmt:subdomain/product-portfolio-management]
sources:
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/management/domain-models/context-map.md
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Finance 9)
  - ontologies/management/domain-models/reviews/survey-knock-on/conflicts/OUTCOME.md (conflict 16)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (pt-055)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (pt-123)
  - ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (pt2-027)
  - ontologies/management/domain-models/reviews/open-register-2/CONFIRMATIONS.md (9)
  - pt:catalog/contract/operating-budget-planning
  - pt:catalog/contract/budget-tracking-and-variance
  - pt:catalog/invariant/consensus-not-voting
---

# Team budget & P&L to Product portfolio management, funding requests: cross-domain contract

Promises Product portfolio management that a funding request a Product Team sends states the need and its cost beyond the team's agreed budget, and promises the team that its request is answered with a decision back on the same link. Extra funding is a separate request: the team's agreed budget is unchanged until the team agrees a revision by its own consensus (Finance 9). Written for decision pt2-027 of the second open register (10 December 2026): a two-way cross-domain contract on the existing row, which `mgmt-strategy-governance` (Product portfolio management) accepts.

## Context-map link realized

- Product Team context map, Management Team: "Team budget & P&L | Funding requests; the decision back | Two-way" (`ontologies/product-team/domain-models/context-map.md`).
- Management context map, Product Teams: "Product Teams | Product portfolio management | Portfolio decisions, funding (the team's funding requests and the decision back), capacity; product results back | Two-way" (`ontologies/management/domain-models/context-map.md`).

## Owner

Team budget & P&L (Product Team, Finance) owns the meaning of the request. Product portfolio management (Management Team, Strategy & Governance) owns the meaning of the decision back, which it gives with Capital planning (Finance 9). Settled by The Board's confirmation 9 (10 December 2026): the Management capability on this contract is `mgmt:capability/investment-case-management`, which answers with Capital planning. (A subdomain says where the responsibility lives; the accountable role is a separate question.)

## Exposed

| What | Kind of fact | Personal data | When it is available |
| --- | --- | --- | --- |
| A funding request for a new product's first budget | The need for funding beyond what the team holds, with its cost. Event `pt:event/operating-budget-planning/extra-funding-requested`, emitted by `pt:operation/operating-budget-planning/request-extra-funding` | no | When the team has set the first budget of a new product and decided to ask |
| A funding request for a running team's shortfall | The stated need, its cost and the shortfall against the agreed budget. Event `pt:event/budget-tracking-and-variance/extra-funding-requested`, emitted by `pt:operation/budget-tracking-and-variance/request-extra-funding` | no | When the check of a need against the budget says the remaining budget does not cover it and the team has decided to ask (pt-123) |

## Required

| What | Kind of fact | Personal data | When it is needed |
| --- | --- | --- | --- |
| The decision back | Whether, and how much, extra funding is granted, decided by Product portfolio management with Capital planning. Event `mgmt:event/investment-case-management/funding-request-decided`, emitted by `mgmt:operation/investment-case-management/record-funding-request-decision` and received by `pt:operation/budget-tracking-and-variance/record-funding-decision`, for a request from either Product Team capability (confirmation 9; draft names, confirmation 17) | no | After each request |

## Permitted interactions

The request is an **agreed message**, and the decision back is the answer on the same two-way link. A request changes no budget, and a decision to fund changes none either until the team agrees a revision by consensus.

| Who (subdomain or role) | May | May not |
| --- | --- | --- |
| Team budget & P&L (Product Team) | Send a funding request with the need and its cost; agree a revision of its budget by consensus after the decision back | Treat the request as a change to the agreed budget; open a vacancy for a hire that does not fit on the strength of a request (pt-123; pt2-024) |
| Product portfolio management (Management Team) | Decide the request with Capital planning and send the decision back | Change the team's agreed budget itself |

## Shared meaning

| Term | Glossary | Note |
| --- | --- | --- |
| Operating budget | Product Team; Management | Both glossaries define the term |
| Funding request | none | A request for funding beyond the agreed budget (Finance 9); not yet in a glossary |

## Error behaviour

| When | Code | What the other side does next |
| --- | --- | --- |
| *Proposed.* The team has no operating budget to measure the request against | `pt.not-ready.operating-budget-missing` | Nothing: nothing is sent |
| *Proposed.* A running team's request is to be sent and the cost of the need is not stated | `pt.not-ready.unplanned-need-cost-not-stated` | Nothing: nothing is sent |

## Links

- Capability contracts on the Product Team side: [`operating-budget-planning.md`](operating-budget-planning.md) (guarantee 11); [`budget-tracking-and-variance.md`](budget-tracking-and-variance.md). Management side (confirmation 9): [`investment-case-management.md`](../../../management/knowledge-catalog/contracts/investment-case-management.md).
- Rules: [`consensus-not-voting`](../invariants/consensus-not-voting.md)
- Decisions: Product Team `decisions-steward-survey.md`, Finance 9; conflicts OUTCOME, conflict 16 (the request is handed off and is not a stage of the budget-revision journey); open register pt-055, pt-123; open register 2, pt2-027.

## Open questions

1. Settled (confirmation 9, 10 December 2026): the decision back is `mgmt:event/investment-case-management/funding-request-decided`, received by `pt:operation/budget-tracking-and-variance/record-funding-decision`.
2. Settled (confirmation 9): the Management side is `mgmt:capability/investment-case-management`, answering with Capital planning. The form of Capital planning's part is `mgmt-finance-investor-relations`'s to name; it does not change this contract.
