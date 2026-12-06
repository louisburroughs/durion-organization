---
id: pt:catalog/contract/billing-integration-operation
status: draft
steward: TBD
version: 0.1.0
supersedes:
contract_kind: capability
capability: pt:capability/billing-integration-operation
graph_nodes: [pt:capability/billing-integration-operation]
sources:
  - pt:catalog/capability/billing-integration-operation
  - pt:catalog/specification/billing-integration-operation
  - ontologies/product-team/domain-models/domain-map.md
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/product-team/domain-models/journey-map.md
  - ontologies/management/domain-models/context-map.md
  - ontologies/management/domain-models/journey-map.md
  - ontologies/product-team/knowledge-graph/graph.yaml
---

# Billing integration operation: capability contract

Promises a Product Team, and Revenue collection & billing operations which collects its revenue, that a subscription activated in the product is put in place in the standard billing service through the embedded integration, that the integration changes only on the accountable role's approval, and that it collects no revenue and stops nobody's service. Written for `pt:journey/lead-to-signed-contract`, stage 7 ("Activation of the subscription"); the capability's other journeys were read for inputs and triggers only. The capability sits in **DevOps** (`pt:subdomain/devops`). It is a draft of a candidate capability; all roles named are candidates, and the grouping of inputs and outputs is *Proposed*.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The standard billing integration | The component that embeds the standard billing service in a product | Reusable frameworks & components, Technical Team (graph edge; the context-map row ends in Product engineering) | no | always |
| The subscription order | That a customer is to have a subscription on a plan and price the team has set | Pricing & subscriptions; Subscription order handling (graph edge). Open: no context-map row carries it (open question 3) | Open: yes where the customer or the person paying is an individual; which facts pass is not recorded (open question 4). Held in Pricing & subscriptions and in the standard billing service | when a subscription is activated |
| A drafted change to the integration | What is to change in how the product is connected to the standard billing service | DevOps; Product engineer | no | when the integration is to change |
| The approval of the change | That the accountable role approves or declines the drafted change | Delivery engineer | no | always, before a change takes effect |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The subscription in place in the standard billing service | That the customer's subscription exists there, on the plan ordered | Pricing & subscriptions; Revenue collection & billing operations, Management Team (`mgmt:journey/subscription-billing-to-cash`, stage 1) | Open, as for the subscription order |
| Billing data from the product's embedded billing | What Revenue collection & billing operations collects revenue from | Revenue collection & billing operations, Management Team. The context-map row starts in Pricing & subscriptions (open question 3) | Open (open question 4) |
| Whether the integration is embedded and running | A fact about the product | DevOps; the Delivery engineer | no |

## Preconditions

1. The standard billing service is embedded in the product and the integration is running (specification, scenario "A new customer's subscription is put in place in the standard billing service"; made true by this capability at `pt:journey/production-environment-establishment`, stage 5).
2. To put a subscription in place: a subscription order for the customer has come from Subscription order handling (same scenario; graph edge to Pricing & subscriptions; made true by `pt:capability/subscription-order-handling`).
3. Before a change takes effect: the Delivery engineer has approved it (scenario "A change to the integration takes effect only once the Delivery engineer has approved it"; rests on the candidate secondary mode and its reason in the graph).

## Guarantees

1. A subscription that is activated is in place in the standard billing service, and billing data from the product's embedded billing is available to Revenue collection & billing operations (scenario "A new customer's subscription is put in place in the standard billing service").
2. Fees are billed through the standard billing service only; the product and the Product Team's roles collect no revenue (scenario "The integration bills through the standard billing service and collects nothing itself"; domain map, Pricing & subscriptions).
3. No role of the Product Team stops or resumes a customer's service for non-payment through this capability, and no service credit or refund is issued by it (scenario "No role of the Product Team stops or resumes service for non-payment"; Decisions from review).
4. A drafted change is never carried by the integration before the Delivery engineer has approved it; a declined change does not stand and the integration bills as before (scenario "A change to the integration takes effect only once the Delivery engineer has approved it").

It promises nothing about what happens when the standard billing service cannot be reached, about which configuration is the team's and which is central billing's, or about what data on a customer's means of payment the product holds (open questions 1, 2 and 4).

## Error behaviour

