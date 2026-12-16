---
id: pt:catalog/contract/product-purchasing
status: accepted
steward: pt:role/team-purchasing-coordinator
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: pt:capability/product-purchasing
graph_nodes: [pt:capability/product-purchasing]
sources:
  - pt:catalog/capability/product-purchasing
  - pt:catalog/specification/product-purchasing
  - mgmt:catalog/policy/corporate-buying-sits-in-procurement
  - bss:catalog/policy/procurement-advice-is-advisory
  - bss:catalog/policy/delegated-limits-set-by-the-management-team-published-in-the-service-catalog
  - bss:catalog/contract/sourcing-purchasing-to-purchasing-outside-services-sourcing-and-vendor-advice
  - ontologies/product-team/domain-models/domain-map.md
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/business-support/domain-models/journey-map.md
  - ontologies/product-team/knowledge-graph/graph.yaml
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Finance 7)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Finance 11)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Finance 13)
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Procurement Advisory 3)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Product Development 11)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Product Development 16)
  - ontologies/management/domain-models/decisions-steward-survey.md (Shared Operations 8)
  - ontologies/technical/domain-models/decisions-steward-survey.md (Architecture & Standards 7)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (pt-083)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (pt-084)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (pt-085)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (pt-088)
  - ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (pt2-018)
  - ontologies/management/domain-models/reviews/open-register-2/register-product-team.md (pt2-026)
  - ontologies/management/domain-models/reviews/open-register-2/confirm-apply/BOARD-ANSWERS.md (C-15)
  - ontologies/management/domain-models/reviews/open-register-2/confirm-apply/ROUND-2-OUTCOME.md (Q-024, Q-053)
  - ontologies/management/domain-models/reviews/open-register-3/FINAL-SET.md (pt3-019, mgmt3-062, P-07, P-31, R-31)
  - ontologies/management/domain-models/reviews/open-register-4/FINAL-SET.md (pt4-052, P-03, P-16)
---

# Product purchasing: capability contract

