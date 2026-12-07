---
id: mgmt:catalog/contract/standards-to-product-engineering-exception-requests-and-decisions
status: draft
steward: TBD
version: 0.1.0
supersedes:
contract_kind: cross-domain
context_map_link:
  from: mgmt:subdomain/standards
  to: pt:subdomain/product-engineering
  carries: "Requests for an exception to an approved standard; the decision back"
  maps:
    - ontologies/management/domain-models/context-map.md
    - ontologies/product-team/domain-models/context-map.md
graph_nodes:
  - mgmt:subdomain/standards
  - pt:subdomain/product-engineering
  - mgmt:capability/standards-exception-and-non-conformance-handling
sources:
  - ontologies/management/domain-models/context-map.md (Other Durion teams, Product Teams to Standards, two-way)
  - ontologies/product-team/domain-models/context-map.md (Management Team, Product engineering, two-way)
  - ontologies/management/domain-models/domain-map.md (Standards row; Decisions from review, "Who proposes retiring an approved standard, and who decides an exception to one?")
  - mgmt:catalog/capability/standards-exception-and-non-conformance-handling
  - mgmt:catalog/contract/standards-exception-and-non-conformance-handling
  - ontologies/management/domain-models/decisions-steward-survey.md (Shared Operations 3)
---

# Exception requests and decisions: cross-domain contract

A Product Team asks Standards for an exception to an approved standard, and Standards sends its decision back. The request is the team's choice to make; the decision is Standards', after the Technical Team's advice.

## Context-map link realized

| Map | Row |
| --- | --- |
| [Management context map](../../domain-models/context-map.md), Other Durion teams | Product Teams · Standards · "Requests for an exception to an approved standard; the decision back" · Two-way |
| [Product Team context map](../../../product-team/domain-models/context-map.md), Management Team | Product engineering · "Requests for an exception to an approved standard; the decision back" · Two-way |

The two maps use the same words; the Product Team map names Product engineering as the team's side.

## Owner

Standards subdomain, Shared Operations domain, Management Team: it owns what an approved standard requires and what an exception to it means. Product engineering (Product Team) is its customer and owns its request. Source capability: `mgmt:capability/standards-exception-and-non-conformance-handling`.

## Exposed

| What | Kind of fact | Personal data | When it is available |
| --- | --- | --- | --- |
| The decision on the request | Exception granted or refused; the standard applies meanwhile, and the risk of a granted exception is entered in the enterprise risk register (Shared Operations 3) | no | Once Standards has decided, after the Technical Team's advice (capability contract, guarantees 1 and 2) |

## Required

| What | Kind of fact | Personal data | When it is needed |
| --- | --- | --- | --- |
| The request for an exception | Which approved standard, for which product, and what departure the team asks for | no | When the team wants to depart from an approved standard |

## Permitted interactions

Kind of interface: a service the team requests. It is not a routine approval gate: the team asks only when it wants to depart from an approved standard, which binds it as a published constraint.

| Who (subdomain or role) | May | May not |
| --- | --- | --- |
| Product engineering | Ask for an exception; work within the decision | Grant itself an exception (capability contract, guarantee 3) |
| Standards | Decide the request after the Technical Team's advice, and send the decision back | Decide before the advice is in (guarantee 2); correct the team's product (guarantee 5) |

Who in the team makes the request is a parked role question (Management domain map, open question 7). Whether a refused request may be made again is Open.

## Shared meaning

| Term | Glossary | Note |
| --- | --- | --- |
| Approved standard | Product Team glossary | Reported for the Management glossary |
| Exception to an approved standard | Product Team glossary | "A team asks Standards for it; Standards decides after the Technical Team's advice. The team never decides it." |

## Error behaviour

| When | Code | What the other side does next |
| --- | --- | --- |
| The Technical Team's advice is not in | `mgmt.not-ready.exception-advice-not-received` | Waits for the decision |
| The standard named is not an approved, published standard | `mgmt.not-found.standard-not-published` | Checks which standard is meant; an unpublished standard does not bind it |
| The exception is refused | `mgmt.declined.exception-refused` | Meets the approved standard |
| The shortfall is against a Business Support security policy | mgmt.not-permitted.security-policy-exception-outside-standards (new, to be defined in errors.md) | Asks Business Support's Security policy & risk for an exception (Shared Operations 3) |
| The shortfall is against a legal obligation | mgmt.not-permitted.legal-obligation-not-excepted (new, to be defined in errors.md) | Meets the obligation; it cannot be excepted (Shared Operations 3) |

## Links

- Capability contracts on each side: Standards: [`standards-exception-and-non-conformance-handling`](standards-exception-and-non-conformance-handling.md). Product engineering: not written.
- Specifications: [`../specifications/standards-exception-and-non-conformance-handling.feature`](../specifications/standards-exception-and-non-conformance-handling.feature)
- Rules: none in the catalog yet.
- Decisions: Management domain map, Decisions from review, "Who proposes retiring an approved standard, and who decides an exception to one?"

## Open questions

1. Whether a granted exception carries conditions or an end date, and how it is reviewed (no register exists).
2. Whether a refused request may be made again, and on what.
3. Whether the team also receives the Technical Team's advice, or only the decision.