Codes are proposed in the notes for the team's `contracts/errors.md`. No scenario covers the `undecided` or `provider-unavailable` rows.

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| A subscription is to be put in place and the standard billing service is not embedded or the integration is not running (precondition 1) | `pt.not-ready.billing-integration-not-running` | No subscription is recorded as in place | Have the integration embedded or restored, then start again |
| A subscription is to be put in place and no subscription order has come from Subscription order handling (precondition 2) | `pt.not-ready.subscription-order-not-received` | No subscription is put in place | Have the order placed in Pricing & subscriptions |
| The standard billing service cannot be reached, or does not confirm the subscription | `pt.provider-unavailable.standard-billing-service-not-reachable` | No subscription is recorded as in place (guarantee 1 is not met). Open: whether the customer is served meanwhile (open question 1) | Try again; if it persists, stop and raise open question 1 |
| A change is to be carried by the integration and the Delivery engineer has not approved it (precondition 3) | `pt.not-ready.billing-integration-change-not-approved` | The integration bills as before (guarantee 4) | Take the draft to the Delivery engineer |
| The Delivery engineer declines a drafted change | `pt.declined.billing-integration-change-not-accepted` | The draft does not stand; the integration bills as before (guarantee 4) | Change the draft and propose it again |
| A drafted change is looked for and none exists | `pt.not-found.billing-integration-change-not-found` | Nothing is changed | Have the change drafted |
| The capability is asked to collect revenue, to stop or resume a customer's service for non-payment, or to issue a service credit or refund | `pt.not-permitted.collection-and-service-stop-sit-in-central-billing` | None of it is done here (guarantees 2 and 3) | Take it to Revenue collection & billing operations (Management Team); a credit or refund is decided in Customer success & accounts first |
| A change needs configuration of the billing service and no rule says whether that configuration is the team's or central billing's | `pt.undecided.billing-service-configuration-split` | Open; nothing is configured | Stop and raise the open question (open question 2) |

## Rules enforced

No catalog policy or invariant covers this capability yet.

- Guarantees 2 and 3 rest on the Product Team domain map (Pricing & subscriptions) and on Decisions from review ("Who decides customer credit and what happens on non-payment?", "Who stops and resumes service on non-payment, and who tells the customer?", "Which Product Team subdomain decides a service credit or refund for a customer?").
- Precondition 3 and guarantee 4 rest on the candidate mode in the graph, not on a catalog rule.

## Related capabilities

Edges within `pt:journey/lead-to-signed-contract` only.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| `pt:capability/billing-integration-operation` | requires | `pt:capability/subscription-order-handling` | Both in stage 7. Precondition 2: the subscription order comes from Subscription order handling (graph edge to Pricing & subscriptions, "source of plans, prices and subscriptions"). The split inside stage 7 is not stated by any source (open question 5) |
| `pt:capability/billing-integration-operation` | parallel_with | `pt:capability/payment-terms-and-service-suspension` | Both in stage 7; no source shows either using the other's output |
| `pt:capability/customer-contract-register` | precedes | `pt:capability/billing-integration-operation` | Stage 6 before stage 7. Mere order |
| `pt:capability/billing-integration-operation` | precedes | `pt:capability/new-account-handover` | Stage 7 before stage 8. Mere order |

## Links

- Capability entry: [`../capabilities/billing-integration-operation.md`](../capabilities/billing-integration-operation.md)
- Specification: [`../specifications/billing-integration-operation.feature`](../specifications/billing-integration-operation.feature)
- Rules: none in a catalog.
- Decisions (domain map "Decisions from review" row, ADR or DDR): Product Team domain map, "Who decides customer credit and what happens on non-payment?", "Who stops and resumes service on non-payment, and who tells the customer?", "Which Product Team subdomain decides a service credit or refund for a customer?".
- Cross-domain contracts it relies on: none. The row "billing data" (Pricing & subscriptions to Revenue collection & billing operations) has no contract yet, and its Product Team end is Pricing & subscriptions, so it is not written here (open question 3).

## Open questions

Questions 1 and 5 are for the steward; the rest are parked.

1. **What happens when a subscription cannot be put in place** because the standard billing service cannot be reached or does not confirm it: whether the customer is served meanwhile and where the failure is reported. Would add a scenario and change guarantee 1.
2. **The split between the team's and central billing's configuration of the billing service** (gaps in `pt:journey/billing-integration-change`, `pt:journey/price-and-plan-change` and `mgmt:journey/product-billing-setup`).
3. **Hand-overs with no context-map row ending in DevOps:** the subscription order from Pricing & subscriptions; billing data to Revenue collection & billing operations; the standard billing integration from the Technical Team.
4. **Billing and payment data:** which facts pass, whether any is held in the product, and the security and privacy policy that applies. No source is in the RAG.
5. **The split of stage 7 between Subscription order handling, the payment terms capability and this one.** If Subscription order handling itself puts the subscription in the billing service and this capability only keeps the integration running, guarantee 1 and the `requires` edge move to that capability.
6. **Which changes need the role's approval**, in particular a new release of the standard billing integration taken in unchanged.
