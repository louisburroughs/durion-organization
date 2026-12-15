---
id: mgmt:catalog/capability/supplier-invoice-processing
status: accepted
steward: mgmt:role/payables-specialist
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [mgmt:capability/supplier-invoice-processing]
sources:
  - ontologies/management/domain-models/domain-map.md (Finance & Investor Relations, Payables; Decisions from review, "Who runs workplace technology and buys for the corporation?")
  - ontologies/management/domain-models/context-map.md (section 1, Procurement to Payables; section 3, Suppliers and Payables; Product Teams and Payables)
  - ontologies/management/domain-models/journey-map.md (Buying for the corporation, stage 6; Paying a supplier invoice, stages 2 and 3)
  - ontologies/management/knowledge-catalog/glossary.md (Matched invoice, Purchase for payment, Supplier, Payments due)
  - mgmt:catalog/contract/procurement-to-payables-purchases-for-payment
  - mgmt:catalog/contract/supplier-payment
  - mgmt:catalog/contract/team-purchase-payment
  - mgmt:catalog/policy/corporate-buying-sits-in-procurement
  - ontologies/management/knowledge-graph/graph.yaml (capability, roles and journeys)
---

# Supplier invoice processing

Receives supplier invoices and matches them to the purchases they belong to before payment.

## Where it sits

Payables subdomain, Finance & Investor Relations domain, Management Team. (A subdomain says where the responsibility lives; it does not act.) The corporation's purchases are placed in Procurement (Shared Operations), which passes each one on for payment ([Corporate purchasing](corporate-purchasing.md)); a Product Team's own purchases reach Payables on their own context-map row. The supplier's invoice comes from the supplier, an external party reached through an anti-corruption layer (context map, "Suppliers and Payables: Invoices, payments"). A matched invoice is paid in another capability of Payables: [Supplier payment](supplier-payment.md) for the corporation's purchases, [Team purchase payment](team-purchase-payment.md) for a team's.

## Roles

- Accountable: Payables specialist (`mgmt:role/payables-specialist`).
- Contributing: Corporate buyer (hand-off of the corporation's orders and invoices for matching).

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate. Mode: AI-autonomous, with a deterministic secondary mode. Provider: in-house. Reason given in the graph: AI reads invoices and matches them to purchases within tolerances; only mismatches reach a person. The tolerances are not recorded.

## Starts when

A supplier's invoice arrives for a purchase (trigger of *Paying a supplier invoice*). In `mgmt:journey/corporate-purchase`, stage 6 ("Invoice and payment"): the invoice arrives for an order Procurement has placed (stage 4).

## Ends when

The invoice is matched to the purchase it belongs to and is a matched invoice, ready to be supplied as a payment due (Management glossary, "Matched invoice"); or it is not matched and has reached a person.

## Exceptions

Settled by a map, a decision or a catalog entry:

- An invoice for a purchase Procurement has not passed on is not matched (procurement-to-payables contract, error behaviour).
- Matching places or changes no order: buying for the corporation sits in Procurement ([Buying for the corporation sits in Procurement](../policies/corporate-buying-sits-in-procurement.md)).
- Matching pays nobody: a supplier is paid only in an approved payment run (supplier payment contract, guarantee 3).

Rests on the candidate mode, not on a rule:

- An invoice that cannot be matched to its purchase reaches a person and is not treated as matched.

Not settled; each is an open question:

- What counts as a match, and within what tolerance an invoice may differ from the purchase.
- What a person may do with an invoice that does not match (correct, return to the supplier, refer to the buyer).
- Whether anyone confirms receipt of a team's own purchase before the invoice counts as approved for payment (for the corporation's purchases the requester confirms receipt before payment: Shared Operations 9).
- An invoice received twice.

## Rules it depends on

- [Buying for the corporation sits in Procurement](../policies/corporate-buying-sits-in-procurement.md) (Management Team, draft): the corporation's purchases are paid through Payables; Payables places no order.
- [The Management Team keeps the books, per team and consolidated](../policies/books-kept-per-team-and-consolidated.md) (Management Team, draft): what is paid is recorded; matching ties an invoice to the purchase, and so to whoever bought.
- Financial fraud controls (`mgmt:capability/financial-fraud-controls`, Accounting & financial reporting, under Compliance's strategy), named in *Paying a supplier invoice*, stage 3. What they require of an invoice is not recorded.
- Context-map design rule: external parties always connect through an anti-corruption layer.

## Used by

- `mgmt:journey/corporate-purchase`, stage 6, "Invoice and payment".
- `mgmt:journey/supplier-invoice-to-payment`, stage 2 ("Receipt and matching of the invoice") and stage 3 ("Approval for payment").
- Also, per the journey map: payment of counsel in a lawsuit's defence (stage 9) and payment of a supplier in the Management Team's own spending (stage 3); not examined for this entry.

## Specification

[`../specifications/supplier-invoice-processing.feature`](../specifications/supplier-invoice-processing.feature)

## Contract

[`../contracts/supplier-invoice-processing.md`](../contracts/supplier-invoice-processing.md) (draft). No cross-domain contract was written: the row Procurement to Payables already has one, written from Procurement's side ([`procurement-to-payables-purchases-for-payment`](../contracts/procurement-to-payables-purchases-for-payment.md)); the supplier is an external party.

## Personal data

An invoice and a purchase are not personal data by kind. A supplier may be an individual; the supplier's identity and payment details are then personal data, held in Payables and flagged in the contract.

## Evidence

No outside evidence is in the RAG for this capability. Nothing in this entry states a legal or tax rule. See the run notes, evidence needed.

## Open questions

1. What counts as a match and the tolerances: the graph's mode reason names tolerances and no source sets them.
2. What a person does with a mismatched invoice, and who that person is when the purchase is a Product Team's.
3. **Settled for the corporation's purchases** (Shared Operations 9): the requester confirms receipt before payment, and matching stays in Payables. Still open: what "Approval for payment" means beyond the match, and receipt for a team's own purchase.
4. Whether a Product Team's purchases are matched here or in team purchase payment: the journey *Paying a supplier invoice* uses this capability for both kinds of purchase, and the team purchase payment contract carries its own code for an invoice that differs from a team's purchase.
5. Which capability supplies the matched invoice as a payment due: the supplier payment contract does it and takes the matched invoice as an input (its open question 2).
6. Whether Payables translates the purchase for payment into its own terms through an anti-corruption layer (procurement-to-payables contract, open question 1, which asks for this domain's agreement). The context map's section 2 names no pattern for Shared Operations and Finance & Investor Relations.
7. Whether an invoice may reach Payables through the Corporate buyer (the graph says "hand-off of the corporation's orders and invoices") as well as from the supplier.
8. An invoice received twice, and an invoice in a currency or from a country other than the US.
9. Outside rules that bear on a supplier's invoice (for example what must be collected from a supplier before it is paid; US federal and state, then Canada) have no source in the RAG.