Promises a Product Team that nothing is ordered for its product until the accountable role has approved the order, that an order placed is within the outside-buying limit and the team budget, and that the choice of what to buy and from whom is the team's own. Written for `bss:journey/recruiting-partner-engagement`, stage 6 ("Purchase and payment set-up"); the capability's other journeys were read for triggers only. The capability sits in **Purchasing & outside services** (`pt:subdomain/purchasing-outside-services`). It is a draft of a candidate capability; all roles named are candidates, and the grouping of inputs and outputs is *Proposed*.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The need | The good or outside service the product needs, and from which supplier the team wants it | The Product Team; Team purchasing coordinator | *Proposed:* Open: yes where the supplier or its contact is a person; held in Purchasing & outside services (question 7) | always |
| The confirmation of budget headroom | Whether the purchase fits the team budget (fits / does not fit) | Team budget & P&L; Team finance steward (row "spend within budget"; graph, contributing role) | no | always |
| The outside-buying limit | The published limit an order is tested against, by the one check of that limit against the value in the service catalog, which this capability calls (steward survey, Finance 11) | Governance sets it (Management Team); Business Support publishes it in the service catalog (row "service catalog, service levels"). *Proposed:* Open: it has no value, and which capability holds the one check is not recorded (questions 2 and 4) | no | always |
| The Management Team's decision on an above-limit purchase | Whether a purchase above the limit, which the team may plan, goes ahead: a recorded exception, or declined; the limit itself never changes (Finance 11) | Governance (Management Team), in `mgmt:capability/above-limit-purchase-decision` (The Board's answer C-15, 10 December 2026; open register 2, Q-024), on the row "Purchasing & outside services \| Above-limit purchases for decision and signature; the signature result back" (Management row "Product Teams \| Governance") | no | when the purchase is above the limit |
| The list of shared vendors | Which vendors every product depends on, published by Procurement (Finance 13) | Procurement (Management Team), row "Contracts with vendors every product depends on" | no | before a supplier is chosen |
| Sourcing and vendor advice | Business Support's advice on options and suppliers; defined by `bss:catalog/contract/sourcing-purchasing-to-purchasing-outside-services-sourcing-and-vendor-advice`. Consumed as the sourcing routes (`bss:event/sourcing-options-advice/sourcing-options`), the quote comparison (`bss:event/quote-comparison/quote-comparison`) and draft purchase requirements (`bss:event/purchase-requirements-definition/purchase-requirements-drafts`) (open register 2, Q-053, 10 December 2026) | Sourcing & purchasing advice (Business Support Team), row "sourcing and vendor advice" | no | when the team asked for it; never a precondition |
| Budget and limit guidance | How the team's planned buying fits its budget and the published outside-buying limits, as advice; never the check of the limit (Finance 11) | Sourcing & purchasing advice (Business Support Team; `bss:capability/budget-and-limit-guidance`), row "sourcing and vendor advice", as `bss:event/budget-and-limit-guidance/budget-and-limit-guidance` (Q-053) | no | when the team asked for it; never a precondition |
| A quote-comparison correction notice | That a quote comparison the team relied on was found wrong, and the corrected comparison (Procurement Advisory 3) | Sourcing & purchasing advice (Business Support Team), row "sourcing and vendor advice" | no | whenever a comparison is corrected, even after the order is placed |
| The hosting or provider chosen as an architecture choice | The hosting or provider Product engineering chose, to be bought here (Product Development 16) | Product engineering (`pt:capability/architecture-and-framework-selection`). *Proposed:* Open: no context-map row yet | no | when the purchase is for hosting or a provider chosen there |
| The vendor failure notice and the published vendor services | That a vendor has failed or is failing, and which vendor services the product relies on (Product Development 11) | SRE (Product Team). *Proposed:* Open: no context-map row inside the team carries it | no | when a vendor fails |
| Licence advice | Business Support's licence clearance advice on a component, recorded on receipt and authoritative on the licence; it is an optional input to the purchase, recorded on receipt, never a precondition; the licence obligation binds whether or not advice was asked (Architecture & Standards 7; agreed with `bss-legal`, pt-084) | Legal (Business Support Team) and Component sourcing (Technical Team), by their two records. *Proposed:* Open: no context-map row carries it to this subdomain | no | when the purchase is of a component the licence applies to |
| *Proposed.* The signed contract | That a contract with the provider has been signed | Open: defined by `pt:catalog/contract/outside-service-contracting` and Business Support's signature routing; which purchases need one is not recorded (question 5) | Open, as the need | Open |
| The approval of the order | That the accountable role approves or declines the drafted order | Team purchasing coordinator. *Proposed:* Open: whether the team's consensus is needed instead (question 1) | no | always, before an order is placed |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The order | What the team orders, from which supplier, for what amount | External party: outside service provider (row "services within limits", two-way). *Proposed:* Open: suppliers of goods have no row (question 6) | *Proposed:* Open, as the need |
| The record of the order | That the order was placed, with the supplier, the amount and the team | Purchasing & outside services, for `pt:capability/purchase-submission-for-payment`; Team purchasing coordinator | *Proposed:* Open, as the need |
| The expected spend | What the order commits against the team budget | Team budget & P&L; Team finance steward (same domain) | no |
| The request for budget and limit guidance | The planned buying (what, and its expected cost) and, only if the team chooses to share them, the budget line and amount; a request for advice, optional, never a precondition of the purchase or of the one check of the limit (fourth open register, pt4-052) | Sourcing & purchasing advice (Business Support Team; `bss:capability/budget-and-limit-guidance`), row "sourcing and vendor advice", as `pt:event/product-purchasing/budget-and-limit-guidance-request` under `bss:catalog/contract/sourcing-purchasing-to-purchasing-outside-services-sourcing-and-vendor-advice` | no |
| The order under a shared contract | The order the Team purchasing coordinator approved, for a need the shared vendor's contract covers, for Procurement to place under that contract (pt-085; pt2-026). No approval gate is added on Procurement's side | Procurement (Management Team), row "Contracts with vendors every product depends on ... a team orders under a shared vendor's contract through Procurement" | *Proposed:* Open, as the need |

No adoption output is sent from here: a team's own purchase of a recommended component reaches the Technical Team's `recommendation-and-adoption-register` from the product's shipped-component record, on the existing row Product engineering to Reusable frameworks & components (pt2-018).

## Preconditions

