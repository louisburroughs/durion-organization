---
id: tech:catalog/contract/mcp-catalog-refresh
status: accepted
steward: tech:role/pipeline-tooling-engineer
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: tech:capability/mcp-catalog-refresh
graph_nodes: [tech:capability/mcp-catalog-refresh]
sources:
  - tech:catalog/capability/mcp-catalog-refresh
  - tech:catalog/specification/mcp-catalog-refresh
  - tech:catalog/policy/tools-development-sandboxes-are-non-production
  - tech:catalog/contract/mcp-tool-generation-to-ci-cd-practices-pipeline-tooling-tool-catalog-refresh
  - tech:catalog/contract/ci-cd-practices-pipeline-tooling-to-devops-pipeline-tooling-ci-checks
  - tech:catalog/contract/tool-catalog-refresh-in-pipelines
  - pt:catalog/contract/mcp-catalog-generation
  - ontologies/technical/domain-models/domain-map.md
  - ontologies/technical/domain-models/context-map.md
  - ontologies/product-team/domain-models/journey-map.md
  - ontologies/technical/knowledge-graph/graph.yaml
  - guidelines/product-ontology/README.md
  - guidelines/product-ontology/05-contracts-and-tools.md
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Product Ontology 8)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Product Ontology 19)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (tech-033)
  - tech:catalog/policy/engineering-principles-delivery
  - tech:catalog/policy/engineering-principles-ai
---

# MCP catalog refresh: capability contract

Promises every Product Team a catalog refresh step, offered as pipeline tooling, that runs a named released generator version and, in the team's own pipeline, refreshes the team's MCP tool catalog from its current `OpenAPI.yaml` and `permissions.yaml` on every delivery; and promises that the Technical Team runs the step for no team, changes no step it offers, assumes no permission and requires nothing of a team. Written for `pt:journey/shared-asset-change-response`, stage 4. The name "catalog refresh step" is *Proposed*; whether the row "MCP generators" also carries the step is open (open question 2).

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| A catalog refresh step | A pipeline step that runs a named released generator version on a team's `OpenAPI.yaml` and `permissions.yaml` | MCP tool generation, on the row "tool-catalog refresh" ([cross-domain contract](mcp-tool-generation-to-ci-cd-practices-pipeline-tooling-tool-catalog-refresh.md), Exposed) | no | always, to offer |
| The team's OpenAPI.yaml and permissions.yaml | The team's current API documentation and the permissions each operation requires | The Product Team's Contracts & MCP tool catalog, read inside the team's own pipeline; supplied as refresh inputs with the API contract steward's help (graph, contributing role) | no | for a team's run; never crosses to the Technical Team |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| An offered catalog refresh step | The step, saying which released generator version it runs, available to take into a team's own pipeline | Product Teams' DevOps, on "pipeline tooling, CI checks and release practice" (decision, Delivery Practices & Tooling 4; open register, tech-033) | no |
| *Proposed.* That no step is offered yet | That nothing has been offered | Whoever asks | no |

The refreshed MCP tool catalog is not an output of this capability: it is produced in the team's own pipeline and is the team's (`pt:catalog/contract/mcp-catalog-generation`, guarantee 2).

## Preconditions

1. To offer: a catalog refresh step has been made available on "tool-catalog refresh" (scenario "A catalog refresh step is offered to the Product Teams as pipeline tooling", Given; cross-domain contract, Exposed; made true by *Tool-catalog refresh in pipelines*, its guarantee 3).
2. *Proposed.* To offer: it is settled which side packages a generator version as a step. Open (entry, open question 1); until then the step is taken as made available by MCP tool generation and is not packaged here.
3. *Proposed.* For a team's run: the team has taken the step into its own pipeline, and its `OpenAPI.yaml` and `permissions.yaml` are current (scenario "A team's own pipeline refreshes its MCP tool catalog after a shared asset change", Given; `pt:catalog/contract/mcp-catalog-generation`, preconditions 1 and 2).

## Guarantees

