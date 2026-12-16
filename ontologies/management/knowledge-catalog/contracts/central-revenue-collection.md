---
id: mgmt:catalog/contract/central-revenue-collection
status: accepted
steward: mgmt:role/billing-operations-specialist
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: mgmt:capability/central-revenue-collection
graph_nodes: [mgmt:capability/central-revenue-collection]
sources:
  - mgmt:catalog/capability/central-revenue-collection
  - mgmt:catalog/specification/central-revenue-collection
  - mgmt:catalog/policy/books-kept-per-team-and-consolidated
  - mgmt:catalog/contract/cash-flow-and-treasury-management
  - mgmt:catalog/contract/team-and-consolidated-bookkeeping
  - ontologies/management/domain-models/domain-map.md
  - ontologies/management/domain-models/context-map.md
  - ontologies/management/domain-models/journey-map.md
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/management/knowledge-graph/graph.yaml
  - ontologies/management/domain-models/decisions-steward-survey.md (Finance & Investor Relations 7)
  - ontologies/management/domain-models/reviews/open-register-3/FINAL-SET.md (P-38)
  - ontologies/management/domain-models/reviews/open-register-4/README.md (W rows mgmt4-005; E row mgmt4-076)
---

# Central revenue collection: capability contract

Promises Accounting & financial reporting and Capital planning that product revenue collected through the standard billing service is collected centrally, attributed to the team that earned it and passed on as revenue by team and as cash receipts, and promises a Product Team that attribution never reopens its prices. Written for `mgmt:journey/cash-and-payment-run-cycle`, stage 1. The grouping of inputs and outputs is *Proposed*.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The billing data | Billing data from each product's embedded billing: which product and which subscription a fee belongs to (context map, Product Teams and Revenue collection & billing operations) | Pricing & subscriptions (Product Team); held in the billing service, in Revenue collection & billing operations | yes where the customer is an individual | always, for attribution |
| The collected payment | That a customer's card payment or prepayment was collected (context map: "Invoicing, card payments, sales tax") | Billing service provider (external party, through an anti-corruption layer) | as above | always |
| The bank's receipts | That collected cash has reached the corporation's bank account (context map: "Receipts") | Banks & lenders (external party, through an anti-corruption layer) | no | *Proposed:* Open: whether cash receipts are supplied as collected or as settled (entry, open question 4) |
| The team's accounts in the books | That the team has its own accounts | Accounting & financial reporting (same domain) | no | always, before revenue by team is passed on |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| Revenue by team | Revenue collected centrally, with the team that earned it (context map: "Revenue by team"). *Proposed:* Open: what it contains (entry, open question 2) | Accounting & financial reporting (same domain) | no |
| Cash receipts | The cash collected centrally (Management glossary, "Cash receipts") | Capital planning (same domain) | no |
| *Proposed.* The collected revenue of a product | What has been collected and attributed for a product. *Proposed:* shape only, for those who work in this domain | Revenue collection & billing operations; Accounting & financial reporting; Capital planning | no |

## Preconditions

1. A customer's payment for a product has been collected through the standard billing service ("Revenue collected for a product is attributed to the team that earned it", Given).
2. The billing data names the product and the subscription the payment belongs to (graph, mode reason; same scenario, When).
3. For passing revenue by team on: the team has its accounts in the books (domain map, Accounting & financial reporting; made true by `mgmt:capability/team-and-consolidated-bookkeeping`).

## Guarantees

1. Revenue collected for a product is attributed to the Product Team that earned it and passed on as revenue by team, to be recorded in that team's books ("Revenue collected for a product is attributed to the team that earned it").
2. All product revenue is collected centrally; a Product Team does not collect its own product's revenue ("All product revenue is collected centrally").
3. The cash collected is supplied to Capital planning as cash receipts ("Collected cash is supplied to the cash plan").
4. Attribution never changes a team's prices, plans or budget ("Attributing revenue does not reopen the team's prices").
5. No receipt is attributed to a team by assumption: a receipt that cannot be attributed, or a late receipt for a product that has ended, waits in a suspense account and is in no team's revenue until it is attributed ("A receipt that cannot be attributed waits in a suspense account"; Finance & Investor Relations 7). At a product's wind-down, unmatched money waits there 12 months; then it is returned to the payer if known, otherwise handled as unclaimed-property law requires (The Board, P-38, third open register, draft; the 12 months "needs evidence": no source sets the period). Which state may claim the money: first the state of the payer's last known address; if there is no address, the state where Durion is incorporated, Delaware (US federal case law, `mgmt:rag/research-note-unclaimed-property-which-state-may-claim`, finding 1). Where neither Durion's records nor the billing service provider's records for the payment show the payer's address, the money is held for Delaware (The Board, unknown payer, 11 December 2026). Delaware's claim yields to any state that later proves the payer's last known address from Durion's or the billing service provider's records (*Texas v. New Jersey*; *Delaware v. New York*). Nothing is reported or remitted to a state until that state's own law is researched. Each state's own law, and which kind of unclaimed property suspense money counts as, are not researched (E-03). `record-suspense-money-return` in the tool design carries it out (fourth open register, mgmt4-005).
6. Nothing here records revenue in the books or builds the cash forecast: those are the receiving capabilities' (entry, Where it sits; no scenario).

## Error behaviour

