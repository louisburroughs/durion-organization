---
id: mgmt:catalog/contract/payment-dispute-handling
status: accepted
steward: mgmt:role/billing-operations-specialist
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: mgmt:capability/payment-dispute-handling
graph_nodes: [mgmt:capability/payment-dispute-handling]
sources:
  - mgmt:catalog/capability/payment-dispute-handling
  - mgmt:catalog/specification/payment-dispute-handling
  - mgmt:catalog/policy/disputes-and-claims-handled-in-disputes-claims
  - mgmt:catalog/policy/books-kept-per-team-and-consolidated
  - mgmt:catalog/policy/billing-and-collection-through-the-standard-billing-service
  - mgmt:catalog/contract/billing-provider-management
  - mgmt:catalog/contract/lawsuit-and-claim-intake
  - mgmt:catalog/contract/revenue-collection-billing-operations-to-disputes-claims-chargebacks-the-billing-provider-hands-back
  - pt:catalog/contract/customer-dispute-referral
  - ontologies/management/domain-models/domain-map.md
  - ontologies/management/domain-models/context-map.md
  - ontologies/management/domain-models/journey-map.md
  - ontologies/product-team/domain-models/journey-map.md
  - ontologies/management/knowledge-graph/graph.yaml
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Go-to-Market 16)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Go-to-Market 17)
  - ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (pt2-034)
  - ontologies/management/domain-models/reviews/open-register-3/FINAL-SET.md (R-38)
---

# Payment dispute handling: capability contract

Promises the corporation that a card chargeback or payment dispute raised through the billing provider is handled as routine in Revenue collection & billing operations until, and only until, the billing provider hands it back to Durion; that a handed-back chargeback goes to Disputes & claims with its evidence; and that the outcome reaches the books without anything in them being changed here. The grouping of inputs and outputs is *Proposed*; the limits on routine handling are not set (entry, open question 3).

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| A chargeback or payment dispute | That the billing provider reports one on a customer's payment | Billing service provider (external party, through Revenue collection & billing operations' anti-corruption layer) | yes, where the customer is an individual | always |
| The facts of the customer's account and service | The evidence for the response | Sales & customer contracts (Product Team), by its evidence-supply step drawn from the contract register (Go-to-Market 16), the operation `hand-over-chargeback-evidence` of `pt:capability/customer-contract-register`, on the existing two-way row "Requests for chargeback evidence; the evidence back" (Management and Product Team context maps; second open register, pt2-034). The Product Team's Account executive (`pt:role/account-executive`) supplies it (R-38) | yes, may name the customer or a contact | for a response |
| That the billing provider hands the chargeback back | The hand-back that makes it a legal claim | Billing service provider | yes, as above | for a hand-over to Disputes & claims |
| The provider's decision on the chargeback | Won or accepted | Billing service provider | yes, as above | to record the outcome |
| *Proposed.* A role holder's approval of a large chargeback or of a hand-over | The approval the graph's mode reason names | Billing operations specialist | no | Open: the limits are not set; whether a hand-over needs it is open (entry, open questions 3 and 4) |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The request for evidence | That a chargeback needs the facts of the customer's account and service | Sales & customer contracts (Product Team; Go-to-Market 16), on the existing two-way row "Requests for chargeback evidence; the evidence back" (pt2-034) | yes |
| The response to the chargeback | The evidence put forward | Billing service provider | yes |
| The record of the payment dispute and its outcome | Which chargeback, its evidence, and won or accepted (*Proposed:* shape) | Revenue collection & billing operations (kept) | yes |
| Reversed revenue and dispute costs | What the outcome means for the books | Accounting & financial reporting (same domain). *Proposed:* Open: what is passed (entry, open question 5) | no |
| A chargeback handed back, with its evidence | The legal claim | Disputes & claims, recorded through Lawsuit and claim intake on the hand-back alone (Go-to-Market 17; cross-domain contract, this row) | yes |

