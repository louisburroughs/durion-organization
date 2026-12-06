---
id: pt:catalog/capability/mcp-catalog-generation
status: draft
steward: TBD
version: 0.1.0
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
---

# MCP catalog generation

The team can generate its product's MCP tool catalog from its contracts and permissions, using the Technical Team's generators (graph description, meaning unchanged).

## Where it sits

Contracts & MCP tool catalog subdomain, Product Ontology domain, Product Team ("Capability and cross-domain contracts, API documentation, `permissions.yaml` and the generated MCP catalog", Product Team domain map). (A subdomain says where the responsibility lives; it does not act.) It spans, per the graph:

- The Technical Team's MCP tool generation, "source of MCP generators" (context-map row "Contracts & MCP tool catalog | MCP generators | Into the Product Team"). The Technical Team provides the generators; each Product Team runs them in its own pipelines (guide 5).
- Product engineering, "destination of the generated MCP catalog" (context-map row "Contracts & MCP tool catalog | Product engineering | contracts, MCP catalog | Code is built to the contracts; the MCP catalog is generated from them"; cross-domain contract [`contracts-mcp-tool-catalog-to-product-engineering-contracts-mcp-catalog`](../contracts/contracts-mcp-tool-catalog-to-product-engineering-contracts-mcp-catalog.md)).

## Roles

Candidates from the graph; none is agreed.

- Accountable: Contract and tool curator (`pt:role/contract-and-tool-curator`).
- Contributing: Product engineer (`pt:role/product-engineer`), "integration of the generated MCP catalog into the product".

## How it is done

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

Not settled (open questions):

- Whether incomplete or stale inputs are rejected in the pipeline (guidelines rule 14, *Proposed*).
- Whether the catalog is generated from the contracts (graph description) or from the OpenAPI documentation generated from implementation metadata (guide 5).
- Whether the catalog holds every documented operation or only those Agent tool exposure decides to expose to the product's AI agent.

## Rules it depends on

No catalog policy or invariant governs it yet. It rests on guidelines rules 8 and 9 (*Established*) and guide 5, "Generate the human and machine interfaces" and "Keep the MCP catalog in sync" (*Established*); rule 14 (*Proposed*) appears only as an open question. No catalog entry restates them.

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

1. Whether a catalog generated from incomplete or stale inputs is rejected in the pipeline (guidelines rule 14, *Proposed*), or only reported as incomplete.
2. The source of generation: the graph says "from its contracts and permissions"; guide 5 says from `OpenAPI.yaml` and `permissions.yaml`, generated from implementation metadata (the same tension as API documentation's open question 2).
3. Whether the catalog holds every documented operation, or only the tools Agent tool exposure (`pt:capability/agent-tool-exposure`, same stage) decides to expose, and in what order the two run.
4. No context-map row carries the trigger from the delivery pipeline (DevOps, `pt:capability/delivery-pipeline-operation`) into Contracts & MCP tool catalog, though guide 5 places the refresh in the delivery pipeline.
5. The Technical Team's row "MCP generators" has no cross-domain contract yet (the Technical Team's to write), so what a generator release promises the team is not recorded.