1. A need for a good or an outside service for the product has been stated (scenario "An order within the limit and the budget is placed once it is approved", first Given; trigger of the Product Team journey "Buying for the product, from need to payment").
2. The outside-buying limit is published, so the order can be tested against it (same scenario; made true by `mgmt:capability/delegated-limit-setting` and `bss:capability/delegated-limits-publication`). The limit has no value today (question 2).
3. The Team finance steward has confirmed whether the purchase fits the team budget (same scenario; graph, contributing role; row "spend within budget").
4. *Proposed.* Before an order is placed: the Team purchasing coordinator has approved the drafted order (scenario "A drafted order commits nothing until it is approved"; rests on the candidate mode and its reason in the graph).

## Guarantees

1. *Proposed.* An approved order that is within the outside-buying limit and fits the team budget is placed with the supplier and recorded for submission for payment (scenario "An order within the limit and the budget is placed once it is approved").
2. *Proposed.* A drafted order commits nothing: no order is placed and the team is committed to no spend before the Team purchasing coordinator approves it; a declined draft does not stand (scenarios "A drafted order commits nothing until it is approved" and "An order the Team purchasing coordinator declines does not stand").
3. No order is placed for a purchase that does not fit the team budget (scenario "A purchase that does not fit the team budget is not ordered"; row "spend within budget").
4. The choice of what to buy and from whom stays with the Product Team: advice neither approves nor refuses the purchase, and the team's own purchase is not placed in Procurement (scenario "Sourcing advice leaves the choice of supplier with the team"; `bss:catalog/policy/procurement-advice-is-advisory`; `mgmt:catalog/policy/corporate-buying-sits-in-procurement`, point 2).
5. Ordering pays nothing: the Management Team's Payables pays (domain map; no scenario).
6. A purchase above the outside-buying limit may be planned, but no order is placed until the Management Team has decided it, as for signature; the limit is tested only by the one check against the value published in the service catalog (scenario "A purchase above the limit is planned and decided by the Management Team"; Finance 11).
7. Nothing commits spend until the agreed budget holds it (scenario "A purchase that does not fit the team budget is not ordered"; Finance 7).
8. The team reads Procurement's list of shared vendors and considers a shared vendor that covers the need first, but is not bound to it (scenario "Shared vendors are considered first but do not bind the team's purchase"; Finance 13).
9. A corrected quote comparison reaches the team even after an order is placed, and the team decides what follows (scenario "A corrected quote comparison reaches the team after ordering"; Procurement Advisory 3).
10. Procurement's spend overview, built from Payables' records, puts no new reporting duty on the team: the team reports nothing more because of it (no scenario; Shared Operations 8; agreed with `mgmt-shared-operations`, pt-083).
11. A team holds no separate contract with a shared vendor for what the shared contract covers and orders under it through Procurement: the order the Team purchasing coordinator approved is passed to Procurement to place under the shared contract. A purchase from another vendor, or of what the shared contract does not cover, stays the team's own within its limits. Ordering under the shared contract adds no approval gate on the team's purchase (pt-085; Finance 13; pt2-026).
12. A team's own purchase of a component Durion has recommended is recorded in the Technical Team's `recommendation-and-adoption-register` as an adoption, as for any adopter (pt-085; `tech-architecture-standards`). The adoption is read from the product's shipped-component record on the existing row Product engineering to Reusable frameworks & components; this capability sends no adoption output of its own (pt2-018).

13. The team may ask Business Support for budget and limit guidance on planned buying; asking is optional, the request carries the budget line and amount only if the team chooses to share them, and no order, check of the limit or approval waits for the request or the guidance (scenario "Budget and limit guidance is asked for only if the team chooses"; fourth open register, pt4-052; Finance 11; `bss:catalog/policy/procurement-advice-is-advisory`).

It promises nothing about the supplier's delivery or about signature of a contract. Licence advice never makes an order wait (pt-084).

## Error behaviour