No scenario covers the `undecided`, `not-found` and `provider-unavailable` ones.

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| *Proposed.* A collected payment arrives with no billing data to attribute it by | `mgmt.not-ready.billing-data-not-supplied` | Nothing is attributed (guarantee 5) | Obtains the billing data from the product's embedded billing, then starts again |
| *Proposed.* A receipt carries no product or subscription identifier, or one that matches no team, or is a late receipt for a product that has ended | Code to be added (see the knock-on notes for this domain) | The receipt waits in the suspense account and is in no team's revenue (guarantee 5). *Proposed:* Whether it is still supplied as cash receipts is open | Attributes it once its team is found; until then it stays in suspense |
| *Proposed.* It must be settled whether a refund, a service credit, a chargeback or sales tax collected is taken out of what is attributed | `mgmt.undecided.revenue-by-team-content-not-defined` | Nothing is netted by assumption | Stops and raises the open question (entry, open question 2) |
| *Proposed.* Revenue by team is to reach the finance system and no rule says how | `mgmt.undecided.billing-to-finance-system-interface-not-defined` | Nothing is posted by this capability (guarantee 6) | Stops and raises the open question (entry, open question 3) |
| *Proposed.* Cash receipts are asked for and no rule says whether collected or settled cash is meant, or how often they are supplied | `mgmt.undecided.cash-receipts-content-not-defined` | Nothing is assumed | Stops and raises the open question (entry, open questions 4 and 5) |
| The team has no accounts in the books | `mgmt.not-ready.team-accounts-not-opened` | Revenue is not passed on to a guessed team | Has the accounts opened, then starts again |
| *Proposed.* The billing service provider has not reported the payments collected | `mgmt.provider-unavailable.collected-payments-not-reported` | Nothing is treated as collected | Asks the provider again; Open |
| *Proposed.* Collected revenue is asked about for a product for which nothing has been collected | `mgmt.not-found.collected-revenue-not-found` | Nothing is returned as revenue | Checks the product and the period |
| *Proposed.* Unmatched money has waited 12 months at a wind-down; the payer's address is shown, but no rule yet places it with a state (an address outside the US, or a state whose unclaimed-property law is not checked) | `mgmt.undecided.unclaimed-property-state-not-known` (narrowed by The Board, unknown payer, 11 December 2026) | The money stays in the suspense account; nothing is reported or remitted to a state by assumption (guarantee 5) | Stops and raises the open question (open question 1; mgmt4-076). An unknown payer no longer stops here: the money is held for Delaware (guarantee 5). Retry after change: the same request succeeds once the applicable state is decided (The Board, P-13, fifth open register, 11 December 2026; mgmt5-053). That waits on the list of states, parked again (E-03; research item mgmt5-061) |

## Rules enforced

- Management domain map, Revenue collection & billing operations, "collecting all revenue centrally" (no catalog entry): guarantee 2.
- `mgmt:catalog/policy/books-kept-per-team-and-consolidated`: precondition 3, guarantee 1 (point 3) and guarantee 4 (point 5).
- Management context map, section 1, "Cash receipts": "Collected cash funds the cash-flow plan" (no catalog entry): guarantee 3.
- Management domain map, Decisions from review, "Is the standard billing service part of the finance system?" (no catalog entry): guarantee 6; the billing data is held in the billing service, apart from the finance system.

## Related capabilities

Edges to other capabilities of the journey *Managing cash and releasing payment runs* (`mgmt:journey/cash-and-payment-run-cycle`).

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| Cash flow and treasury management (`mgmt:capability/cash-flow-and-treasury-management`) | requires | Central revenue collection | Its input "The cash receipts" is supplied only by this capability's guarantee 3 (its contract, Inputs; `mgmt.not-ready.cash-receipts-or-actuals-missing`); both are in stage 1 |
| Central revenue collection | triggers | Team and consolidated bookkeeping (`mgmt:capability/team-and-consolidated-bookkeeping`) | Revenue by team is passed on for recording (context map: "Every product's revenue lands in its team's books"); stage 1 to stage 5 |

No edge is reported to the payables capabilities of stage 2, to payment run planning or to credit facility management: no source shows that any of them takes anything from this capability.

## Links

- Capability entry: [`../capabilities/central-revenue-collection.md`](../capabilities/central-revenue-collection.md)
- Specification: [`../specifications/central-revenue-collection.feature`](../specifications/central-revenue-collection.feature)
- Rules: [`../policies/books-kept-per-team-and-consolidated.md`](../policies/books-kept-per-team-and-consolidated.md)
- Decisions: Management domain map, Decisions from review, "Is the standard billing service part of the finance system?"
- Cross-domain contracts it relies on: none written. The links to Accounting & financial reporting and to Capital planning are inside Finance & Investor Relations. The row "Product Teams, Revenue collection & billing operations: Billing data from each product's embedded billing" is realized by the Product Team's [`pricing-subscriptions-to-revenue-collection-billing-operations-billing-data`](../../../product-team/knowledge-catalog/contracts/pricing-subscriptions-to-revenue-collection-billing-operations-billing-data.md).

## Open questions

1. Settled: a receipt that cannot be attributed waits in a suspense account (Finance & Investor Relations 7; guarantee 5). *Settled for a wind-down* (P-38, draft): unmatched money waits 12 months, then is returned to the payer if known, otherwise handled as unclaimed-property law requires. Not settled: how long an unattributed receipt waits outside a wind-down, each state's own unclaimed-property law, including Delaware's (E-03), and whether the billing service provider's records count as Durion's (`bss-legal`), and whether it counts in the cash receipts.
2. What revenue by team and cash receipts contain, and when and how often they are supplied (entry, open questions 2, 4 and 5).
3. The interface between the billing service and the finance system (entry, open question 3): guarantee 1 says the revenue is passed on, not how.
4. The output "The collected revenue of a product" is *Proposed* shape; whether a Product Team may read it has no row behind it (entry, open question 6).
5. How this capability and billing operations ([`billing-operations`](billing-operations.md)) divide the charge and the collection is not stated in the sources.
