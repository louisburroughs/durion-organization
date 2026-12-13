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
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Go-to-Market 3)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Product Evolution 20)
  - ontologies/management/domain-models/decisions-steward-survey.md (Finance & Investor Relations 5)
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Coaching & Advice 15)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Go-to-Market 5)
  - ontologies/management/domain-models/reviews/open-register-2/CONFIRMATIONS.md (point 16)
---

# Billing integration operation: capability contract

Promises a Product Team, and Revenue collection & billing operations which collects its revenue, that the standard billing service stays embedded and the integration running so that Subscription order handling can put subscriptions in place (Go-to-Market 3), that a stop or resumption set by Revenue collection & billing operations is applied automatically and reported back (Finance & Investor Relations 5), that the integration changes only on the accountable role's approval, and that it collects no revenue and decides nobody's stop. Billing is Durion's own work with the one standard billing service the Technical Team sources, with revenue collected centrally (Product Evolution 20). Written for `pt:journey/lead-to-signed-contract`, stage 7 ("Activation of the subscription"); the capability's other journeys were read for inputs and triggers only. The capability sits in **DevOps** (`pt:subdomain/devops`). It is a draft of a candidate capability; all roles named are candidates, and the grouping of inputs and outputs is *Proposed*.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The standard billing integration | The component that embeds the standard billing service in a product | Reusable frameworks & components, Technical Team (graph edge; the context-map row ends in Product engineering) | no | always |
| A stop or resumption of a customer's service | That Revenue collection & billing operations has set the customer's service to stop or to resume | Revenue collection & billing operations, Management Team (Finance & Investor Relations 5) | Open: yes where the customer is an individual (open question 4) | when one is set |
| A drafted change to the integration | What is to change in how the product is connected to the standard billing service | DevOps; Product engineer | no | when the integration is to change |
| The approval of the change | That the accountable role approves or declines the drafted change | Delivery engineer | no | always, before a change takes effect |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| Report that a stop or resumption was applied | That the customer's service was stopped or resumed in the product as set, or that it could not be applied | Revenue collection & billing operations, Management Team (Finance & Investor Relations 5) | Open (open question 4) |
| Whether the integration is embedded and running | A fact about the product | DevOps; the Delivery engineer; Subscription order handling (Pricing & subscriptions) | no |

## Preconditions

1. The standard billing service is embedded in the product and the integration is running (specification, scenario "The integration is kept running so that Subscription order handling can put a subscription in place"; made true by this capability at `pt:journey/production-environment-establishment`, stage 5).
2. To apply a stop or a resumption: Revenue collection & billing operations has set it (scenario "A stop or resumption set by central billing is applied automatically and reported back"; Finance & Investor Relations 5).
3. Before a change takes effect: the Delivery engineer has approved it (scenario "A change to the integration takes effect only once the Delivery engineer has approved it"; rests on the candidate secondary mode and its reason in the graph).

## Guarantees

