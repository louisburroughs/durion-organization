---
id: mgmt:catalog/capability/supplier-payment
status: draft
steward: TBD
version: 0.1.0
graph_nodes: [mgmt:capability/supplier-payment]
sources:
  - ontologies/management/domain-models/domain-map.md (Finance & Investor Relations, Payables; Shared Operations, Procurement; Decisions from review, "Who runs workplace technology and buys for the corporation?"; Responsibilities confirmed in review)
  - ontologies/management/domain-models/context-map.md (section 1, Capital planning to Payables, Payables to Accounting & financial reporting, Procurement to Payables; section 3, Suppliers, Banks & lenders)
  - ontologies/management/domain-models/journey-map.md (Managing cash and releasing payment runs, stages 2 to 5; Paying a supplier invoice)
  - ontologies/management/knowledge-catalog/glossary.md (Payment run, Payments due, Purchase for payment, Supplier, Cash plan)
  - mgmt:catalog/contract/payment-run-planning
  - mgmt:catalog/contract/procurement-to-payables-purchases-for-payment
  - mgmt:catalog/policy/books-kept-per-team-and-consolidated
  - mgmt:catalog/policy/corporate-buying-sits-in-procurement
  - ontologies/management/knowledge-graph/graph.yaml (candidate capability, roles and journeys; none agreed)
  - ontologies/management/domain-models/decisions-steward-survey.md (Finance & Investor Relations 4)
  - ontologies/management/domain-models/decisions-steward-survey.md (Finance & Investor Relations 18)
  - ontologies/management/domain-models/decisions-steward-survey.md (Shared Operations 8)
  - ontologies/management/domain-models/decisions-steward-survey.md (Shared Operations 9)
---

# Supplier payment

Pays suppliers for the corporation's own purchases within the scheduled payment runs and records every payment.

## Where it sits

Payables subdomain, Finance & Investor Relations domain, Management Team. (A subdomain says where the responsibility lives; it does not act.) Buying for the corporation sits in Procurement (Shared Operations), which passes each purchase on for payment; the supplier's invoice is received and matched in another capability of Payables (`mgmt:capability/supplier-invoice-processing`, no entry yet); payment runs are scheduled and approved in Capital planning ([Payment run planning](payment-run-planning.md)); every payment is recorded in Accounting & financial reporting ([Team and consolidated bookkeeping](team-and-consolidated-bookkeeping.md)). A purchase a Product Team made within its limits is paid through [Team purchase payment](team-purchase-payment.md).

## Roles

Candidates from the graph; none is agreed.

