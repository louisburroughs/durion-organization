---
id: mgmt:catalog/contract/team-purchase-payment
status: draft
steward: TBD
version: 0.1.0
supersedes:
contract_kind: capability
capability: mgmt:capability/team-purchase-payment
graph_nodes: [mgmt:capability/team-purchase-payment]
sources:
  - mgmt:catalog/capability/team-purchase-payment
  - mgmt:catalog/specification/team-purchase-payment
  - mgmt:catalog/policy/books-kept-per-team-and-consolidated
  - mgmt:catalog/policy/corporate-buying-sits-in-procurement
  - mgmt:catalog/contract/payment-run-planning
  - mgmt:catalog/contract/team-and-consolidated-bookkeeping
  - mgmt:catalog/contract/team-spend-reporting
  - ontologies/management/domain-models/domain-map.md
  - ontologies/management/domain-models/context-map.md
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/business-support/domain-models/journey-map.md
  - ontologies/management/knowledge-graph/graph.yaml
---

# Team purchase payment: capability contract

Promises a Product Team that a purchase it has made within its limits and passed on is paid to the supplier in an approved payment run and recorded in the team's books, and that paying never weighs the team's purchase. Written for `bss:journey/operating-budget-cycle`, stage 3; whether the contract holds for the Business Support Team's own purchases is open (open question 1). The grouping of inputs and outputs is *Proposed*.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The purchase for payment | That a team has made a purchase within its limits: from which supplier, for what amount, for which team. An input fact, not a request that is approved. Open: what else it carries (entry, open question 3) | Purchasing & outside services (Product Team). Open: the Business Support Team's own purchases have no row (entry, open question 1) | no by kind; yes where the supplier is an individual (held in Payables) | always |
| The supplier's invoice | The invoice for the purchase (context map: "Invoices, payments") | Suppliers (external party, through an anti-corruption layer) | as above | Open: whether a purchase is paid without one (entry, open question 3) |
| The team's limit | The delegated limit for outside buying (Management glossary, "Delegated limits") | Governance; published by Business Support in the service catalog. Open: its value | no | always, for the check |
| The approved payment run | A payment run to execute (payment run planning contract, guarantee 1) | Capital planning (same domain) | as the payments due | always, before a supplier is paid |
| The team's accounts in the books | That the team has its own accounts | Accounting & financial reporting (same domain) | no | always |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The payment due | The purchase as a payment due for a run (payment run planning contract, Inputs) | Capital planning (same domain) | as the purchase |
| The payment | The payment made to the supplier (context map: "Payments") | Suppliers (external party); Banks & lenders (external party), which carry it out | yes where the supplier is an individual |
| The payment, for recording | That the supplier was paid, and for which team (context map, Payables to Accounting & financial reporting: "Payments") | Accounting & financial reporting (same domain) | as above |
| What became of the purchase | Whether it is waiting, paid or stopped on an open question. *Proposed:* shape only (entry, open question 6) | Purchasing & outside services (Product Team). Open: no context-map row carries it back | no |

## Preconditions

1. A team has made the purchase within its limits and passed it on for payment (context map, Product Teams and Payables; "A purchase a Product Team made within its limits is paid to the supplier", first Given).
2. For paying: a payment run that includes the purchase has been approved (`mgmt:capability/payment-run-planning`, guarantees 1 and 2; same scenario, second Given).
3. The team has its accounts in the books (domain map, Accounting & financial reporting; made true by `mgmt:capability/team-and-consolidated-bookkeeping`).

## Guarantees

1. A purchase a Product Team made within its limits and passed on is paid to the supplier in an approved payment run ("A purchase a Product Team made within its limits is paid to the supplier").
2. Paying never weighs the purchase: the choice of supplier and of what to buy remains the team's, and nothing is approved or refused on any ground other than the team's limits ("Paying a purchase does not reopen the team's decision").
3. No supplier is paid outside a payment run a role holder has approved ("No supplier is paid outside an approved payment run").
4. The payment is passed on for recording and is in the books of the team the purchase belongs to ("The payment is recorded in the books of the team the purchase belongs to").
5. Nothing here places or changes an order: buying is the team's (entry, Where it sits; no scenario).

## Error behaviour

