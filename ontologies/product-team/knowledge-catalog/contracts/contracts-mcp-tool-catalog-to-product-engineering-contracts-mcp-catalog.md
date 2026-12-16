---
id: pt:catalog/contract/contracts-mcp-tool-catalog-to-product-engineering-contracts-mcp-catalog
status: accepted
steward: pt:role/contract-and-tool-curator
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: cross-domain
context_map_link:
  from: pt:subdomain/contracts-mcp-tool-catalog
  to: pt:subdomain/product-engineering
  carries: contracts, MCP catalog
  maps: [ontologies/product-team/domain-models/context-map.md]
graph_nodes: [pt:subdomain/contracts-mcp-tool-catalog, pt:subdomain/product-engineering]
sources: [ontologies/product-team/domain-models/context-map.md, ontologies/product-team/domain-models/domain-map.md, ontologies/product-team/knowledge-graph/graph.yaml, pt:catalog/capability/contract-definition, pt:catalog/specification/contract-definition, pt:catalog/contract/contract-definition, pt:catalog/contract/feature-implementation, pt:catalog/policy/catalog-updated-before-behavior-changes, guidelines/product-ontology/05-contracts-and-tools.md, pt:catalog/contract/mcp-catalog-generation, ontologies/product-team/domain-models/decisions-steward-survey.md (Product Ontology 7)]
---

# Contracts & MCP tool catalog to Product engineering, contracts and MCP catalog: cross-domain contract

Promises Product engineering (Product Team, Product Development domain) the approved contracts it builds the product to, and that a contract it builds to is approved and enforces only approved catalog meaning. The link is inside one team but between two of its domains (Product Ontology and Product Development), so only an agreed message crosses.

## Context-map link realized

- Product Team context map, section 1, Subdomain connections: "Contracts & MCP tool catalog | Product engineering | contracts, MCP catalog | Code is built to the contracts; the MCP catalog is generated from them" (`ontologies/product-team/domain-models/context-map.md`).
- The same map, between domains: "Product Ontology ↔ Product Development | Partnership | The catalog guides code; what building reveals feeds back into the catalog."

The graph has the same relation from the other side: Contract definition relates to Product engineering as "code built to the contracts".

## Owner

Contracts & MCP tool catalog (Product Team, Product Ontology) owns the meaning of what is exposed. Product engineering is its customer. (A subdomain says where the responsibility lives; the accountable role is a separate question.)

## Exposed

| What | Kind of fact | Personal data | When it is available |
| --- | --- | --- | --- |
| The approved contracts | Capability and cross-domain contracts that stand, each linked to its capability, scenarios and rules | no | Once the Contract and tool curator has approved them (`pt:catalog/contract/contract-definition`, guarantee 2) |
| That a contract has changed | A fact about a contract, after the catalog changed | no | When an approved contract is updated (same contract, guarantee 4) |
| The MCP catalog | The tool catalog, holding every documented operation, generated in the pipeline from the OpenAPI document and `permissions.yaml` after implementation (Product Ontology 7) | no | After implementation, when MCP catalog generation runs in the pipeline (`pt:catalog/contract/mcp-catalog-generation`; Product Ontology 7) |
| The permissions record | `permissions.yaml`: the permissions each operation requires, which the code enforces and from which the MCP catalog is generated after implementation | no | Once a change to it has been approved (`pt:catalog/contract/permissions-catalog-maintenance`, guarantee 2); third open register, pt3-043.7, 10 December 2026; Product Ontology 7 |

## Required

| What | Kind of fact | Personal data | When it is needed |
| --- | --- | --- | --- |
| *Proposed.* Open | The row runs one way. What building reveals feeds back into the catalog (domain coupling, Partnership), but no row carries it back to this subdomain or to Catalog stewardship & change control (open question 1) | no | Open |

## Permitted interactions

A **partnership** between two domains of the same team, as the context map names the coupling; an agreed message crosses, not a shared model. It is not an approval gate on Product engineering's work.

| Who (subdomain or role) | May | May not |
| --- | --- | --- |
| Contracts & MCP tool catalog | Make approved contracts available; say when one has changed | Make a draft available as a contract to build to; add a rule the catalog does not hold; choose the architectures or frameworks the product is built with (Product engineering's, domain map) |
| Product engineering | Build the product to the approved contracts; read them | Build to a draft or unapproved contract; change a contract's meaning; build behaviour no approved contract describes (`pt:catalog/contract/feature-implementation`, guarantee 3) |

## Shared meaning

| Term | Glossary | Note |
| --- | --- | --- |
| Approved catalog | Product Team | In the glossary (candidate term) |
| Capability contract | Product Team | In the glossary (candidate term) |
| Cross-domain contract | Product Team | In the glossary (candidate term) |
| MCP tool catalog | Product Team | In the glossary (candidate term) |

## Error behaviour

| When | Code | What the other side does next |
| --- | --- | --- |
| *Proposed.* A contract is looked for and none exists | `pt.not-found.contract-not-found` | Asks for one through Contract definition; builds nothing on an assumed contract |
| A contract is to be built to and has not been approved | `pt.not-ready.contract-not-approved` | Waits for the approval |
| Planned work needs behaviour no approved contract describes | `pt.not-ready.behaviour-not-in-approved-catalog` | Takes it to catalog change first |

## Links

- Capability contracts on each side: [`contract-definition.md`](contract-definition.md) (exposing side); [`feature-implementation.md`](feature-implementation.md) (receiving side, input "The approved catalog and contracts"). [`mcp-catalog-generation.md`](mcp-catalog-generation.md) (exposing side, the generated MCP tool catalog). API documentation does not use this link ([`api-documentation.md`](api-documentation.md)). Both events on this link (`pt:event/contract-definition/contract-approved`, `pt:event/mcp-catalog-generation/mcp-tool-catalog-generated`) are consumed by the Feature implementation tool design (confirmations of 10 December 2026, point 23).
- Specifications: [`../specifications/contract-definition.feature`](../specifications/contract-definition.feature)
- Rules: [`../policies/catalog-updated-before-behavior-changes.md`](../policies/catalog-updated-before-behavior-changes.md); guidelines rule 7 (*Established*)
- Decisions: third open register, pt3-043.4 and pt3-043.7 (`ontologies/management/domain-models/reviews/open-register-3/FINAL-SET.md`): `permissions.yaml` travels on this row (pt3-043.7; Exposed); API documentation is generated from the implementation metadata and checked against the contracts (pt3-043.4), so it does not travel here. Steward survey, Product Ontology 7 (`ontologies/product-team/domain-models/decisions-steward-survey.md`): the MCP catalog is generated in the pipeline from the OpenAPI document and `permissions.yaml` after implementation; MCP catalog generation has its contract ([`mcp-catalog-generation.md`](mcp-catalog-generation.md)).

## Open questions

1. Nothing runs back: a discovery while building (for example behaviour the contracts lack) reaches the catalog by no recorded row (`pt:catalog/contract/feature-implementation`, open question 7).
2. Whether the row's label should be widened to "contracts, permissions, MCP catalog" is the cartographer's to say; the meaning is carried either way.
