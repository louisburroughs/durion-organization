---
id: tech:catalog/capability/openapi-specification-generation
status: accepted
steward: tech:role/api-contract-steward
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [tech:capability/openapi-specification-generation]
sources:
  - ontologies/technical/domain-models/domain-map.md (Delivery Practices & Tooling, API documentation & contract tooling; purpose; scope decisions "DevOps, CI/CD & reliability" and "Production operations")
  - ontologies/technical/domain-models/context-map.md (API documentation & contract tooling to MCP tool generation, "OpenAPI.yaml, permissions.yaml"; Technical standards to API documentation & contract tooling, "API documentation standards"; external party "Specification bodies OpenAPI · MCP · OKF"; domain coupling)
  - ontologies/technical/domain-models/journey-map.md
  - ontologies/product-team/domain-models/journey-map.md
  - ontologies/product-team/domain-models/context-map.md
  - guidelines/product-ontology/05-contracts-and-tools.md
  - tech:catalog/policy/tools-development-sandboxes-are-non-production
  - pt:catalog/contract/api-documentation
  - tech:catalog/contract/ci-cd-practices-pipeline-tooling-to-devops-pipeline-tooling-ci-checks
  - ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (tech2-032)
  - ontologies/management/domain-models/reviews/open-register-2/confirm-apply/ROUND-2-OUTCOME.md (Q-126)
---

# API description generation

Provides tooling that generates a product's API description from its code (graph description).

## Where it sits

API documentation & contract tooling subdomain, Delivery Practices & Tooling domain, Technical Team. (A subdomain says where the responsibility lives; it does not act.) The graph relates it to the Product Team's Product engineering, as the "running of the generation for the team's APIs", and to MCP tool generation (AI & Agent Engineering) as the "destination of OpenAPI.yaml as generator input". The Technical context map carries "OpenAPI.yaml, permissions.yaml" from this subdomain to MCP tool generation ("OpenAPI and permission files are the inputs to MCP generation"), "API documentation standards" into it from Technical standards, and "OpenAPI specification" into it from the specification bodies through the anti-corruption layer.

## Roles

- Accountable: API contract steward (`tech:role/api-contract-steward`).
- Contributing: MCP generator maintainer (`tech:role/mcp-generator-maintainer`), for the "requirements of the MCP generators on the generated OpenAPI.yaml".
- When a Product Team runs the generation: its Contract and tool curator and Product engineer (`pt:role/contract-and-tool-curator`, `pt:role/product-engineer`; `pt:journey/existing-product-ontology-build`, stage 19; `pt:journey/contract-and-tool-release-cycle`, stage 3) and its Delivery engineer (`pt:role/delivery-engineer`; `tech:journey/openapi-generation-onboarding`, stage 3).

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate. Mode: deterministic. Provider: in-house. Reason given in the graph: "The specification is generated from the API source by code, with no judgement on each run."

## Starts when

- The tooling is to be built or revised: a team starts exposing an API or moves to the shared generation tooling (`tech:journey/openapi-generation-onboarding`, stage 2), the API documentation standards are revised (`tech:journey/api-documentation-standard-revision`, stage 4), the contract method is released (`tech:journey/specification-method-release`, stage 4), or the MCP generators' input requirements change (`tech:journey/mcp-generator-release`, stage 1; `tech:journey/mcp-catalog-refresh-setup`, stage 1).
- A Product Team runs the tooling on its own API source: when it aligns existing API documentation (`pt:journey/existing-product-ontology-build`, stage 19) or updates its API documentation in a release (`pt:journey/contract-and-tool-release-cycle`, stage 3).

## Ends when

A release of the OpenAPI generation tooling, saying what it generates from and what the generated document holds, is available (*Proposed:* "a release of the OpenAPI generation tooling"); or, when a team runs it, the team has the product's `OpenAPI.yaml` generated from its API source (*Proposed:* "the OpenAPI document").

## Exceptions

Settled by recorded decisions or *Established* guidelines:

- The Technical Team runs no team's pipeline and nothing in production; Product Teams run the tooling themselves (Technical domain map, Delivery Practices & Tooling and scope decisions; [policy](../policies/tools-development-sandboxes-are-non-production.md); guide 5, "The Technical Team provides the generators and the pipeline tooling; each Product Team runs them in its own pipelines").
- The tooling is developed and tested only in the Technical Team's tools-development sandboxes ([policy](../policies/tools-development-sandboxes-are-non-production.md)).
- The machine-readable description is generated from the same implementation metadata as the human-readable one (guide 5, "Generate the human and machine interfaces", *Established*). The tooling generates; it adds no obligation the team's annotations and contracts do not hold.
- Only standards approved by the Management Team's Standards subdomain bind a team; the API documentation standard the tooling follows is EP-OPS-06, approved (Technical domain map, Decisions from review, "Who approves technical standards?").
- The tooling reaches a Product Team only on the row "pipeline tooling, CI checks", to DevOps (open register 2, Q-126, extending tech2-032; Open questions, 1, closed).

