---
id: mgmt:catalog/contract/procurement-to-payables-purchases-for-payment
status: accepted
steward: mgmt:role/corporate-buyer
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: cross-domain
context_map_link:
  from: mgmt:subdomain/procurement
  to: mgmt:subdomain/payables
  carries: "Purchases for payment"
  maps:
    - ontologies/management/domain-models/context-map.md
graph_nodes:
  - mgmt:subdomain/procurement
  - mgmt:subdomain/payables
  - mgmt:capability/corporate-purchasing
sources:
  - ontologies/management/domain-models/context-map.md (section 1, Procurement to Payables; section 3, Suppliers)
  - ontologies/management/domain-models/domain-map.md (Procurement; Payables; Decisions from review, who buys for the corporation)
  - ontologies/management/domain-models/journey-map.md (Paying a supplier invoice; Buying for the corporation)
  - mgmt:catalog/capability/corporate-purchasing
  - mgmt:catalog/specification/corporate-purchasing
  - mgmt:catalog/contract/corporate-purchasing
  - mgmt:catalog/policy/corporate-buying-sits-in-procurement
  - ontologies/management/knowledge-graph/graph.yaml (candidate capabilities and roles; none agreed)
  - ontologies/management/domain-models/decisions-steward-survey.md (Shared Operations 9)
---

# Purchases for payment: cross-domain contract

Procurement makes each purchase it has placed for the corporation known to Payables, so that the supplier can be paid. It promises nothing about when or whether an invoice is paid.

## Context-map link realized

| From | To | What flows | Why |
| --- | --- | --- | --- |
| Procurement | Payables | Purchases for payment | The corporation's purchases are paid through Payables |

Shown in one map only, [`ontologies/management/domain-models/context-map.md`](../../domain-models/context-map.md) (section 1): both ends are in the Management Team. Section 2 of that map gives no pattern for the pair Shared Operations and Finance & Investor Relations (open question 1).

## Owner

Procurement subdomain, Shared Operations domain, Management Team. It owns the meaning of the purchase. Payables (Finance & Investor Relations domain) is its customer on this link. A subdomain says where the responsibility lives; the accountable role is a separate question.

Source capability: `mgmt:capability/corporate-purchasing` (graph edge to Payables, "payment for the purchases"). Receiving capability: `mgmt:capability/supplier-invoice-processing` (graph edge to Procurement, "source of corporate purchases for payment").

## Exposed

| What | Kind of fact | Personal data | When it is available |
| --- | --- | --- | --- |
| The purchase for payment | That an order has been placed for the corporation: what was ordered, from which supplier and for which subdomain, with the clearance of the supplier's security, privacy and sanctions checks (Finance & Investor Relations other 18). *Proposed:* Open: what else it must carry (open question 2) | no by kind; yes where the supplier is an individual | When the order is placed (corporate purchasing contract, guarantee 3) |
| That the purchase has cleared its checks | The security, privacy and sanctions checks the purchase waited on are cleared (Finance & Investor Relations other 18) | no | With the purchase |

An order that is not approved, or was declined, is never exposed as a purchase (corporate purchasing contract, guarantee 2). A Product Team's own purchase does not travel on this link: it reaches Payables on the row "Product Teams, Payables: Purchases the team has made within its limits, for payment".

## Required

| What | Kind of fact | Personal data | When it is needed |
| --- | --- | --- | --- |
| *Proposed.* Nothing is recorded as needed from Payables on this link | Open (open question 3) | no | Open |

The requester confirms receipt of what was bought before Payables pays, and invoice matching stays in Payables (Shared Operations 9). The confirmation comes from the requesting subdomain, not over this link (supplier payment contract, precondition 6).

## Permitted interactions

Kind of interface: an agreed message between two domains of one team.

| Who (subdomain or role) | May | May not |
| --- | --- | --- |
| Procurement | Pass each purchase it has placed for the corporation on for payment | Pay a supplier, or pass on an order that has not been placed |
| Payables | Match a supplier's invoice to the purchase and pay it from an approved and released payment run, once its checks have cleared and the requester has confirmed receipt (domain map, Payables; context map, Capital planning to Payables; Finance & Investor Relations 4 and other 18; Shared Operations 9) | Place or change an order: buying for the corporation sits in Procurement |

## Shared meaning

| Term | Glossary | Note |
| --- | --- | --- |
| Purchase for payment | Management (draft) | Context-map wording |
| Supplier | Management (draft) | The context map says "Suppliers"; the domain map says "vendors" for Procurement and "suppliers" for Payables (open question 4) |
| Delegated limits | Management | Values not yet defined |

## Error behaviour

| When | Code | What the other side does next |
| --- | --- | --- |
| *Proposed.* An invoice arrives for a purchase Procurement has not passed on | `mgmt.not-found.purchase-not-passed-for-payment` | Payables asks Procurement whether the purchase was placed; nothing is matched meanwhile |
| A purchase is asked for and its order is not approved | `mgmt.not-ready.purchase-order-not-approved` | Payables waits; nothing is to be paid |

## Links

- Capability contracts on each side: Procurement: [`corporate-purchasing`](corporate-purchasing.md). Payables: [`supplier-invoice-processing`](supplier-invoice-processing.md), [`supplier-payment`](supplier-payment.md).
- Specifications: [`../specifications/corporate-purchasing.feature`](../specifications/corporate-purchasing.feature)
- Rules: [`../policies/corporate-buying-sits-in-procurement.md`](../policies/corporate-buying-sits-in-procurement.md)
- Decisions: Management domain map, Decisions from review, "Who runs workplace technology and buys for the corporation?".

## Open questions

1. The context map's section 2 names no integration pattern between Shared Operations and Finance & Investor Relations, so whether Payables translates the purchase into its own terms through an anti-corruption layer is not recorded. Needs agreement from `mgmt-finance-investor-relations`.
2. What the purchase for payment carries beyond the order (the price agreed, the budget it is charged to, whether what was ordered has been received). Who confirms receipt before payment is settled: the requester (Shared Operations 9); whether the confirmation travels with the purchase is still open.
3. Whether Procurement needs anything back from Payables (for example that the supplier was paid, for vendor management). Nothing records it.
4. "Supplier" and "vendor" are used for the same parties; both are in the Management glossary; whether they mean the same parties is not recorded.