1. Each offered step says which released generator version it runs, and every Product Team's DevOps can take it into its own pipeline; no team is required to (scenario "A catalog refresh step is offered to the Product Teams as pipeline tooling"; Technical domain map, "Demonstrate, don't police"; Technical context map, open host service).
2. An offered step runs the version and produces what it did when it was made available; nothing is offered as a step that was not made available on "tool-catalog refresh" (scenario "The offer leaves the step as it was made available"; cross-domain contract, Permitted interactions).
3. In a team's own pipeline, on every delivery, the step refreshes the team's MCP tool catalog from the team's current `OpenAPI.yaml` and `permissions.yaml`, and *Proposed:* the same inputs and generator version give the same catalog (scenario "A team's own pipeline refreshes its MCP tool catalog after a shared asset change"; guidelines rule 8 and guide 5, *Established*; graph mode reason, candidate).
4. The step gives no tool a permission `permissions.yaml` does not list for its operation, changes none of the team's contracts, API documentation or permission entries, and is never offered as access control (scenario "The refresh assumes nothing and decides nothing for the team"; guide 5, "Enforce authorization at execution time", *Established*).
5. The Technical Team runs the step for no team and in no production environment; the refreshed catalog and its revalidation are the team's (scenarios "The Technical Team runs the step for no team" and "A team's own pipeline refreshes ...", last Then; Technical domain map, scope decisions; journey stage 5).

6. A step is offered only for a generator version MCP tool generation released after testing its permission mapping against an approved standard applying Business Support's security policy (decision, Product Ontology 19).
7. When a generator version a step runs is found faulty, adopting teams are warned at once with the risk and a workaround, and are advised, not required, to move to a corrected version; no team's step is removed or replaced for it (decision, Product Ontology 19; the warning itself is AI & Agent Engineering's).
8. In a team's run, an operation with a missing input (no permissions entry, no maintained documentation standard) is left out of the catalog, named, and the catalog is marked incomplete; an input out of step with the capability contract or `OpenAPI.yaml` counts as stale (decision, Product Ontology 8).
9. A step is offered as pipeline tooling like any other release of it: directly to Product Teams on the row "pipeline tooling, CI checks and release practice", versioned with Semantic Versioning, approved by a Pipeline tooling engineer other than the builder (decision, Delivery Practices & Tooling 4; open register, tech-033).

Not promised, because nothing recorded supports it: which generator versions count as supported, and what happens to the offer of a withdrawn version (open question 4); against which API version the catalog is refreshed (open question 6).

## Error behaviour

Codes marked (existing) are in the Technical Team's `contracts/errors.md`; the others are new and are reported in the run notes.

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| A step is to be offered, or is asked for, before any has been made available on "tool-catalog refresh" | `tech.not-ready.catalog-refresh-step-not-published` (existing) | Nothing is offered (precondition 1; guarantee 2) | Waits for, or asks MCP tool generation for, a step |
| *Proposed.* A named step is to be offered, read or withdrawn and none with that identity exists | `tech.not-found.catalog-refresh-step-not-found` (existing) | Nothing is offered, returned or withdrawn | Checks which step is meant |
| *Proposed.* This capability is asked to package a generator version as a step | `tech.undecided.catalog-refresh-packaging-line-not-drawn` (existing) | Nothing is packaged here (precondition 2) | Stops and raises the open question (entry, open question 1) |
| *Proposed.* An offered step runs a generator version that has been withdrawn, and its offer is to be withdrawn, kept or superseded | `tech.undecided.catalog-refresh-step-withdrawal-not-defined` | The offer is not changed on an assumed rule; for a fault, guarantee 7 applies | Stops and raises the open question (entry, open question 4); the warning to teams is AI & Agent Engineering's |
| *Proposed.* It is needed whether the catalog is refreshed against the delivered or the deployed API version | `tech.undecided.catalog-refresh-api-version-not-defined` (existing) | Nothing is described as refreshed against a version on an assumed rule | Stops and raises the open question (entry, open question 6) |
| The capability is asked to run the step for a team or in production, change which version a step runs or what it produces, hold or change a team's catalog or files, set a permission, decide a product agent's tools or require a team to take the step | `tech.declined.outside-mcp-catalog-refresh` | None of it is done (guarantees 2, 4 and 5) | The team runs the step and owns its catalog (MCP catalog generation, Agent tool exposure, Permissions catalog maintenance, Delivery pipeline operation); MCP tool generation decides what a step runs |

