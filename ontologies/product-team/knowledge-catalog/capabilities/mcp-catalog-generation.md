---
id: pt:catalog/capability/mcp-catalog-generation
status: accepted
steward: pt:role/contract-and-tool-curator
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [pt:capability/mcp-catalog-generation]
sources:
  - ontologies/product-team/knowledge-graph/graph.yaml
  - ontologies/product-team/domain-models/domain-map.md
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/product-team/domain-models/journey-map.md
  - pt:catalog/contract/contracts-mcp-tool-catalog-to-product-engineering-contracts-mcp-catalog
  - pt:catalog/contract/api-documentation
  - guidelines/product-ontology/05-contracts-and-tools.md
  - guidelines/product-ontology/08-how-to-build.md
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Product Ontology 7)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Product Ontology 8)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Product Ontology 10)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Product Ontology 19)
---

# MCP catalog generation

The team can generate the product's catalog of agent tools, holding every documented operation, and its lexicon, from the product's API description and permissions catalog after implementation, using the Technical Team's generators (graph description, meaning unchanged).

## Where it sits

Contracts & MCP tool catalog subdomain, Product Ontology domain, Product Team ("Capability and cross-domain contracts, API documentation, `permissions.yaml` and the generated MCP catalog", Product Team domain map). (A subdomain says where the responsibility lives; it does not act.) It spans, per the graph:

- The Technical Team's MCP tool generation, "source of MCP generators" (context-map row "Contracts & MCP tool catalog | MCP generators | Into the Product Team"). The Technical Team provides the generators; each Product Team runs them in its own pipelines (guide 5).
- Product engineering, "destination of the generated MCP catalog" (context-map row "Contracts & MCP tool catalog | Product engineering | contracts, MCP catalog | Code is built to the contracts; the MCP catalog is generated from them"; cross-domain contract [`contracts-mcp-tool-catalog-to-product-engineering-contracts-mcp-catalog`](../contracts/contracts-mcp-tool-catalog-to-product-engineering-contracts-mcp-catalog.md)).

## Roles

- Accountable: Contract and tool curator (`pt:role/contract-and-tool-curator`).
- Contributing: Product engineer (`pt:role/product-engineer`), "integration of the generated MCP catalog into the product".

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate. Mode: deterministic. Provider: in-house. Reason given in the graph: "The catalog is generator output from contracts and permissions; the judgement sits in those inputs, not in generation."

## Starts when

- In `pt:journey/existing-product-ontology-build`, stage 20 ("Generation of the MCP tool catalog"), after existing API documentation and permissions are aligned (stage 19).
- Whenever an operation's behaviour, contract, schema, permissions or suitability for a task changes: the artifacts are regenerated and the MCP catalog refreshed automatically in the delivery pipeline (guide 5, "Keep the MCP catalog in sync", *Established*; guidelines rule 8, *Established*).

## Ends when

The MCP tool catalog has been generated from the current API documentation and `permissions.yaml` (guide 5: "Together, `OpenAPI.yaml` and `permissions.yaml` are the inputs for generating the tool catalog", *Established*) and is available to Product engineering on the row "contracts, MCP catalog".

## Exceptions

Settled by a source:

- An operation without complete documentation or a `permissions.yaml` entry: every operation must carry both (guidelines rule 8, *Established*), so a catalog generated while one is missing is not given as complete.
- The generated catalog is not access control: authorization is enforced when a tool runs, and filtering the tool list is no substitute (guidelines rule 9, guide 5, *Established*).

Decided 7 December 2026 (steward survey):

- The catalog holds every documented operation and is generated in the pipeline from `OpenAPI.yaml` and `permissions.yaml` after implementation; permissions come first, and Agent tool exposure selects a subset for the product's agent; the lexicon is produced here, and access capabilities sit in Permissions catalog maintenance (Product Ontology 7).
- An operation with a missing input is left out, named, and the catalog marked incomplete; documentation goes on to guide 5 without a separate Technical standard; "stale" means out of step with the capability contract or the OpenAPI document (Product Ontology 8; needs agreement from `tech-ai-agent-engineering` and `tech-delivery-practices-tooling`).
- Tooling reports; findings go to the team's release of the ontology bundle, weighed under its decision rights; nothing outside the team makes a check blocking except an approved standard, and a check the team adopts into its own pipeline may block (Product Ontology 10, as amended).
- When a generator version is faulty, the adopting team is warned with the risk and a workaround and decides when to move; moving is advised, not required (Product Ontology 19).

## Rules it depends on

It is governed by the approved engineering principles EP-SEC-06 and EP-SEC-13 (`engineering-principles-security.md`), EP-OPS-06 (`engineering-principles-delivery.md`) and EP-AI-08 (`engineering-principles-ai.md`; its Product Teams line binds once `pt-product-ontology` agrees, Management domain map, Decisions from review, "Are the engineering principles approved as standards?", condition 1). It also rests on guidelines rules 8 and 9 (*Established*) and guide 5, "Generate the human and machine interfaces" and "Keep the MCP catalog in sync" (*Established*); rule 14 (*Proposed*) appears only as an open question. No catalog entry restates them.

## Used by

| Journey | Stage |
| --- | --- |
| `pt:journey/existing-product-ontology-build` | 20, Generation of the MCP tool catalog (written for this one) |
| `pt:journey/initial-ontology-establishment` | 17, Generation of the first MCP tool catalog |

Also, per the graph, `pt:journey/ai-agent-misbehaviour`, `pt:journey/contract-change-implementation`, `pt:journey/catalog-first-behavior-change`, `pt:journey/agent-tool-exposure-request`, `pt:journey/catalog-error-correction`, `pt:journey/shared-asset-change-response`, `pt:journey/contract-and-tool-release-cycle`, `pt:journey/guideline-change-adoption`, `pt:journey/pre-release-ontology-check`, and the Technical Team's `tech:journey/mcp-generator-release`, `tech:journey/mcp-catalog-pipeline-adoption`, `tech:journey/mcp-specification-change-uptake`, `tech:journey/generator-fault-correction` and `tech:journey/mcp-catalog-refresh-setup`. Not read for this entry beyond their names.

## Specification

[`../specifications/mcp-catalog-generation.feature`](../specifications/mcp-catalog-generation.feature)

## Contract

[`../contracts/mcp-catalog-generation.md`](../contracts/mcp-catalog-generation.md) (draft)

## Open questions

1. *Decided (Product Ontology 8 and 10):* reported, not rejected, unless an approved standard or the team's own adopted check makes it blocking.
2. *Decided (Product Ontology 7):* from `OpenAPI.yaml` and `permissions.yaml` after implementation.
3. *Decided (Product Ontology 7):* every documented operation; exposure selects a subset. Whether exposure runs before or after generation in a journey is not stated.
4. No context-map row carries the trigger from the delivery pipeline (DevOps, `pt:capability/delivery-pipeline-operation`) into Contracts & MCP tool catalog, though guide 5 places the refresh in the delivery pipeline. *Decided* (third open register, pt3-043.8, 10 December 2026): a two-way row DevOps and Contracts & MCP tool catalog carries the pipeline run that regenerates the MCP tool catalog, and the generation result back. The row is drawn; `pt.undecided.pipeline-regeneration-handover-not-agreed` is retired.
5. The Technical Team's row "MCP generators" has no cross-domain contract yet (the Technical Team's to write), so what a generator release promises the team is not recorded.
