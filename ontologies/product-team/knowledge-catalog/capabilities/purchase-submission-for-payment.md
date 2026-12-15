---
id: pt:catalog/capability/purchase-submission-for-payment
status: accepted
steward: pt:role/team-purchasing-coordinator
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [pt:capability/purchase-submission-for-payment]
sources:
  - ontologies/product-team/domain-models/domain-map.md
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/management/domain-models/context-map.md
  - ontologies/product-team/domain-models/journey-map.md
  - ontologies/business-support/domain-models/journey-map.md
  - ontologies/product-team/knowledge-graph/graph.yaml
  - mgmt:catalog/policy/corporate-buying-sits-in-procurement
  - mgmt:catalog/contract/team-purchase-payment
  - pt:catalog/contract/product-purchasing
  - ontologies/management/domain-models/reviews/open-register-2/confirm-apply/BOARD-ANSWERS.md (C-15)
  - ontologies/management/domain-models/reviews/open-register-2/confirm-apply/ROUND-2-OUTCOME.md (Q-024)
---

# Purchase submission for payment

Confirming what was received and passing the team's purchases to the Management Team's Payables to be paid. In the journey "Finding and engaging a recruiting partner for a team" it is the team's side of stage 6, "Purchase and payment set-up": what the team passes on is what Team purchase payment (Management Team) pays.

## Where it sits

Subdomain **Purchasing & outside services**, in the Product Team's **Finance** domain (`pt:subdomain/purchasing-outside-services`). The domain map: "Buying for the product and managing the team's own vendors within its limits ... The Management Team's Payables pays."

The graph relates the capability to **Payables** (Management Team): payment of the suppliers. Both context maps carry the link:

- Product Team map: "Purchasing & outside services | purchases for payment | Out to the Management Team".
- Management map: "Product Teams | Payables | Purchases the team has made within its limits, for payment | Into the Management Team".

The cross-domain contract for that row is [`purchasing-outside-services-to-payables-purchases-for-payment`](../contracts/purchasing-outside-services-to-payables-purchases-for-payment.md).

## Roles

All roles are candidates from the graph. None is agreed.

- **Accountable:** Team purchasing coordinator (`pt:role/team-purchasing-coordinator`).
- **Contributing:** Team finance steward (`pt:role/team-finance-steward`): matching of submitted purchases to the budget lines.
- **In "Finding and engaging a recruiting partner for a team", stage 6:** Team purchasing coordinator, beside the Payables specialist (Management Team).

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate, from the graph:

- **Mode:** deterministic, with AI-led and human-approved as the secondary mode.
- **Provider:** in-house.
- **Reason given in the graph:** "Matching order, receipt and invoice and passing them to Payables is rule-based; receipt of services may need a person's confirmation."

## Starts when

- The team has placed an order and what was ordered is received (Product Team journey "Buying for the product, from need to payment", stage 5, after ordering at stage 4).
- A purchase is set up for payment after the partner contract is signed (`bss:journey/recruiting-partner-engagement`, stage 6). What is passed on before the partner has delivered anything is not recorded (open question 1).

## Ends when

- Receipt is confirmed and the purchase has been passed to Payables for payment.
- Or receipt is not confirmed, and nothing is passed on.

Passing a purchase on is not paying it and is not a request for approval: Payables pays what the team bought within its limits (`mgmt:catalog/contract/team-purchase-payment`, guarantees 1 and 2).

## Exceptions

- **What was received falls short of the order.** The Product Team journey map uses this capability at the stage "Identification and documentation of the shortfall". What is passed for payment when a delivery is partial or disputed is not recorded (open question 3).
- **Payment is due before anything is received** (a deposit, a subscription paid in advance, a fee due on signature). Not recorded (open question 1).
- **The supplier's invoice.** The Management context map has suppliers' invoices arrive in Payables ("Invoices, payments"); the graph's mode reason has the team match order, receipt and invoice. Where the invoice is matched is open on both sides (open question 2; `mgmt.undecided.invoice-differs-from-team-purchase`).
- **The purchase was above the outside-buying limit.** Payables pays it only when the Management Team's recorded decision comes with it; otherwise it raises `mgmt.not-ready.above-limit-purchase-not-decided` (replacing the retired `mgmt.undecided.team-purchase-above-limit`; open register 2, Q-024). The decision is Governance's, in `mgmt:capability/above-limit-purchase-decision` (The Board's answer C-15, 10 December 2026). Nothing is decided here, and Payables never weighs the purchase itself.

## Rules it depends on

- [Buying for the corporation sits in Procurement and is paid through Payables](../../../management/knowledge-catalog/policies/corporate-buying-sits-in-procurement.md) (`mgmt`, policy), point 2: a Product Team's own purchase is not placed in Procurement, so it does not reach Payables through Procurement.

Recorded statements with no catalog rule entry, not turned into rules here:

- "The Management Team's Payables pays." (Product Team domain map, Purchasing & outside services; Decisions from review, "Who places a team's orders and manages its vendors?").

No legal point is stated here. Tax reporting on payments to suppliers (US federal and the states involved, not listed; Canada) sits with the Management Team and is not in the RAG for this capability.

## Used by

| Journey | Stage |
| --- | --- |
| `bss:journey/recruiting-partner-engagement`, Finding and engaging a recruiting partner for a team | 6, Purchase and payment set-up |
| Buying for the product, from need to payment (Product Team) | 5, Confirmation of receipt and submission for payment |
| Product Team journey on a paid source | 4, Purchase of a paid source |
| Product Team journey on a vendor's shortfall | 1, Identification and documentation of the shortfall |
| Management journey on purchases within limits | 1, Purchase within limits |

## Specification

[`../specifications/purchase-submission-for-payment.feature`](../specifications/purchase-submission-for-payment.feature)

## Contract

[`../contracts/purchase-submission-for-payment.md`](../contracts/purchase-submission-for-payment.md) (draft)

## Open questions

1. **Whether a purchase may be passed for payment before anything is received**, and what "payment set-up" means for a provider paid on results. The graph description puts confirmation of receipt first.
2. **Where the supplier's invoice is matched**: in the team (graph mode reason), in Payables (Management context map; Management journey "Supplier invoice processing"), or both. Needs agreement from `mgmt-finance-investor-relations`.
3. **What is passed on when a delivery is partial or disputed.**
4. **Who may confirm receipt**, and when a person's confirmation is needed (graph: "receipt of services may need a person's confirmation"). A role question.
5. **Nothing comes back.** Both context maps show the link one-way; Payables' contract proposes "what became of the purchase" with no row behind it. The spend report (row "Expense, company-card and supplier spend reported against the team's budget") now carries supplier spend back to Team budget & P&L; nothing comes back to this subdomain on what became of a single purchase.
6. **Personal data.** Where the supplier is an individual, the purchase identifies that person. Privacy requirements for the hand-over are not written.
7. **What "matching to the budget lines" requires** (graph, contributing role): no source defines budget lines.