1. While the product is sold, the integration is kept running so that Subscription order handling can put subscriptions in place in the standard billing service; this capability does not itself activate a subscription or put it in place (scenario "The integration is kept running so that Subscription order handling can put a subscription in place"; Go-to-Market 3).
2. Fees are billed through the one standard billing service only; the product and the Product Team's roles collect no revenue, which is collected centrally (scenario "The integration bills through the standard billing service and collects nothing itself"; domain map, Pricing & subscriptions; Product Evolution 20).
3. A stop or resumption set by Revenue collection & billing operations is applied automatically and reported back to it; no role of the Product Team decides a stop or a resumption, and no service credit or refund is issued here (scenarios "A stop or resumption set by central billing is applied automatically and reported back" and "No role of the Product Team decides a stop or resumption for non-payment"; Finance & Investor Relations 5; Decisions from review).
4. A drafted change is never carried by the integration before the Delivery engineer has approved it; a declined change does not stand and the integration bills as before (scenario "A change to the integration takes effect only once the Delivery engineer has approved it").
5. No price or plan is configured in the billing service here: the team agrees and publishes its prices and plans in Pricing & subscriptions and hands them over, and Revenue collection & billing operations configures them in the billing service as a service, without re-checking the price (Go-to-Market 5). A change drafted here changes only how the product is connected to the billing service.
6. A resumption set by Revenue collection & billing operations is applied at once and reported back. If it cannot be applied, the report says so straight away. If, 4 hours after payment is confirmed (P-33, draft, needs evidence), the resumption is still pending and the cause is on the product side, Revenue collection & billing operations raises the incident. The team handles it in Incident response like any other incident, and the product side keeps no separate clock (scenario "A resumption still pending 4 hours after payment is confirmed is raised as an incident by central billing"; fourth open register, pt4-058 option (b), 11 December 2026; closes C38).
7. The product holds no payment card data. Card numbers, security codes and other card authentication data stay with the third-party billing provider and never enter the product's stores, logs or AI-agent context; at most a provider's reference token, the last four digits and the card type are held, and only where a report needs them (scenario "No payment card data is held in the product"; P-19 option A, fourth open register, 11 December 2026, draft policy for Business Support's privacy requirements and security policy).

What else on a customer's means of payment passes through the integration is still open (open question 4).

## Error behaviour

Codes are proposed in the notes for the team's `contracts/errors.md`. No scenario covers the `undecided` or `provider-unavailable` rows.

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| The integration is asked about, or a stop or resumption is to be applied, and the standard billing service is not embedded or the integration is not running (precondition 1) | `pt.not-ready.billing-integration-not-running` | Nothing is applied; the report back says so (guarantee 3) | Have the integration embedded or restored, then start again |
| The standard billing service cannot be reached when a stop or resumption is to be applied | `pt.provider-unavailable.standard-billing-service-not-reachable` | The stop or resumption is not applied; the report back to Revenue collection & billing operations says so | Try again; if it persists, Revenue collection & billing operations decides what follows |
| A change is to be carried by the integration and the Delivery engineer has not approved it (precondition 3) | `pt.not-ready.billing-integration-change-not-approved` | The integration bills as before (guarantee 4) | Take the draft to the Delivery engineer |
| The Delivery engineer declines a drafted change | `pt.declined.billing-integration-change-not-accepted` | The draft does not stand; the integration bills as before (guarantee 4) | Change the draft and propose it again |
| A drafted change is looked for and none exists | `pt.not-found.billing-integration-change-not-found` | Nothing is changed | Have the change drafted |
| The capability is asked to collect revenue, to decide a stop or resumption of a customer's service for non-payment, or to issue a service credit or refund | `pt.not-permitted.collection-and-service-stop-sit-in-central-billing` | None of it is done here (guarantees 2 and 3) | Take it to Revenue collection & billing operations (Management Team); a credit or refund is decided in Customer success & accounts first |
| A drafted change would configure a price or plan in the billing service | `pt.not-permitted.price-and-plan-configuration-sits-in-central-billing` (new, proposed) | Nothing is configured here (guarantee 5) | Have Pricing & subscriptions hand the agreed price or plan over; Revenue collection & billing operations configures it (Go-to-Market 5) |

## Rules enforced

No catalog policy or invariant covers this capability yet.

- Guarantees 2 and 3 rest on the Product Team domain map (Pricing & subscriptions), on Decisions from review ("Who decides customer credit and what happens on non-payment?", "Who stops and resumes service on non-payment, and who tells the customer?", "Which Product Team subdomain decides a service credit or refund for a customer?"), on Product Evolution 20 and on Finance & Investor Relations 5 (Management `decisions-steward-survey.md`).
- Guarantee 1 rests on Go-to-Market 3. Guarantees 2 and 3 also rest on Coaching & Advice 15 (the billing service is a bought product; Pricing & subscriptions puts subscriptions in place; Revenue collection & billing operations carries out a non-payment stop in the billing service).
- Precondition 3 and guarantee 4 rest on the candidate mode in the graph, not on a catalog rule.
- Guarantee 6 rests on P-33 (4 hours after payment is confirmed; draft, needs evidence) and on pt4-058 (b) (fourth open register): the clock is counted and the incident raised in Revenue collection & billing operations; Incident response carries no P-33 wording.
- Guarantee 7 rests on P-19 (The Board, 11 December 2026, option A), rule text for Business Support's privacy requirements and security policy, cited here and not restated as this team's own rule.

## Related capabilities

Edges within `pt:journey/lead-to-signed-contract` only.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| `pt:capability/subscription-order-handling` | requires | `pt:capability/billing-integration-operation` | Both in stage 7. Since Go-to-Market 3 Subscription order handling puts the subscription in place and the order passes through the embedded integration this capability keeps running (`pt:catalog/contract/subscription-order-handling` precondition 4); the graph's edge runs this way |
| `pt:capability/payment-terms-and-service-suspension` | requires | `pt:capability/billing-integration-operation` | Both in stage 7. The terms are a setting in the billing service, reached through the embedded integration (`pt:catalog/contract/payment-terms-and-service-suspension` precondition 3; the graph's edge) |
| `pt:capability/customer-contract-register` | precedes | `pt:capability/billing-integration-operation` | Stage 6 before stage 7. Mere order |
| `pt:capability/billing-integration-operation` | precedes | `pt:capability/new-account-handover` | Stage 7 before stage 8. Mere order |

## Links

- Capability entry: [`../capabilities/billing-integration-operation.md`](../capabilities/billing-integration-operation.md)
- Specification: [`../specifications/billing-integration-operation.feature`](../specifications/billing-integration-operation.feature)
- Rules: none in a catalog.
- Decisions (domain map "Decisions from review" row, ADR or DDR): Product Team domain map, "Who decides customer credit and what happens on non-payment?", "Who stops and resumes service on non-payment, and who tells the customer?", "Which Product Team subdomain decides a service credit or refund for a customer?".
- Cross-domain contracts it relies on: none. The row "billing data" (Pricing & subscriptions to Revenue collection & billing operations) has no contract yet, and its Product Team end is Pricing & subscriptions, so it is not written here (open question 3).

## Open questions

Questions 1 and 5 are settled by Go-to-Market 3 and question 2 by Go-to-Market 5; the rest are parked.

1. **What happens when a subscription cannot be put in place.** Settled: it is Subscription order handling's; a failed activation leaves the order taken and not active (Go-to-Market 3).
2. **The split between the team's and central billing's configuration of the billing service.** Settled (Go-to-Market 5; open register 2, confirmation 16): prices and plans are handed over from Pricing & subscriptions and configured by Revenue collection & billing operations without re-checking the price; this capability keeps only the product's connection (guarantee 5). `pt.undecided.billing-service-configuration-split` is retired.
3. **Hand-overs with no context-map row ending in DevOps:** the subscription order from Pricing & subscriptions; billing data to Revenue collection & billing operations; the standard billing integration from the Technical Team.
4. **Billing and payment data:** partly settled by P-19 (fourth open register): no payment card data is held in the product, and at most a provider token, the last four digits and the card type (guarantee 7). Still open: which other facts on a customer's means of payment pass, and whether the stop-or-resumption facts carry personal data. No source is in the RAG.
5. **The split of stage 7 between Subscription order handling, the payment terms capability and this one.** Settled (Go-to-Market 3): Subscription order handling puts the subscription in place and this capability only keeps the integration running. The `requires` edge is to be removed from the graph.
6. **Which changes need the role's approval**, in particular a new release of the standard billing integration taken in unchanged.