## Preconditions

1. The billing provider has reported the chargeback or payment dispute (journey `mgmt:journey/card-chargeback`, trigger; scenario "A routine chargeback is answered through the billing provider and its outcome recorded").
2. For a response: the Product Team concerned has supplied the facts of the customer's account and service (same scenario), asked for and returned on the existing two-way row between Sales & customer contracts and Revenue collection & billing operations (pt2-034).
3. For a hand-over to Disputes & claims: the billing provider has handed the chargeback back to Durion (Decisions from review; policy, point 4; scenarios "A chargeback the billing provider has not handed back stays here" and "A chargeback handed back by the billing provider goes to Disputes & claims as a legal claim").
4. For recording the outcome: the billing provider has decided the chargeback, won or accepted ("The outcome reaches the books, which are not changed here").
5. *Proposed.* For a chargeback above the set limits: a role holder has approved its handling (graph mode reason). Open: no limit is set (entry, open question 3).

## Guarantees

1. A chargeback not handed back stays in Revenue collection & billing operations and is not handed to Disputes & claims ("A chargeback the billing provider has not handed back stays here").
2. A chargeback the billing provider hands back is handed to Disputes & claims with the evidence gathered for it, and is no longer handled as routine here ("A chargeback handed back by the billing provider goes to Disputes & claims as a legal claim"). Lawsuit and claim intake records it as a claim on the hand-back alone (Go-to-Market 17).
3. The response to a routine chargeback goes through the billing provider, and its outcome is recorded here ("A routine chargeback is answered through the billing provider and its outcome recorded").
4. Reversed revenue and dispute costs are passed to Accounting & financial reporting; nothing in the books is changed here ("The outcome reaches the books, which are not changed here"; books policy).
5. No service credit or refund is issued for a chargeback ("A chargeback is not issued as a refund"; [Refund and credit issuance](../capabilities/refund-and-credit-issuance.md), Exceptions).
6. Asking a Product Team for evidence is a request for facts, never an approval gate on the team (context-map design rule; "Chargeback evidence is asked of Sales & customer contracts").
7. Evidence for a response is asked of Sales & customer contracts, drawn from the contract register ("Chargeback evidence is asked of Sales & customer contracts"; Go-to-Market 16).

## Error behaviour

All codes are in `errors.md`. No scenario covers the `undecided` and `provider-unavailable` ones.

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| A chargeback is to be handed to Disputes & claims and the billing provider has not handed it back | `mgmt.declined.chargeback-not-handed-back` | It stays here (guarantee 1) | Keeps handling it as routine |
| *Proposed.* A chargeback is read, answered, recorded or handed over and none exists | `mgmt.not-found.payment-dispute-not-found` | Nothing is returned or changed | Starts from the provider's report |
| A response is to be made and the Product Team's facts have not been supplied | `mgmt.not-ready.chargeback-evidence-not-supplied` | No response is made up without them | Asks the Product Team again; what follows a deadline is open |
| *Proposed.* It must be settled whether a chargeback is within the set limits, and none is set | `mgmt.undecided.payment-dispute-limits-not-set` | Nothing is treated as within limits by assumption | Stops and raises the open question (entry, open question 3) |
| *Proposed.* The billing provider has not answered | `mgmt.provider-unavailable.billing-provider-not-answered` | No outcome is recorded; the matter stays raised | Asks the provider again |
| *Proposed.* It must be settled what customer data may go to the billing provider in a response | `mgmt.undecided.customer-data-shared-with-billing-provider` | Nothing beyond what is settled is shared | Stops and raises the open question |
| *Proposed.* It must be settled what customer data the hand-over to Disputes & claims may carry | `mgmt.undecided.customer-data-in-chargeback-handover` | Nothing beyond what is settled is handed over | Stops and raises the open question |
| *Proposed.* The outcome is to be passed to the books and what is passed, or whether the team's revenue is reduced, is not defined | `mgmt.undecided.revenue-by-team-content-not-defined` | Nothing is netted by assumption (guarantee 4) | Stops and raises the open question (entry, open question 5) |

