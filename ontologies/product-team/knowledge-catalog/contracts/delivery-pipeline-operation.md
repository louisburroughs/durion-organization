---
id: pt:catalog/contract/delivery-pipeline-operation
status: accepted
steward: pt:role/delivery-engineer
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: pt:capability/delivery-pipeline-operation
graph_nodes: [pt:capability/delivery-pipeline-operation]
sources:
  - pt:catalog/capability/delivery-pipeline-operation
  - pt:catalog/specification/delivery-pipeline-operation
  - mgmt:catalog/policy/mandatory-cross-team-change-declared-in-shared-services-management
  - tech:catalog/contract/ci-cd-practices-pipeline-tooling-to-devops-pipeline-tooling-ci-checks
  - tech:catalog/contract/mandatory-change-tooling
  - pt:catalog/contract/mandatory-change-planning
  - pt:catalog/contract/feature-implementation
  - pt:catalog/contract/release-deployment
  - ontologies/product-team/domain-models/domain-map.md
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/technical/domain-models/journey-map.md
  - ontologies/product-team/knowledge-graph/graph.yaml
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Product Development 3)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Product Development 8)
  - ontologies/management/domain-models/reviews/open-register-4/FINAL-SET.md (tech4-056)
  - tech:catalog/policy/engineering-principles-delivery
---

# Delivery pipeline operation: capability contract

Promises the team, and the Management Team tracking a mandatory change, that every built change is built and checked as code in the team's own pipeline with its result recorded, that no change to a pipeline stands before the Delivery engineer has approved it, that the Technical Team's tooling is run by the team itself, and that nothing is deployed that has not been approved for deployment. Written for `tech:journey/mandatory-change-tooling-supply`, stage 5 ("Making of the change in each product"). Sits in **DevOps** (`pt:subdomain/devops`). The grouping of inputs and outputs is *Proposed*.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| A built change | A change built to planned work and approved by the Product engineer | Product engineering (row "Product engineering \| DevOps \| releases"; `pt:capability/feature-implementation`) | no | always, for a pipeline run |
| The product's build and test steps | What the pipeline builds and checks | Product engineer (graph contributing role); Product engineering | no | always |
| The pipeline tooling and CI checks | Tooling the team takes into its own pipeline | CI/CD practices & pipeline tooling, Technical Team (row "DevOps \| pipeline tooling, CI checks"; [cross-domain contract](../../../technical/knowledge-catalog/contracts/ci-cd-practices-pipeline-tooling-to-devops-pipeline-tooling-ci-checks.md)) | no | when the team adopts it |
| A warning of a fault in delivery tooling | That a version of API contract tooling (contract compatibility checking, OpenAPI specification generation) the team adopted has a fault | API documentation & contract tooling, Technical Team (`issue-fault-warning`, fourth open register tech4-056, R-45; adopters named in the register of recommendations and adoptions) | no | when the Technical Team warns adopters; advice only (guarantee 9) |
| The tooling for the mandatory change | Approved pipeline tooling with which the team makes the declared change and shows it done | CI/CD practices & pipeline tooling (`tech:catalog/contract/mandatory-change-tooling`, outputs). *Proposed:* Open: whether it travels on the row above or through Shared services management (open question 3) | no | for a mandatory change, when tooling is supplied |
| The change as planned work | That a declared mandatory change is part of the team's approved planned work | Project management (`pt:capability/mandatory-change-planning`, guarantee 1), through Product engineering | no | for a mandatory change |
| *Proposed.* A drafted pipeline change | A change to the pipeline, including taking in tooling, drafted with AI help | DevOps (graph mode reason) | no | for a pipeline change |
| *Proposed.* The approval of a pipeline change | That the Delivery engineer approves or declines it | Delivery engineer | no | always, before a pipeline change stands |
| The release's approval for deployment | That a release is approved for deployment | Release deployment (`pt:catalog/contract/release-deployment`, precondition 1); who approves is open there | no | for a deployment |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The pipeline result | Whether the change built and passed its checks | Product engineering; DevOps | no |
| A verified change | A change that built and passed, ready for Release deployment | DevOps (Release deployment) | no |
| A failed change returned | A change that did not build or pass | Product engineering | no |
| The pipeline as changed | An approved change to the pipeline, now in effect | DevOps | no |
| Ontology check results | The results of adopted ontology checks | Catalog stewardship & change control, Product Ontology (Product Development 8; context-map row "Ontology check results from the pipeline") | no |
| What the pipeline shows of the mandatory change | What the tooling lets the team show about its own product. Settled: the check result is accepted as evidence, or the team declares the change with its own proof, either to Shared services management; use of the Technical Team's tooling is optional (steward survey Delivery Practices & Tooling 6 and Architecture & Standards 14; Product Development 3; open register 2 confirmation 16) | Shared services management, Management Team, when the team uses the check result as evidence (Product Development 3; open register 2 confirmation 16) | no |

