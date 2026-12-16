---
id: mgmt:catalog/contract/refund-and-credit-issuance
status: accepted
steward: mgmt:role/billing-operations-specialist
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: mgmt:capability/refund-and-credit-issuance
graph_nodes: [mgmt:capability/refund-and-credit-issuance]
sources:
  - mgmt:catalog/capability/refund-and-credit-issuance
  - mgmt:catalog/specification/refund-and-credit-issuance
  - mgmt:catalog/policy/books-kept-per-team-and-consolidated
  - mgmt:catalog/contract/team-and-consolidated-bookkeeping
  - mgmt:catalog/contract/billing-service-configuration
  - ontologies/management/domain-models/domain-map.md
  - ontologies/management/domain-models/context-map.md
  - ontologies/management/domain-models/journey-map.md
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/management/knowledge-graph/graph.yaml
  - ontologies/management/domain-models/decisions-steward-survey.md (Finance & Investor Relations 7)
  - ontologies/management/domain-models/reviews/open-register-3/FINAL-SET.md (mgmt3-047, pt3-025, P-31, P-64, R-31)
  - ontologies/management/domain-models/reviews/open-register-4/FINAL-SET.md (P-03, P-17, pt4-056, C30)
---

# Refund and credit issuance: capability contract

Promises a Product Team that a service credit or refund it has decided within the team pricing limit is issued to the customer through central billing as decided, never weighed again, and promises Accounting & financial reporting that every credit or refund issued is passed on to be recorded against the team's revenue. Nothing is issued that no team decided. Written for `mgmt:journey/product-financial-wind-down`, stage 2. The grouping of inputs and outputs is *Proposed*.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The decided credit or refund | That a team has decided a service credit or refund for a customer, and what it is (context map: "Service credits and refunds the team has decided, to be issued through central billing"). An input fact, not a request that is approved. Open: what it carries (entry, open question 3) | Customer success & accounts (Product Team) | yes where the customer is an individual (held in Revenue collection & billing operations) | always |
| The retirement decision | At a product's wind-down: that the product is retired, sold or spun off, under which unused prepayments are refunded by rule (Finance & Investor Relations 7) | Product portfolio management (Strategy & Governance) | no | in a wind-down |
| A discretionary credit once the team is gone | A credit decided at a wind-down by Product portfolio management in place of a team that no longer exists (Finance & Investor Relations 7) | Product portfolio management (Strategy & Governance) | yes where the customer is an individual | in a wind-down, when the team is gone |
| The team pricing limit | The delegated limit credits and refunds fall under (Management glossary, "Team pricing limit") | Governance; published by Business Support in the service catalog. Its value is The Board's P-31 (third open register, recommended option, draft: credit or refund up to one month's fees, measured as a 12-month total per customer under P-64) until Governance writes it into the limit. A credit that concerns several products is split by product, as the team states in its request, and each part is tested against that product's current monthly fee; the dollar cap applies to the whole credit (The Board, P-18, fifth open register, 11 December 2026, draft); issuance only checks that a decision above it carries the recorded exception (guarantee 8) | no | when the decision is above the limit |
| The recorded above-limit exception | Governance's recorded decision on a credit or refund above the team pricing limit (approved, or declined with reasons; `price-exception-decided`), recorded by `mgmt:capability/above-limit-price-decision` and consumed by the team's `approve-credit-or-refund-decision`. It comes **with** the decided credit or refund, on the existing Product Team contract, never straight from Governance (Q-093; third open register, mgmt3-047 and pt3-025) | Customer success & accounts (Product Team), with the decision | no | when the decided credit or refund is above the team pricing limit |
| The billing provider's confirmation | That the credit or refund has been carried out in the standard billing service (context map, Billing service provider: two-way) | Billing service provider (external party, through an anti-corruption layer) | as the decided credit or refund | before a credit or refund is treated as issued |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The credit or refund | The credit against fees or the money returned (context map, Customers: "Invoices, payments") | Customers (external party); Billing service provider (external party), which carries it out | yes where the customer is an individual |
| The credit or refund, for recording | That it was issued, for which team and how much (context map, Revenue collection & billing operations to Accounting & financial reporting: "Revenue by team") | Accounting & financial reporting (same domain) | no: by team, not by customer. Open: whether the customer is named |
| *Proposed.* That the credit or refund was issued | What became of the team's decision. *Proposed:* shape only; no row carries it back | Customer success & accounts (Product Team) | as the decided credit or refund |
| The refunds issued at a wind-down | That every unused prepayment has been refunded, so billing may end (Finance & Investor Relations 7) | Billing service configuration (same subdomain) | no |

## Preconditions

