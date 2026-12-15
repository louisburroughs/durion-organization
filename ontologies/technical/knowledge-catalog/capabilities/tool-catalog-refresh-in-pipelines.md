---
id: tech:catalog/capability/tool-catalog-refresh-in-pipelines
status: accepted
steward: tech:role/mcp-generator-maintainer
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [tech:capability/tool-catalog-refresh-in-pipelines]
sources:
  - ontologies/technical/domain-models/domain-map.md (AI & Agent Engineering, MCP tool generation; Delivery Practices & Tooling, CI/CD practices & pipeline tooling; purpose rules "Practices and tooling, not execution" and "Demonstrate, don't police"; scope decisions "DevOps, CI/CD & reliability" and "Production operations")
  - ontologies/technical/domain-models/context-map.md (section 1, "MCP tool generation | CI/CD practices & pipeline tooling | tool-catalog refresh | The tool catalog is refreshed on every delivery"; section 2, "Knowledge Engineering, AI & Agent Engineering, Architecture & Standards → Delivery Practices & Tooling | Customer–supplier"; section 4, "MCP tool generation | MCP generators | Out to the team" and "CI/CD practices & pipeline tooling | pipeline tooling, CI checks | Out to the team")
  - ontologies/technical/domain-models/journey-map.md (Putting the MCP catalog refresh into a product's pipeline; Setting up the MCP catalog refresh in a team's pipeline)
  - ontologies/product-team/domain-models/journey-map.md (Changing product behavior through the catalog first, stage 7; Releasing a product version to production, stage 2; Keeping contracts, API documentation and the MCP catalog in step, stage 5; pipeline lifecycle journey, stage 2)
  - ontologies/technical/knowledge-graph/graph.yaml (capability, mode, role and journeys; basis "map")
  - guidelines/product-ontology/README.md (rule 8, Established; rule 14, Proposed)
  - guidelines/product-ontology/05-contracts-and-tools.md (Keep the MCP catalog in sync, Established; Language independence and its proposed CI controls, Proposed)
  - tech:catalog/policy/tools-development-sandboxes-are-non-production
  - tech:catalog/capability/mcp-tool-catalog-generation
  - tech:catalog/contract/mcp-tool-catalog-generation
  - pt:catalog/capability/mcp-catalog-generation
  - pt:catalog/contract/mcp-catalog-generation
  - ontologies/management/domain-models/reviews/open-register-4/FINAL-SET.md (tech4-062)
---

# Tool-catalog refresh in pipelines

Packages the generators so the MCP tool catalog is regenerated on every delivery (graph description, meaning unchanged). It turns a released generator version into a step a Product Team can put in its own delivery pipeline; it runs that step for no team, and it holds, changes and decides nothing in any team's tool catalog.

## Where it sits

Subdomain **MCP tool generation**, in the Technical Team's **AI & Agent Engineering** domain ("Portable generators that turn OpenAPI and `permissions.yaml` into the MCP tool catalog, and validation of generators for other languages", Technical domain map). (A subdomain says where the responsibility lives; it does not act.)

- **CI/CD practices & pipeline tooling** (Delivery Practices & Tooling): the graph relates the capability to it for the "running of the catalog refresh as a pipeline step", and the context map carries "tool-catalog refresh" from MCP tool generation to it ("The tool catalog is refreshed on every delivery"; section 1). Its own responsibility includes "checks ... that refresh the MCP catalog" (domain map). Cross-domain contract: [`mcp-tool-generation-to-ci-cd-practices-pipeline-tooling-tool-catalog-refresh.md`](../contracts/mcp-tool-generation-to-ci-cd-practices-pipeline-tooling-tool-catalog-refresh.md) (draft, written with this entry).
- **A neighbouring candidate there:** *MCP catalog refresh* (`tech:capability/mcp-catalog-refresh`, CI/CD practices & pipeline tooling, owned by the Pipeline tooling engineer): "Provide the pipeline step that refreshes the MCP tool catalog on every delivery", relating to MCP tool generation as "source of the generators the step runs". Both capabilities sit in the same stage of the two Technical journeys that use them. Where the line between them runs is not recorded (Open questions, 1).
- **Same subdomain:** *MCP tool catalog generation* writes and releases the generator versions this capability packages ([entry](mcp-tool-catalog-generation.md)).
- **Product Teams:** each team runs the step in its own pipeline and owns the catalog it produces, in **Contracts & MCP tool catalog** (`pt:capability/mcp-catalog-generation`) and **DevOps** (`pt:capability/delivery-pipeline-operation`). Which row carries the packaged step on to a team is not recorded (Open questions, 2).

## Roles

