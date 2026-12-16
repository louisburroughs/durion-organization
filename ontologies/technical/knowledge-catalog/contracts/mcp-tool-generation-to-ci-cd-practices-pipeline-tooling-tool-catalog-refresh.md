---
id: tech:catalog/contract/mcp-tool-generation-to-ci-cd-practices-pipeline-tooling-tool-catalog-refresh
status: accepted
steward: tech:role/mcp-generator-maintainer
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: cross-domain
context_map_link:
  from: tech:subdomain/mcp-tool-generation
  to: tech:subdomain/ci-cd-practices-pipeline-tooling
  carries: "tool-catalog refresh"
  maps: [ontologies/technical/domain-models/context-map.md]
graph_nodes: [tech:subdomain/mcp-tool-generation, tech:subdomain/ci-cd-practices-pipeline-tooling]
sources:
  - ontologies/technical/domain-models/context-map.md
  - ontologies/technical/domain-models/domain-map.md
  - ontologies/technical/domain-models/journey-map.md
  - ontologies/technical/knowledge-graph/graph.yaml
  - guidelines/product-ontology/README.md
  - guidelines/product-ontology/05-contracts-and-tools.md
  - tech:catalog/capability/tool-catalog-refresh-in-pipelines
  - tech:catalog/specification/tool-catalog-refresh-in-pipelines
  - tech:catalog/contract/tool-catalog-refresh-in-pipelines
  - tech:catalog/contract/mcp-tool-catalog-generation
  - tech:catalog/policy/tools-development-sandboxes-are-non-production
  - tech:catalog/capability/mcp-catalog-refresh
  - tech:catalog/contract/mcp-catalog-refresh
---

# MCP tool generation to CI/CD practices & pipeline tooling, tool-catalog refresh: cross-domain contract

Promises CI/CD practices & pipeline tooling catalog refresh steps that each run a released generator version, packaged in a tools-development sandbox, for it to offer to Product Teams that run them in their own pipelines so that each team's MCP tool catalog is regenerated on every delivery. Both sides are in the Technical Team, in different domains. The name "catalog refresh step" is *Proposed*.

## Context-map link realized

- Technical Team context map, section 1, subdomain connections: "MCP tool generation | CI/CD practices & pipeline tooling | tool-catalog refresh | The tool catalog is refreshed on every delivery" (`ontologies/technical/domain-models/context-map.md`).
- Domain coupling, between domains: "Knowledge Engineering, AI & Agent Engineering, Architecture & Standards → Delivery Practices & Tooling | Customer–supplier | Ontology checks, contracts, MCP generation and standards all end up as pipeline tooling."

The link is inside one team, so only the Technical map shows it. The graph agrees: the capability `relates_to` CI/CD practices & pipeline tooling for the "running of the catalog refresh as a pipeline step".

## Owner

MCP tool generation (Technical Team, AI & Agent Engineering) owns the meaning of what crosses: which released generator version a step runs and what it reads and produces. CI/CD practices & pipeline tooling (Technical Team, Delivery Practices & Tooling) is its customer and owns how the step is offered to Product Teams as pipeline tooling. (A subdomain says where the responsibility lives; the accountable role is a separate question.)

Source capability: `tech:capability/tool-catalog-refresh-in-pipelines`. On the CI/CD side, *MCP catalog refresh* (`tech:capability/mcp-catalog-refresh`) provides "the pipeline step that refreshes the MCP tool catalog on every delivery"; where the two divide the work is open (open question 1).

## Exposed

| What | Kind of fact | Personal data | When it is available |
| --- | --- | --- | --- |
| A catalog refresh step | A pipeline step that runs a named released generator version on a team's `OpenAPI.yaml` and `permissions.yaml`, regenerating the team's MCP tool catalog on every delivery | no | Once it has been packaged from a released version in a tools-development sandbox (capability contract, preconditions 1 to 3, guarantees 1 to 3); *Proposed:* whether a test result is needed first is open (precondition 4) |
| *Proposed.* That no step is available yet | That nothing has been made available | no | On asking |

