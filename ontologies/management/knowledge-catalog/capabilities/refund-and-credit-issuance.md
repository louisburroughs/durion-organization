---
id: mgmt:catalog/capability/refund-and-credit-issuance
status: accepted
steward: mgmt:role/billing-operations-specialist
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [mgmt:capability/refund-and-credit-issuance]
sources:
  - ontologies/management/domain-models/domain-map.md (Finance & Investor Relations, Revenue collection & billing operations; Decisions from review, "Who owns what Durion owes a customer after a contract is signed", "Which Product Team subdomain decides a service credit or refund for a customer?", "Is there a separate delegated limit for service credits and refunds?", "Where does Business Support's advice on service credits and refunds sit?")
  - ontologies/management/domain-models/context-map.md (section 1, Revenue collection & billing operations to Accounting & financial reporting; section 3, Product Teams and Revenue collection & billing operations, Customers, Billing service provider)
  - ontologies/management/domain-models/journey-map.md (Financial wind-down of a retired, sold or transferred product, stage 2; issue through central billing)
  - ontologies/product-team/domain-models/context-map.md (Customer success & accounts, service credits and refunds the team has decided)
  - ontologies/management/knowledge-catalog/glossary.md (Team pricing limit, Standard billing service, Finance system)
  - ontologies/management/domain-models/reviews/open-register-3/FINAL-SET.md (mgmt3-047, P-31, P-36, P-64)
  - ontologies/management/domain-models/reviews/open-register-4/FINAL-SET.md (P-03, P-17, pt4-056, C30)
  - mgmt:catalog/policy/books-kept-per-team-and-consolidated
  - mgmt:catalog/contract/central-revenue-collection
  - ontologies/management/knowledge-graph/graph.yaml (capability, roles and journeys)
  - ontologies/management/domain-models/decisions-steward-survey.md (Finance & Investor Relations 7)
---

# Refund and credit issuance

Issues the service credits and refunds decided in a Product Team's Customer success & accounts within the team pricing limit to the customer through central billing, and passes them to the books.

## Where it sits

Revenue collection & billing operations subdomain, Finance & Investor Relations domain, Management Team. (A subdomain says where the responsibility lives; it does not act.) The decision that a customer receives a credit or refund sits in the Product Team, in Customer success & accounts, by decision; this capability only issues what was decided. Business Support advises the Product Team: Contract support on what the contract obliges, Pricing, budgeting & expense advisory on the financial effect. The team pricing limit that credits and refunds fall under is set in Governance. The credit or refund is recorded against the team's revenue in Accounting & financial reporting ([Team and consolidated bookkeeping](team-and-consolidated-bookkeeping.md)). The customer and the billing service provider are external parties, reached through an anti-corruption layer.

## Roles

- Accountable: Billing operations specialist (`mgmt:role/billing-operations-specialist`).
- Contributing: Financial controller (recording of credits and refunds against the team's revenue).
- The Product Team's Customer success partner decides the credit or refund (Product Team graph); that role does not act in this capability.

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate. Mode: deterministic. Provider: in-house. Reason given in the graph: the decision is made in the Product Team; issuing it and posting it to the books is execution by rule.

## Starts when

A Product Team passes on a service credit or refund it has decided, to be issued through central billing (context map, Product Teams and Revenue collection & billing operations). In `mgmt:journey/product-financial-wind-down`, stage 2 ("Ending of billing and final credits or refunds"): the final credits or refunds for a product that is retired, sold or spun off are to be issued.

## Ends when

The credit or refund has been issued to the customer through central billing and passed on to be recorded against the team's revenue.

## Exceptions

Settled by a decision or a map:

- Nothing is issued that a Product Team has not decided: the decision sits in Customer success & accounts (Decisions from review).
- Issuing never weighs, approves or refuses the team's decision: an interface to a Product Team is never a routine approval gate (context-map design rule).
- There is no separate limit for credits and refunds: they fall under the team pricing limit (Decisions from review). Its value is The Board's P-31 (third open register, draft): a credit or refund up to one month's fees, measured as a 12-month total per customer (P-64), until Governance writes it into the limit. "One month's fees" is the customer's current recurring fee for one month on the day of the request, after any agreed discount and before sales taxes; for a yearly plan, one twelfth of the yearly fee for the current plan year, for the product the credit concerns only; one-off fees are left out (The Board, fourth open register, P-17, 11 December 2026, draft). The dollar cap still applies on top: the same dollar figure that caps one purchase a team makes alone (the lower of 10% of the team's yearly budget and half of P-39's board line, 2.5% of the company's annual operating budget) caps one customer's credits and refunds over 12 months, and the Management Team reviews it with each yearly budget (fourth open register, P-03). The dollar figure is set at the first operating budget.
- A chargeback is not a refund decided by a team; it is handled in payment dispute handling.
- Above the team pricing limit (Q-093; third open register, mgmt3-047): a credit or refund is issued only with Governance's recorded exception approving it, which comes with the team's decision from Customer success & accounts, never straight from Governance; without it nothing is issued (`pt.not-ready.above-limit-item-not-decided`).
- A refund "by rule" of an unused prepayment at a wind-down (The Board, P-36, draft, "needs evidence"): the unused part pro rata, with no minimum amount, to the original payment method within 30 days after the end date.