Codes marked *new* are proposed in this run's notes for the team's `contracts/errors.md`. No scenario covers the `undecided` rows; they stop and raise the open question.

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| An order is to be drafted and no need has been stated (precondition 1) | `pt.not-ready.purchase-need-not-stated` (*new*) | No order is drafted | State the need, then start again |
| *Proposed.* The order is to be tested against the outside-buying limit and the limit has no value (precondition 2) | `mgmt.undecided.outside-buying-limit-not-defined` | Nothing is treated as within or above a limit by assumption | Stop and raise the open question with Governance (question 2) |
| The purchase is above the published outside-buying limit and the Management Team has not decided it | `pt.not-ready.above-limit-item-not-decided` (existing; third open register, pt3-019: replaces `bss.undecided.purchase-above-outside-buying-limit` here, since Finance 11 decides the case; no new code) | No order is placed; no limit is waived; the purchase may stay in the team's plan (guarantee 6) | Send the purchase to the Management Team for its decision |
| An order is to be approved and the Team finance steward has not confirmed the budget headroom (precondition 3) | `pt.not-ready.budget-headroom-not-confirmed` (*new*) | No order is placed | Ask the Team finance steward for the confirmation |
| The purchase does not fit the team budget | `pt.declined.purchase-not-within-budget` (*new*) | No order is placed (guarantee 3) | The team decides what to do next; it is not decided here |
| *Proposed.* An order is asked about, or is to be placed, and only a draft exists that is not approved (precondition 4) | `pt.not-ready.order-not-approved` (*new*) | Nothing is placed; the draft is not given as an order (guarantee 2) | Take the draft to the Team purchasing coordinator |
| *Proposed.* The Team purchasing coordinator declines the drafted order | `pt.declined.order-not-accepted` (*new*) | The draft does not stand; nothing is ordered (guarantee 2) | Change the order and propose it again |
| An order is looked for and none is recorded | `pt.not-found.order-not-found` (*new*) | Nothing is returned | Check whether an order was drafted |
| *Proposed.* It must be known whether the order needs the team's consensus or the coordinator's approval alone | `pt.undecided.order-approval-route` (*new*) | Nothing is placed on an assumed authority | Stop and raise the open question (question 1) |
| *Proposed.* An order is to be placed with no person present, as a small routine buy | `pt.undecided.unattended-routine-buy` (*new*) | Nothing is placed without a person's approval | Stop and raise the open question (question 3) |
| *Proposed.* It must be known whether the purchase needs a signed contract before the order | `pt.undecided.purchase-contract-before-order` (*new*) | Open | Stop and raise the open question (question 5) |
| The team is to hold its own separate contract with a vendor every product depends on, for what the shared contract covers | `pt.not-permitted.shared-vendor-stays-with-procurement` (existing; replaces `pt.undecided.order-under-shared-vendor-contract`, retired by pt-085) | No separate contract is held and nothing is ordered on it (guarantee 11) | Order under the shared contract through Procurement, or choose another vendor |
| An approved order is to be passed to Procurement under a shared contract and the shared contract does not cover the need | `pt.not-permitted.need-outside-shared-contract` (*new*, pt2-026) | Nothing is passed to Procurement; the purchase stays the team's own within its limits (guarantee 11) | Place it as the team's own order with the supplier |
| *Proposed.* The build-or-buy position is to reach this subdomain from the Technical Team | `pt.undecided.vendor-contract-handover-not-agreed` | Nothing crosses on an unrecorded link | Stop and raise the open question (entry, open question 5) |

Failures of the advice are defined by Business Support's contracts, not here.

## Rules enforced

- `mgmt:catalog/policy/corporate-buying-sits-in-procurement`, point 2: guarantee 4; the shared-vendor error.
- `bss:catalog/policy/procurement-advice-is-advisory` (Business Support's rule; honoured from the team's side): guarantee 4.
- `bss:catalog/policy/delegated-limits-set-by-the-management-team-published-in-the-service-catalog`: precondition 2; nothing here sets or waives a limit.
- Product Team context map, "Purchases stay within the team budget" (no catalog entry): precondition 3 and guarantee 3.
- Precondition 4 and guarantee 2 rest on the candidate mode in the graph, not on a catalog rule.
- Guarantees 6 to 8 rest on the steward survey decisions Finance 11, 7 and 13 (Product Team, Decisions from review). Guarantees 10 to 12 rest on the open register decisions pt-083, pt-085 (`ontologies/management/domain-models/reviews/open-register/FINAL-SET.md`).

## Related capabilities

Edges within `bss:journey/recruiting-partner-engagement` only.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| `pt:capability/outside-service-contracting` | precedes | `pt:capability/product-purchasing` | Stage 5 before stage 6. Mere order: no source says which purchases need a signed contract (question 5) |
| `bss:capability/signature-routing` | precedes | `pt:capability/product-purchasing` | Stage 5 before stage 6. Mere order, as above |
| `pt:capability/purchase-submission-for-payment` | requires | `pt:capability/product-purchasing` | Submission's precondition 1 (a recorded order) holds only because this capability placed and recorded the order |

