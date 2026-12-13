---
id: mgmt:catalog/contract/supplier-payment
status: draft
steward: TBD
version: 0.1.0
supersedes:
contract_kind: capability
capability: mgmt:capability/supplier-payment
graph_nodes: [mgmt:capability/supplier-payment]
sources:
  - mgmt:catalog/capability/supplier-payment
  - mgmt:catalog/specification/supplier-payment
  - mgmt:catalog/policy/books-kept-per-team-and-consolidated
  - mgmt:catalog/policy/corporate-buying-sits-in-procurement
  - mgmt:catalog/contract/payment-run-planning
  - mgmt:catalog/contract/procurement-to-payables-purchases-for-payment
  - mgmt:catalog/contract/team-and-consolidated-bookkeeping
  - mgmt:catalog/contract/team-purchase-payment
  - ontologies/management/domain-models/domain-map.md
  - ontologies/management/domain-models/context-map.md
  - ontologies/management/domain-models/journey-map.md
  - ontologies/management/knowledge-graph/graph.yaml
  - ontologies/management/domain-models/decisions-steward-survey.md (Finance & Investor Relations 4)
  - ontologies/management/domain-models/decisions-steward-survey.md (Finance & Investor Relations 18)
  - ontologies/management/domain-models/decisions-steward-survey.md (Shared Operations 8)
  - ontologies/management/domain-models/decisions-steward-survey.md (Shared Operations 9)
---

# Supplier payment: capability contract

Promises the rest of Finance & Investor Relations, and Procurement, that a supplier is paid for a purchase of the corporation only in an approved payment run that Treasury controls administration has released, by a role separate from the ones that schedule and release it, only for a purchase that has cleared the security, privacy and sanctions checks, that the corporation's matched invoices are supplied as payments due for a run, and that every payment is passed on for recording (Finance & Investor Relations 4 and 18). It places no order and moves no cash on an assumed authority. Written for `mgmt:journey/cash-and-payment-run-cycle`, stage 2. The grouping of inputs and outputs is *Proposed*.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The purchase for payment | That an order has been placed for the corporation (Management glossary, "Purchase for payment"; procurement-to-payables contract, Exposed) | Procurement (Shared Operations) | no by kind; yes where the supplier is an individual (held in Payables) | always |
| The matched invoice | That the supplier's invoice has been matched to the purchase and is due. Open: how matching is done and what it tolerates (`mgmt:capability/supplier-invoice-processing`, no contract yet) | Payables (same subdomain); the invoice itself comes from Suppliers (external party, through an anti-corruption layer) | as above | always |
| The approved payment run | A payment run to execute (payment run planning contract, guarantee 1) | Capital planning (same domain) | as the payments due | always, before a supplier is paid |
| The released payment run | That Treasury controls administration has released the run under the bank mandate (Finance & Investor Relations 4) | Capital planning (treasury controls administration; same domain) | as the payments due | always, before a supplier is paid |
| That the purchase has cleared its checks | That the security, privacy and sanctions checks the purchase waited on are cleared (Finance & Investor Relations 18) | Procurement (Shared Operations), with the purchase for payment | no | always, before a supplier is paid |
| The requester's confirmation of receipt | That the subdomain that asked for the purchase has received what was bought (Shared Operations 9) | The requesting subdomain (for example Workplace technology & support). No context-map row yet | no | always, before a supplier is paid |
| The bank's confirmation | That the bank has carried out the payment (context map, Banks & lenders and Payables: "Payments") | Banks & lenders (external party, through an anti-corruption layer) | as above | before a supplier is treated as paid |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The payment due | A matched invoice of the corporation as a payment due for a run (Management glossary, "Payments due"). Open: as a total or payment by payment | Capital planning (same domain) | yes where the supplier is an individual |
| The payment | The payment made to the supplier (context map: "Invoices, payments") | Suppliers (external party); Banks & lenders (external party), which carry it out | as above |
| The payment, for recording | That the supplier was paid, and for which purchase (context map, Payables to Accounting & financial reporting: "Payments") | Accounting & financial reporting (same domain) | as above |
| What became of the invoice | Whether it is waiting for a run, paid or stopped on an open question. *Proposed:* shape only (entry, open question 7) | Payables. Open: nothing carries it back to Procurement | no |
| Payment records, for the spend overview | The payments Payables records, for Procurement's spend overview (Shared Operations 8). Fifth open register, mgmt5-027 (a), by consent: the use of a shared vendor reaches Procurement's `record-shared-vendor-listing` on the row Payables to Procurement only if a payment record carries the vendor and the kind of service; if not, use is reported on the request row. No source says the record carries the kind of service; it is not confirmed here | Procurement (Shared Operations; sourcing strategy and spend overview). No context-map row yet | yes where the supplier is an individual |

