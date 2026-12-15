---
id: mgmt:catalog/capability/central-revenue-collection
status: accepted
steward: mgmt:role/billing-operations-specialist
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [mgmt:capability/central-revenue-collection]
sources:
  - ontologies/management/domain-models/domain-map.md (Finance & Investor Relations, Revenue collection & billing operations; Decisions from review, "Is the standard billing service part of the finance system?"; Responsibilities confirmed in review)
  - ontologies/management/domain-models/context-map.md (section 1, Revenue collection & billing operations to Accounting & financial reporting and to Capital planning; section 3, Customers, Billing service provider, Banks & lenders, Product Teams and Revenue collection & billing operations)
  - ontologies/management/domain-models/journey-map.md (Managing cash and releasing payment runs, stage 1; Billing subscriptions and collecting revenue, stages 3 and 5)
  - ontologies/product-team/domain-models/domain-map.md (Pricing & subscriptions)
  - ontologies/product-team/domain-models/context-map.md (Pricing & subscriptions, "billing data")
  - ontologies/management/knowledge-catalog/glossary.md (Cash receipts, Cash forecast, Cash plan, Finance system)
  - mgmt:catalog/policy/books-kept-per-team-and-consolidated
  - mgmt:catalog/contract/cash-flow-and-treasury-management
  - mgmt:catalog/contract/team-and-consolidated-bookkeeping
  - ontologies/management/knowledge-graph/graph.yaml (capability, roles and journeys)
  - ontologies/management/domain-models/decisions-steward-survey.md (Finance & Investor Relations 7)
  - ontologies/management/domain-models/reviews/open-register-3/FINAL-SET.md (P-38)
---

# Central revenue collection

Collects all product revenue centrally and attributes it to the team that earned it.

## Where it sits

Revenue collection & billing operations subdomain, Finance & Investor Relations domain, Management Team. (A subdomain says where the responsibility lives; it does not act.) Prices and plans are set by the Product Team (Pricing & subscriptions); the billing run itself is another capability of this subdomain (`mgmt:capability/billing-operations`); the revenue is recorded in the books in Accounting & financial reporting ([Team and consolidated bookkeeping](team-and-consolidated-bookkeeping.md)); the cash funds the cash plan in Capital planning ([Cash flow and treasury management](cash-flow-and-treasury-management.md)).

## Roles

- Accountable: Billing operations specialist (`mgmt:role/billing-operations-specialist`).
- Contributing: Financial controller (recording of revenue by team in the books); Treasurer (receipt of cash into the cash plan).

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate. Mode: deterministic. Provider: in-house. Reason given in the graph: receipts are collected and attributed to the earning team by product and subscription identifiers, which is a rule.

## Starts when

A customer's payment of a subscription fee is collected through the standard billing service: by card on file or by prepayment (domain map: customers pay by card on file or by prepayment, so there is no customer credit).

In `mgmt:journey/cash-and-payment-run-cycle`, stage 1 ("Update of the cash forecast"), it is used when a cash forecasting date arrives and the cash collected is needed for the forecast.

## Ends when

The revenue is attributed to the team that earned it and passed on as revenue by team to Accounting & financial reporting (context map: "Every product's revenue lands in its team's books"), and the collected cash is supplied as cash receipts to Capital planning (context map: "Collected cash funds the cash-flow plan").

## Exceptions

Settled by a map, a decision or a catalog entry:

- All revenue is collected centrally: a Product Team does not collect its own product's revenue (domain map, Revenue collection & billing operations; Product Team domain map, Pricing & subscriptions: "the Management Team collects revenue centrally").
- There is no customer credit; non-payment stops service. Stopping and resuming service is another capability of this subdomain (`mgmt:capability/non-payment-service-stop`), not this one.
- Sales tax is handled by the billing provider (domain map, Tax & statutory filings).
- Attributing revenue to a team changes nothing in the team's prices, plans or budget (context-map design rule: an interface to a Product Team is never a routine approval gate).

Not settled; each is an open question:

- How long a receipt that cannot be attributed waits in the suspense account outside a wind-down (that it waits there is settled: Finance & Investor Relations 7; at a wind-down it waits 12 months, P-38, draft).
- How refunds, service credits, chargebacks and sales tax collected reduce or stay out of what is attributed as a team's revenue.
- How collected revenue passes from the billing service to the finance system, which are separate systems (gap in *Billing subscriptions and collecting revenue*, stage 5).
- The billing provider or the bank has not reported or settled receipts.
- Revenue in a currency other than the US dollar (Canada, if customers are taken on there).

