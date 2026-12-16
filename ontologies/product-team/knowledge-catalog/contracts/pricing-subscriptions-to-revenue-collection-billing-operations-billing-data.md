---
id: pt:catalog/contract/pricing-subscriptions-to-revenue-collection-billing-operations-billing-data
status: accepted
steward: pt:role/pricing-steward
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: cross-domain
context_map_link:
  from: pt:subdomain/pricing-subscriptions
  to: mgmt:subdomain/revenue-collection-billing-operations
  carries: billing data
  maps: [ontologies/product-team/domain-models/context-map.md, ontologies/management/domain-models/context-map.md]
graph_nodes: [pt:subdomain/pricing-subscriptions, mgmt:subdomain/revenue-collection-billing-operations]
sources:
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/management/domain-models/context-map.md
  - ontologies/product-team/domain-models/domain-map.md
  - ontologies/product-team/knowledge-graph/graph.yaml
  - pt:catalog/capability/subscription-order-handling
  - pt:catalog/specification/subscription-order-handling
  - pt:catalog/contract/subscription-order-handling
  - pt:catalog/policy/subscription-fees-by-card-on-file-or-prepayment
---

# Pricing & subscriptions to Revenue collection & billing operations, billing data: cross-domain contract

Promises Revenue collection & billing operations (Management Team) that the billing data of each product's subscriptions reaches it from the product's embedded billing, so that revenue is collected centrally. A Product Team is not gated by this link: it is an agreed message out of the team.

## Context-map link realized

- Product Team context map, section 4, Management Team: "Pricing & subscriptions | billing data | Out to the Management Team" (`ontologies/product-team/domain-models/context-map.md`).
- Management context map: "Product Teams | Revenue collection & billing operations | Billing data from each product's embedded billing | Into the Management Team" (`ontologies/management/domain-models/context-map.md`).

The two maps word what crosses differently ("billing data"; "Billing data from each product's embedded billing"). Both are quoted; the front matter carries the Product Team's wording because the Product Team is the owner side. See open question 1.

## Owner

Pricing & subscriptions (Product Team, Go-to-Market) owns the subscriptions the data describes, and so governs this contract as the side that exposes it. Revenue collection & billing operations is its customer for the data, and owns billing and collection itself: "Billing runs through the standard billing service embedded in the product; the Management Team collects revenue centrally" (Product Team domain map). (A subdomain says where the responsibility lives; the accountable role is a separate question.)

## Exposed

| What | Kind of fact | Personal data | When it is available |
| --- | --- | --- | --- |
| Billing data | The subscription facts central billing bills and collects on: that a subscription is active, changed or ended, on which plan and price, and how it is to be paid (card on file or prepayment). *Proposed:* Open: what else billing data holds (question 2) | *Proposed:* Open: no where the customer is an organization; yes where a customer is a person. Payment details are not part of what the team exposes | When a subscription is activated, changed or ended (`pt:catalog/contract/subscription-order-handling`, guarantee 5) |

## Required

| What | Kind of fact | Personal data | When it is needed |
| --- | --- | --- | --- |
| Nothing on this link | The status of service stopped or resumed for non-payment comes back on a separate row, into Customer support | no | n/a |

## Permitted interactions

An **agreed message** out of the Product Team. It is not an approval gate: central billing does not approve an order, a plan or a price.

| Who (subdomain or role) | May | May not |
| --- | --- | --- |
| Pricing & subscriptions | Let the billing data of each subscription reach central billing as the subscription is activated, changed or ended | Collect revenue itself; hold back billing data of an active subscription |
| Revenue collection & billing operations | Bill and collect on the data; stop and resume service on non-payment and tell the customer | Change a plan, a price or an agreed term; refuse an order |

## Shared meaning

| Term | Glossary | Note |
| --- | --- | --- |
| Billing data | Product Team | In the Product Team glossary; what it holds is not defined (open question 2). The Management Team may define it differently: Open |
| Subscription | Product Team | In the Product Team glossary |
| Subscription payment terms | Product Team | In the Product Team glossary; card on file or prepayment |

## Error behaviour

| When | Code | What the other side does next |
| --- | --- | --- |
| *Proposed.* Billing data is looked for and the customer has no subscription | `pt.not-found.subscription-not-found` | Checks with the Pricing steward which customer is meant |
| *Proposed.* The billing service cannot be reached | `pt.provider-unavailable.billing-service-not-reachable` | Waits; tells the Delivery engineer |
| Central billing is asked through this link to set a price or change a subscription's terms | `pt.not-permitted.order-handling-sets-no-terms-or-prices` | Takes it to the team |

## Links

- Capability contracts on each side: [`subscription-order-handling.md`](subscription-order-handling.md); Management side: [`billing-operations`](../../../management/knowledge-catalog/contracts/billing-operations.md), [`central-revenue-collection`](../../../management/knowledge-catalog/contracts/central-revenue-collection.md).
- Specifications: [`../specifications/subscription-order-handling.feature`](../specifications/subscription-order-handling.feature)
- Rules: [`../policies/subscription-fees-by-card-on-file-or-prepayment.md`](../policies/subscription-fees-by-card-on-file-or-prepayment.md)
- Decisions: Product Team domain map, Decisions from review, "Who stops and resumes service on non-payment, and who tells the customer?"; Product Team `decisions-steward-survey.md` (Go-to-Market 4 and 5); Management `decisions-steward-survey.md` (Finance & Investor Relations 5)

## Open questions

1. The two context maps word the link differently, and the Management map names "Product Teams" without a subdomain. Not resolved here.
2. What billing data holds, and whether usage, invoices and tax facts are part of it (the external-party row reads "Billing service provider | Pricing & subscriptions | subscriptions, invoices").
3. Settled in part (steward survey, Go-to-Market 5): the team agrees and publishes its prices and plans and hands them over; Revenue collection & billing operations configures them in the billing service without re-checking the price. Still open: Whether the data crosses from the team at all, or sits from the start in a billing service that central billing configures: the split between the team's and central billing's configuration is not drawn in either domain map (journey gap, *Introducing or changing prices and plans*, stage 6). Management `decisions-steward-survey.md` (Finance & Investor Relations 5: Pricing & subscriptions activates subscriptions) and the Management domain map (Revenue collection & billing operations: its configuration and data sit there) suggest the data sits from the start in that billing service; no decision says the link carries nothing. Needs agreement from `mgmt-finance-investor-relations`.
4. Personal data and payment details in billing data; no privacy requirement is published to this subdomain.