Not reported: an edge to `mgmt:capability/team-purchase-payment` (same stage; it rests on the submission, not on the order).

## Links

- Capability entry: [`../capabilities/product-purchasing.md`](../capabilities/product-purchasing.md)
- Specification: [`../specifications/product-purchasing.feature`](../specifications/product-purchasing.feature)
- Rules: [`corporate-buying-sits-in-procurement`](../../../management/knowledge-catalog/policies/corporate-buying-sits-in-procurement.md); [`procurement-advice-is-advisory`](../../../business-support/knowledge-catalog/policies/procurement-advice-is-advisory.md); [`delegated-limits-set-by-the-management-team-published-in-the-service-catalog`](../../../business-support/knowledge-catalog/policies/delegated-limits-set-by-the-management-team-published-in-the-service-catalog.md)
- Decisions (domain map "Decisions from review" row, ADR or DDR): Product Team domain map, "Who places a team's orders and manages its vendors?".
- Cross-domain contracts it relies on: [`sourcing-purchasing-to-purchasing-outside-services-sourcing-and-vendor-advice`](../../../business-support/knowledge-catalog/contracts/sourcing-purchasing-to-purchasing-outside-services-sourcing-and-vendor-advice.md) and [`service-catalog-service-levels-to-purchasing-outside-services-service-catalog`](../../../business-support/knowledge-catalog/contracts/service-catalog-service-levels-to-purchasing-outside-services-service-catalog.md) (Business Support's). None is written for the row "Team budget & P&L | Purchasing & outside services | spend within budget": both ends are in one domain and may share a model.

## Open questions

For the steward:

1. **Whether an order is the Team purchasing coordinator's to approve, or the team's to agree by consensus** (entry, open question 2). The answer would change precondition 4, guarantee 2 and the scenarios on approval.

Parked:

2. **The outside-buying limit has no value.** What follows above it is settled (Finance 11): the team may plan the purchase and the Management Team decides it, as for signature. Settled (The Board's answer C-15, 10 December 2026; Q-024): Governance decides it in `mgmt:capability/above-limit-purchase-decision`, as a recorded exception or a decline, never changing the limit; the request goes and the decision comes back on the drawn two-way row "Above-limit purchases for decision and signature" (Management row "Product Teams | Governance"); Payables pays an above-limit purchase only with that recorded decision. Settled (third open register, R-31, The Board, 10 December 2026): the CEO decides, and the Corporate secretary records the exception and returns it to the team. Settled (pt3-019): while the decision is awaited this contract raises `pt.not-ready.above-limit-item-not-decided`. The limit's rule is decided (P-31; status draft): one purchase up to 10% of the team's approved yearly budget, under an upper dollar cap the Management Team sets (K-18); a team's own AI model provider account falls under the same limit (P-07). The cap's rule is decided (fourth open register, P-03 option A, The Board, 11 December 2026; draft): one purchase a team makes alone may not exceed the lower of P-31's 10% of the team's yearly budget and half of the board line in P-39 of the third open register (2.5% of the company's annual operating budget); the Management Team reviews it with each yearly budget; its dollar value follows from the first operating budget, which is not set. What "used across teams" means for an AI model provider account is decided (fourth open register, P-16 option A; draft): a provider is used across teams when it is on Procurement's published list of shared vendors; Procurement adds a provider once a second Durion team uses it or asks to use it for the same kind of service; until then the first team's account stays its own, bought within its outside-buying limit (P-07). Sourcing options advice reads the list and decides nothing. Still open: the published value, so `mgmt.undecided.outside-buying-limit-not-defined` stays cited until its owners retire it. Purchase exceptions are evidence for Governance's review of the limit, read as a count and a reason, and never change the limit alone (mgmt3-062).
3. **What a "small routine buy" is**, and whether such an order may be placed with no person present (graph, secondary mode).
4. **How the limit reaches this subdomain**: settled in part (Finance 11): one check of each limit against the value published in the service catalog, which this capability calls. Which capability holds the check is not recorded. Needs agreement from `mgmt-strategy-governance` and `bss-service-management`.
5. **Whether an order needs a signed contract first, and when.**
6. **Suppliers of goods** have no external party in the context map.
7. **Personal data** in the need and the order where the supplier or its contact is a person; Data Management & Security has not reviewed the flags.
