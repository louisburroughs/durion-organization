---
id: mgmt:catalog/policy/non-payment-stops-service-in-central-billing
status: accepted
steward: mgmt:role/billing-operations-specialist
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5a (policies and invariants)"
supersedes:
graph_nodes: [mgmt:capability/non-payment-service-stop, mgmt:capability/overdue-payment-follow-up, mgmt:subdomain/revenue-collection-billing-operations]
rule_kind: application-policy
sources:
  - ontologies/management/domain-models/domain-map.md
  - ontologies/management/domain-models/context-map.md
  - ontologies/product-team/domain-models/context-map.md
  - mgmt:catalog/policy/billing-and-collection-through-the-standard-billing-service
  - pt:catalog/policy/subscription-fees-by-card-on-file-or-prepayment
  - ontologies/management/domain-models/reviews/open-register-3/FINAL-SET.md (P-33, P-34)
---

# Non-payment stops service, and Revenue collection & billing operations stops, resumes and tells the customer

The Management Team's side of what happens when a subscription fee is not paid. The Product Team's side is in its own catalog ([subscription fees by card on file or prepayment](../../../product-team/knowledge-catalog/policies/subscription-fees-by-card-on-file-or-prepayment.md)); it is not restated here.

1. **Not case by case.** Non-payment stops service. What happens on non-payment is not a case-by-case decision, and there is no customer credit to fall back on.[^1]
2. **Where it sits.** Stopping and resuming service for non-payment sit in Revenue collection & billing operations (Finance & Investor Relations, Management Team). The process is mostly automated. The product's billing integration applies the stop or resumption automatically and reports back.[^2]
3. **The customer is told here.** Telling the customer that service has stopped or resumed is done in the same subdomain, mostly in-app.[^2]
4. **The Product Team sees, and does not act.** The Product Team does not act on non-payment, but can see what has happened to its customers. The status of service stopped or resumed for non-payment goes out to the team, where it lands in Customer support.[^3]
5. **A pending resumption becomes an incident after 4 hours** (draft). When a customer has paid and a stopped service has not resumed, it counts as an incident for Revenue collection & billing operations 4 hours after the payment is confirmed.[^4]
6. **A stopped subscription ends after 90 days** (draft). A subscription that stays stopped ends 90 days after the stop. The customer is reminded in-app and by email at 30 and at 60 days. When it ends, Customer success in the Product Team off-boards the customer.[^4]

Points 5 and 6 are figures The Board accepted as the recommended option of `mgmt-finance-investor-relations`, marked "needs evidence": no law or practice source for them is in the RAG yet.

## Classification

`application-policy`: a choice recorded in the domain maps and confirmed in review, which a later decision could change. It states no law.

## What this entry does not say

- How many times, and when, a failed payment is retried before service stops (gap in `mgmt:journey/non-payment-stop-and-resume`, stage 2).
- What a stop withholds from the customer, and what the notice to the customer says.
- Any law on stopping a service, on notice to a customer or on retrying a card payment (US federal and the customers' states, which are not listed; then Canada). None is in the RAG.

[^1]: `ontologies/management/domain-models/domain-map.md`, Decisions from review, "Who decides customer credit and what happens on non-payment?".
[^2]: Same table, "Who stops and resumes service on non-payment, and who tells the customer?"; Finance & Investor Relations, Revenue collection & billing operations row; `ontologies/management/domain-models/decisions-steward-survey.md`, Finance & Investor Relations 5.
[^3]: Same row; `ontologies/management/domain-models/context-map.md`, section 3, "Product Teams | Revenue collection & billing operations | Status of service stopped or resumed for non-payment, for the team to see | Out to the team"; `ontologies/product-team/domain-models/context-map.md`, "Customer support | Status of service stopped or resumed for non-payment, for the team to see | Into the Product Team".
[^4]: `ontologies/management/domain-models/reviews/open-register-3/FINAL-SET.md`, section 4, P-33 and P-34 (item mgmt3-077; The Board, 10 December 2026); Management `decisions-steward-survey.md`, Finance & Investor Relations 6 (the period and the time are policy content).
