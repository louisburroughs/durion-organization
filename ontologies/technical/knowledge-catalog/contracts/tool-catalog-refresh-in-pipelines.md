---
id: tech:catalog/contract/tool-catalog-refresh-in-pipelines
status: accepted
steward: tech:role/mcp-generator-maintainer
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: tech:capability/tool-catalog-refresh-in-pipelines
graph_nodes: [tech:capability/tool-catalog-refresh-in-pipelines]
sources:
  - tech:catalog/capability/tool-catalog-refresh-in-pipelines
  - tech:catalog/specification/tool-catalog-refresh-in-pipelines
  - tech:catalog/policy/tools-development-sandboxes-are-non-production
  - tech:catalog/contract/mcp-tool-catalog-generation
  - pt:catalog/contract/mcp-catalog-generation
  - ontologies/technical/domain-models/domain-map.md
  - ontologies/technical/domain-models/context-map.md
  - ontologies/technical/domain-models/journey-map.md
  - ontologies/product-team/domain-models/journey-map.md
  - ontologies/technical/knowledge-graph/graph.yaml
  - guidelines/product-ontology/README.md
  - guidelines/product-ontology/05-contracts-and-tools.md
  - ontologies/technical/domain-models/decisions-steward-survey.md (AI & Agent Engineering 4)
  - ontologies/management/domain-models/reviews/open-register-2/CONFIRMATIONS.md (point 16)
  - ontologies/management/domain-models/reviews/open-register-2/confirm-apply/ROUND-2-OUTCOME.md (Q-006)
  - ontologies/management/domain-models/reviews/open-register-4/FINAL-SET.md (tech4-062)
---

# Tool-catalog refresh in pipelines: capability contract

Promises CI/CD practices & pipeline tooling, and through it every Product Team that chooses to use it, a pipeline step that runs only a released generator version and, in the team's own pipeline, regenerates the team's MCP tool catalog from its current `OpenAPI.yaml` and `permissions.yaml` on every delivery; and promises every team that the Technical Team runs the step for no team, assumes no permission, decides nothing in the team's catalog and requires nothing of the team. Written for `pt:journey/catalog-first-behavior-change`, stage 7. The name "catalog refresh step" is *Proposed*.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| A released generator version | A generator version whose release the MCP generator maintainer has approved | MCP tool generation, by *MCP tool catalog generation* (same subdomain; `tech:catalog/contract/mcp-tool-catalog-generation`, guarantee 3) | no | always, to package |
| A ready sandbox | That a tools-development sandbox is set up for packaging and testing the step | *Proposed:* Tools-development sandboxes. Open: no context-map row from that subdomain to this one | no | always, to package |
| The need for a step | A Product Team's request for its catalog to be refreshed on delivery, a team exposing its API to agents, or a new released generator version | Trigger of `tech:journey/mcp-catalog-pipeline-adoption` and `tech:journey/mcp-catalog-refresh-setup`. *Proposed:* Open: no context-map row carries a team's request to this subdomain | no | to package a new step |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| A catalog refresh step | A pipeline step that runs a named released generator version on a team's `OpenAPI.yaml` and `permissions.yaml` | CI/CD practices & pipeline tooling, by the "tool-catalog refresh" row | no |
| *Proposed.* That no step is available yet | That nothing has been made available | Whoever asks | no |

The regenerated MCP tool catalog is not an output of this capability: it is produced in the team's own pipeline and is the team's (MCP catalog generation, `pt:catalog/contract/mcp-catalog-generation`, guarantee 2).

## Preconditions

1. To package: the generator version has been released; the MCP generator maintainer approved it (entry, Exceptions; specification, "Only a released generator version is packaged as a catalog refresh step"; made true by *MCP tool catalog generation*, guarantee 3).
2. To package or test: a tools-development sandbox is ready ([sandbox policy](../policies/tools-development-sandboxes-are-non-production.md), points 1 and 2; same scenario).
3. To make available: a catalog refresh step has been packaged (specification, "A catalog refresh step is made available to pipeline tooling", Given).
4. *Proposed.* To make available: Open. Whether a step must first pass a test in the sandbox, and who accepts the result, is not recorded (entry, open question 5).

## Guarantees