## Rules enforced

- `mgmt:catalog/policy/disputes-and-claims-handled-in-disputes-claims`, point 4: preconditions 3, guarantees 1 and 2.
- `mgmt:catalog/policy/books-kept-per-team-and-consolidated`: guarantee 4.
- `mgmt:catalog/policy/billing-and-collection-through-the-standard-billing-service`: the response and outcome go through the standard billing service and its provider (guarantee 3).
- Management domain map, Decisions from review, "When does a card chargeback become a legal claim?" and "Where do card chargebacks end and disputes begin ...?": precondition 3, guarantees 1 and 2.
- Context-map design rule, Product Teams are customers: guarantee 6.

## Related capabilities

Edges to other capabilities of the journey *Referring a customer contract dispute* (`pt:journey/customer-dispute-referral`).

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| Payment dispute handling | triggers | Escalated chargeback takeover (`mgmt:capability/escalated-chargeback-takeover`) | The hand-back by the billing provider, passed on under guarantee 2, starts the takeover in Disputes & claims (context-map row "A chargeback handed back becomes a legal claim") |
| Customer dispute referral (`pt:capability/customer-dispute-referral`) | precedes | Payment dispute handling | Order only: stage 1 before stage 2; a matter recognized as a card chargeback is left here (`pt:catalog/contract/customer-dispute-referral`, guarantee 3) |

Outside this journey, in `mgmt:journey/card-chargeback`: Payment dispute handling precedes Team and consolidated bookkeeping (stage 3 before stage 5). Reported for that journey's run.

## Links

- Capability entry: [`../capabilities/payment-dispute-handling.md`](../capabilities/payment-dispute-handling.md)
- Specification: [`../specifications/payment-dispute-handling.feature`](../specifications/payment-dispute-handling.feature)
- Rules: [`../policies/disputes-and-claims-handled-in-disputes-claims.md`](../policies/disputes-and-claims-handled-in-disputes-claims.md), [`../policies/books-kept-per-team-and-consolidated.md`](../policies/books-kept-per-team-and-consolidated.md), [`../policies/billing-and-collection-through-the-standard-billing-service.md`](../policies/billing-and-collection-through-the-standard-billing-service.md)
- Decisions: Management domain map, Decisions from review, "Where do card chargebacks end and disputes begin ...?", "When does a card chargeback become a legal claim?", "How is a capability's degree of automation recorded?"
- Cross-domain contracts: [`revenue-collection-billing-operations-to-disputes-claims-chargebacks-the-billing-provider-hands-back.md`](revenue-collection-billing-operations-to-disputes-claims-chargebacks-the-billing-provider-hands-back.md) (draft). The request for evidence and the evidence back travel on the existing two-way row "Requests for chargeback evidence; the evidence back" (Management context map, Product Teams to Revenue collection & billing operations; Product Team context map, Sales & customer contracts); no cross-domain contract is written for it yet.

## Open questions

1. *Settled* (Go-to-Market 17): Lawsuit and claim intake receives the hand-back and records the claim on the hand-back alone (entry, open question 1).
2. *Settled* (Go-to-Market 16; FINAL-SET pt-057; second open register, pt2-034): evidence comes from Sales & customer contracts, and the request and the evidence travel on the existing two-way row; `mgmt.undecided.chargeback-evidence-route` is no longer used here. *Answered* (The Board, R-38, third open register item pt3-078, 10 December 2026): the Product Team's Account executive (`pt:role/account-executive`) supplies it.
3. The set limits and what is large (entry, open question 3).
4. Whether the hand-over needs a role holder's approval (entry, open question 4).
5. What is passed to the books (entry, open question 5).
6. Whether the team and the customer are told (entry, open questions 6 and 7).
7. Deadlines (entry, open question 8).