- **Accountable:** MCP generator maintainer (`tech:role/mcp-generator-maintainer`).
- **Contributing:** none recorded in the graph. The Technical journeys name the Pipeline tooling engineer (`tech:role/pipeline-tooling-engineer`) with the MCP generator maintainer in the packaging stage (`tech:journey/mcp-catalog-pipeline-adoption` and `tech:journey/mcp-catalog-refresh-setup`, stage 2). In this journey's stage 7 the Product Team's Contract and tool curator (`pt:role/contract-and-tool-curator`) and the MCP generator maintainer are named; in `pt:journey/production-release`, stage 2, the Delivery engineer and Product engineer.

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate, from the graph: mode **deterministic**; provider **in-house**. Reason given there: "Once packaged, regeneration on every delivery is a pipeline step with no judgement; a role owns the packaging rules." This entry takes the accountable role, the MCP generator maintainer, as the role that owns the packaging rules; what those rules are is not recorded.

## Starts when

- A generator version has been released by *MCP tool catalog generation* and is to be packaged as a pipeline step (`tech:journey/mcp-catalog-refresh-setup`, trigger: "a new generator version is released"; stage 2).
- A Product Team asks for its MCP tool catalog to be refreshed automatically on delivery (`tech:journey/mcp-catalog-pipeline-adoption`, trigger; stage 2), or exposes its product's API to agents (`tech:journey/mcp-catalog-refresh-setup`, trigger).
- In this journey (`pt:journey/catalog-first-behavior-change`), stage 7, "Regeneration of the MCP tool catalog": after the team has updated its contracts and permissions (stage 5) and released the change to engineering (stage 6), the packaged step regenerates the team's catalog in the team's own pipeline, with MCP catalog generation in the same stage.

## Ends when

A packaged step that runs a released generator version (*Proposed:* "catalog refresh step") is available to CI/CD practices & pipeline tooling on the "tool-catalog refresh" row. When a team has taken the step into its own pipeline, the capability's part in a delivery ends when the step has regenerated the team's MCP tool catalog from the team's current `OpenAPI.yaml` and `permissions.yaml`; the catalog, and what the team does with it, are the team's (MCP catalog generation, stage 7; Agent tool exposure).

## Exceptions

Settled by a recorded decision, a domain or context map, the graph (candidate), a guideline or a catalog rule:

- **Only a released generator version is packaged.** A version goes to teams only once the MCP generator maintainer has approved its release (`tech:catalog/contract/mcp-tool-catalog-generation`, guarantee 3); an unreleased version "goes nowhere".
- **Regenerated on every delivery, from the team's own files.** "Every API operation carries complete OpenAPI documentation and a `permissions.yaml` entry, and the MCP catalog is regenerated from them automatically" (guidelines rule 8, Established); "Regenerate the artifacts and refresh the MCP catalog automatically as part of the delivery pipeline" (guide 5, Keep the MCP catalog in sync, Established).
- **No permission is assumed and the catalog is not access control.** "Filtering the tool list is not a substitute for access control"; authorization is enforced at execution time (guide 5, Established).
- **Packaged and tested only in the Technical Team's tools-development sandboxes** ([policy](../policies/tools-development-sandboxes-are-non-production.md)).
- **The team runs it; the Technical Team runs nothing.** "Product Teams run their own pipelines and operations. The Technical Team provides the practices and the tooling" (Technical domain map, Delivery Practices & Tooling; scope decisions "DevOps, CI/CD & reliability" and "Production operations"); "The Technical Team provides the generators and the pipeline tooling; each Product Team runs them in its own pipelines" (guide 5).
- **It binds no team.** The step is offered; only standards approved by the Management Team's Standards subdomain bind a team (Technical domain map, "Demonstrate, don't police").
- **A stale permission entry gets no tool and does not stop delivery.** The step refreshes the rest, names the stale entry as a finding in the pre-release report, blocks only where an approved standard or a check the team adopted makes it blocking, and never edits or deletes the entry (fourth open register, tech4-062, option A; draft).
- **Not here:** writing and releasing generator versions (*MCP tool catalog generation*); validating generators in other languages (*Generator validation for other languages*); generating `OpenAPI.yaml` and keeping the permissions file tooling (API documentation & contract tooling); the documentation and permissions checks (*Documentation and permissions checks*, CI/CD practices & pipeline tooling); generating, owning and exposing a product's catalog (the Product Team).

Not settled; each is an open question:

- The line with *MCP catalog refresh* (Open questions, 1).
- The route of the step to a Product Team (Open questions, 2).
- Whether the step refreshes against the deployed API version or the delivered one (Open questions, 4).
- Whether a packaged step needs a test result before it is made available, and how a step running a faulty generator version is withdrawn (Open questions, 5).

## Rules it depends on

