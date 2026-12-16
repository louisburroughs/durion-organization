---
id: bss:catalog/contract/business-analytics-methods-training-to-product-economics-profit-participation-reporting-standards
status: accepted
steward: bss:role/analytics-methods-steward
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: cross-domain
context_map_link:
  from: bss:subdomain/business-analytics-methods-training
  to: bss:subdomain/product-economics-profit-participation
  carries: reporting standards
  maps: [ontologies/business-support/domain-models/context-map.md]
graph_nodes: [bss:subdomain/business-analytics-methods-training, bss:subdomain/product-economics-profit-participation]
sources: [ontologies/business-support/domain-models/context-map.md, ontologies/business-support/domain-models/domain-map.md, ontologies/business-support/domain-models/journey-map.md, bss:catalog/capability/reporting-standards-definition, bss:catalog/specification/reporting-standards-definition, bss:catalog/contract/product-p-l-reporting, bss:catalog/contract/cost-allocation, bss:catalog/policy/marketing-and-analytics-methods-and-training-only, ontologies/business-support/domain-models/decisions-steward-survey.md (Marketing & Analytics Enablement 10), ontologies/business-support/domain-models/decisions-steward-survey.md (Financial Advisory 2), ontologies/management/domain-models/reviews/open-register-2/CONFIRMATIONS.md (point 16)]
---

# Business analytics methods & training to Product economics & profit participation, reporting standards: cross-domain contract

Promises Product economics & profit participation that the reporting standards and common metric definitions teams report by are published once and are the same ones it builds product results by, so that product economics compares like with like.

## Context-map link realized

- Business Support context map, section 1: "Business analytics methods & training | Product economics & profit participation | reporting standards | Teams report the same way, so product economics compares like with like" (`ontologies/business-support/domain-models/context-map.md`).

Both ends are in the Business Support Team, in two domains (Marketing & Analytics Enablement; Financial Advisory), so only one context map shows it.

## Owner

Business analytics methods & training (Marketing & Analytics Enablement) owns the meaning of the reporting standards that are exposed. Product economics & profit participation (Financial Advisory) is its customer: it builds the product-level P&L views and applies the cost allocation method (an accounting policy set in Accounting & financial reporting, Finance & Investor Relations 10) and the profit participation rules (set in Accounting & financial reporting). (A subdomain says where the responsibility lives; the accountable role is a separate question.)

## Exposed

| What | Kind of fact | Personal data | When it is available |
| --- | --- | --- | --- |
| Published reporting standards | The reporting standards with their common metric definitions, each settled by the Analytics methods steward | no | Once published (`bss:catalog/contract/reporting-standards-definition`, guarantee 1). None has content yet (open question 1) |

## Required

| What | Kind of fact | Personal data | When it is needed |
| --- | --- | --- | --- |
| A standard need or a report of an inconsistency | That a common metric is needed, a standard should change, or two teams report a measure differently | no | *Proposed:* Open: the row is one-way; the journeys raise these from Product economics (`bss:journey/reporting-standard-lifecycle`, trigger; `bss:journey/reporting-inconsistency-resolution`, trigger) and no row carries them back (open question 3). Using a published standard requires nothing |

## Permitted interactions

This is a **service** between two domains of the same team: an agreed message, published once (context map, design principle 4, "Between domains, only agreed messages cross"). It is not an approval gate in either direction.

| Who (subdomain or role) | May | May not |
| --- | --- | --- |
| Business analytics methods & training | Define, publish, clarify and explain the reporting standards | Build a product-level P&L, allocate a cost, calculate profit participation, or judge or correct a team's figures |
| Product economics & profit participation | Use any published standard to build product results; raise a standard need or an inconsistency | Change a standard itself; *Proposed:* treat a draft standard as published |

## Shared meaning

| Term | Glossary | Note |
| --- | --- | --- |
| Reporting standards | Business Support | In the glossary; "No content yet" |
| Common metric definition | Business Support | In the glossary |
| Product-level P&L view | Business Support | Built by Product economics with the standards; not carried by this link |
| Cost allocation method | Business Support | Drafted "in line with reporting standards" (`bss:journey/cost-allocation-method-upkeep`, stage 2); not carried by this link |

## Error behaviour

| When | Code | What the other side does next |
| --- | --- | --- |
| A standard is looked for and none is published for the measure | `bss.not-found.no-reporting-standard-published` | Raises the standard need; meanwhile builds its P&L view on the interim method stated in the view, labelled provisional (Financial Advisory 2) |
| *Proposed.* A drafted standard is to be relied on and has not been settled | `bss.not-ready.reporting-standard-not-published` | Uses what is published, or waits |
| A standard needed for company-wide reporting is relied on as binding before Standards has approved it | `bss.not-ready.reporting-standard-awaiting-standards-approval` | Uses it as a shared definition meanwhile (Marketing & Analytics Enablement 10) |
| Business analytics methods & training is asked to judge or correct a team's figures | `bss.declined.team-figures-not-judged-or-corrected` | Takes the figures up with the team; asks for the standard to be clarified if it is unclear |

## Links

- Capability contracts on each side: [`reporting-standards-definition.md`](reporting-standards-definition.md); [`product-p-l-reporting.md`](product-p-l-reporting.md) and [`cost-allocation.md`](cost-allocation.md), which name the reporting standards as an input (Open).
- Specifications: [`../specifications/reporting-standards-definition.feature`](../specifications/reporting-standards-definition.feature)
- Rules: [`../policies/marketing-and-analytics-methods-and-training-only.md`](../policies/marketing-and-analytics-methods-and-training-only.md)
- Decisions: Business Support domain map, Scope decisions, "Marketing and business analytics".

## Open questions

1. No reporting standard has content; the Product P&L reporting and Cost allocation contracts wait on it.
2. Settled (Marketing & Analytics Enablement 10): Business Support publishes standards as shared definitions teams adopt by choice; only those needed for company-wide reporting go to Standards and then bind. Which those are is not recorded (Reporting standards definition entry, open question 1).
3. The row is one-way: how a standard need or an inconsistency from Product economics reaches this subdomain is not carried by any row.
4. Settled in part (Marketing & Analytics Enablement 10; Financial Advisory other 12): a standard binds only once Standards approves it for company-wide reporting; until then it is a shared definition adopted by choice. Whether Product economics builds product results by a shared definition it has not been bound to stays open (Product P&L reporting contract, open question 3).
