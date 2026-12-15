---
id: pt:catalog/capability/api-documentation
status: accepted
steward: pt:role/contract-and-tool-curator
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [pt:capability/api-documentation]
sources:
  - ontologies/product-team/knowledge-graph/graph.yaml
  - ontologies/product-team/domain-models/domain-map.md
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/product-team/domain-models/journey-map.md
  - pt:catalog/contract/contract-definition
  - guidelines/product-ontology/05-contracts-and-tools.md
  - guidelines/product-ontology/README.md
  - mgmt:rag/organizational-operating-model
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Product Ontology 7)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Product Ontology 8)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Product Ontology 10)
---

# API documentation

The team can keep its product's API documentation complete and in step with its contracts (graph description, meaning unchanged).

## Where it sits

Contracts & MCP tool catalog subdomain, Product Ontology domain, Product Team ("Capability and cross-domain contracts, API documentation, `permissions.yaml` and the generated MCP catalog", Product Team domain map). (A subdomain says where the responsibility lives; it does not act.) The documented API is implemented in Product engineering (graph relation "implementation of the documented API"); the documentation and contract tooling comes from the Technical Team's API documentation & contract tooling (graph relation "source of API documentation and contract tooling").

## Roles

- Accountable: Contract and tool curator (`pt:role/contract-and-tool-curator`).
- Contributing: Product engineer (`pt:role/product-engineer`), "implementation of the documented API".

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate. Mode: deterministic, with an AI-autonomous secondary mode. Provider: in-house. Reason given in the graph: "Reference documentation is generated from the contracts; AI writes the explanatory text within set limits, reviewed afterwards."

## Starts when

- A contract is approved or changed (`pt:journey/contract-change-implementation`, stage 4; `pt:journey/catalog-first-behavior-change`, stage 5).
- In `pt:journey/feature-delivery`, stage 2: the catalog and contracts are being confirmed ready for planned work, and the documentation must be in step with them.

## Ends when

Every API operation of the product carries complete documentation, in step with its approved contract, and the human-readable and machine-readable descriptions have been generated from the same metadata, ready for the MCP catalog to be regenerated (guide 5, *Established*).

## Exceptions

Settled by the guidelines (*Established*, no catalog entry):

- The documentation describes the exposed interface; the contract defines the obligation. Documentation adds no obligation the contract does not hold (guide 5; guidelines rule 7).
- An operation's description is at most eight sentences (guide 5).

Decided 7 December 2026 (steward survey):

- Documentation goes on to guide 5 (*Established*) while no Technical Team documentation standard is maintained; a missing standard does not stop it (Product Ontology 8; needs agreement from `tech-ai-agent-engineering` and `tech-delivery-practices-tooling`).
- "Stale" documentation means documentation out of step with the capability contract or with the OpenAPI document (Product Ontology 8).
- Missing or stale documentation is a finding for the team's release decision; it blocks only where an approved standard, or a check the team adopted into its own pipeline, makes it blocking (Product Ontology 10, as amended).
- `OpenAPI.yaml`, with `permissions.yaml`, is the input from which the MCP tool catalog is generated after implementation (Product Ontology 7).

Not settled (open questions):

- No product API exists yet in this repository's generic Product Team; what "the product's API" covers is the product's own (`CLAUDE.md`, Known gaps).

## Rules it depends on

- Guide 5, "Document at the point of implementation" and "Generate the human and machine interfaces" (*Established*): every operation carries its purpose, when to use it, inputs and outputs, schemas, return codes and error conditions, and a description of up to eight sentences; human and machine descriptions are generated from the same implementation metadata.
- Guidelines rule 8 (*Established*): every API operation carries complete OpenAPI documentation and a `permissions.yaml` entry, and the MCP catalog is regenerated from them automatically.
- Guidelines rule 14 (*Proposed*): CI rejects missing or stale documentation and permission entries.
- No catalog entry restates these; whether one should is parked (method question).
- EP-ARC-03 Boundaries are written down and crossed only through a published contract ([engineering-principles-architecture.md](../../../technical/knowledge-catalog/policies/engineering-principles-architecture.md), Technical Team, approved standard).

## Used by

- `pt:journey/feature-delivery`, stage 2, "Confirmation that the catalog and contracts are ready" (with Catalog change control and Contract definition).
- Also, per the journey maps: `pt:journey/contract-change-implementation` (stage 4), `pt:journey/catalog-first-behavior-change` (stage 5), `pt:journey/contract-and-tool-release-cycle` (stage 3), and the Technical Team's `tech:journey/api-documentation-standard-revision` (stage 5) and `tech:journey/openapi-generation-onboarding` (stage 1). Written for the first.

## Specification

[`../specifications/api-documentation.feature`](../specifications/api-documentation.feature)

## Contract

[`../contracts/api-documentation.md`](../contracts/api-documentation.md) (draft)

## Open questions

1. *Decided (Product Ontology 8 and 10):* reported as a finding, not rejected unless a blocking check applies; an operation without complete documentation is left out of the MCP catalog and named.
2. Guide 5 generates the documentation "from the same implementation metadata" as the code, while the graph says it is "generated from the contracts": which is the source when they differ was not recorded beyond "the contract defines the intended obligation; OpenAPI describes its exposed interface". *Decided* (third open register, pt3-043.4, 10 December 2026): the documentation is generated from the implementation metadata and checked against the contracts; a difference is a finding in the pre-release report, not a stop (contract guarantee 8). The graph's mode reason is to be reworded to match.
3. The graph relates this capability to the Technical Team's API documentation & contract tooling; the Product Team context map carries only "MCP generators" into Contracts & MCP tool catalog.
4. What "set limits" bound the AI-written explanatory text (graph mode reason), and how often the review afterwards happens.
5. Whether the documentation reaches Product engineering on the row "contracts, MCP catalog" or is Product engineering's own output (cross-domain contract, open question 3).