## Required

| What | Kind of fact | Personal data | When it is needed |
| --- | --- | --- | --- |
| Nothing is recorded as flowing back on this row | The row runs one way | no | *Proposed:* Open: whether CI/CD practices & pipeline tooling reports packaging faults or which teams use the step (open question 3) |

## Permitted interactions

Kind of interface: **customer–supplier** inside the Technical Team (Technical context map, domain coupling). Not an approval gate on any Product Team.

| Who (subdomain or role) | May | May not |
| --- | --- | --- |
| MCP tool generation | Make a catalog refresh step available; say which released version it runs and what it reads and produces | Package an unreleased generator version; package or test outside a tools-development sandbox; run the step in a team's pipeline or in production; generate, hold or change a team's catalog; set or assume a permission; require a team to use the step (capability contract, guarantees 1 to 6) |
| CI/CD practices & pipeline tooling | Offer the step to Product Teams as pipeline tooling | Change which generator version a step runs or what it produces; run the step in a team's pipeline or in production (Technical domain map, scope decisions). *Proposed:* Open: whether it may package a generator version itself (open question 1) |

## Shared meaning

| Term | Glossary | Note |
| --- | --- | --- |
| MCP generator | Technical Team | In the glossary (draft) |
| Generator version | Technical Team | In the glossary (draft) |
| MCP tool catalog | Product Team | In the glossary (candidate term) |
| Catalog refresh step | Technical Team | In the glossary (draft) |

## Error behaviour

| When | Code | What the other side does next |
| --- | --- | --- |
| *Proposed.* A step is asked for before one has been made available | `tech.not-ready.catalog-refresh-step-not-published` | Waits for, or asks for, a step |
| A step would be packaged from a generator version whose release has not been approved | `tech.not-ready.generator-release-not-approved` | Nothing crosses; nothing changes for the other side |
| *Proposed.* A named step does not exist | `tech.not-found.catalog-refresh-step-not-found` | Checks which step is meant |
| MCP tool generation is asked through this link to run the step for a team, change a team's catalog, set a permission or require a team to use the step | `tech.declined.outside-tool-catalog-refresh-in-pipelines` | The Product Team decides and runs its own pipeline; only an approved standard binds a team |
| *Proposed.* It is needed which side packages the generator as a step | `tech.undecided.catalog-refresh-packaging-line-not-drawn` | Either side stops and raises the open question |
| *Proposed.* It is needed whether the row "MCP generators" also carries the step | `tech.undecided.catalog-refresh-step-route-to-teams` | Either side stops and raises the open question |

## Links

- Capability contracts on each side: [`tool-catalog-refresh-in-pipelines.md`](tool-catalog-refresh-in-pipelines.md). CI/CD side: [`mcp-catalog-refresh.md`](mcp-catalog-refresh.md).
- Specifications: [`../specifications/tool-catalog-refresh-in-pipelines.feature`](../specifications/tool-catalog-refresh-in-pipelines.feature)
- Rules: [`../policies/tools-development-sandboxes-are-non-production.md`](../policies/tools-development-sandboxes-are-non-production.md); guidelines rule 8 and guide 5 (Established).
- Decisions: Technical domain map, purpose; Delivery Practices & Tooling ("Product Teams run their own pipelines and operations. The Technical Team provides the practices and the tooling."); scope decisions "DevOps, CI/CD & reliability" and "Production operations".

## Open questions

1. The line between packaging the generators as a step (Tool-catalog refresh in pipelines, MCP tool generation) and providing the pipeline step (MCP catalog refresh, CI/CD practices & pipeline tooling); both graph descriptions say much the same. Needs agreement from `tech-delivery-practices-tooling`.
2. *Partly closed* (Delivery Practices & Tooling 4; open register, tech-033): CI/CD practices & pipeline tooling releases the step to DevOps on "pipeline tooling, CI checks and release practice". Whether "MCP generators" also carries it stays open; needs agreement from `pt-product-ontology`.
3. Whether anything comes back: packaging faults, or which teams use the step.
