---
id: tech:catalog/capability/mcp-catalog-refresh
status: accepted
steward: tech:role/pipeline-tooling-engineer
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [tech:capability/mcp-catalog-refresh]
sources:
  - "ontologies/technical/domain-models/domain-map.md (Delivery Practices & Tooling, CI/CD practices & pipeline tooling: \"checks that reject missing or stale documentation and permissions and that refresh the MCP catalog\"; purpose \"Practices and tooling, not execution\" and \"Demonstrate, don't police\"; scope decisions \"DevOps, CI/CD & reliability\" and \"Production operations\")"
  - "ontologies/technical/domain-models/context-map.md (section 1: MCP tool generation | CI/CD practices & pipeline tooling | tool-catalog refresh | The tool catalog is refreshed on every delivery; section 2, Delivery Practices & Tooling to Product Teams, open host service; section 4, Product Teams: CI/CD practices & pipeline tooling | pipeline tooling, CI checks | Out to the team)"
  - "ontologies/product-team/domain-models/context-map.md (Technical Team: DevOps | pipeline tooling, CI checks | Into the Product Team)"
  - "ontologies/product-team/domain-models/journey-map.md (Responding to a change in a shared model, generator or validation tool, stage 4)"
  - "ontologies/technical/domain-models/journey-map.md (Putting the MCP catalog refresh into a product's pipeline, stage 2; Setting up the MCP catalog refresh in a team's pipeline, stage 2; Correcting a faulty MCP generator, stage 5)"
  - "ontologies/technical/knowledge-graph/graph.yaml (capability, basis map, mode and mode reason, owner and contributing roles, relations)"
  - "guidelines/product-ontology/README.md (rule 8, Established; rule 14, Proposed)"
  - "guidelines/product-ontology/05-contracts-and-tools.md (Keep the MCP catalog in sync, Established; Enforce authorization at execution time, Established; proposed CI controls, Proposed)"
  - tech:catalog/contract/mcp-tool-generation-to-ci-cd-practices-pipeline-tooling-tool-catalog-refresh
  - tech:catalog/contract/ci-cd-practices-pipeline-tooling-to-devops-pipeline-tooling-ci-checks
  - tech:catalog/capability/tool-catalog-refresh-in-pipelines
  - tech:catalog/contract/tool-catalog-refresh-in-pipelines
  - tech:catalog/policy/tools-development-sandboxes-are-non-production
  - pt:catalog/capability/mcp-catalog-generation
  - pt:catalog/contract/mcp-catalog-generation
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Product Ontology 8)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Product Ontology 19)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (tech-033)
---

# MCP catalog refresh

Provide the pipeline step that refreshes the MCP tool catalog on every delivery (graph description, meaning unchanged). CI/CD practices & pipeline tooling offers the step to Product Teams as pipeline tooling; each team runs it in its own pipeline, and the catalog it refreshes is the team's.

## Where it sits

Subdomain **CI/CD practices & pipeline tooling**, in the Technical Team's **Delivery Practices & Tooling** domain. The domain map names the work in the subdomain's responsibility ("checks ... that refresh the MCP catalog"). A subdomain says where the responsibility lives; it does not act.

The graph relates the capability to:

- **MCP tool generation** (AI & Agent Engineering), "source of the generators the step runs". The row "tool-catalog refresh" carries a packaged step from there to this subdomain (Technical context map, section 1), realized in [`mcp-tool-generation-to-ci-cd-practices-pipeline-tooling-tool-catalog-refresh`](../contracts/mcp-tool-generation-to-ci-cd-practices-pipeline-tooling-tool-catalog-refresh.md). That contract gives this side "Offer the step to Product Teams as pipeline tooling" and denies it changing "which generator version a step runs or what it produces".
- The Product Team's **Contracts & MCP tool catalog**, "destination of the refreshed tool catalog". No context-map row runs from this subdomain to Contracts & MCP tool catalog: the catalog is refreshed inside the team's own pipeline and stays in the team (Open questions, 3).
- Onward to Product Teams, the row "pipeline tooling, CI checks" runs from this subdomain to the team's **DevOps** (both teams' context maps; open host service, "Tooling the teams run themselves"), realized in [`ci-cd-practices-pipeline-tooling-to-devops-pipeline-tooling-ci-checks`](../contracts/ci-cd-practices-pipeline-tooling-to-devops-pipeline-tooling-ci-checks.md), whose open question 1 lists "the tool-catalog refresh" among what the row also carries. *Proposed:* this entry uses that row to offer the step (Open questions, 2).
- **A neighbouring candidate:** *Tool-catalog refresh in pipelines* (`tech:capability/tool-catalog-refresh-in-pipelines`, MCP tool generation) "packages the generators so the MCP tool catalog is regenerated on every delivery" ([entry](tool-catalog-refresh-in-pipelines.md)). Where the line runs is not recorded (Open questions, 1).

## Roles