1. A Product Team has decided the credit or refund in Customer success & accounts (`pt:capability/service-credit-and-refund-decisions`; "A credit or refund a Product Team has decided is issued through central billing", first Given).
2. The team has passed the decision on to be issued (same scenario, second Given).
3. For recording: the credit or refund has been issued ("An issued credit or refund is passed to the books", Given).
4. At a wind-down, in place of 1 and 2: for a refund of an unused prepayment, the retirement decision has been received; for a discretionary credit, Customer success & accounts has decided it, or Product portfolio management once the team is gone (Finance & Investor Relations 7).
5. For a credit or refund above the team pricing limit: Governance's recorded exception, approving it, comes with the decided credit or refund ("A credit or refund above the team pricing limit is issued only with the recorded exception"; Q-093; third open register, mgmt3-047).

## Guarantees

1. A credit or refund a Product Team has decided within the team pricing limit and passed on is issued to the customer through central billing ("A credit or refund a Product Team has decided is issued through central billing").
2. Every credit or refund issued is passed on to be recorded against the revenue of the team that decided it ("An issued credit or refund is passed to the books").
3. Nothing is issued that no Product Team has decided ("Nothing is issued that a Product Team has not decided").
4. The team's decision is issued as decided and is not approved, changed or refused here ("Issuing does not reopen the team's decision").
5. No separate limit is applied to credits and refunds: they fall under the team pricing limit (Decisions from review; no scenario, because the limit has no value).
6. At a product's wind-down, unused prepayments are refunded by rule under the retirement decision, with no case decision; a discretionary credit is issued only as Customer success & accounts, or Product portfolio management once the team is gone, has decided it ("Unused prepayments are refunded by rule at a wind-down"; Finance & Investor Relations 7). The rule (The Board, P-36, third open register, draft, "needs evidence"): the unused part pro rata with no minimum amount, to the original payment method, within 30 days after the end date ("An unused prepayment is refunded pro rata within 30 days of the end date").
7. Billing for a wound-down product ends only after these refunds are issued; the refunds issued are passed to billing service configuration (Finance & Investor Relations 7).
8. A credit or refund above the team pricing limit is issued only with Governance's recorded exception approving it, which comes with the team's decision; issuance does not weigh the exception, and takes no decision from Governance by any other route ("A credit or refund above the team pricing limit is issued only with the recorded exception"; Q-093; mgmt3-047; pt3-025).

## Error behaviour

Codes marked *new* are proposed in this run's notes and are not in `errors.md` yet. No scenario covers the `undecided`, `not-found` and `provider-unavailable` ones.

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| A credit or refund is to be issued and no Product Team has decided it or passed it on | `mgmt.not-ready.credit-or-refund-not-decided` (*new*) | Nothing is issued (guarantee 3) | The Product Team decides it in Customer success & accounts and passes it on |
| The capability is asked to decide, change or refuse a credit or refund | `mgmt.not-permitted.credit-or-refund-decision-sits-in-product-team` (*new*) | Nothing is decided here (guarantee 4) | Takes it to the Product Team's Customer success & accounts |
| A separate limit for credits and refunds is asked for | `mgmt.declined.no-separate-limit-for-credits-and-refunds` | None is applied (guarantee 5) | Uses the team pricing limit |
| The decided credit or refund is above the team pricing limit and no recorded exception approving it comes with it | `pt.not-ready.above-limit-item-not-decided` (raised on both sides; third open register, mgmt3-047) | Nothing is issued (guarantee 8) | The team asks Governance for a decision (`request-above-limit-credit-or-refund`), then passes the credit or refund on again with the recorded exception |
| *Proposed.* A check against the team pricing limit is asked for and the limit has no value | `mgmt.undecided.credit-or-refund-above-pricing-limit` (narrowed to "the limit has no value", mgmt3-047, until mgmt3-075; retires once the Management Team sets the dollar cap (K-18; P-31), with the Product Team and Business Support codes and no replacement: fourth open register, C30, pt4-056. The rule for the cap is set (fourth register P-03, P-17); its dollar figure waits for the first operating budget) | Nothing is treated as within or outside a limit by assumption | Stops and raises the open question (entry, open question 1) |
| A final refund of an unused prepayment is to be issued and the retirement decision has not been received, or a discretionary credit at a wind-down has no decision from Customer success & accounts or Product portfolio management | `mgmt.not-ready.retirement-decision-not-received` | Nothing is issued (guarantee 6) | Waits for the retirement decision, or takes the credit to the subdomain that decides it |
| *Proposed.* The billing provider has not confirmed the credit or refund | `mgmt.provider-unavailable.credit-or-refund-not-confirmed` (*new*) | It is not treated as issued and nothing is passed on for recording | Asks the provider again; Open (entry, open question 4) |
| *Proposed.* A refund fails or is returned | `mgmt.undecided.refund-failed-or-returned` (*new*) | Nothing is corrected by assumption | Stops and raises the open question (entry, open question 4) |
| *Proposed.* The credit or refund is to reach the finance system and no capability or rule covers that interface | `mgmt.undecided.billing-to-finance-system-interface-not-defined` | It is passed on for recording; how it reaches the finance system is not assumed | Stops and raises the open question (entry, open question 5) |
| *Proposed.* A credit or refund is asked about and none is held | `mgmt.not-found.credit-or-refund-not-found` (*new*) | Nothing is returned | Checks whether the team passed its decision on |

