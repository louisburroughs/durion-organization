---
id: pt:catalog/contract/devops-to-contracts-mcp-tool-catalog-mcp-catalog-regeneration
status: accepted
steward: pt:role/delivery-engineer
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: cross-domain
context_map_link:
  from: pt:subdomain/devops
  to: pt:subdomain/contracts-mcp-tool-catalog
  carries: the regeneration of the MCP catalog in the pipeline; the result of the generation back
  maps: [ontologies/product-team/domain-models/context-map.md]
graph_nodes: [pt:subdomain/devops, pt:subdomain/contracts-mcp-tool-catalog]
sources:
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/product-team/domain-models/domain-map.md
  - ontologies/product-team/knowledge-graph/graph.yaml
  - pt:catalog/contract/mcp-catalog-generation
  - pt:catalog/specification/mcp-catalog-generation
  - pt:catalog/contract/catalog-change-control
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Product Ontology 7, 8 and 10)
  - ontologies/management/domain-models/reviews/open-register-3/FINAL-SET.md (pt3-043.8)
  - ontologies/management/domain-models/reviews/open-register-4/README.md (pt4-035)
---

# DevOps and Contracts & MCP tool catalog, MCP catalog regeneration: cross-domain contract

Promises both sides of a two-way link inside the Product Team: DevOps (Product Development domain) starts the regeneration of the MCP tool catalog in the delivery pipeline when an operation changes, and Contracts & MCP tool catalog (Product Ontology domain) gives the result of each generation back, for the team's release decision. The link is between two domains of one team, so only an agreed message crosses. Written in the fourth open register (pt4-035) for a row drawn in the third (pt3-043.8). The grouping of what crosses is *Proposed*.

## Context-map link realized

- Product Team context map, section 1, rows added by decisions: "DevOps | Contracts & MCP tool catalog (both ways) | The regeneration of the MCP catalog in the pipeline; the result of the generation back | Open register 3, pt3-043.8 (10 December 2026)" (`ontologies/product-team/domain-models/context-map.md`).
- The graph has no relation of its own for this link; the capability on the Product Ontology side is `pt:capability/mcp-catalog-generation`.

## Owner

Each side owns the meaning of what it sends. DevOps owns the fact that an operation has changed and a pipeline run has started the regeneration. Contracts & MCP tool catalog owns the meaning of the generated catalog and of the generation result. (A subdomain says where the responsibility lives; the accountable role is a separate question.)

## Exposed

What Contracts & MCP tool catalog gives back to DevOps.

| What | Kind of fact | Personal data | When it is available |
| --- | --- | --- | --- |
| The generation result | Whether the MCP tool catalog is complete; which operations were left out for a missing input; which inputs are stale | no | After each generation in the pipeline (`pt:catalog/contract/mcp-catalog-generation`, guarantees 3 and 7) |

## Required

What DevOps sends to Contracts & MCP tool catalog.

| What | Kind of fact | Personal data | When it is needed |
| --- | --- | --- | --- |
| That an operation has changed | A change to an operation's behaviour, contract, schema or permissions, as a pipeline run that regenerates the catalog | no | Whenever an operation changes (`pt:catalog/contract/mcp-catalog-generation`, guarantee 2; guide 5, "Keep the MCP catalog in sync", *Established*) |

## Permitted interactions

A **partnership** between two domains of the same team, as the context map names the coupling between Product Ontology and Product Development. It is not an approval gate on either side.

| Who (subdomain or role) | May | May not |
| --- | --- | --- |
| DevOps | Start the regeneration from the pipeline when an operation changes; read the generation result for the team's release decision | Change the generated catalog, a permission or a description; treat the generated catalog as access control |
| Contracts & MCP tool catalog | Generate the catalog and give the result back, naming operations left out and stale inputs | Stop the pipeline on a missing or stale input unless an approved standard, or a check the team adopted into its own pipeline, makes it blocking (`pt:catalog/contract/mcp-catalog-generation`, guarantee 7; Product Ontology 10); decide the release (the team's release decision) |

## Shared meaning

| Term | Glossary | Note |
| --- | --- | --- |
| MCP tool catalog | Product Team | In the glossary |
| Generation result (MCP catalog) | Product Team | In the glossary |

## Error behaviour

| When | Code | What the other side does next |
| --- | --- | --- |
| An operation lacks complete API documentation | `pt.not-ready.api-documentation-incomplete` | Reads the operation as left out and named; the rest of the catalog is generated |
| An operation lacks a permission entry | `pt.not-ready.permission-entry-missing` | Reads the operation as left out and named; the rest of the catalog is generated |
| An input is out of step with its capability contract or the OpenAPI document | `pt.not-ready.generation-input-stale` | Takes the finding to the team's release decision; delivery stops only if an approved standard or an adopted check makes it blocking |

## Links

- Capability contract on the Product Ontology side: [`mcp-catalog-generation.md`](mcp-catalog-generation.md) (input "That an operation has changed"; output "The generation result"). No DevOps capability contract names this link yet (open question 2).
- Specification: [`../specifications/mcp-catalog-generation.feature`](../specifications/mcp-catalog-generation.feature)
- Rules: product ontology guidelines, rule 8 (*Established*); Product Ontology 7, 8 and 10 (steward survey).
- Decisions: third open register, pt3-043.8; fourth open register, pt4-035.

## Open questions

1. No event id is named for either direction; the tool design of `mcp-catalog-generation` carries the facts as an input and an output only. Naming them is left to the steward or a later run.
2. Which DevOps capability starts the regeneration and which reads the result (`pt:capability/delivery-pipeline-operation` and `pt:capability/release-planning-and-rollback` are the likely ones) is not recorded in their contracts; that is `pt-product-development`'s to confirm.