## Preconditions

1. Procurement has passed the purchase on for payment (procurement-to-payables contract; "Paying a supplier places no order", Given).
2. The supplier's invoice has been matched to the purchase (graph, mode reason: "matched invoices"; "The corporation's matched invoices are supplied as payments due for a payment run", Given).
3. For paying: a payment run that includes the invoice has been approved (`mgmt:capability/payment-run-planning`, guarantees 1 and 2; "A supplier is paid for the corporation's purchase in an approved payment run", second Given).
4. For paying: Treasury controls administration has released the run, and the person paying neither scheduled nor released it ("A supplier is paid only from a released run, by a separate role"; Finance & Investor Relations 4).
5. For paying: the purchase has cleared the security, privacy and sanctions checks ("A purchase that has not cleared its checks is not paid"; Finance & Investor Relations 18).
6. For paying: the requester has confirmed receipt of what was bought ("A purchase whose receipt is not confirmed is not paid"; Shared Operations 9). Invoice matching stays in Payables.

## Guarantees

1. A matched invoice of the corporation is supplied to Capital planning as a payment due for a payment run ("The corporation's matched invoices are supplied as payments due for a payment run").
2. A supplier is paid for the corporation's purchase in an approved payment run that includes it ("A supplier is paid for the corporation's purchase in an approved payment run").
3. No supplier is paid outside a payment run a role holder has approved ("No supplier is paid outside an approved payment run").
4. Every payment is passed on for recording in the books ("Every payment to a supplier is recorded").
5. Nothing here places or changes an order, and no payment due is supplied for an invoice whose purchase Procurement has not passed on ("Paying a supplier places no order").
6. No cash is released here: a supplier is paid only from a run Treasury controls administration has released, by a role holder who neither scheduled nor released it ("A supplier is paid only from a released run, by a separate role").
7. No supplier is paid for a purchase that has not cleared the security, privacy and sanctions checks ("A purchase that has not cleared its checks is not paid").
8. No supplier is paid for a purchase whose receipt the requester has not confirmed ("A purchase whose receipt is not confirmed is not paid"; Shared Operations 9).
9. The payments recorded are available to Procurement for its spend overview, with no new duty on any team (Shared Operations 8; no scenario).

## Error behaviour

Codes marked *new* are proposed in this run's notes and are not in `errors.md` yet. No scenario covers the `undecided` and `provider-unavailable` ones.

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| An invoice is taken up and Procurement has not passed the purchase on | `mgmt.not-found.purchase-not-passed-for-payment` | No payment due is supplied (guarantee 5) | Payables asks Procurement whether the purchase was placed; nothing is paid meanwhile |
| A payment due is to be supplied, or a supplier paid, and the invoice has not been matched | `mgmt.not-ready.supplier-invoice-not-matched` (*new*) | No payment due is supplied and nothing is paid | Has the invoice matched in supplier invoice processing, then starts again |
| The purchase is a team's own, made within its limits | `mgmt.declined.purchase-not-the-corporations` (*new*) | Nothing is paid under this contract | Uses team purchase payment (`mgmt:catalog/contract/team-purchase-payment`) |
| The supplier is to be paid and no approved payment run includes the invoice | `mgmt.not-ready.payment-run-not-approved` | The supplier is not paid (guarantee 3) | Waits for an approved run; the payment due stays supplied |
| The supplier is to be paid and the run has not been released | Code to be added (see the knock-on notes for this domain) | The supplier is not paid (guarantee 6) | Waits for Treasury controls administration to release the run |
| The supplier is to be paid and the purchase has not cleared its checks | Code to be added (see the knock-on notes for this domain) | The supplier is not paid (guarantee 7) | Takes it back to Procurement |
| The supplier is to be paid and the requester has not confirmed receipt | Code to be added (see the Shared Operations knock-on notes, SO9) | The supplier is not paid (guarantee 8) | Asks the requesting subdomain to confirm receipt |
| The bank has not confirmed the payment | `mgmt.provider-unavailable.bank-payment-not-confirmed` | The supplier is not treated as paid and nothing is passed on as a payment made | Asks the bank again; Open |
| A payment is returned, or was made in error or twice | `mgmt.undecided.supplier-payment-returned-or-in-error` (*new*) | Nothing is corrected by assumption | Stops and raises the open question (entry, open question 6) |
| It must be settled which accounts a payment for a corporate purchase is recorded in | `mgmt.undecided.corporate-purchase-accounts-not-defined` (*new*) | The payment is passed on for recording; it is charged to no team by assumption | Stops and raises the open question (entry, open question 5) |
| An invoice or a payment is asked about and none is held for the purchase | `mgmt.not-found.supplier-payment-not-found` (*new*) | Nothing is returned | Checks the purchase and the supplier |