- **Accountable:** Pipeline tooling engineer (`tech:role/pipeline-tooling-engineer`).
- **Contributing:** MCP generator maintainer (`tech:role/mcp-generator-maintainer`), "Packaging of the MCP generators as the refresh step"; API contract steward (`tech:role/api-contract-steward`), "Supply of OpenAPI.yaml and permissions.yaml as refresh inputs".
- **Beside it in this journey** (`pt:journey/shared-asset-change-response`, stage 4, "Regeneration of contracts and MCP catalog"): the Product Team's Contract and tool curator (`pt:role/contract-and-tool-curator`) and Product engineer (`pt:role/product-engineer`). In the Technical journeys the team's Delivery engineer (`pt:role/delivery-engineer`) installs the step (`tech:journey/mcp-catalog-refresh-setup`, stage 3).

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate, from the graph: mode **deterministic**; provider **in-house**. Reason given there: "The refresh is a scripted pipeline step that regenerates the catalog from its sources with no judgement on each run." So, given the same `OpenAPI.yaml`, `permissions.yaml` and generator version, the step gives the same catalog each time.

## Starts when

- **A step is to be offered:** a catalog refresh step has been made available on the row "tool-catalog refresh" (the cross-domain contract, Exposed), whether a first one, or one that runs a newly released or corrected generator version (`tech:journey/generator-fault-correction`, stage 5, "Release of the corrected generator into the refresh step"; `tech:journey/mcp-catalog-refresh-setup`, trigger "a new generator version is released").
- **A team's pipeline runs the step:** on every delivery (graph description; guidelines rule 8 and guide 5, *Established*). In this journey, stage 4: after the Technical Team has notified a change, withdrawal or fault in a shared asset (stage 1) and the team has assessed its dependency and adapted its model (stages 2 and 3), the team's delivery runs the step, with MCP catalog generation in the same stage.

## Ends when

- For an offer: the step, saying which released generator version it runs, is available to the Product Teams' DevOps to take into their own pipelines (*Proposed:* "catalog refresh step", the name the neighbouring entry proposes).
- For a team's run: the step has refreshed the team's MCP tool catalog from the team's current `OpenAPI.yaml` and `permissions.yaml`. The catalog, its revalidation (this journey, stage 5, Catalog change control) and what the team does with it are the team's.

## Exceptions

Settled by a recorded decision, a domain or context map, a catalog contract, an *Established* guideline or the graph (candidate):

