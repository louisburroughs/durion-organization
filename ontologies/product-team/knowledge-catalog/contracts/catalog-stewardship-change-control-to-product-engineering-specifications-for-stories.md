---
id: pt:catalog/contract/catalog-stewardship-change-control-to-product-engineering-specifications-for-stories
status: accepted
steward: pt:role/contract-and-tool-curator
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: cross-domain
context_map_link:
  from: pt:subdomain/catalog-stewardship-change-control
  to: pt:subdomain/product-engineering
  carries: Gherkin specifications for stories; the stories back as evidence
  maps: [ontologies/product-team/domain-models/context-map.md]
graph_nodes: [pt:subdomain/catalog-stewardship-change-control, pt:subdomain/product-engineering]
sources:
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/product-team/domain-models/domain-map.md
  - ontologies/product-team/knowledge-graph/graph.yaml
  - pt:catalog/contract/capability-and-specification-writing
  - pt:catalog/specification/capability-and-specification-writing
  - pt:catalog/policy/evidence-becomes-knowledge-only-through-the-catalog
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Product Ontology 17)
  - ontologies/management/domain-models/reviews/open-register-3/FINAL-SET.md (pt3-043.12)
  - ontologies/management/domain-models/reviews/open-register-4/README.md (pt4-035)
---

# Catalog stewardship & change control and Product engineering, specifications for stories: cross-domain contract

Promises Product engineering (Product Team, Product Development domain) the approved capability specifications, in Gherkin, that it builds stories from and writes tests to; and promises Catalog stewardship & change control (Product Ontology domain) that the product's stories come back as evidence of behaviour, never as approved meaning. The link is between two domains of one team, so only an agreed message crosses. Written in the fourth open register (pt4-035) for a row drawn in the third (pt3-043.12). The grouping of what crosses is *Proposed*.

## Context-map link realized

- Product Team context map, section 1, rows added by decisions: "Catalog stewardship & change control | Product engineering (both ways) | Gherkin specifications for stories; the stories back as evidence | Open register 3, pt3-043.12 (10 December 2026)" (`ontologies/product-team/domain-models/context-map.md`).
- The same map, between domains: "Product Ontology ↔ Product Development | Partnership".

## Owner

Catalog stewardship & change control owns the meaning of the specifications it exposes. Product engineering owns its stories, which reach the catalog only as evidence (Product Ontology 17). (A subdomain says where the responsibility lives; the accountable role is a separate question.)

## Exposed

What Catalog stewardship & change control gives Product engineering.

| What | Kind of fact | Personal data | When it is available |
| --- | --- | --- | --- |
| Specifications for tests | The approved capability specification (Gherkin), each scenario a business outcome, from which stories are built and tests written | no | Once approved as meaning (`pt:catalog/contract/capability-and-specification-writing`, guarantees 3 and 4) |

## Required

What Product engineering sends back.

| What | Kind of fact | Personal data | When it is needed |
| --- | --- | --- | --- |
| The product's user stories | The existing stories, as evidence of the product's behaviour, with their authority and currency where an inventory recorded them | no | When capabilities and specifications are written or revised (`pt:catalog/contract/capability-and-specification-writing`, input "The product's user stories") |

## Permitted interactions

A **partnership** between two domains of the same team, as the context map names the coupling. It is not an approval gate on Product engineering's work.

| Who (subdomain or role) | May | May not |
| --- | --- | --- |
| Catalog stewardship & change control | Make approved specifications available; read the stories as evidence | Make a draft specification available as one to build to; treat a story as approved meaning or as a rule (`pt:catalog/policy/evidence-becomes-knowledge-only-through-the-catalog`) |
| Product engineering | Build stories and write tests from approved specifications; send its stories back | Build to a specification that is not approved; change a specification's meaning |

## Shared meaning

| Term | Glossary | Note |
| --- | --- | --- |
| Specification | Product Team | In the glossary |
| Approved catalog | Product Team | In the glossary |

## Error behaviour

| When | Code | What the other side does next |
| --- | --- | --- |
| *Proposed.* A specification is looked for and none exists | `pt.not-found.capability-record-not-found` | Asks for it to be written; builds nothing on an assumed specification |
| A specification is to be used as approved meaning and the catalog has not approved it | `pt.not-ready.specification-meaning-not-approved` | Waits for approval in Catalog stewardship & change control |

## Links

- Capability contract on the Product Ontology side: [`capability-and-specification-writing.md`](capability-and-specification-writing.md) (input "The product's user stories"; output "Specifications for tests"). On the Product engineering side: none yet names this link (`feature-implementation.md` and `automated-testing.md` checked).
- Specification: [`../specifications/capability-and-specification-writing.feature`](../specifications/capability-and-specification-writing.feature)
- Rules: [`../policies/evidence-becomes-knowledge-only-through-the-catalog.md`](../policies/evidence-becomes-knowledge-only-through-the-catalog.md)
- Decisions: Product Ontology 17 (stories are evidence); third open register, pt3-043.12; fourth open register, pt4-035.

## Open questions

1. No event id is named for either direction, and no tool design emits or consumes one for this link.
2. Which Product engineering capability receives the specifications and returns the stories: no record settles it, and no Product engineering capability contract yet names this input or output.