## Rules enforced

- `mgmt:catalog/policy/corporate-buying-sits-in-procurement`: precondition 1 and guarantee 5.
- Management context map, Capital planning to Payables, "Payments are made within the cash plan" (no catalog entry): precondition 3, guarantees 1 to 3.
- `mgmt:catalog/policy/books-kept-per-team-and-consolidated`: guarantee 4 (point 3).
- Management context map, Governance to Capital planning, "Signing authority and the bank mandate" (no catalog entry), with Finance & Investor Relations 4: precondition 4, guarantee 6.
- Finance & Investor Relations other 18 (Procurement's checks are conditions a purchase waits on): precondition 5, guarantee 7.

## Related capabilities

Edges to other capabilities of the journey *Managing cash and releasing payment runs* (`mgmt:journey/cash-and-payment-run-cycle`).

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| Payment run planning (`mgmt:capability/payment-run-planning`) | requires | Supplier payment | Its precondition 2 (the payments due have been supplied) holds for the corporation's invoices only because this capability supplied them (guarantee 1); stage 2 to stage 3 |
| Supplier payment | parallel_with | Team purchase payment (`mgmt:capability/team-purchase-payment`) | Both are in stage 2; no source makes one wait for the other |
| Supplier payment | parallel_with | Employee expense reimbursement (`mgmt:capability/employee-expense-reimbursement`) | Same stage; no source makes one wait for the other |
| Supplier payment | parallel_with | Payroll processing (`mgmt:capability/payroll-processing`) | Same stage; no source makes one wait for the other. How a payroll reaches a run is open in payment run planning |
| Supplier payment | requires | Treasury controls administration (`mgmt:capability/treasury-controls-administration`) | A payment is made only in a run released under the bank mandate (steward survey Finance & Investor Relations 4) |
| Supplier payment | triggers | Team and consolidated bookkeeping (`mgmt:capability/team-and-consolidated-bookkeeping`) | The payment is passed on for recording (context map: "Every payment is recorded"); stage 5 |

The pair with payment run planning runs both ways: planning needs the payments due (above), and paying needs the approved run (precondition 3). One `requires` is reported, in the journey's order; the other is in the open questions. Proposed from Finance & Investor Relations 4 and not yet in the graph: Supplier payment `requires` Treasury controls administration (`mgmt:capability/treasury-controls-administration`; precondition 4).

## Links

- Capability entry: [`../capabilities/supplier-payment.md`](../capabilities/supplier-payment.md)
- Specification: [`../specifications/supplier-payment.feature`](../specifications/supplier-payment.feature)
- Rules: [`../policies/books-kept-per-team-and-consolidated.md`](../policies/books-kept-per-team-and-consolidated.md), [`../policies/corporate-buying-sits-in-procurement.md`](../policies/corporate-buying-sits-in-procurement.md)
- Decisions: Management domain map, Decisions from review, "Who runs workplace technology and buys for the corporation?"
- Cross-domain contracts it relies on: [`procurement-to-payables-purchases-for-payment`](procurement-to-payables-purchases-for-payment.md).

## Open questions

1. Release is settled (Finance & Investor Relations 4): Treasury controls administration releases, by a separate role. Whether the mandate needs two authorizations is Governance's to record. How Procurement's clearance of the checks reaches Payables (with the purchase for payment, or separately) is for the procurement-to-payables contract to say.
2. The two-way dependency with payment run planning: supplying the payments due comes before the run, paying comes after its approval. Whether these are one capability's two moments or belong to two capabilities (with supplier invoice processing supplying the payments due) is not stated (entry, open question 3).
3. *Settled* (Shared Operations 9): the requester confirms receipt before payment, and invoice matching stays in Payables (precondition 6). Still open: the context-map row that carries the confirmation from the requesting subdomain.
4. Which accounts a corporate purchase is charged to (entry, open question 5): guarantee 4 says the payment is recorded, not where.
5. The procurement-to-payables contract names supplier invoice processing as the receiving capability; this contract takes the same purchase as an input. Both hold only if the purchase is read by both capabilities of Payables.
6. The output "What became of the invoice" is *Proposed* shape with no row behind it.
