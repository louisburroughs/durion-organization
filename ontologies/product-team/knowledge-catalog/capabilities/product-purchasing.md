---
id: pt:catalog/capability/product-purchasing
status: accepted
steward: pt:role/team-purchasing-coordinator
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [pt:capability/product-purchasing]
sources:
  - ontologies/product-team/domain-models/domain-map.md
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/product-team/domain-models/journey-map.md
  - ontologies/business-support/domain-models/journey-map.md
  - ontologies/management/domain-models/journey-map.md
  - ontologies/product-team/knowledge-graph/graph.yaml
  - mgmt:catalog/policy/corporate-buying-sits-in-procurement
  - bss:catalog/policy/procurement-advice-is-advisory
  - bss:catalog/policy/delegated-limits-set-by-the-management-team-published-in-the-service-catalog
  - bss:catalog/contract/sourcing-purchasing-to-purchasing-outside-services-sourcing-and-vendor-advice
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Finance 7)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Finance 11)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Finance 13)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (pt-084)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (pt-085)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (pt-088)
  - ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (pt2-018)
  - ontologies/management/domain-models/reviews/open-register-2/register-product-team.md (pt2-026)
  - ontologies/management/domain-models/reviews/open-register-2/confirm-apply/BOARD-ANSWERS.md (C-15)
---

# Product purchasing

Selecting and ordering goods and outside services for the product within the team's buying limits and budget. In the journey "Finding and engaging a recruiting partner for a team" it is where, once the partner contract is signed, the team orders the partner's service (stage 6, "Purchase and payment set-up").

## Where it sits

Subdomain **Purchasing & outside services**, in the Product Team's **Finance** domain (`pt:subdomain/purchasing-outside-services`). The domain map gives the subdomain "Buying for the product and managing the team's own vendors within its limits, with Business Support's sourcing and vendor advice. The Management Team's Payables pays."

The graph relates the capability to three other subdomains:

- **Team budget & P&L** (same domain): the budget purchases must stay within. Context-map row "Team budget & P&L | Purchasing & outside services | spend within budget" ("Purchases stay within the team budget").
- **Sourcing & purchasing advice** (Business Support Team): sourcing and purchasing advice. Context-map row "Purchasing & outside services | sourcing and vendor advice | Into the Product Team".
- **Governance** (Management Team): the outside-buying limits. No row of the Product Team context map brings the limits into this subdomain: the map carries "limits, contract signature, escalations" through Consensus decisions & escalation, and Business Support publishes the limits in the service catalog (row "service catalog, service levels", two-way) (open question 3).

The supplier is an external party: the context map connects "Outside service providers" to this subdomain ("services within limits", two-way), through an anti-corruption layer. The map names no external party for a supplier of goods (open question 7).

## Roles

All roles are candidates from the graph. None is agreed.

- **Accountable:** Team purchasing coordinator (`pt:role/team-purchasing-coordinator`).
- **Contributing:** Team finance steward (`pt:role/team-finance-steward`): confirmation of budget headroom for each purchase.
- **In "Finding and engaging a recruiting partner for a team", stage 6:** Team purchasing coordinator, beside the Payables specialist (Management Team).

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate, from the graph:

- **Mode:** AI-led and human-approved, with AI-autonomous as the secondary mode.
- **Provider:** in-house.
- **Reason given in the graph:** "AI can compare options and prepare orders, but spending commits the team; small routine buys within limits could run unattended."

What counts as a small routine buy is not recorded, so nothing here runs unattended (open question 4).

## Starts when

From the triggers and stages of the journeys that use it (candidates):

- A member identifies a good or outside service the product needs (`pt` journey "Buying for the product, from need to payment", trigger; ordering is stage 4).
- A contract with an outside service provider has been signed and the service is to be ordered (`bss:journey/recruiting-partner-engagement`, stage 6, after stage 5).

## Ends when

- The order the Team purchasing coordinator approved has been placed with the supplier and is recorded, ready for [`purchase-submission-for-payment`](purchase-submission-for-payment.md).
- Or the drafted order is declined, or does not fit the limits or the budget, and nothing is ordered.

Ordering is not paying: the Management Team's Payables pays (domain map).

## Exceptions

