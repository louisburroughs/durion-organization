---
id: mgmt:catalog/contract/supplier-invoice-processing
status: accepted
steward: mgmt:role/payables-specialist
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: mgmt:capability/supplier-invoice-processing
graph_nodes: [mgmt:capability/supplier-invoice-processing]
sources:
  - mgmt:catalog/capability/supplier-invoice-processing
  - mgmt:catalog/specification/supplier-invoice-processing
  - mgmt:catalog/policy/corporate-buying-sits-in-procurement
  - mgmt:catalog/contract/procurement-to-payables-purchases-for-payment
  - mgmt:catalog/contract/corporate-purchasing
  - mgmt:catalog/contract/supplier-payment
  - mgmt:catalog/contract/team-purchase-payment
  - ontologies/management/domain-models/domain-map.md
  - ontologies/management/domain-models/context-map.md
  - ontologies/management/domain-models/journey-map.md
  - ontologies/management/knowledge-graph/graph.yaml
  - ontologies/management/domain-models/decisions-steward-survey.md (Shared Operations 9; first open register mgmt-074)
  - ontologies/management/domain-models/reviews/open-register-2/CONFIRMATIONS.md (Confirmation 16)
---

# Supplier invoice processing: capability contract

Promises the rest of Payables, and Procurement, that a supplier's invoice counts as a matched invoice only when it has been matched to a purchase passed on for payment, that an invoice that cannot be matched reaches a person, and that matching places no order and pays nobody. Written for `mgmt:journey/corporate-purchase`, stage 6. The grouping of inputs and outputs is *Proposed*.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The supplier's invoice | What the supplier asks to be paid, and for what (context map, Suppliers and Payables: "Invoices, payments") | Suppliers (external party, through an anti-corruption layer). *Proposed:* Open: whether also through the Corporate buyer (entry, open question 7) | no by kind; yes where the supplier is an individual (held in Payables) | always |
| The purchase for payment | That an order has been placed for the corporation (Management glossary, "Purchase for payment"; procurement-to-payables contract, Exposed) | Procurement (Shared Operations) | as above | always, for a purchase of the corporation |
| *Proposed.* A team's purchase for payment | A purchase a Product Team has made within its limits (context map, Product Teams and Payables). Open: whether it is matched here (entry, open question 4) | Purchasing & outside services (Product Team) | as above | Open |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The matched invoice | That the invoice has been matched to the purchase and is due (Management glossary, "Matched invoice") | Payables (same subdomain): supplier payment, team purchase payment | yes where the supplier is an individual |
| The invoice that could not be matched | That an invoice has no purchase, or cannot be matched to it, and why | Payables specialist | as above |
| *Proposed.* What became of the invoice | Whether it is received, matched or with a person. *Proposed:* shape only | Payables. Open: nothing carries it back to Procurement or the supplier | no |

## Preconditions

1. The supplier's invoice has been received ("A supplier's invoice is matched to the purchase it belongs to", second Given).
2. For a match: the purchase the invoice belongs to has been passed on for payment (`mgmt:capability/corporate-purchasing`, guarantee 3, through the procurement-to-payables contract; same scenario, first Given).

## Guarantees

