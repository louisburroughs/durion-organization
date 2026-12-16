---
id: pt:catalog/contract/customer-success-accounts-to-governance-above-limit-credit-or-refund
status: accepted
steward: pt:role/customer-success-partner
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: cross-domain
context_map_link:
  from: pt:subdomain/customer-success-accounts
  to: mgmt:subdomain/governance
  carries: "Above-limit credit or refund: the team's request, to Governance; Governance's recorded exception or decline back (Q-093)"
  maps: [ontologies/product-team/domain-models/context-map.md, ontologies/management/domain-models/context-map.md]
graph_nodes: [pt:subdomain/customer-success-accounts, mgmt:subdomain/governance]
sources:
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/management/domain-models/context-map.md
  - ontologies/product-team/knowledge-graph/graph.yaml
  - pt:catalog/capability/service-credit-and-refund-decisions
  - pt:catalog/specification/service-credit-and-refund-decisions
  - pt:catalog/contract/service-credit-and-refund-decisions
  - pt:catalog/policy/team-decides-service-credits-and-refunds
  - mgmt:catalog/contract/above-limit-price-decision
  - ontologies/management/domain-models/reviews/open-register-2/confirm-apply/ROUND-2-OUTCOME.md (Q-093)
  - ontologies/management/domain-models/reviews/open-register-3/FINAL-SET.md (pt3-025, mgmt3-047, R-31, P-31, P-64)
  - ontologies/management/domain-models/reviews/open-register-4/README.md (pt4-023, mgmt4-011)
  - ontologies/management/domain-models/reviews/open-register-4/FINAL-SET.md (pt4-057)
  - ontologies/management/domain-models/reviews/open-register-4/BOARD-ANSWERS.md (P-03, P-17)
  - ontologies/management/domain-models/reviews/open-register-5/FINAL-SET.md (pt5-053)
---

# Customer success & accounts to Governance, above-limit credit or refund: cross-domain contract

Promises Governance (Management Team) that a credit or refund a Product Team sends it is one the team plans and has found to be above its team pricing limit, so that the CEO can decide that one case. Promises the team that Governance answers each request once, with a recorded exception or a decline, and that the answer never changes the limit. Written for the W rows pt4-023 and mgmt4-011 of the fourth open register. The grouping of what crosses is *Proposed*; the request event's id is accepted (open register 5, pt5-053).

## Context-map link realized

- Product Team context map, section 4, Management Team: "Customer success & accounts | Above-limit credit or refund: the team's request, to Governance; Governance's recorded exception or decline back (Q-093) | Two-way" (`ontologies/product-team/domain-models/context-map.md`).
- Management context map: "Product Teams | Governance | Above-limit credit or refund, from the team's Customer success & accounts: the request; the recorded exception (Above-limit price decision) or the decline back (Q-093) | Two-way" (`ontologies/management/domain-models/context-map.md`).

The two maps word what crosses the same way and both give it as two-way. The Management map names the other side as "Product Teams", the Product Team map as Customer success & accounts.

## Owner

Customer success & accounts (Product Team, Customer Experience) owns the meaning of the request: which credit or refund the team plans and why it is above the limit. Governance (Management Team) owns the meaning of the answer, in Above-limit price decision (`mgmt:capability/above-limit-price-decision`). This contract is written on the Product Team side; agreed by `mgmt-strategy-governance` (round 6). (A subdomain says where the responsibility lives; the accountable roles are a separate question, answered by R-31 below.)

## Exposed

What the Product Team sends.

| What | Kind of fact | Personal data | When it is available |
| --- | --- | --- | --- |
| An above-limit credit or refund, for decision | The planned credit or refund, the customer and product it concerns, its amount, the 12-month total it is measured as (P-64), and the case facts behind it. Sent by *Proposed:* `pt:operation/service-credit-and-refund-decisions/request-above-limit-credit-or-refund` as the event `pt:event/service-credit-and-refund-decisions/above-limit-credit-or-refund-requested` (id accepted, open register 5, pt5-053) | *Proposed:* Open: yes where the customer is a person or a contact person is named | Once the Customer success partner has weighed the case and found the planned credit or refund above the team pricing limit (`pt:catalog/contract/service-credit-and-refund-decisions`, guarantee 8) |

## Required

What comes back from Governance.