1. A catalog refresh step runs only a released generator version, and *Proposed:* says which one; no version awaiting release is packaged (scenario "Only a released generator version is packaged as a catalog refresh step"; `tech:catalog/contract/mcp-tool-catalog-generation`, guarantee 3). Saying which version is *Proposed* shape.
2. A step is packaged and tested only in a tools-development sandbox, never in a team's pipeline or in production (same scenario; sandbox policy).
3. A packaged step is made available to CI/CD practices & pipeline tooling on the "tool-catalog refresh" row, and no Product Team is required to use it (scenario "A catalog refresh step is made available to pipeline tooling"; Technical context map, section 1; Technical domain map, "Demonstrate, don't police").
4. In a team's own pipeline, the step regenerates the team's MCP tool catalog on every delivery from the team's current `OpenAPI.yaml` and `permissions.yaml` (scenario "A Product Team's own pipeline regenerates its MCP tool catalog on every delivery"; graph description; guidelines rule 8 and guide 5, "Keep the MCP catalog in sync", Established).
5. The step gives no tool a permission `permissions.yaml` does not list for its operation, changes none of the team's contracts, API documentation or permission entries, decides no exposure to the product's AI agent and is never offered as access control (scenario "The refresh assumes nothing and decides nothing for the team"; guide 5, "Enforce authorization at execution time", Established; `tech:catalog/contract/mcp-tool-catalog-generation`, guarantees 2 and 5). An operation that lacks documentation or a `permissions.yaml` entry is left out of the regenerated catalog and reported, and the team's delivery is not stopped for it (decisions-steward-survey, AI & Agent Engineering 4). No scenario states it yet. A stale permission entry (an entry for an operation the current `OpenAPI.yaml` no longer has, or no longer has in that form) gets no tool: the step refreshes the rest of the catalog and names the stale entry as a finding in the pre-release report. It does not stop the team's delivery unless an approved standard or a check the team adopted makes it blocking (`pt.declined.blocking-check-failed`, raised by that check, not by the refresh step). The step never edits or deletes the entry (fourth open register, tech4-062, option A; scenario "A stale permission entry is reported and gets no tool").
6. The Technical Team runs the step for no team and in no production environment; the regenerated catalog is the team's (scenario "A Product Team's own pipeline regenerates its MCP tool catalog on every delivery"; Technical domain map, Delivery Practices & Tooling and scope decisions "DevOps, CI/CD & reliability" and "Production operations"; guide 5).

## Error behaviour

`tech.not-ready.generator-release-not-approved`, `tech.not-found.generator-version-not-found`, `tech.not-ready.tooling-sandbox-not-ready` exist (`tech.undecided.missing-permission-entry-handling-not-defined` is no longer raised: AI & Agent Engineering 4, guarantee 5; open-register-2 CONFIRMATIONS point 16; nor is `tech.undecided.catalog-refresh-stale-input-handling-not-defined`: fourth open register, tech4-062, guarantee 5); the other codes are new with this contract and are proposed in the notes. No scenario covers the `undecided` rows; they stop and raise the open question.

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| A generator version is to be packaged before the MCP generator maintainer has approved its release | `tech.not-ready.generator-release-not-approved` | Nothing is packaged (precondition 1; guarantee 1) | Waits for the release, or puts the version to the MCP generator maintainer through MCP tool catalog generation |
| *Proposed.* The generator version to be packaged does not exist | `tech.not-found.generator-version-not-found` | Nothing is packaged | Checks which released version is meant |
| A step is to be packaged or tested and no tools-development sandbox is ready | `tech.not-ready.tooling-sandbox-not-ready` | Nothing is packaged or tested anywhere else (precondition 2; guarantee 2) | Asks the Sandbox steward for a sandbox and tries again |
| A step is to be made available, *Proposed:* read or listed and none has been packaged | *Proposed:* `tech.not-found.catalog-refresh-step-not-found` | Nothing is made available or returned | Checks which step is meant, or packages one first |
| *Proposed.* A step is asked for before any has been made available | `tech.not-ready.catalog-refresh-step-not-published` | Nothing is returned as available | Waits for, or asks for, a step |
| *Proposed.* A step is to be packaged or made available and the line with MCP catalog refresh is not drawn | `tech.undecided.catalog-refresh-packaging-line-not-drawn` | Nothing is packaged twice or described as the other capability's | Stops and raises the open question (entry, open question 1) |
| *Proposed.* A step is to be made available and it is not decided which row carries it on to a Product Team | `tech.undecided.catalog-refresh-step-route-to-teams` | Nothing reaches a team on an assumed row | Stops and raises the open question (entry, open question 2) |
| *Proposed.* A step is to be packaged and it is not decided whether it describes the delivered or the deployed API version | `tech.undecided.catalog-refresh-api-version-not-defined` | Nothing is described as refreshed against a version on an assumed rule | Stops and raises the open question (entry, open question 4) |
| The capability is asked to run the step for a team, generate, hold or change a team's catalog, set a permission, decide a product agent's tools, require a team to use a step, or write or release a generator version | `tech.declined.outside-tool-catalog-refresh-in-pipelines` | None of it is done here (guarantees 3, 5 and 6) | The team runs the step and owns its catalog (MCP catalog generation, Agent tool exposure, Permissions catalog maintenance, Delivery pipeline operation); MCP tool catalog generation writes and releases versions |

