---
id: pt:catalog/capability/contract-definition
status: accepted
steward: pt:role/contract-and-tool-curator
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [pt:capability/contract-definition]
sources:
  - ontologies/product-team/knowledge-graph/graph.yaml
  - ontologies/product-team/domain-models/domain-map.md
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/product-team/domain-models/journey-map.md
  - pt:catalog/policy/catalog-updated-before-behavior-changes
  - pt:catalog/contract/feature-implementation
  - guidelines/product-ontology/05-contracts-and-tools.md
  - guidelines/product-ontology/03-knowledge-authority.md
  - mgmt:rag/organizational-operating-model
---

# Contract definition

The team can write and maintain the capability contracts and cross-domain contracts that make its catalog rules enforceable (graph description, meaning unchanged).

## Where it sits

Contracts & MCP tool catalog subdomain, Product Ontology domain, Product Team ("Capability and cross-domain contracts, API documentation, `permissions.yaml` and the generated MCP catalog", Product Team domain map). (A subdomain says where the responsibility lives; it does not act.) The rules come from Catalog stewardship & change control (row "rules to enforce"); the contracts go to Product engineering (row "contracts, MCP catalog"; [cross-domain contract](../contracts/contracts-mcp-tool-catalog-to-product-engineering-contracts-mcp-catalog.md)). Templates come from the Technical Team's Specification & contract methods (graph relation "source of specification and contract templates").

## Roles

- Accountable: Contract and tool curator (`pt:role/contract-and-tool-curator`).
- Contributing: Catalog steward (`pt:role/catalog-steward`), "approved rules the contracts enforce"; Product engineer (`pt:role/product-engineer`), "implementation of the contracts in the product".

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate. Mode: AI-led and human-approved. Provider: in-house. Reason given in the graph: "AI can write contracts from catalog rules; a role holder approves each because contracts bind other domains and enforce meaning."

## Starts when

- An approved catalog change reaches a capability or a link between domains (guide 3, Change control, step 5; `pt:journey/catalog-first-behavior-change`, stage 5).
- In `pt:journey/feature-delivery`, stage 2: planned work needs the contracts to describe the behaviour before it is built.

## Ends when

The capability or cross-domain contract is approved by the Contract and tool curator, points to the approved rules and scenarios it enforces, and is available to Product engineering to build to (row "contracts, MCP catalog": "Code is built to the contracts").

## Exceptions

Settled by a catalog rule or the guidelines:

- A rule that is not yet approved in the catalog is not made enforceable ([catalog updated before behaviour changes](../policies/catalog-updated-before-behavior-changes.md); guidelines rule 2, *Established*).
- A contract adds no rule: business meaning stays in the catalog (guide 5, "Backend contracts", *Established*).
- A cross-domain contract is written only for a link the context maps carry: between domains, only agreed messages cross (`CLAUDE.md`, context-map design rules).
- The Contract and tool curator declines a drafted contract: it does not stand (graph mode reason).

- The Technical Team's contract template and error scheme are an optional input the team fits to its own choices; only a standard approved in Standards binds (steward survey, Product Development 3; confirmed as settling this question on 10 December 2026).

Not settled (open questions):

- What follows when a contract change is incompatible with what Product engineering has built (guide 5, Proposed CI controls).

## Rules it depends on

- [The catalog is updated before the product's behaviour changes](../policies/catalog-updated-before-behavior-changes.md) (Product Team, draft).
- Guide 5, "Backend contracts" (*Established*): one capability contract normally per capability; cross-domain contracts define what is exposed and required, the owning domain, permitted interactions and shared semantics; link each contract to its capability, scenarios, rules and ADRs or DDRs. Guidelines rule 7 (*Established*): APIs and events implement domain relationships; they don't define their semantics. No catalog entry restates them.
- Approved engineering principles EP-OPS-01, EP-OPS-02 and EP-OPS-03 ([engineering-principles-delivery.md](../../../technical/knowledge-catalog/policies/engineering-principles-delivery.md), Technical Team): failures classed by what the caller does next, in one shared shape, with "not here yet" kept apart from "not there".

## Used by

- `pt:journey/feature-delivery`, stage 2, "Confirmation that the catalog and contracts are ready" (with Catalog change control and API documentation).
- Also, per the journey maps: `pt:journey/contract-change-implementation` (stage 1), `pt:journey/catalog-first-behavior-change` (stage 5), `pt:journey/catalog-error-correction` (stage 6), `pt:journey/contract-and-tool-release-cycle` (stage 1), `pt:journey/guideline-change-adoption` (stage 5), and the Technical Team's `tech:journey/contract-compatibility-check-lifecycle` (stage 4), `tech:journey/ontology-coaching-engagement` (stage 4) and `tech:journey/specification-method-release` (stage 5). Written for the first.

## Specification

[`../specifications/contract-definition.feature`](../specifications/contract-definition.feature)

## Contract

[`../contracts/contract-definition.md`](../contracts/contract-definition.md) (draft)

## Open questions

1. *Decided* (Product Development 3): the template and error scheme are an optional input; they bind only once approved as a standard in Standards.
2. The graph has the templates come from Specification & contract methods to this capability, while the context-map row "specification & contract templates" lands in Catalog stewardship & change control, not in Contracts & MCP tool catalog.
3. What follows an incompatible contract change (guide 5 proposes CI checks of contract compatibility; not ratified).
4. Whether a contract the Contract and tool curator approves also needs the team's agreement when it binds another domain ("contracts bind other domains", graph mode reason).
5. How the team asks another team for a missing context-map link when a hand-over needs one.