- [Tools-development sandboxes are non-production and are for the Technical Team's tools development](../policies/tools-development-sandboxes-are-non-production.md) (Technical Team, draft).
- Product ontology guidelines, [rule 8](../../../../guidelines/product-ontology/README.md#the-rules-on-one-page) and [guide 5](../../../../guidelines/product-ontology/05-contracts-and-tools.md), "Keep the MCP catalog in sync" (Established). Rule 14 and guide 5's "Proposed CI controls" (Proposed) appear only as open questions. No catalog entry restates them.
- Technical domain map, purpose, Delivery Practices & Tooling and scope decisions "DevOps, CI/CD & reliability" and "Production operations". No catalog entry.
- No law is stated here.

## Used by

| Journey | Stage |
| --- | --- |
| `pt:journey/catalog-first-behavior-change` | 7, Regeneration of the MCP tool catalog (written for this one) |
| `pt:journey/production-release` | 2, Build and verification in the pipeline |
| `pt:journey/delivery-pipeline-lifecycle` | 2, Wiring of tests and ontology checks |
| `pt:journey/contract-and-tool-release-cycle` | 5, Generation of the MCP catalog |
| `tech:journey/mcp-catalog-pipeline-adoption` | 2, Packaging of the generator as a pipeline step |
| `tech:journey/mcp-catalog-refresh-setup` | 2, Packaging of the generator as a pipeline step |

## Specification

[`../specifications/tool-catalog-refresh-in-pipelines.feature`](../specifications/tool-catalog-refresh-in-pipelines.feature)

## Contract

[`../contracts/tool-catalog-refresh-in-pipelines.md`](../contracts/tool-catalog-refresh-in-pipelines.md) (draft). Cross-domain: [`../contracts/mcp-tool-generation-to-ci-cd-practices-pipeline-tooling-tool-catalog-refresh.md`](../contracts/mcp-tool-generation-to-ci-cd-practices-pipeline-tooling-tool-catalog-refresh.md) (draft), for the "tool-catalog refresh" row.

## Personal data

None is needed. The step reads a product's operation descriptions and permission entries, not the data those operations handle. Whether an operation touches personal data is the team's to record.

## Open questions

1. **The line with MCP catalog refresh.** This capability "packages the generators so the MCP tool catalog is regenerated on every delivery" (MCP tool generation); *MCP catalog refresh* "provide[s] the pipeline step that refreshes the MCP tool catalog on every delivery" (CI/CD practices & pipeline tooling). Both are used in stage 2 of both Technical journeys, with the MCP generator maintainer and the Pipeline tooling engineer. Whether they are one capability, or where packaging ends and providing the step begins, is not recorded; the answer could move the capability's owner. Needs agreement from `tech-delivery-practices-tooling`.
2. **The route to a team.** The step reaches CI/CD practices & pipeline tooling on "tool-catalog refresh"; from there it could reach the team as "pipeline tooling, CI checks" (to DevOps), or the generator itself reaches the team as "MCP generators" (to Contracts & MCP tool catalog). This journey's stage 7 names only the Contract and tool curator; the Technical journeys have the Delivery engineer install it. Which row carries the step on is not recorded. Needs agreement from `tech-delivery-practices-tooling` and `pt-product-ontology`.
3. **Missing or stale inputs.** Rule 8 (Established) requires complete documentation and a permissions entry for every operation; rejecting missing or stale ones in CI is rule 14 (Proposed). Decided for missing inputs: an operation lacking documentation is left out in MCP tool generation or a `permissions.yaml` entry and reports it without stopping delivery (decisions-steward-survey, AI & Agent Engineering 4). Decided for stale documentation (second confirmation cycle, 10 December 2026, Q-006, which retires `pt.undecided.ci-rejection-of-stale-documentation`): the refresh step does not reject stale entries itself; stale documentation is a finding in the pre-release report, and it blocks only where an approved standard or a check the team adopted makes it blocking (`pt.declined.blocking-check-failed`, raised by that check, not by the refresh step); no new code. Decided (third open register, tech3-042): `tech.undecided.catalog-refresh-stale-input-handling-not-defined` is narrowed to stale permission entries. Decided (fourth open register, tech4-062, option A; draft): a stale permission entry (for an operation the current `OpenAPI.yaml` no longer has, or no longer has in that form) gets no tool; the rest is refreshed; the entry is named as a pre-release report finding; delivery is not stopped unless an approved standard or a check the team adopted makes it blocking; the step never edits or deletes the entry (contract guarantee 5). The code is no longer raised. Only the stale-entry case has a scenario.
4. **Delivered or deployed version.** Guide 5's proposed CI controls say "refresh the catalog against the deployed API version" (Proposed); the graph and rule 8 say "on every delivery". Which version of the API the refresh describes is not decided.
5. **Testing and withdrawal of a step.** The sandbox policy says tools are developed and tested in sandboxes, but no source says a packaged step must pass a test before it is made available, nor how a step that runs a faulty generator version is withdrawn (`tech:journey/generator-fault-correction` uses *MCP catalog refresh*, not this capability).
6. **The packaging rules.** The graph says "a role owns the packaging rules"; what they are is not recorded.
7. **Role question, parked:** who holds the MCP generator maintainer role is a role question for the Management domain map's open questions.