| What | Kind of fact | Personal data | When it is needed |
| --- | --- | --- | --- |
| Governance's answer on an above-limit credit or refund | That the CEO approved that one credit or refund as a recorded exception, or declined it with reasons; the team pricing limit is unchanged. One event for both answers, `mgmt:event/above-limit-price-decision/price-exception-decided` (open register 3, pt3-025, mgmt3-047), consumed by *Proposed:* `pt:operation/service-credit-and-refund-decisions/approve-credit-or-refund-decision` | *Proposed:* Open, as above | Before anything above the limit is passed to central billing |

## Permitted interactions

A **request and its answer**, one case at a time. It is not a routine approval gate: it is used only for the one credit or refund above the team pricing limit, as the Management Team's reserved decision on what lies outside a delegated limit (steward survey, Finance 11; R-31). Within the limit nothing crosses here.

| Who (subdomain or role) | May | May not |
| --- | --- | --- |
| Customer success & accounts (Product Team); the Customer success partner sends | Send a planned credit or refund above the limit; act on the answer: pass the credit or refund to central billing with the recorded exception, or, after a decline, decide again within the limit or decline it, and tell the customer | Send a credit or refund within the limit; pass anything above the limit to central billing before the answer is a recorded exception; treat a recorded exception as a change to the limit |
| Governance (Management Team); the CEO decides and the Corporate secretary records the exception and returns it to the team (R-31) | Approve the one credit or refund as a recorded exception, or decline it with reasons | Change the team pricing limit by its answer; issue the credit or refund; send the answer straight to Revenue collection & billing operations (the exception travels with the credit or refund on the existing contract, mgmt3-047) |

## Shared meaning

| Term | Glossary | Note |
| --- | --- | --- |
| Team pricing limit | Management ("Team pricing limit"); Product Team ("Team pricing limit (as the team uses it)") | *Proposed:* Draft value, measure, meaning of "one month's fees" and dollar-cap rule (open register 3, P-31 and P-64; open register 4, P-17 and P-03); not yet published, and the cap has no dollar amount until the budgets are approved |
| Decided credit or refund | Management | What goes on to central billing once the answer is a recorded exception |
| *Proposed.* Recorded exception | none | Used in both contracts; in no glossary. Proposed for the Management glossary |

## Error behaviour

| When | Code | What the other side does next |
| --- | --- | --- |
| A planned credit or refund is above the limit and Governance has not answered | `pt.not-ready.above-limit-item-not-decided` | The team waits; nothing is passed to central billing |
| *Proposed.* It must be said whether the credit or refund is above the limit and the limit has no value or measure | `pt.undecided.credit-or-refund-against-pricing-limit` | Stops and raises the open question; retires once the Management Team sets the dollar cap (K-18; P-31; open register 4, pt4-056) |
| *Proposed.* The request names a case the team does not hold | `pt.not-found.credit-or-refund-case-not-found` | Governance asks the team which case is meant |

Governance's own codes for an unapproved or declined exception are in `mgmt:catalog/contract/above-limit-price-decision` and are not repeated here.

## Journey

In `pt:journey/service-credit-or-refund` (*Deciding a service credit or refund*) this contract is used on the branch `above-limit-credit-or-refund` at stage 4, which uses `mgmt:capability/above-limit-price-decision` (open register 4, pt4-057). The graph change is for the steward.

## Links

- Capability contracts on each side: [`service-credit-and-refund-decisions.md`](service-credit-and-refund-decisions.md); Management Team side: [`above-limit-price-decision.md`](../../../management/knowledge-catalog/contracts/above-limit-price-decision.md).
- Specification: [`../specifications/service-credit-and-refund-decisions.feature`](../specifications/service-credit-and-refund-decisions.feature) (scenarios "A credit or refund above the team pricing limit goes to the Management Team", "Governance's recorded exception travels with the above-limit credit or refund to central billing" and "A credit or refund Governance declines is not passed on").
- Rule: [`../policies/team-decides-service-credits-and-refunds.md`](../policies/team-decides-service-credits-and-refunds.md), points 7, 9 and 10.

## Open questions

1. Settled (open register 5, pt5-053, option A): the request event's id `pt:event/service-credit-and-refund-decisions/above-limit-credit-or-refund-requested` is accepted, and Governance's tool design (`ontologies/management/tools/operations/above-limit-price-decision.yaml`) lists it under `consumes`, naming this contract.
2. Agreed with Governance: it matches `above-limit-price-decision`, input 1; customer identity no more than the request needs.
3. Privacy requirements for a request that names a customer who is a person are not written (Privacy & data protection, Business Support Team).
4. No law is stated. Law on refunds and consumer protection (US federal and the customers' states, which are not listed; Canada, federal and provincial) is not in the RAG.
