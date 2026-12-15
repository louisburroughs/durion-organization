---
id: mgmt:catalog/policy/billing-and-collection-through-the-standard-billing-service
status: accepted
steward: mgmt:role/billing-operations-specialist
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5a (policies and invariants)"
supersedes:
graph_nodes: [mgmt:capability/billing-operations, mgmt:capability/central-revenue-collection, mgmt:capability/billing-service-configuration, mgmt:subdomain/revenue-collection-billing-operations]
rule_kind: application-policy
sources:
  - ontologies/management/domain-models/domain-map.md
  - ontologies/management/domain-models/context-map.md
  - ontologies/product-team/domain-models/domain-map.md
  - pt:catalog/policy/subscription-fees-by-card-on-file-or-prepayment
---

# Billing runs through the one standard billing service and revenue is collected centrally

Every product is billed the same way and in one place. A Product Team sets its prices and plans; it does not invoice or collect.

1. **Where it sits.** Running billing through the standard billing service and collecting all revenue centrally sit in Revenue collection & billing operations (Finance & Investor Relations, Management Team).[^1]
2. **One service for every product.** Billing runs through the standard billing service embedded in each product; the Management Team collects revenue centrally.[^2]
3. **Separate from the finance system.** The standard billing service is not part of the finance system. Its configuration and data sit in Revenue collection & billing operations; the vendor relationship sits in Procurement; staff accounts and access to the provider's console sit in Workplace technology & support.[^3]
4. **No customer credit.** Customers pay subscription fees by card on file or by prepayment, and non-payment stops service. The Product Team's side of this rule is in its own catalog ([subscription fees by card on file or prepayment](../../../product-team/knowledge-catalog/policies/subscription-fees-by-card-on-file-or-prepayment.md)); it is not restated here.[^4]
5. **Sales tax.** The billing service calculates and collects sales tax. Billing service configuration sets each plan's sales tax treatment before the plan goes live; Tax & statutory filings oversees it and decides each difference before the books or the configuration are corrected.[^5]
6. **A service, not a gate.** Billing and collecting approve, refuse or change nothing in a team's prices, plans or orders: an interface to a Product Team is never a routine approval gate.[^6]

## Classification

`application-policy`: choices recorded in the domain maps and confirmed in review, which a later decision could change.

## Open questions

- Whether a customer's payment details are held by the billing provider only. No source says.

[^1]: `ontologies/management/domain-models/domain-map.md`, Finance & Investor Relations, Revenue collection & billing operations row; "Responsibilities confirmed in review", "Revenue collection: running billing through the standard billing service and collecting all revenue centrally".
[^2]: `ontologies/product-team/domain-models/domain-map.md`, Go-to-Market, Pricing & subscriptions ("Billing runs through the standard billing service embedded in the product; the Management Team collects revenue centrally").
[^3]: `ontologies/management/domain-models/domain-map.md`, Decisions from review, "Is the standard billing service part of the finance system?".
[^4]: `ontologies/management/domain-models/domain-map.md`, Decisions from review, "Who decides customer credit and what happens on non-payment?".
[^5]: `ontologies/management/domain-models/decisions-steward-survey.md`, Finance & Investor Relations 13; `ontologies/management/domain-models/domain-map.md`, Finance & Investor Relations, Tax & statutory filings row; `ontologies/management/domain-models/context-map.md`, section 3, Billing service provider ("Invoicing, card payments, sales tax").
[^6]: `CLAUDE.md`, context-map design rules.
