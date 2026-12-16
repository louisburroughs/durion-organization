---
id: mgmt:catalog/contract/revenue-collection-billing-operations-to-business-analytics-billing-and-revenue-data
status: accepted
steward: mgmt:role/billing-operations-specialist
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: cross-domain
context_map_link:
  from: mgmt:subdomain/revenue-collection-billing-operations
  to: pt:subdomain/business-analytics
  carries: "Billing and revenue data for the team's own product only, as collected by the billing service, read-only; not the booked revenue"
  maps:
    - ontologies/management/domain-models/context-map.md
    - ontologies/product-team/domain-models/context-map.md
graph_nodes:
  - mgmt:subdomain/revenue-collection-billing-operations
  - pt:subdomain/business-analytics
  - mgmt:capability/billing-operations
sources:
  - ontologies/management/domain-models/context-map.md (section 3, Product Teams and Revenue collection & billing operations)
  - ontologies/product-team/domain-models/context-map.md (Business analytics, from Revenue collection & billing operations)
  - mgmt:catalog/capability/billing-operations
  - mgmt:catalog/contract/billing-operations
  - mgmt:catalog/policy/billing-and-collection-through-the-standard-billing-service
  - ontologies/management/domain-models/reviews/open-register-3/FINAL-SET.md (pt3-048)
  - ontologies/management/domain-models/reviews/open-register-4/FINAL-SET.md (P-19)
  - ontologies/management/domain-models/reviews/open-register-4/README.md (W row pt4-028)
---

# Billing and revenue data to Business analytics: cross-domain contract

Revenue collection & billing operations makes a Product Team's billing and revenue data for its own product available to that team's Business analytics, read-only, as the billing service collected it. It is not the booked revenue, which the team receives from the books. It promises nothing about how the team analyses it. Written in the fourth open register apply (work item pt4-028, 11 December 2026), with `pt-go-to-market` (the receiving side) and `bss-data-management-security` (the personal-data review).

## Context-map link realized

| From | To | What flows | Why |
| --- | --- | --- | --- |
| Revenue collection & billing operations (Management Team) | Business analytics (Product Team) | Billing and revenue data for the team's own product only, as collected by the billing service (invoices, payments, subscriptions, credits and refunds, chargebacks, stops and resumptions), read-only; not the booked revenue, which comes from the books; customer personal data only as Business Support's privacy policy allows | Third open register, pt3-048 |

Shown in both maps: [`ontologies/management/domain-models/context-map.md`](../../domain-models/context-map.md) (section 3, "Out to the team") and [`ontologies/product-team/domain-models/context-map.md`](../../../product-team/domain-models/context-map.md) ("Into the Product Team"). The Product Team is a customer: this is a service, not an approval gate.

## Owner

Revenue collection & billing operations subdomain, Finance & Investor Relations domain, Management Team: it owns the billing service's configuration and data and the meaning of what it exposes. Business analytics (Product Team) receives it. A subdomain says where the responsibility lives; the accountable role is a separate question.

Source capability: `mgmt:capability/billing-operations` (operation `hand-over-billing-and-revenue-data`). *Proposed:* Receiving capabilities: `pt:capability/analytics-data-preparation` and `pt:capability/commercial-results-reporting` (operation `record-commercial-results-report`, input "Billing and revenue data") (third open register, pt3-048); the receiving operation's `consumes` entry is not yet designed on the Product Team side.

## Exposed

| What | Kind of fact | Personal data | When it is available |
| --- | --- | --- | --- |
| Billing and revenue data | For the team's own product only, as collected by the billing service: invoices, payments, subscriptions, credits and refunds, chargebacks, stops and resumptions; read-only | yes, where a customer is a person, and only as Business Support's privacy policy allows | *Proposed:* How often is not decided (open question 1) |

*Proposed:* Event: `mgmt:event/billing-operations/billing-and-revenue-data-made-available` (draft name, proposed in the fourth open register apply), emitted by `mgmt:operation/billing-operations/hand-over-billing-and-revenue-data`.

**Card data (The Board, fourth open register, P-19, 11 December 2026, draft).** Durion holds no payment card data. Card numbers, security codes and other card authentication data stay with the third-party billing provider. They never pass on this row and never enter a Durion store, report, log or AI-agent context. What may pass is a provider's reference token, the last four digits and the card type, and only where a report needs it.

## Required

| What | Kind of fact | Personal data | When it is needed |
| --- | --- | --- | --- |
| Nothing is recorded as needed from Business analytics on this link | The row runs one way | no | – |

## Permitted interactions

Kind of interface: a service to a Product Team, read-only.

| Who (subdomain or role) | May | May not |
| --- | --- | --- |
| Revenue collection & billing operations | Make the team's own product's billing and revenue data available | Pass another team's data, booked revenue, or card data beyond P-19's token, last four and card type |
| Business analytics | Read and analyse its own product's data | Change billing data; take it as the booked revenue; keep card data beyond what P-19 allows |

## Shared meaning

| Term | Glossary | Note |
| --- | --- | --- |
| Standard billing service | Management | The one billing service every product uses |
| Booked revenue | none | Revenue as recorded in the books, which this row does not carry |

## Error behaviour

| When | Code | What the other side does next |
| --- | --- | --- |
| *Proposed.* Data is asked for a subscription or product with no billing record | `mgmt.not-found.billing-record-not-found` | Checks the product and the period |

## Links

- Capability contracts on each side: Revenue collection & billing operations: [`billing-operations`](billing-operations.md). Business analytics: `pt:catalog/contract/commercial-results-reporting`.
- Rules: [`../policies/billing-and-collection-through-the-standard-billing-service.md`](../policies/billing-and-collection-through-the-standard-billing-service.md); Business Support's security and privacy policy for billing data (not in a catalog).
- Decisions: third open register, pt3-048; fourth open register, P-19.

## Open questions

1. How often the data is made available, and whether as a push or a read, are not decided.
2. Which customer personal data may pass is for Business Support's privacy policy; `bss-data-management-security` reviews the `personal_data` flag (pt4-028; mgmt4-008).
3. P-19 is marked by The Board's answer as a draft rule; whether lost chargebacks and their reasons carry personal data is not stated.
