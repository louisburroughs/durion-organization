---
id: pt:catalog/capability/delivery-pipeline-operation
status: draft
steward: TBD
version: 0.1.0
graph_nodes: [pt:capability/delivery-pipeline-operation]
sources:
  - ontologies/product-team/knowledge-graph/graph.yaml
  - ontologies/product-team/domain-models/domain-map.md
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/product-team/domain-models/journey-map.md
  - ontologies/technical/domain-models/journey-map.md
  - ontologies/technical/domain-models/domain-map.md
  - mgmt:catalog/policy/mandatory-cross-team-change-declared-in-shared-services-management
  - tech:catalog/contract/ci-cd-practices-pipeline-tooling-to-devops-pipeline-tooling-ci-checks
  - tech:catalog/contract/mandatory-change-tooling
  - pt:catalog/contract/mandatory-change-planning
  - pt:catalog/contract/feature-implementation
  - pt:catalog/contract/release-deployment
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Product Development 3)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Product Development 8)
  - ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (tech2-032)
---

# Delivery pipeline operation

Building and running the product's build, test and deployment pipelines (graph description). In the journey *Supplying tooling for a mandatory cross-team change* (`tech:journey/mandatory-change-tooling-supply`) it is where a Product Team runs, in its own pipeline, the tooling supplied for a declared mandatory change, while it makes the change in its own product (stage 5, "Making of the change in each product").

This is a candidate capability (`props.status: candidate`, `basis: map`). Nothing in this entry is agreed until its steward approves it.

## Where it sits

Subdomain **DevOps**, in the Product Team's **Product Development** domain (`pt:subdomain/devops`): "Deploying and running the product in production, including its pipelines and embedded billing integration" (domain map). (A subdomain says where the responsibility lives; it does not act.)

The graph relates it to **CI/CD practices & pipeline tooling** (Technical Team): "source of pipeline tooling and CI checks". Row "DevOps | pipeline tooling, CI checks | Into the Product Team", carried by the Technical Team's cross-domain contract [`ci-cd-practices-pipeline-tooling-to-devops-pipeline-tooling-ci-checks`](../../../technical/knowledge-catalog/contracts/ci-cd-practices-pipeline-tooling-to-devops-pipeline-tooling-ci-checks.md) (an open host service; it holds only the dependency watch tooling so far, its open question 1).

Other rows that bear on it: "Product engineering | DevOps | releases" and "DevOps | SRE | operational signals" (same domain).

## Roles

Candidates from the graph; none is agreed.

- **Accountable:** Delivery engineer (`pt:role/delivery-engineer`).
- **Contributing:** Product engineer (`pt:role/product-engineer`): "Build and test steps the pipelines run".

## How it is done

Candidate, from the graph: **mode** deterministic, with AI-led and human-approved as secondary mode; **provider** in-house. Reason given: "Pipelines run as code; changes to them are drafted by AI and approved by a role." The entry takes the accountable role, the Delivery engineer, as the role that approves a change to a pipeline (Open questions, 4).

## Starts when

- A built change is to be built, checked and, once approved for deployment, deployed (`pt:journey/production-release`, stage 2, "Build and verification in the pipeline").
- Pipeline tooling is to be taken into the team's pipeline, or the product or tooling changes (`pt:journey/delivery-pipeline-lifecycle`, stage 1 and stage 3).
- In the tooling-supply journey: a declared mandatory change is part of the team's approved planned work (`pt:capability/mandatory-change-planning`, guarantee 1) and tooling for it has been supplied (`tech:capability/mandatory-change-tooling`, guarantee 3), on stage 5.

## Ends when

- The pipeline has run on the change and its result is recorded; a verified change is ready for Release deployment, and a failed one is returned to Product engineering.
- A change to a pipeline stands once the Delivery engineer has approved it, or does not stand when declined.
- In the tooling-supply journey, the team's part of stage 5 in DevOps ends when the change has been built and checked in its own pipeline; tracking to the date is in Shared services management (stage 7).

## Exceptions

Settled by a recorded decision or a catalog rule:

- **The team runs its own pipeline.** The Technical Team supplies pipeline tooling and CI checks and runs nothing for the team (cross-domain contract, Permitted interactions; Product Team domain map, Product Development: "the Technical Team supplies practices and tooling but runs nothing").
- **A mandatory change is made by the team in its own product.** The Technical Team does not run it; Shared services management declares and tracks it ([mandatory cross-team change policy](../../../management/knowledge-catalog/policies/mandatory-cross-team-change-declared-in-shared-services-management.md), points 1 to 3).
- **Deployment needs an approved release.** The pipeline deploys only a release approved for deployment ([release deployment contract](../contracts/release-deployment.md), precondition 1).
- **An adopted Technical Team check stops a failing change.** Once the team takes a check into its pipeline (row "pipeline tooling, CI checks"), it is one of this capability's checks and a failure returns the change; Catalog stewardship & change control reads ontology results (decided 7 December 2026, Product Development 8).
- **The contract compatibility check arrives only on that row.** A release of `tech:capability/contract-compatibility-checking` reaches the Product Team only on the row "pipeline tooling, CI checks", and DevOps takes it into the team's pipeline; its results stay inside the team, and no row runs from API documentation & contract tooling to the team. Who runs the check is a role question, left open (open register 2, tech2-032, decided 10 December 2026).
- **Tooling for a mandatory change is optional.** The team may adopt it; it must make the change by the date either way (Product Development 3). Evidence of completion: the check result is accepted as evidence, or the team declares the change with its own proof, either to Shared services management; use of the Technical Team's tooling is optional (steward survey Delivery Practices & Tooling 6 and Architecture & Standards 14; Product Development 3; open register 2 confirmation 16).

Not settled; each is an open question:

- How the tooling for a mandatory change reaches DevOps: directly on the row "pipeline tooling, CI checks", or through Shared services management (`mgmt.undecided.mandatory-change-method-and-tooling-route`).
- How progress from DevOps reaches Project management (`pt.undecided.mandatory-change-progress-handover`).

## Rules it depends on

- [A mandatory cross-team change is declared and tracked in Shared services management](../../../management/knowledge-catalog/policies/mandatory-cross-team-change-declared-in-shared-services-management.md) (Management Team, draft).
- The context-map rule that the Technical Team's interfaces to a Product Team are services, never routine approval gates (`CLAUDE.md`, context-map design rules). No catalog entry restates it.
- Approval of a pipeline change rests on the graph's candidate secondary mode, not on a catalog rule.

## Used by

| Journey | Stage |
| --- | --- |
| `tech:journey/mandatory-change-tooling-supply` | 5, Making of the change in each product |
| `pt:journey/production-release` | 2, Build and verification in the pipeline |
| `pt:journey/delivery-pipeline-lifecycle` | 1, Adoption of pipeline tooling; 3, Operation of the pipelines |
| `pt:journey/existing-product-ontology-build` | 22, Indexing and checking of the bundle |
| `pt:journey/pre-release-ontology-check` | 2, Format and ontology rule checks |

Other Technical Team journeys (from its graph; not examined for this draft): `tech:journey/mcp-catalog-pipeline-adoption` (4), `tech:journey/pipeline-automation-request` (4), `tech:journey/pipeline-tooling-adoption` (3), `tech:journey/documentation-and-permissions-check-rollout` (5), `tech:journey/mcp-catalog-refresh-setup` (3), `tech:journey/openapi-generation-onboarding` (3), `tech:journey/contract-compatibility-check-lifecycle` (4), `tech:journey/pipeline-ontology-check-integration` (3), `tech:journey/delivery-tooling-fault-response` (5), `tech:journey/ontology-quality-tool-release` (5).

## Specification

[`../specifications/delivery-pipeline-operation.feature`](../specifications/delivery-pipeline-operation.feature)

## Contract

[`../contracts/delivery-pipeline-operation.md`](../contracts/delivery-pipeline-operation.md) (draft)

## Open questions

1. **Whether the tooling binds the team.** Settled on 7 December 2026 (Product Development 3): it does not; it is an optional input. Needs agreement from `tech-delivery-practices-tooling`.
2. **Completion evidence.** What the team's pipeline must show to prove the change done, and how it reaches Shared services management (journey-map gap, stage 3). Would change what this capability outputs at stage 5. Needs agreement from `tech-delivery-practices-tooling` and `mgmt-shared-operations`.
3. **Route of the tooling.** Whether the tooling for a mandatory change travels on the row "pipeline tooling, CI checks" (whose contract now holds only the dependency watch tooling) or through Shared services management.
4. **Who approves a pipeline change.** The graph says "a role"; this entry assumes the Delivery engineer.
5. **Progress back.** No context-map row links DevOps with Project management, which reports progress to Shared services management.
6. **A stuck team.** What help a team gets when its pipeline cannot make the change; the Management Team arranges cover when a team cannot run its product (Product Team domain map, Decisions from review), and the Technical Team runs nothing.
