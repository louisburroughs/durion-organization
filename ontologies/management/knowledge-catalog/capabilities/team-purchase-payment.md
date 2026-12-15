---
id: mgmt:catalog/capability/team-purchase-payment
status: accepted
steward: mgmt:role/payables-specialist
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [mgmt:capability/team-purchase-payment]
sources:
  - ontologies/management/domain-models/domain-map.md (Finance & Investor Relations, Payables; Governance, the limits; Decisions from review, "Who runs workplace technology and buys for the corporation?"; Responsibilities confirmed in review)
  - ontologies/management/domain-models/context-map.md (section 1, Capital planning to Payables, Payables to Accounting & financial reporting; section 3, Suppliers, Banks & lenders, Product Teams and Payables)
  - ontologies/product-team/domain-models/context-map.md (Purchasing & outside services, "purchases for payment")
  - ontologies/business-support/domain-models/domain-map.md (Procurement Advisory; Decisions from review, "Who buys, and who advises?")
  - ontologies/business-support/domain-models/journey-map.md (Setting and managing the team's operating budget, stage 3)
  - ontologies/management/knowledge-catalog/glossary.md (Payment run, Delegated limits, Supplier, Purchase for payment)
  - mgmt:catalog/contract/payment-run-planning
  - mgmt:catalog/policy/books-kept-per-team-and-consolidated
  - ontologies/management/knowledge-graph/graph.yaml (capability, roles and journeys)
  - ontologies/management/domain-models/decisions-steward-survey.md (Finance & Investor Relations 1)
  - ontologies/management/domain-models/decisions-steward-survey.md (Finance & Investor Relations 4)
  - ontologies/management/domain-models/decisions-steward-survey.md (Finance & Investor Relations 8)
  - ontologies/management/domain-models/decisions-steward-survey.md (Finance & Investor Relations 18)
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Team Management 12)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Finance 11)
  - ontologies/management/domain-models/reviews/open-register-2/confirm-apply/ROUND-2-OUTCOME.md (Q-024)
---

# Team purchase payment

Pays suppliers for the purchases teams have made within their limits: a Product Team's, the Business Support Team's and the Management Team's own (fifth open register, mgmt5-005 and X13, 11 December 2026).

## Where it sits

Payables subdomain, Finance & Investor Relations domain, Management Team. (A subdomain says where the responsibility lives; it does not act.) The team places its own order and manages its own vendor (a Product Team in Purchasing & outside services); the limits are set in Governance; payment runs are scheduled and approved in Capital planning ([Payment run planning](payment-run-planning.md)); every payment is recorded in Accounting & financial reporting. The corporation's own purchases are paid through other capabilities of Payables (`mgmt:capability/supplier-invoice-processing`, `mgmt:capability/supplier-payment`).

## Roles

- Accountable: Payables specialist (`mgmt:role/payables-specialist`).
- Contributing: none named in the graph.
- In `bss:journey/operating-budget-cycle`, stage 3 names the Business Support budget steward and the Payables specialist.

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate. Mode: deterministic. Provider: in-house. Reason given in the graph: the team has already decided within its limit; checking the limit and paying in the approved run is a rule.

## Starts when

A team passes on a purchase it has made within its limits, for payment (context map: "Purchases the team has made within its limits, for payment", into the Management Team).

In `bss:journey/operating-budget-cycle`, stage 3 ("Spending within the budget"), it is used when the Business Support Team has made a purchase from its operating budget. The Business Support Team places its own orders and confirms them against its operating budget, as a Product Team does, and Payables pays (Business Support decision Team Management 12). The context-map row still names Product Teams only; the Management Team's own purchases are settled (mgmt5-005) and the Technical Team's stay open (Open questions 1).

## Ends when

The supplier has been paid in an approved payment run and the payment is recorded in the books of the team the purchase belongs to (context map: "Every payment is recorded").

## Exceptions

Settled by a map, a decision or a catalog entry:

- The purchase is the team's decision: paying it does not weigh, approve or refuse the purchase (domain map, Decisions from review: "Product Teams place their own orders and manage their own vendors within their limits, and Payables pays"; an interface to a Product Team is never a routine approval gate).
- Nothing is paid outside a payment run a role holder has approved ([Payment run planning](payment-run-planning.md), guarantee 2).

Not settled; each is an open question:

- The limit is not defined (the values of the delegated limits are not yet defined). Above the limit is settled: the purchase is paid only with the Management Team's recorded decision (Open questions 2).
- The supplier's invoice differs from the purchase the team passed on, or no purchase was passed on for an invoice.
- Whether anyone confirms that what was bought was received before payment (gap in *Paying a supplier invoice*, stage 3).
- The payments due do not fit within the cash plan, so the purchase waits.
- The purchase comes from the Technical Team (the Business Support Team's is settled: Team Management 12; the Management Team's own: mgmt5-005).

## Rules it depends on

- "Product Teams place their own orders and manage their own vendors within their limits, and Payables pays" (Management domain map, Decisions from review; Business Support domain map, "Who buys, and who advises?"). Recorded as decisions; no catalog entry in the Management catalog.
- [Buying for the corporation sits in Procurement](../policies/corporate-buying-sits-in-procurement.md) (Management Team, draft): a team's own purchase does not travel through Procurement.
- "Payments are made within the cash plan" (Management context map, Capital planning to Payables). Recorded on the map; no catalog entry.
- [The Management Team keeps the books, per team and consolidated](../policies/books-kept-per-team-and-consolidated.md) (Management Team, draft): point 3, every payment is recorded; point 5, a service, not a gate.
- Delegated limits (Management glossary): set in Governance, published by Business Support in the service catalog; their values are not yet defined.

## Used by

- `bss:journey/operating-budget-cycle`, stage 3, "Spending within the budget".
- Also, per the graphs, journeys of the Management, Business Support, Product and Technical Teams; not examined for this entry.

## Specification

[`../specifications/team-purchase-payment.feature`](../specifications/team-purchase-payment.feature)

## Contract

[`../contracts/team-purchase-payment.md`](../contracts/team-purchase-payment.md) (draft). No cross-domain contract was written: on the row "Product Teams, Payables: Purchases the team has made within its limits, for payment" the Product Team owns what is exposed, so the contract is the Product Team's to write; no row carries a purchase from the Business Support Team, the Technical Team or the Management Team's own budget to Payables.

## Personal data

A purchase and its payment are not personal data by kind. A supplier may be an individual; the supplier's identity and payment details are then personal data, held in Payables and flagged in the contract.

## Evidence

No outside evidence is in the RAG for this capability. Nothing in this entry states a legal or tax rule. See the run notes, evidence needed.

## Open questions

1. **Whether this capability pays the purchases of teams other than Product Teams: settled for the Business Support Team.** The Business Support Team places its own orders and confirms its own claims and card spend against its operating budget, as a Product Team does, and Payables pays (Business Support decision Team Management 12). **Settled for the Management Team's own team purchases** (fifth open register, mgmt5-005 and X13, 11 December 2026): they are recorded in `mgmt:capability/team-spending-decisions` and paid here, as every team's own purchase; `corporate-purchasing` does not record them. The Technical Team's graph uses this capability too, and nothing says the same for the Technical Team; the contract stops on `mgmt.undecided.team-purchase-from-a-team-other-than-a-product-team` for it only. No context-map row yet carries the Business Support Team's purchases to Payables.
2. **Above the limit: settled** (Product Team Finance 11; second confirmation cycle, Q-024 and C-15, 10 December 2026). Above a limit the team may plan the item but the Management Team decides it, in Governance (`mgmt:capability/above-limit-purchase-decision`, a recorded exception that never changes the limit). The purchase is paid here only when that recorded decision comes with it; Payables never weighs the purchase. Without it the contract stops on `mgmt.not-ready.above-limit-purchase-not-decided`, which replaces the retired `mgmt.undecided.team-purchase-above-limit`. Still open: what the check uses while the limits have no values.
3. What a team hands over with a purchase (the supplier, the amount, the budget it is charged to), and how the supplier's invoice reaches Payables and is matched to it.
4. Whether receipt of what was bought is confirmed before payment, and by whom.
5. **Release: settled.** Treasury controls administration releases the run, by a role separate from scheduling and paying (Finance & Investor Relations 4). Settled too: a purchase is paid only once it has cleared its security, privacy and sanctions checks (Finance & Investor Relations other 18); how that clearance reaches Payables for a team's own purchase is open.
6. What the team is told about a payment, and when. **Settled:** supplier spend is in the spend report (Finance & Investor Relations 1).
- **At a product's end (settled):** product retirement execution in the Product Team ends the team's vendors and hands their final invoices to Payables, which pays them here (Finance & Investor Relations 8).
7. Outside rules on paying suppliers (for example information returns for payments to individuals; US federal, then Canada) have no source in the RAG.