## Preconditions

1. For a pipeline run: Product engineering has passed on a built change (scenario "A built change is built and checked in the team's pipeline"; made by `pt:capability/feature-implementation`, guarantee 5).
2. *Proposed.* For a pipeline change to stand: the Delivery engineer has approved it (scenarios "A change to a pipeline stands only once the Delivery engineer approves it", "The team runs the Technical Team's tooling in its own pipeline"; graph secondary mode).
3. For a mandatory change: the change has been declared and is part of the team's approved planned work (scenario "A declared mandatory change is built and checked in the team's own pipeline"; made by `mgmt:capability/mandatory-cross-team-change-coordination` and `pt:capability/mandatory-change-planning`, guarantee 1).
4. For a deployment: the release has been approved for deployment (scenario "The pipeline deploys only a release approved for deployment"; `pt:catalog/contract/release-deployment`, precondition 1).

## Guarantees

1. Every built change passed on is built and checked as code in the team's pipeline, and the result is recorded for it (scenario "A built change is built and checked in the team's pipeline"; graph mode reason).
2. *Proposed.* No drafted pipeline change stands before the Delivery engineer approves it; until then, and after a decline, the pipeline runs as before (scenario "A change to a pipeline stands only once the Delivery engineer approves it").
3. The team runs the Technical Team's tooling in its own pipeline; the Technical Team runs nothing for the team (scenario "The team runs the Technical Team's tooling in its own pipeline"; cross-domain contract, Permitted interactions).
4. A declared mandatory change is built and checked in the team's own pipeline; nothing is run in the product by the Technical Team (scenario "A declared mandatory change is built and checked in the team's own pipeline"; Management policy, points 2 and 3).
5. Nothing is deployed that has not been approved for deployment; production runs as before (scenario "The pipeline deploys only a release approved for deployment").
6. It does not approve a release for deployment or track a mandatory change to its date (entry, Exceptions). No scenario.
7. A Technical Team check the team adopts into its pipeline, arriving on the row "pipeline tooling, CI checks", is one of this capability's checks: a change that fails it is returned to Product engineering and goes no further; ontology check results are readable by Catalog stewardship & change control (scenarios "A Technical Team check the team has adopted returns a change that fails it" and "Ontology check results are read by Catalog stewardship & change control"; Product Development 8).
8. Tooling offered for a mandatory change is the team's to adopt or not; the change is still made by its fixed date (scenario "Tooling offered for a mandatory change is the team's to adopt"; Product Development 3).
9. A warning from the Technical Team of a fault in a delivery tooling version the team adopted is read here as advice: DevOps decides whether to roll back or keep that tooling version, *Proposed:* as a pipeline change the Delivery engineer approves, and nothing waits on the Technical Team (scenario "A warning of faulty delivery tooling is advice and DevOps decides what to do"; fourth open register, tech4-056, with `tech-delivery-practices-tooling`'s consent).

What evidence of completion the pipeline produces is settled: the check result is accepted as evidence, or the team declares the change with its own proof, either to Shared services management; use of the Technical Team's tooling is optional (steward survey Delivery Practices & Tooling 6 and Architecture & Standards 14; Product Development 3; open register 2 confirmation 16).

## Error behaviour

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| A pipeline run is asked for and no built change exists | `pt.not-found.change-to-build-not-found` | Nothing runs | Check which change is meant |
| A change fails to build or fails its checks | `pt.declined.change-failed-pipeline` | The change is returned to Product engineering and goes no further | Fix the change in Product engineering |
| *Proposed.* A drafted pipeline change is to stand and the Delivery engineer has not approved it | `pt.not-ready.pipeline-change-not-approved` | The pipeline runs as before (guarantee 2) | Take the draft to the Delivery engineer |
| *Proposed.* The Delivery engineer declines a drafted pipeline change | `pt.declined.pipeline-change-not-accepted` | The draft does not stand | Change it and propose it again |
| *Proposed.* A drafted pipeline change, or a pipeline run, is looked for and none exists | `pt.not-found.pipeline-change-not-found` | Nothing changes | Check which draft or run is meant |
| A release is to be deployed and has not been approved for deployment | `pt.not-ready.release-not-approved-for-deployment` (existing) | Nothing is deployed (guarantee 5) | Have the release approved (Release deployment) |
| A change is to be run as a mandatory change and none has been declared | `mgmt.not-ready.mandatory-change-not-declared` (existing) | Nothing is run as a mandatory change | It can still be run as an ordinary change |
| The Technical Team is asked to run the team's pipeline or make the change in the product | `tech.not-permitted.mandatory-change-run-by-technical-team` (existing) | Nothing is run by the Technical Team (guarantees 3 and 4) | The team runs it; for cover, the Management Team arranges it |
| A change fails a Technical Team check the team has adopted | `pt.declined.change-failed-pipeline` (as above) | The change is returned to Product engineering (guarantee 7) | Fix the change in Product engineering |
| *Proposed.* The tooling for the mandatory change is to reach DevOps and no agreed link carries it | `mgmt.undecided.mandatory-change-method-and-tooling-route` (existing) | Nothing is taken over an assumed link | Stop and raise the open question (open question 3) |
| *Proposed.* Progress of the mandatory change is to reach Project management from DevOps | `pt.undecided.mandatory-change-progress-handover` (existing) | Nothing is reported on an unrecorded link | Stop and raise the open question (open question 5) |
| *Proposed.* The provider the pipeline runs on is unavailable | `pt.provider-unavailable.cloud-or-technology-provider-unavailable` (existing) | No result is recorded for a run that did not finish | Try again |

## Rules enforced

- `mgmt:catalog/policy/mandatory-cross-team-change-declared-in-shared-services-management`: precondition 3, guarantees 4 and 6 (points 1 to 3).
- Context-map design rule that interfaces to Product Teams are services, not routine approval gates (`CLAUDE.md`): guarantee 3. No catalog entry restates it.
- Precondition 2 and guarantee 2 rest on the graph's candidate secondary mode, not on a catalog rule.
- `tech:catalog/policy/engineering-principles-delivery`, EP-OPS-04, EP-OPS-11, EP-OPS-13 and EP-OPS-14 (which term each enforces is open; EP-OPS-14's figures are themselves open).

## Related capabilities

Edges within `tech:journey/mandatory-change-tooling-supply`.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| `pt:capability/delivery-pipeline-operation` | requires | `pt:capability/mandatory-change-planning` | Precondition 3: a mandatory change is run only once it is the team's approved planned work (its guarantee 1); stage 4 before stage 5 |
| `tech:capability/mandatory-change-tooling` | precedes | `pt:capability/delivery-pipeline-operation` | Stage 3 before stage 5. Mere order: the tooling is an optional input (Product Development 3) |
| `pt:capability/feature-implementation` | precedes | `pt:capability/delivery-pipeline-operation` | Both on stage 5; the pipeline runs on the change the team has built (row "releases"; precondition 1) |
| `pt:capability/delivery-pipeline-operation` | precedes | `mgmt:capability/mandatory-cross-team-change-coordination` | Stage 5 before stage 7 (tracking to the fixed date). Mere order: how evidence reaches Shared services management is undecided |

Not reported: an edge with `tech:capability/adoption-support` or `tech:capability/technology-transfer-support` (stage 6, help for stuck teams); no source says what passes between them and DevOps.

## Links

- Capability entry: [`../capabilities/delivery-pipeline-operation.md`](../capabilities/delivery-pipeline-operation.md)
- Specification: [`../specifications/delivery-pipeline-operation.feature`](../specifications/delivery-pipeline-operation.feature)
- Rules: [`mandatory-cross-team-change-declared-in-shared-services-management`](../../../management/knowledge-catalog/policies/mandatory-cross-team-change-declared-in-shared-services-management.md)
- Decisions: Management domain map, "Who runs a change that every Product Team must make by a fixed date?"; Technical domain map, "Does the Technical Team run a mandatory cross-team change, hold a shared vendor's contract, or operate a product whose team cannot?"
- Cross-domain contracts it relies on: [`ci-cd-practices-pipeline-tooling-to-devops-pipeline-tooling-ci-checks`](../../../technical/knowledge-catalog/contracts/ci-cd-practices-pipeline-tooling-to-devops-pipeline-tooling-ci-checks.md) (Technical Team's, draft)

## Open questions

3. Whether the tooling for a mandatory change travels on the row "pipeline tooling, CI checks" or through Shared services management.
4. Who approves a pipeline change beyond the accountable role.
5. No context-map row links DevOps with Project management for progress.
6. What help a team gets when its pipeline cannot make the change in time.