## Rules enforced

- Management domain map, Decisions from review, "Who owns what Durion owes a customer after a contract is signed" and "Which Product Team subdomain decides a service credit or refund for a customer?" (no catalog entry): preconditions 1 and 2, guarantees 1, 3 and 4.
- Management domain map, Decisions from review, "Is there a separate delegated limit for service credits and refunds?" (no catalog entry): guarantee 5.
- `mgmt:catalog/policy/books-kept-per-team-and-consolidated`: guarantee 2.
- Context-map design rule (an interface to a Product Team is never a routine approval gate): guarantee 4.

## Related capabilities

Edges to other capabilities of the journey *Financial wind-down of a retired, sold or transferred product* (`mgmt:journey/product-financial-wind-down`).

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| Product sale and spin-off (`mgmt:capability/product-sale-and-spin-off`) | precedes | Refund and credit issuance | Order only: stage 1 before stage 2 |
| Billing service configuration (`mgmt:capability/billing-service-configuration`) | requires | Refund and credit issuance | Billing ends only after the refunds are issued (Finance & Investor Relations 7) |
| Refund and credit issuance | requires | Product succession and retirement (`mgmt:capability/product-succession-and-retirement`) | For the refunds of unused prepayments only: they are made under the retirement decision (precondition 4; Finance & Investor Relations 7) |
| Refund and credit issuance | requires | Service credit and refund decisions (`pt:capability/service-credit-and-refund-decisions`) | Nothing is issued that a Product Team has not decided (precondition 1) |
| Refund and credit issuance | parallel_with | Product retirement execution (`pt:capability/product-retirement-execution`) | Same stage; no source makes one wait for the other |
| Refund and credit issuance | precedes | Period close (`mgmt:capability/period-close`) | Order only: stage 2 before stage 5; the credits and refunds issued are in the books the close makes final |

The capability that makes precondition 1 true, the Product Team's *Service credit and refund decisions*, is not a stage of this journey (entry, open question 2).

## Links

- Capability entry: [`../capabilities/refund-and-credit-issuance.md`](../capabilities/refund-and-credit-issuance.md)
- Specification: [`../specifications/refund-and-credit-issuance.feature`](../specifications/refund-and-credit-issuance.feature)
- Rules: [`../policies/books-kept-per-team-and-consolidated.md`](../policies/books-kept-per-team-and-consolidated.md)
- Decisions: Management domain map, Decisions from review, "Who owns what Durion owes a customer after a contract is signed (the register of signed contracts, promised service levels, service credits and refunds)?"; "Which Product Team subdomain decides a service credit or refund for a customer?"; "Is there a separate delegated limit for service credits and refunds?"; "Where does Business Support's advice on service credits and refunds sit?"
- Cross-domain contracts it relies on: `pt:catalog/contract/customer-success-accounts-to-revenue-collection-billing-operations-service-credits-and-refunds-decided` (the Product Team's, which owns what is exposed), on the row "Product Teams, Revenue collection & billing operations: Service credits and refunds the team has decided, to be issued through central billing"; its event `pt:event/service-credit-and-refund-decisions/decided-credit-or-refund` is consumed by `issue-credit-or-refund` (open register 2, Confirmation 23).

## Open questions

1. *Settled* (Q-093; third open register, mgmt3-047, 10 December 2026): above the team pricing limit, a credit or refund is issued only with Governance's recorded exception, which comes with the team's decision (precondition 5, guarantee 8); without it, `pt.not-ready.above-limit-item-not-decided`. `mgmt.undecided.credit-or-refund-above-pricing-limit` is narrowed to "the limit has no value". The Board set the value in P-31 (credit or refund up to one month's fees, draft; P-64 measures it as a 12-month total per customer); once Governance writes it into the limit, the narrowed code can retire. Who decides above the limit is the CEO, the Corporate secretary recording the exception (R-31); that is Governance's side.
2. Settled: who decides the final credits or refunds at a wind-down (Finance & Investor Relations 7; guarantee 6). Not settled: how a decision reaches here from Product portfolio management, which has no context-map row to Revenue collection & billing operations. *Settled* (P-36, draft): a refund by rule is the unused part pro rata, no minimum, to the original payment method within 30 days after the end date; the evidence behind the figure is not yet in the RAG.
3. What the decided credit or refund carries (entry, open question 3).
4. A refund the provider does not confirm, or that fails or is returned (entry, open question 4).
5. The interface to the finance system (entry, open question 5).
6. The output "That the credit or refund was issued" is *Proposed* shape with no row behind it.