Not settled; each is an open question:

- A check against the team pricing limit while the limit has no value (`mgmt.undecided.credit-or-refund-above-pricing-limit`, narrowed).
- The billing provider does not confirm a refund, or a refund fails or is returned.
- How the credit or refund reaches the finance system, which is separate from the billing service.

## Rules it depends on

- Management domain map, Decisions from review, "Who owns what Durion owes a customer after a contract is signed", "Which Product Team subdomain decides a service credit or refund for a customer?" and "Is there a separate delegated limit for service credits and refunds?" Recorded; no catalog entry of their own.
- [The Management Team keeps the books, per team and consolidated](../policies/books-kept-per-team-and-consolidated.md) (Management Team, draft): revenue that belongs to a team is recorded in that team's books; a credit or refund is recorded against it.
- Context-map design rule: Product Teams are customers; interfaces to them are never routine approval gates.
- Financial fraud controls (`mgmt:capability/financial-fraud-controls`): the graph names their application to billing, refunds and credits. What they require of a refund is not recorded.

## Used by

- `mgmt:journey/product-financial-wind-down`, stage 2, "Ending of billing and final credits or refunds".
- Also, per the journey maps: the Management journey for issuing a credit or refund (stage 3, "Issue through central billing"), the resolution of a customer dispute (stage 5) and the Product Team journey `pt:journey/service-credit-or-refund`; not examined for this entry.

## Specification

[`../specifications/refund-and-credit-issuance.feature`](../specifications/refund-and-credit-issuance.feature)

## Contract

[`../contracts/refund-and-credit-issuance.md`](../contracts/refund-and-credit-issuance.md) (draft). No cross-domain contract was written: on the row "Service credits and refunds the team has decided, to be issued through central billing" the Product Team owns what is exposed, so the contract is the Product Team's to write; none exists yet.

## Personal data

A customer's identity and payment details are personal data where the customer is an individual. They are held in Revenue collection & billing operations (in the standard billing service) and are named here by kind only.

## Evidence

No outside evidence is in the RAG for this capability. Nothing in this entry states a rule of consumer, payment or tax law. See the run notes, evidence needed.

## Open questions

1. *Settled* (Q-093; third open register, mgmt3-047): above the limit, issued only with the recorded exception that comes with the team's decision. Still open: the limit's value until Governance writes P-31 into it, and the dollar figure, whose rule is now set (fourth open register, P-03 and P-17) and whose amount waits for the first operating budget. The narrowed code `mgmt.undecided.credit-or-refund-above-pricing-limit` retires once the Management Team sets the dollar cap (K-18; P-31), together with `pt.undecided.credit-or-refund-against-pricing-limit` and `bss.undecided.credit-or-refund-outside-pricing-limit`, with no replacement (fourth open register, C30 and pt4-056; parked in the Management domain map's open questions until then).
2. **Settled (Finance & Investor Relations 7, 7 December 2026):** at a wind-down, unused prepayments are refunded by rule under the retirement decision; discretionary credits stay with Customer success & accounts, or Product portfolio management once the team is gone; billing ends after the refunds. The refund by rule is computed pro rata, no minimum, paid within 30 days after the end date (P-36, draft). Still open: how a credit decided in Product portfolio management reaches here (no context-map row).
3. What a decided credit or refund carries when it is passed on (the customer, the amount, credit against future fees or refund of money paid), and whether a team's consensus or one role's decision stands behind it.
4. A refund the billing provider does not confirm, or that fails or is returned.
5. How a credit or refund reaches the finance system (the same gap as revenue by team: *subscription billing to cash*, stage 5), and how it enters the profit participation amount (profit participation calculation contract, open question 8).
6. Whether a settlement credit to a customer in a dispute falls under the team pricing limit or is a Management Team decision (gap in the customer dispute journey, stage 5).
7. What the customer is told, and where that sits.
8. Outside rules on refunds and on sales tax already collected on a refunded fee (US states involved, not listed; then Canada) have no source in the RAG.