Not settled; each is an open question:

- What the tooling does when an operation's documentation is incomplete (Open questions, 3).
- Generation for technologies other than the current annotation mechanism (guide 5, "Language independence", *Proposed*) (Open questions, 4).

## Rules it depends on

- [Tools-development sandboxes are non-production and are for the Technical Team's tools development](../policies/tools-development-sandboxes-are-non-production.md) (Technical Team, draft).
- Product-ontology guide 5, "Document at the point of implementation" and "Generate the human and machine interfaces" (*Established*), and guidelines rules 7 and 8 as the Product Team's API documentation applies them (`pt:catalog/contract/api-documentation`). No catalog entry restates them.
- Guide 5, "Language independence" and the proposed CI controls (*Proposed*): shown only as open questions.
- [Engineering principles: delivery](../policies/engineering-principles-delivery.md) (Technical Team, accepted), EP-OPS-06.
- [Engineering principles: architecture](../policies/engineering-principles-architecture.md) (Technical Team, accepted), EP-ARC-03.

## Used by

- `pt:journey/existing-product-ontology-build`, stage 19, "Alignment of existing API documentation and permissions".
- `pt:journey/contract-and-tool-release-cycle`, stage 3, "Update of API documentation".
- `tech:journey/openapi-generation-onboarding`, stage 2, "Configuration of generation tooling".
- `tech:journey/mcp-generator-release`, stage 1, "Intake of the input contracts".
- `tech:journey/mcp-catalog-refresh-setup`, stage 1, "Check of generator inputs".
- `tech:journey/api-documentation-standard-revision`, stage 4, "Update of generation and checks".
- `tech:journey/specification-method-release`, stage 4, "Alignment with contract tooling".
- `tech:journey/delivery-tooling-fault-response`, stage 3, "Warning of adopters".

## Specification

[`../specifications/openapi-specification-generation.feature`](../specifications/openapi-specification-generation.feature)

## Contract

[`../contracts/openapi-specification-generation.md`](../contracts/openapi-specification-generation.md) (draft). The release crosses to MCP tool generation on [`api-documentation-contract-tooling-to-mcp-tool-generation-openapi-yaml-permissions-yaml`](../contracts/api-documentation-contract-tooling-to-mcp-tool-generation-openapi-yaml-permissions-yaml.md) (draft).

## Open questions

1. **The route to Product Teams.** *Closed* (open register 2, Q-126, extending tech2-032; confirmed by The Board on 10 December 2026): a release of the tooling reaches Product Teams only on the row "pipeline tooling, CI checks" (CI/CD practices & pipeline tooling to DevOps, `pt:subdomain/devops`), and DevOps takes it into the team's pipeline; the generated document stays with the team; no row carries a release from API documentation & contract tooling to a Product Team; a fault warning goes to DevOps on its own row (tech4-056). The Product Team's API documentation contract records the gap from its side (`pt:catalog/contract/api-documentation`, open question 3); closing it there is the Product Team's. Who runs the generation in the team is a role question, left open.
2. **Configuration in a team's pipeline.** `tech:journey/openapi-generation-onboarding`, stage 2, names only the API contract steward for "Configuration of generation tooling", and stage 3 has the team run it. Whether the configuration is done by the Technical Team with the team, or handed to the team as guidance, is not recorded; the Technical Team runs nothing in a team's pipeline either way.
3. **Incomplete documentation.** Whether generation stops, or produces a document and leaves the rejection to Documentation and permissions checks (`tech:capability/documentation-and-permissions-checks`, CI/CD practices & pipeline tooling), is not recorded. The pipeline must reject an incomplete description (EP-OPS-06). Still open: whether that is generation stopping or a separate check. Needs agreement from the CI/CD side of this domain.
4. **Other technologies.** Guide 5 proposes that other languages may produce an equivalent `OpenAPI.yaml` by native annotations, schema generation or specification-first workflows, with "the Technical Team" validating generators; the domain map places validation of generators for other languages in MCP tool generation, not here. Which subdomain validates OpenAPI generation for another technology is not recorded.
5. **Which OpenAPI specification version** the tooling produces, and how a change of the specification reaches it through the anti-corruption layer, is not recorded (no capability of this subdomain tracks the OpenAPI specification; MCP specification tracking covers the MCP one).
6. **Requirements of the MCP generators** on the generated document are a contributing role's input in the graph; no record says what they are or how they are agreed (cross-domain contract, open question 1).
7. **Whether the generated document is tied to a catalog version.** The Product Team's glossary proposes a "tie to the catalog version" for the API documentation; whether the tooling records it is not stated.