## Rules enforced

- [`tech:catalog/policy/tools-development-sandboxes-are-non-production`](../policies/tools-development-sandboxes-are-non-production.md): guarantee 5.
- Product ontology guidelines, rule 8 and guide 5, "Keep the MCP catalog in sync" and "Enforce authorization at execution time" (*Established*): guarantees 3 and 4. Rule 14 and guide 5's proposed CI controls (*Proposed*): only the `undecided` row on the API version. No catalog entry.
- Decisions, Product Ontology 8 and 19 (Product Team decisions from the steward survey; no catalog entry): guarantees 6, 7 and 8.
- Technical domain map, purpose and scope decisions "DevOps, CI/CD & reliability" and "Production operations": guarantees 1 and 5. No catalog entry.
- [tech:catalog/policy/engineering-principles-delivery](../policies/engineering-principles-delivery.md) (EP-OPS-06): which term it enforces is open.
- [tech:catalog/policy/engineering-principles-ai](../policies/engineering-principles-ai.md) (EP-AI-08): which term it enforces is open.

## Related capabilities

Edges to other capabilities of `pt:journey/shared-asset-change-response` only. Report only; proposed.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| `tech:capability/mcp-catalog-refresh` | parallel_with | `pt:capability/mcp-catalog-generation` | Both in stage 4, "Regeneration of contracts and MCP catalog"; the team regenerates and owns its catalog in the delivery pipeline (its guarantee 2), and the step offered here is what a team's pipeline can run for that (guarantee 3). Needs agreement from `pt-product-ontology` |
| `tech:capability/mcp-catalog-refresh` | precedes | `pt:capability/catalog-change-control` | Journey order (stage 4, then stage 5, "Revalidation"); the refreshed catalog is the team's to revalidate (guarantee 5). Not `requires`: revalidation does not depend on this step having been offered |

Outside this journey, and so not reported as edges: the step comes from *Tool-catalog refresh in pipelines* (precondition 1).

## Links

- Capability entry: [`../capabilities/mcp-catalog-refresh.md`](../capabilities/mcp-catalog-refresh.md)
- Specification: [`../specifications/mcp-catalog-refresh.feature`](../specifications/mcp-catalog-refresh.feature)
- Rules: [`../policies/tools-development-sandboxes-are-non-production.md`](../policies/tools-development-sandboxes-are-non-production.md); [guidelines, rule 8](../../../../guidelines/product-ontology/README.md#the-rules-on-one-page); [guide 5](../../../../guidelines/product-ontology/05-contracts-and-tools.md)
- Decisions: Technical domain map, purpose ("Practices and tooling, not execution"; "Demonstrate, don't police"); Delivery Practices & Tooling; scope decisions "DevOps, CI/CD & reliability" and "Production operations".
- Cross-domain contracts it relies on: [`mcp-tool-generation-to-ci-cd-practices-pipeline-tooling-tool-catalog-refresh.md`](mcp-tool-generation-to-ci-cd-practices-pipeline-tooling-tool-catalog-refresh.md) (inbound); onward, *Proposed*, [`ci-cd-practices-pipeline-tooling-to-devops-pipeline-tooling-ci-checks.md`](ci-cd-practices-pipeline-tooling-to-devops-pipeline-tooling-ci-checks.md), whose Exposed table does not yet list the step.

## Open questions

1. The line with *Tool-catalog refresh in pipelines* (entry, open question 1); precondition 2 is open. Needs agreement from `tech-ai-agent-engineering`.
2. *Partly closed* (Delivery Practices & Tooling 4; open register, tech-033): a step is released like any pipeline tooling, directly on the row "pipeline tooling, CI checks" (guarantee 9). Whether the row "MCP generators" also carries it stays with the entry's open question 2; needs agreement from `pt-product-ontology`.
3. The graph's destination, Contracts & MCP tool catalog, has no row from this subdomain (entry, open question 3).
4. What happens to the offer of a withdrawn generator version, and which versions count as supported (entry, open question 4). A fault is settled by guarantee 7 (Product Ontology 19).
5. *Closed* (Product Ontology 8): guarantee 8.
6. Delivered or deployed API version (entry, open question 6).