## Rules it depends on

- "Running billing through the standard billing service and collecting all revenue centrally" (Management domain map, Revenue collection & billing operations; Responsibilities confirmed in review). Recorded on the map; no catalog entry.
- [The Management Team keeps the books, per team and consolidated](../policies/books-kept-per-team-and-consolidated.md) (Management Team, draft): point 3, every product's revenue lands in its team's books; point 5, a service, not a gate.
- "Collected cash funds the cash-flow plan" (Management context map, Revenue collection & billing operations to Capital planning). Recorded on the map; no catalog entry.
- "Is the standard billing service part of the finance system?" (Management domain map, Decisions from review): no, it is separate; its configuration and data sit in Revenue collection & billing operations.
- Business Support's security and privacy policy for billing data (graph edge of the subdomain; Business Support, Data Management & Security). Not examined for this entry.

## Used by

- `mgmt:journey/cash-and-payment-run-cycle`, stage 1, "Update of the cash forecast".
- `mgmt:journey/subscription-billing-to-cash`, stage 3, "Central collection and attribution to the earning team".
- Also, per the graphs: `mgmt:journey/non-payment-stop-and-resume` (stage 5), `mgmt:journey/product-billing-setup` (stage 4), `mgmt:journey/period-close` (stage 1), `mgmt:journey/tax-obligation-in-new-jurisdiction` (stage 1) and a Technical Team journey; not examined for this entry.

## Specification

[`../specifications/central-revenue-collection.feature`](../specifications/central-revenue-collection.feature)

## Contract

[`../contracts/central-revenue-collection.md`](../contracts/central-revenue-collection.md) (draft). No cross-domain contract was written: the two links this capability feeds (to Accounting & financial reporting and to Capital planning) are inside Finance & Investor Relations, which may share a model; on the row "Product Teams, Revenue collection & billing operations: Billing data from each product's embedded billing" the Product Team owns what is exposed.

## Personal data

Revenue by team and cash receipts are not personal data by kind. A receipt identifies the customer who paid; where a customer is an individual that is personal data, held in the billing service (Revenue collection & billing operations) and flagged in the contract. Card details are handled by the billing service provider; nothing in this entry says they are held by Durion.

## Evidence

No outside evidence is in the RAG for this capability. Nothing in this entry states a legal, tax or accounting rule. See the run notes, evidence needed.

## Open questions

1. **Settled (Finance & Investor Relations 7, 7 December 2026):** a receipt that cannot be attributed to a team, or a late receipt for a product that has ended, waits in a suspense account and is in no team's revenue until attributed. *At a wind-down* (The Board, P-38, third open register, draft): unmatched money waits 12 months, then is returned to the payer if known, otherwise handled as unclaimed-property law requires. The 12 months "needs evidence": no source sets the period. Which state may claim: first the state of the payer's last known address; with no address, Delaware, where Durion is incorporated (US federal case law, `mgmt:rag/research-note-unclaimed-property-which-state-may-claim`, finding 1). With no address in Durion's records or the billing service provider's, the money is held for Delaware (The Board, unknown payer, 11 December 2026); Delaware's claim yields to any state that later proves the payer's last known address from Durion's or the billing service provider's records (*Texas v. New Jersey*; *Delaware v. New York*). Nothing is reported or remitted until Delaware's own law is researched. Each state's own law, and which kind of unclaimed property suspense money counts as, are not researched (E-03). Outside a wind-down, how long it waits is not stated.
2. What "revenue by team" contains: whether refunds, service credits, chargebacks and sales tax collected are taken out before attribution, and when revenue counts as earned. The revenue recognition policy sits in `mgmt:capability/accounting-policy-maintenance` and is not defined.
3. How revenue passes from the billing service to the finance system: no capability covers that interface (journey map gap).
4. What "cash receipts" contains and when it is supplied (as collected, or as settled into the corporation's bank account), and how it is matched to the bank's receipts.
5. How often revenue by team and cash receipts are passed on. The journeys name a billing date, a forecasting date and the period close; no source gives a frequency.
6. Whether a Product Team sees the revenue collected for its product directly from here. The only row out to the team from this subdomain carries the status of service stopped or resumed; Business Support explains each team's numbers from the books.
7. Outside rules on collected revenue (revenue recognition, card-data security, sales tax on what is collected; US federal and state, then Canada) have no source in the RAG.