- **Only a step made available on "tool-catalog refresh" is offered, unchanged.** This side may not change which generator version a step runs or what it produces (cross-domain contract, Permitted interactions); that step runs only a released generator version (`tech:catalog/contract/tool-catalog-refresh-in-pipelines`, guarantee 1).
- **Regenerated on every delivery, from the team's own files** (guidelines rule 8; guide 5, "Keep the MCP catalog in sync"; both *Established*).
- **No permission is assumed and the catalog is not access control.** Authorization is enforced at execution time (guide 5, *Established*).
- **The team runs it; the Technical Team runs nothing.** "Product Teams run their own pipelines and operations. The Technical Team provides the practices and the tooling" (Technical domain map, Delivery Practices & Tooling; scope decisions "DevOps, CI/CD & reliability" and "Production operations"). Anything the Technical Team runs while preparing an offer runs in its tools-development sandboxes ([policy](../policies/tools-development-sandboxes-are-non-production.md)).
- **It binds no team.** Only approved standards bind a team ("Demonstrate, don't police"; open host service).
- **Offered as a pipeline step, only once released after the permission-mapping test.** MCP tool generation releases a generator version only after testing its permission mapping against an approved standard applying Business Support's security policy; CI/CD practices & pipeline tooling then offers it as a pipeline step (decision, Product Ontology 19).
- **On a fault, adopters are warned and advised, not required, to move.** Teams that adopted a step running a faulty generator version are warned at once with the risk and a workaround, and advised, not required, to move to a corrected version (decision, Product Ontology 19).
- **Missing or stale inputs are left out and named.** Generation leaves out an operation with a missing input (no permissions entry, no maintained documentation standard), names it and marks the catalog incomplete; "stale" means out of step with the capability contract or the `OpenAPI.yaml` document (decision, Product Ontology 8).
- **Not here:** writing and releasing generator versions (*MCP tool catalog generation*); the documentation and permissions checks ([entry](documentation-and-permissions-checks.md)); warning teams of a faulty generator (AI & Agent Engineering, this journey's stage 1); generating, owning, revalidating and exposing a product's catalog (the Product Team).

Not settled; each is an open question:

- The line with *Tool-catalog refresh in pipelines* (Open questions, 1).
- Which generator versions count as supported, and whether a withdrawn version's step leaves the offer (Open questions, 4).
- Whether the step refreshes against the delivered or the deployed API version (Open questions, 6).

## Rules it depends on

- [Tools-development sandboxes are non-production and are for the Technical Team's tools development](../policies/tools-development-sandboxes-are-non-production.md) (Technical Team, draft).
- Product ontology guidelines, [rule 8](../../../../guidelines/product-ontology/README.md#the-rules-on-one-page) and [guide 5](../../../../guidelines/product-ontology/05-contracts-and-tools.md), "Keep the MCP catalog in sync" and "Enforce authorization at execution time" (*Established*). Rule 14 and guide 5's proposed CI controls (*Proposed*) appear only as open questions.
- Technical domain map, purpose, Delivery Practices & Tooling and scope decisions. No catalog entry restates them.
- [Engineering principles: delivery](../policies/engineering-principles-delivery.md) (Technical Team, accepted), EP-OPS-06: the tool catalog is built only from the generated description and the published permissions catalog.
- [Engineering principles: AI](../policies/engineering-principles-ai.md) (Technical Team, accepted), EP-AI-08.
- No law bears on this capability as far as the repository records.

## Used by

| Journey | Stage |
| --- | --- |
| `pt:journey/shared-asset-change-response` | 4, Regeneration of contracts and MCP catalog (written for this one) |
| `tech:journey/mcp-catalog-pipeline-adoption` | 2, Packaging of the generator as a pipeline step |
| `tech:journey/mcp-catalog-refresh-setup` | 2, Packaging of the generator as a pipeline step |
| `tech:journey/generator-fault-correction` | 5, Release of the corrected generator into the refresh step |

## Specification

[`../specifications/mcp-catalog-refresh.feature`](../specifications/mcp-catalog-refresh.feature)

## Contract

[`../contracts/mcp-catalog-refresh.md`](../contracts/mcp-catalog-refresh.md) (draft). Inbound: [`mcp-tool-generation-to-ci-cd-practices-pipeline-tooling-tool-catalog-refresh`](../contracts/mcp-tool-generation-to-ci-cd-practices-pipeline-tooling-tool-catalog-refresh.md); onward, *Proposed*: [`ci-cd-practices-pipeline-tooling-to-devops-pipeline-tooling-ci-checks`](../contracts/ci-cd-practices-pipeline-tooling-to-devops-pipeline-tooling-ci-checks.md) (both draft).

## Personal data

None is needed. The step reads a product's operation descriptions and permission entries, not the data those operations handle.

## Open questions

1. **The line with Tool-catalog refresh in pipelines.** Both graph descriptions say much the same; both capabilities sit in stage 2 of both Technical journeys. The cross-domain contract already gives MCP tool generation "which released generator version a step runs and what it reads and produces" and this subdomain "how the step is offered to Product Teams as pipeline tooling". *Proposed* (from this domain): packaging stays with *Tool-catalog refresh in pipelines*; this capability offers the packaged step to the teams, says which step runs which released version, and keeps the offer current. The alternative is to merge the two, which moves an owner. Needs agreement from `tech-ai-agent-engineering`.
2. **The route to a team.** *Proposed:* "pipeline tooling, CI checks" (to DevOps), as the neighbouring cross-domain contract's Permitted interactions ("Offer the step to Product Teams as pipeline tooling") and the onward contract's open question 1 suggest. The alternative, "MCP generators" (MCP tool generation to Contracts & MCP tool catalog), is left open by the neighbouring entry. That onward contract's Exposed table lists only the dependency watch tooling so far. Needs agreement from `pt-product-ontology` and `tech-ai-agent-engineering`.
2a. *Applied* (Delivery Practices & Tooling 4, under open register tech-033): a step is released like any pipeline tooling, directly on the row "pipeline tooling, CI checks", versioned with Semantic Versioning, approved by a Pipeline tooling engineer other than the builder. Question 2 stays open for the row "MCP generators".
3. **The graph's destination.** The graph names Contracts & MCP tool catalog as the destination of the refreshed catalog; no row runs there from this subdomain, and the catalog never leaves the team. Whether the relation is only descriptive is not recorded.
4. **A faulty or withdrawn generator version.** *Partly closed* (Product Ontology 19): on a fault, adopting teams are warned at once with the risk and a workaround, and advised, not required, to move. Still open: which versions count as supported, and what happens to the offer of a withdrawn version. Earlier text: This journey starts with notice of a fault or withdrawal, and `tech:journey/generator-fault-correction` releases a corrected generator into the refresh step. No source says whether an offered step that runs a faulty version is withdrawn from the offer, kept with a warning, or simply superseded, nor which versions count as supported. No scenario states it.
5. *Closed* (Product Ontology 8): an operation with a missing input is left out, named, and the catalog marked incomplete; "stale" means out of step with the capability contract or `OpenAPI.yaml`. Earlier text: Rule 8 (*Established*) requires both for every operation; rejection in CI is rule 14 (*Proposed*). Whether the step stops, leaves the operation out or reports it is not decided (the same question as the neighbouring entry's open question 3 and `pt:catalog/capability/mcp-catalog-generation`, open question 1).
6. **Delivered or deployed version.** Guide 5's proposed CI controls refresh against the deployed API version; the graph and rule 8 say "on every delivery".
7. **Role question, parked:** who holds the Pipeline tooling engineer role is for the Management domain map's open questions.