1. An invoice is a matched invoice only when it has been matched to a purchase passed on for payment ("A supplier's invoice is matched to the purchase it belongs to").
2. An invoice for a purchase that was not passed on is not matched, and nothing is supplied for payment for it ("An invoice for a purchase that was not passed on is not matched").
3. *Proposed.* An invoice that cannot be matched to its purchase is not treated as matched and reaches the Payables specialist ("An invoice that cannot be matched to its purchase reaches a person"; rests on the capability's candidate mode).
4. Matching places or changes no order ("Matching an invoice places no order and pays nobody").
5. Matching pays nobody and supplies nothing to a payment run by itself ("Matching an invoice places no order and pays nobody"; supplier payment contract, guarantees 1 and 3).
6. *Proposed.* No invoice is treated as matched on an assumed tolerance: what counts as a match is not recorded (entry, open question 1; no scenario).
7. *Proposed.* Matches made with no person present are reviewed afterwards by the accountable role (rests on the capability's candidate mode; no scenario).

## Error behaviour

Codes marked *new* are proposed in this run's notes and are not in `errors.md` yet. No scenario covers the `undecided` and `not-found` ones.

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| A match is asked for and no invoice has been received | `mgmt.not-ready.supplier-invoice-not-received` (*new*) | Nothing is matched | Waits for the supplier's invoice |
| An invoice arrives for a purchase Procurement has not passed on | `mgmt.not-found.purchase-not-passed-for-payment` | The invoice is not matched (guarantee 2) | Payables asks Procurement whether the purchase was placed; nothing is matched meanwhile |
| *Proposed.* An invoice arrives for a team's purchase no team has passed on | `mgmt.not-found.team-purchase-not-passed-for-payment` | The invoice is not matched (guarantee 2) | Asks the team whether it made the purchase |
| *Proposed.* The invoice cannot be matched to its purchase | `mgmt.declined.supplier-invoice-does-not-match-purchase` (*new*) | The invoice is not a matched invoice and has reached the Payables specialist (guarantee 3) | The Payables specialist takes it up; what may then be done is Open |
| *Proposed.* It must be settled what counts as a match, or within what tolerance an invoice may differ | `mgmt.undecided.invoice-match-tolerance-not-defined` (*new*) | Nothing is matched on an assumed tolerance (guarantee 6) | Stops and raises the open question (entry, open question 1) |
| *Proposed.* It must be settled what a person may do with a mismatched invoice | `mgmt.undecided.mismatched-invoice-resolution` (*new*) | The invoice stays unmatched | Stops and raises the open question (entry, open question 2) |
| A matched invoice is to be passed on for payment and the requester has not confirmed receipt (Shared Operations 9) | `mgmt.not-ready.receipt-not-confirmed` | The invoice may be matched but nothing is supplied for payment | Waits for the requester's confirmation of receipt on the row "Confirmation of receipt before an invoice is payable" (first open register mgmt-074) |
| *Proposed.* It must be settled whether a team's purchase is matched here or in team purchase payment | `mgmt.undecided.team-purchase-invoice-matching-owner` (*new*) | Nothing is assumed about where it is matched | Stops and raises the open question (entry, open question 4) |
| *Proposed.* The same invoice is received again | `mgmt.undecided.supplier-invoice-received-twice` (*new*) | Nothing is matched a second time by assumption | Stops and raises the open question (entry, open question 8) |
| *Proposed.* An invoice is asked about and none is held | `mgmt.not-found.supplier-invoice-not-found` (*new*) | Nothing is returned | Checks the purchase and the supplier |
| An order is to be placed or changed here | `mgmt.not-permitted.order-change-outside-procurement` (*new*) | No order is placed or changed (guarantee 4) | Takes the need to Procurement, or to the Product Team for its own purchase |

## Rules enforced

- `mgmt:catalog/policy/corporate-buying-sits-in-procurement`: precondition 2 and guarantee 4.
- Management context map, Capital planning to Payables, "Payments are made within the cash plan" (no catalog entry): guarantee 5.
- The capability's candidate mode (graph: "only mismatches reach a person"): guarantees 3 and 7. A candidate, not a rule.

## Related capabilities

Edges to other capabilities of the journey *Buying for the corporation* (`mgmt:journey/corporate-purchase`).

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| Supplier invoice processing | requires | Corporate purchasing (`mgmt:capability/corporate-purchasing`) | Precondition 2 holds for the corporation's purchases only because that capability passed the purchase on (its guarantee 3); stage 4 to stage 6 |
| Supplier payment (`mgmt:capability/supplier-payment`) | requires | Supplier invoice processing | Its precondition 2 (the invoice has been matched) holds only because of guarantee 1 here; both in stage 6 |
| Workplace asset register (`mgmt:capability/workplace-asset-register`) | precedes | Supplier invoice processing | Order only: stage 5 (receipt and registration) before stage 6. Whether receipt is a condition of the match is open, so no `requires` is reported |
| Renewal and licence tracking (`mgmt:capability/renewal-and-licence-tracking`) | precedes | Supplier invoice processing | Order only: stage 5 before stage 6 |

## Links

- Capability entry: [`../capabilities/supplier-invoice-processing.md`](../capabilities/supplier-invoice-processing.md)
- Specification: [`../specifications/supplier-invoice-processing.feature`](../specifications/supplier-invoice-processing.feature)
- Rules: [`../policies/corporate-buying-sits-in-procurement.md`](../policies/corporate-buying-sits-in-procurement.md)
- Decisions: Management domain map, Decisions from review, "Who runs workplace technology and buys for the corporation?"
- Cross-domain contracts it relies on: [`procurement-to-payables-purchases-for-payment`](procurement-to-payables-purchases-for-payment.md).

## Open questions

1. What counts as a match and the tolerances (entry, open question 1). Guarantee 6 holds until they are set.
2. What a person does with a mismatched invoice (entry, open question 2).
3. *Settled* (Shared Operations 9; first open register mgmt-074; open register 2, Confirmation 16): the requester confirms receipt before payment, and Payables pays only after; `mgmt.undecided.receipt-confirmation-before-payment` is retired and replaced here by `mgmt.not-ready.receipt-not-confirmed`. Still open: what "approval for payment" adds to the match (entry, open question 3).
4. Whether a team's purchases are matched here (entry, open question 4); the third input is open for that reason.
5. Which capability supplies the payment due (entry, open question 5): this contract hands the matched invoice to supplier payment and supplies nothing to a run.
6. The output "What became of the invoice" is *Proposed* shape with no row behind it; nothing tells Procurement or the supplier.