- Accountable: Payables specialist (`mgmt:role/payables-specialist`).
- Contributing: Treasurer (scheduling and release of the payment runs); Corporate buyer (confirmation of the corporation's orders behind the invoices).

## How it is done

Candidate. Mode: deterministic. Provider: in-house. Reason given in the graph: matched invoices are paid and recorded by rule inside a payment run that a role holder has already approved.

## Starts when

A supplier's invoice for a purchase of the corporation has been matched and is due for payment.

In `mgmt:journey/cash-and-payment-run-cycle`, stage 2 ("Assembly of payments due"), it is used when a payment run date arrives: the corporation's matched invoices are supplied to Capital planning as payments due.

## Ends when

The supplier has been paid in an approved payment run and the payment is passed on for recording in the books (context map: "Every payment is recorded").

## Exceptions

Settled by a map, a decision or a catalog entry:

- Nothing is paid outside a payment run a role holder has approved ([Payment run planning](payment-run-planning.md), guarantee 2; context map: "Payments are made within the cash plan").
- Paying places or changes no order: buying for the corporation sits in Procurement ([Buying for the corporation sits in Procurement](../policies/corporate-buying-sits-in-procurement.md)).
- A Product Team's own purchase is not paid here; it reaches Payables on its own context-map row and is paid through [Team purchase payment](team-purchase-payment.md).

Not settled; each is an open question:

- Whether the bank mandate needs two authorizations for a release. The release itself sits in Treasury controls administration, and whoever pays neither scheduled nor released the run (Finance & Investor Relations 4, 7 December 2026).
- Settled: a purchase that has not cleared the security, privacy and sanctions checks is not paid (Finance & Investor Relations other 18).
- Whether anyone confirms that what was bought was received before payment (gap in *Paying a supplier invoice*, stage 3).
- The payments due do not fit within the cash plan, so a supplier waits; which payments wait is open in payment run planning.
- The bank does not confirm a payment, or a payment is returned.
- A payment made in error or twice, and its recovery.
- Which budget or accounts a corporate purchase is charged to.

## Rules it depends on

- [Buying for the corporation sits in Procurement](../policies/corporate-buying-sits-in-procurement.md) (Management Team, draft): "The corporation's purchases are paid through Payables" (context map, Procurement to Payables).
- "Payments are made within the cash plan" (Management context map, Capital planning to Payables). Recorded on the map; no catalog entry.
- [The Management Team keeps the books, per team and consolidated](../policies/books-kept-per-team-and-consolidated.md) (Management Team, draft): point 3, every payment is recorded.
- "Signing authority and the bank mandate" (Management context map, Governance to Capital planning). Recorded on the map; who may release a payment is not recorded.
- Financial fraud controls (`mgmt:capability/financial-fraud-controls`, Accounting & financial reporting, under Compliance's strategy). Named in *Paying a supplier invoice*, stage 3; what they require of a payment is not recorded.

## Used by

- `mgmt:journey/cash-and-payment-run-cycle`, stage 2, "Assembly of payments due".
- `mgmt:journey/supplier-invoice-to-payment`, stage 5, "Payment and recording".
- Also, per the graphs: `mgmt:journey/period-close` (stage 1), `mgmt:journey/corporate-purchase` (stage 6), `mgmt:journey/insurance-programme-renewal` (stage 5), `mgmt:journey/lawsuit-defence` (stage 8), `mgmt:journey/mgmt-team-spending` (stage 3), and the Business Support journeys `bss:journey/outside-counsel-engagement` (stage 4) and `bss:journey/ip-registration` (stage 5); not examined for this entry.

## Specification

[`../specifications/supplier-payment.feature`](../specifications/supplier-payment.feature)

## Contract

[`../contracts/supplier-payment.md`](../contracts/supplier-payment.md) (draft). No cross-domain contract was written: the row Procurement to Payables already has one, written from Procurement's side ([`procurement-to-payables-purchases-for-payment`](../contracts/procurement-to-payables-purchases-for-payment.md)); the links to Capital planning and to Accounting & financial reporting are inside Finance & Investor Relations.

## Personal data

A purchase and its payment are not personal data by kind. A supplier may be an individual; the supplier's identity and payment details are then personal data, held in Payables and flagged in the contract.

## Evidence

No outside evidence is in the RAG for this capability. Nothing in this entry states a legal or tax rule. See the run notes, evidence needed.

## Open questions

1. **Release: settled.** Treasury controls administration releases the run; the role that pays is separate from scheduling and release (Finance & Investor Relations 4). The graph's contributor "Treasurer (scheduling and release of the payment runs)" now spans two capabilities that need separate roles; whether the Treasurer may also be a caller here is a role question. Whether two authorizations are needed is Governance's to record.
2. **Receipt before payment: settled** (Shared Operations 9). The requester confirms receipt before payment, and invoice matching stays in Payables. The graph's Corporate buyer contribution ("confirmation of the corporation's orders behind the invoices") is not the same fact. Payment records go to Procurement's spend overview (Shared Operations 8).
3. How this capability and supplier invoice processing divide the work: the journey *Managing cash and releasing payment runs* uses this capability, not invoice processing, to assemble the payments due, so the contract takes the matched invoice as an input and supplies the payment due. Whether that is right is not stated in the sources.
4. Whether the payments due reach a run as totals or payment by payment (payment run planning entry, open question 7).
5. Which accounts a payment for the corporation's own purchase is recorded in. Several journeys of the Business Support Team use this capability for outside services bought for that team or for a Product Team's matter; no source says to which team such a payment is charged.
6. What happens when the bank does not confirm a payment, a payment is returned, or a payment was made in error.
7. What Procurement is told once a supplier is paid (procurement-to-payables contract, open question 3).
8. Outside rules on paying suppliers (for example information returns for payments to individuals and payments to suppliers outside the US; US federal and state, then Canada) have no source in the RAG.