- **The outside-buying limit has no value.** No order can yet be tested against it (`CLAUDE.md`, Known gaps; open question 1).
- **The purchase is above the outside-buying limit.** The team may plan it, but the Management Team decides it, as for signature; whether it is above the limit is known from the one check of the limit against the value published in the service catalog, which this capability calls (steward survey, Finance 11). Governance decides it in `mgmt:capability/above-limit-purchase-decision`, as a recorded exception or a decline, never changing the limit, and Payables pays it only with that recorded decision (The Board's answer C-15 and open register 2, Q-024, 10 December 2026). Nothing commits spend until the agreed budget holds it (Finance 7).
- **The purchase does not fit the team budget.** "Purchases stay within the team budget" (context-map row): no order is placed. What the team does next (the journey map names a budget revision) is the team's own decision and is not written here.
- **The need is a technical component.** The build-or-buy position comes from the Technical Team (journey "Buying for the product, from need to payment", stage 2). No context-map row carries it to this subdomain (open question 5).
- **The supplier is a vendor every product depends on.** Procurement publishes which vendors are shared and holds their contracts (row "Contracts with vendors every product depends on"); the team considers shared vendors first but is not bound to them (Finance 13). Decided 9 December 2026 (pt-085): a team holds no separate contract with the shared vendor for what the shared contract covers, and orders under it through Procurement; a purchase from another vendor, or of what the shared contract does not cover, stays the team's own within its limits. Ordering under the shared contract adds no approval gate on the team's purchase: the order the Team purchasing coordinator approved is passed to Procurement to place under the shared contract (operation `request-order-under-shared-contract`; open register 2, pt2-026). A team's own purchase of a component Durion has recommended is recorded as an adoption in the Technical Team's `recommendation-and-adoption-register`, as for any adopter. Decided 10 December 2026 (pt2-018): the adoption reaches the register from the product's shipped-component record, on the existing row Product engineering to Reusable frameworks & components ("Shipped-component records, read for adoption"); this capability sends no adoption output of its own and no row is drawn from Purchasing & outside services to Component sourcing. Licence advice is an optional input to a purchase, recorded on receipt and never a precondition; the licence obligation binds whether or not advice was asked (pt-084).
- **Advice differs from the team's choice.** Sourcing advice decides nothing: the team buys ([`procurement-advice-is-advisory`](../../../business-support/knowledge-catalog/policies/procurement-advice-is-advisory.md)).

## Rules it depends on

- [Buying for the corporation sits in Procurement and is paid through Payables](../../../management/knowledge-catalog/policies/corporate-buying-sits-in-procurement.md) (`mgmt`, policy), point 2: Product Teams place their own orders within their limits, with Business Support's advice; such a purchase is not placed in Procurement.
- [Procurement advice is advisory: the team buys](../../../business-support/knowledge-catalog/policies/procurement-advice-is-advisory.md) (`bss`, policy).
- [The Management Team sets the delegated limits; Business Support publishes them in the service catalog](../../../business-support/knowledge-catalog/policies/delegated-limits-set-by-the-management-team-published-in-the-service-catalog.md) (`bss`, policy).

Recorded statements with no catalog rule entry, not turned into rules here:

- "Purchases stay within the team budget" (Product Team context map, Team budget & P&L to Purchasing & outside services).
- "Who places a team's orders and manages its vendors? The Product Team itself, within its limits, with Business Support's advice. The Management Team's Payables pays." (domain map, Decisions from review).

No legal point is stated here. What makes an order bind the corporation (Delaware, US), sales and use tax on a purchase (US states, not listed) and the Canadian equivalents are not in the RAG.

## Used by

| Journey | Stage |
| --- | --- |
| `bss:journey/recruiting-partner-engagement`, Finding and engaging a recruiting partner for a team | 6, Purchase and payment set-up |
| Buying for the product, from need to payment (Product Team) | 4, Ordering of the good or service |
| Planning production capacity and its cost (Product Team) | 4, Purchase of capacity from providers |
| Product Team journeys on hosting and providers, outside agencies and a paid source | the stage at which the team buys |
| Business Support journeys on purchase advice and vendor choice | the stage of the team's purchase decision or choice of vendor |
| Management journeys on purchases within limits and the collection of team purchases | stage 1 of each |

## Specification

[`../specifications/product-purchasing.feature`](../specifications/product-purchasing.feature)

## Contract

[`../contracts/product-purchasing.md`](../contracts/product-purchasing.md) (draft)

## Open questions

1. **The outside-buying limit has no value.** Until it is set, no order can be tested against the limit. What follows above it is settled (Finance 11): the Management Team decides. Settled (C-15; Q-024): Governance decides it in `mgmt:capability/above-limit-purchase-decision`, on the drawn two-way row "Above-limit purchases for decision and signature". Settled (third open register, R-31, The Board, 10 December 2026): the CEO decides, and the Corporate secretary records the exception and returns it to the team; while it is awaited the purchase raises `pt.not-ready.above-limit-item-not-decided` (pt3-019). The limit's rule is decided (P-31; draft): one purchase up to 10% of the team's approved yearly budget, under an upper dollar cap the Management Team sets (K-18); its published value is still awaited. The cap's rule is decided (fourth open register, P-03 option A, The Board, 11 December 2026; draft): the lower of that 10% and half of the board line in the third open register's P-39 (2.5% of the company's annual operating budget), reviewed by the Management Team with each yearly budget; its dollar value waits for the first operating budget. The team may ask Business Support for budget and limit guidance first; asking is optional and never a precondition (fourth open register, pt4-052).
2. **Whether an order is the Team purchasing coordinator's to approve, or the team's to agree by consensus.** The graph gives approval to a role holder; two Business Support journeys pair this capability with Consensus decision-making ("Team decision and placing of the order", "Team choice of vendor"); this journey does not.
3. **How the outside-buying limit reaches this subdomain.** Settled in part (Finance 11): each limit has one check against the value published in the service catalog, which this capability calls. Which capability holds that check is not recorded. Needs agreement from `mgmt-strategy-governance` and `bss-service-management`.
4. **What a "small routine buy" is**, and so whether any order may be placed without a person (graph, secondary mode).
5. **No context-map row carries the build-or-buy position** from the Technical Team to this subdomain. Needs agreement from `tech-architecture-standards`.
6. Settled (pt-085, 9 December 2026): the team orders under a shared vendor's contract through Procurement and holds no separate contract for what that contract covers; the remainder stays the team's own within its limits. The context-map row's wording between Purchasing & outside services and Procurement changes; the remainder is parked in the Management and Product Team context-map open questions. The operation that passes the approved order to Procurement is designed (pt2-026). Settled (pt2-018, 10 December 2026): the adoption of a recommended component is read from the shipped-component record, not sent from here.
7. **Suppliers of goods.** The context map names "Outside service providers" only.
8. **Whether an order needs a signed contract first, and when.** In this journey the contract is signed at stage 5; no source says which purchases need one.
9. **Personal data.** Where the supplier or its contact is a person, the order identifies that person. Which facts are held, and where, is not recorded.
10. **What "Purchase and payment set-up" sets up** in the recruiting-partner journey before the partner has delivered anything (see the entry for Purchase submission for payment, open question 1).