Codes marked *new* are proposed in this run's notes and are not in `errors.md` yet. No scenario covers the `undecided` and `provider-unavailable` ones.

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| An invoice arrives, or a payment is asked for, and no team has passed the purchase on | `mgmt.not-found.team-purchase-not-passed-for-payment` (*new*) | Nothing is paid | Payables asks the team whether it made the purchase; nothing is matched meanwhile |
| The purchase comes from a team other than a Product Team | `mgmt.undecided.team-purchase-from-a-team-other-than-a-product-team` (*new*) | Nothing is paid on an unrecorded link | Stops and raises the open question (entry, open question 1) |
| The limit to check the purchase against has no value | `mgmt.undecided.outside-buying-limit-not-defined` | Nothing is treated as above or within a limit by assumption | Stops and raises the open question with Governance |
| The purchase is above the team's limit | `mgmt.undecided.team-purchase-above-limit` (*new*) | The purchase is not paid as one made within limits. Open: what follows | Stops and raises the open question (entry, open question 2) |
| The supplier's invoice differs from the purchase the team passed on | `mgmt.undecided.invoice-differs-from-team-purchase` (*new*) | Nothing beyond what the team passed on is paid by assumption | Stops and raises the open question (entry, open question 3) |
| It is asked who confirms that what was bought was received before payment | `mgmt.undecided.receipt-confirmation-before-payment` | Open | Stops and raises the open question (entry, open question 4) |
| The supplier is to be paid and no approved payment run includes the purchase | `mgmt.not-ready.payment-run-not-approved` | The supplier is not paid (guarantee 3) | Waits for an approved run; the payment due stays supplied |
| The release of the payment under the bank mandate is asked for | `mgmt.undecided.cash-movement-authority-not-defined` | No cash is moved on an assumed authority | Stops and raises the open question (entry, open question 5) |
| The team has no accounts in the books | `mgmt.not-ready.team-accounts-not-opened` | The payment is not recorded to a guessed team | Has the accounts opened, then starts again |
| The bank has not confirmed the payment | `mgmt.provider-unavailable.bank-payment-not-confirmed` (*new*) | The supplier is not treated as paid | Asks the bank again; Open |

## Rules enforced

- Management domain map, Decisions from review, "Who runs workplace technology and buys for the corporation?" ("Product Teams place their own orders ... and Payables pays"; no catalog entry): precondition 1, guarantees 1, 2 and 5.
- `mgmt:catalog/policy/corporate-buying-sits-in-procurement`: a team's own purchase does not travel through Procurement.
- `mgmt:catalog/policy/books-kept-per-team-and-consolidated`: precondition 3, guarantee 4 (point 3) and guarantee 2 (point 5).
- Management context map, Capital planning to Payables, "Payments are made within the cash plan" (no catalog entry): precondition 2 and guarantee 3.

## Related capabilities

Edges to other capabilities of the journey *Setting and managing the team's operating budget* (`bss:journey/operating-budget-cycle`).

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| Team purchase payment | parallel_with | Employee expense reimbursement (`mgmt:capability/employee-expense-reimbursement`) | Both are in stage 3; no source makes one wait for the other |
| Team purchase payment | parallel_with | Company card administration (`mgmt:capability/company-card-administration`) | Same stage; no source makes one wait for the other |
| Team purchase payment | triggers | Team and consolidated bookkeeping (`mgmt:capability/team-and-consolidated-bookkeeping`) | The payment is passed on for recording (context map: "Every payment is recorded"); stage 3 to stage 4 |
| Team purchase payment | precedes | Team spend reporting (`mgmt:capability/team-spend-reporting`) | Order only: stage 3 before stage 4. Whether supplier spend is in the spend report is open |

No edge is reported to Operating budget management (`bss:capability/operating-budget-management`, stage 3): no source shows what passes between the Business Support Team's budget and this capability (open question 1).

## Links

- Capability entry: [`../capabilities/team-purchase-payment.md`](../capabilities/team-purchase-payment.md)
- Specification: [`../specifications/team-purchase-payment.feature`](../specifications/team-purchase-payment.feature)
- Rules: [`../policies/books-kept-per-team-and-consolidated.md`](../policies/books-kept-per-team-and-consolidated.md), [`../policies/corporate-buying-sits-in-procurement.md`](../policies/corporate-buying-sits-in-procurement.md)
- Decisions: Management domain map, Decisions from review, "Who runs workplace technology and buys for the corporation?"; Business Support domain map, Decisions from review, "Who buys, and who advises?"
- Cross-domain contracts it relies on: none written. The row "Product Teams, Payables: Purchases the team has made within its limits, for payment" is the Product Team's to write, as the owner of what is exposed.

## Open questions

1. Whether the contract holds for a purchase by the Business Support Team, the Technical Team or the Management Team's own budget (entry, open question 1). The journey this was written for depends on the answer.
2. The check against the limit has no value to check against, and what follows above the limit is not decided (entry, open question 2).
3. What the purchase carries and how the invoice is matched (entry, open question 3).
4. The output "What became of the purchase" is *Proposed* shape with no row behind it.
5. Precondition 2 rests on payment run planning; who releases the run is open there.