## Rules enforced

- [`tech:catalog/policy/tools-development-sandboxes-are-non-production`](../policies/tools-development-sandboxes-are-non-production.md): precondition 2 and guarantees 2 and 6.
- Product ontology guidelines, rule 8 and guide 5, "Keep the MCP catalog in sync" (Established): guarantees 4 and 5. Rule 14 and guide 5's proposed CI controls (Proposed): only the two `undecided` rows. No catalog entry.
- Technical domain map, purpose, Delivery Practices & Tooling and scope decisions: guarantees 3 and 6. No catalog entry.
- Guarantee 1 rests on `tech:catalog/contract/mcp-tool-catalog-generation`, guarantee 3, which rests on the graph's candidate mode reason; no rule in a catalog states it.

## Related capabilities

Edges to other capabilities of `pt:journey/catalog-first-behavior-change` only. Report only; proposed.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| Tool-catalog refresh in pipelines | parallel_with | MCP catalog generation (`pt:capability/mcp-catalog-generation`) | Both in stage 7, "Regeneration of the MCP tool catalog"; the team regenerates and owns its catalog ("automatically in the delivery pipeline", its guarantee 2), and the step this capability packages is what a team's pipeline can run for that (guarantee 4). Whether the team's guarantee 2 in fact requires this step is open (entry, open question 2). Needs agreement from `pt-product-ontology` |

Outside this journey, and so not reported as edges: the packaged version comes from *MCP tool catalog generation* (precondition 1), and the line with *MCP catalog refresh* is open.

## Links

- Capability entry: [`../capabilities/tool-catalog-refresh-in-pipelines.md`](../capabilities/tool-catalog-refresh-in-pipelines.md)
- Specification: [`../specifications/tool-catalog-refresh-in-pipelines.feature`](../specifications/tool-catalog-refresh-in-pipelines.feature)
- Rules: [`../policies/tools-development-sandboxes-are-non-production.md`](../policies/tools-development-sandboxes-are-non-production.md); [guidelines, rule 8](../../../../guidelines/product-ontology/README.md#the-rules-on-one-page); [guide 5](../../../../guidelines/product-ontology/05-contracts-and-tools.md)
- Decisions: Technical domain map, purpose ("Practices and tooling, not execution"; "Demonstrate, don't police"); Delivery Practices & Tooling; scope decisions "DevOps, CI/CD & reliability" and "Production operations".
- Cross-domain contracts it relies on: [`mcp-tool-generation-to-ci-cd-practices-pipeline-tooling-tool-catalog-refresh.md`](mcp-tool-generation-to-ci-cd-practices-pipeline-tooling-tool-catalog-refresh.md) (written with this contract); [`mcp-tool-generation-to-contracts-mcp-tool-catalog-mcp-generators.md`](mcp-tool-generation-to-contracts-mcp-tool-catalog-mcp-generators.md) (the generators themselves).

## Open questions

1. The line with *MCP catalog refresh* (entry, open question 1). Needs agreement from `tech-delivery-practices-tooling`.
2. Which row carries the step on to a Product Team (entry, open question 2).
3. Decided for missing entries: an operation lacking documentation or a `permissions.yaml` entry is left out and reported without stopping delivery (decisions-steward-survey, AI & Agent Engineering 4; guarantee 5). Decided for stale documentation (second confirmation cycle, 10 December 2026, Q-006): the refresh step does not reject stale entries itself; stale documentation is a finding in the pre-release report, and it blocks only where an approved standard or a check the team adopted makes it blocking (`pt.declined.blocking-check-failed`, raised by that check, not by the refresh step); no new code. `pt.undecided.ci-rejection-of-stale-documentation` and `tech.undecided.documentation-check-rejection-effect-not-defined` are retired. Decided (third open register, tech3-042, option A): `tech.undecided.catalog-refresh-stale-input-handling-not-defined` is narrowed to stale permission entries. Decided (fourth open register, tech4-062, option A): a stale permission entry gets no tool, the rest is refreshed, the entry is named as a pre-release report finding, delivery is not stopped unless an approved standard or an adopted check makes it blocking, and the step never edits or deletes the entry (guarantee 5).
4. Whether the refresh describes the delivered or the deployed API version (entry, open question 4).
5. Whether a step needs a test result before it is made available; how a step running a faulty generator version is withdrawn (entry, open question 5); precondition 4 is open.
6. No context-map row from Tools-development sandboxes to MCP tool generation, and none carrying a team's request for a step to this subdomain; the second and third inputs are partly open.
