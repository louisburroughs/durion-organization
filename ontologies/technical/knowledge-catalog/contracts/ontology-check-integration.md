---
id: tech:catalog/contract/ontology-check-integration
status: accepted
steward: tech:role/pipeline-tooling-engineer
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: tech:capability/ontology-check-integration
graph_nodes: [tech:capability/ontology-check-integration]
sources:
  - tech:catalog/capability/ontology-check-integration
  - tech:catalog/specification/ontology-check-integration
  - tech:catalog/policy/product-teams-stay-accountable-for-their-ontologies
  - tech:catalog/policy/tools-development-sandboxes-are-non-production
  - tech:catalog/contract/pipeline-ontology-checks
  - tech:catalog/contract/ontology-quality-validation-tooling-to-ci-cd-practices-pipeline-tooling-ontology-checks
  - tech:catalog/contract/ci-cd-practices-pipeline-tooling-to-devops-pipeline-tooling-ci-checks
  - ontologies/technical/domain-models/domain-map.md
  - ontologies/technical/domain-models/context-map.md
  - ontologies/technical/domain-models/journey-map.md
  - ontologies/technical/domain-models/decisions-steward-survey.md (Knowledge Engineering 2)
  - ontologies/technical/domain-models/decisions-steward-survey.md (Knowledge Engineering 3)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Product Development 8)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (tech-033)
  - ontologies/technical/domain-models/decisions-steward-survey.md (Experimentation & Innovation 4)
  - tech:catalog/policy/one-register-of-recommendations-and-adoptions
  - ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (tech2-021)
---

# Ontology check integration: capability contract

Promises Ontology quality & validation tooling that a release of its pipeline ontology checks is packaged as pipeline steps without changing what any check tests; and promises the Product Teams that packaged steps stand only once the Pipeline tooling engineer approves them, and that the Technical Team runs none of them, requires none of them and approves or blocks nothing in a team's release. The grouping of inputs and outputs is *Proposed*.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| A release of the pipeline ontology checks | The checks, packaged from validated measurements, with what each tests | Ontology quality & validation tooling (row "ontology checks"; [cross-domain contract](ontology-quality-validation-tooling-to-ci-cd-practices-pipeline-tooling-ontology-checks.md)) | no | for ontology checks |
| Agent automation to run in pipelines | Automation meant to run on delivery | Automation & agent tooling (row "automation"; no cross-domain contract) | no | when automation is packaged; not in this journey. *Proposed:* Open: what makes it ready (open question 4) |
| The approval of the packaging | That the packaged pipeline steps are approved or declined | Pipeline tooling engineer (`tech:role/pipeline-tooling-engineer`) | no | always |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| Packaged pipeline steps, awaiting approval | The released checks (or automation) packaged to run as steps in a pipeline, each step tied to the check it runs | Pipeline tooling engineer | no |
| Approved pipeline steps | The packaged pipeline steps, once approved, held in CI/CD practices & pipeline tooling ready to be offered to Product Teams | CI/CD practices & pipeline tooling; to the Product Teams' DevOps on the row "pipeline tooling, CI checks and release practice" (decision, Knowledge Engineering 3; [cross-domain contract](ci-cd-practices-pipeline-tooling-to-devops-pipeline-tooling-ci-checks.md)) | no |
| *Proposed.* That the packaging was declined | That the packaged steps stand for nothing | Pipeline tooling engineer | no |
| A warning of a fault in delivery tooling | That released pipeline steps supplied here are faulty, what is affected and what teams can do | The adopters named in the one register, in the Product Teams' DevOps (guarantee 9; open register 2, tech2-021) | no |

## Preconditions

1. For ontology checks: a release of the pipeline ontology checks has been made available by Ontology quality & validation tooling (scenario "A release of the pipeline ontology checks is packaged as pipeline steps for approval"; cross-domain contract, Exposed; `tech:catalog/contract/pipeline-ontology-checks`, guarantee 2).
2. *Proposed.* For agent automation: automation has been received from Automation & agent tooling on the row "automation" (Technical context map). Open: what makes it ready to package (open question 4).
3. For an approval or a decline: packaged pipeline steps await approval (scenario "Packaged steps stand only once the Pipeline tooling engineer approves them").
4. For offering to Product Teams or reading as approved: the packaged steps have been approved (scenario "The Technical Team offers the steps and runs none of them").

## Guarantees

1. Packaged pipeline steps stand for nothing until the Pipeline tooling engineer approves them; *Proposed:* declined steps stand for nothing and approved steps already held are unchanged (scenarios "A release of the pipeline ontology checks is packaged as pipeline steps for approval" and "Packaged steps stand only once the Pipeline tooling engineer approves them"; graph mode reason).
2. Nothing is packaged from checks that have not been released (scenario "Checks that have not been released are not packaged"; cross-domain contract, Error behaviour).
3. Each packaged step tests what its check tests; a change to what a check tests is left to Ontology quality & validation tooling (scenario "Packaging leaves what each check tests unchanged"; cross-domain contract, Permitted interactions).
4. The Technical Team runs no team's pipeline and nothing in production; whatever it runs while packaging runs only in its own tools-development sandboxes (scenario "The Technical Team offers the steps and runs none of them"; Technical domain map, scope decisions; `tech:catalog/policy/tools-development-sandboxes-are-non-production`).
5. No Product Team is required to adopt the steps; they change nothing in a team's ontology; the Technical Team approves or blocks nothing in a team's release (same scenario; `tech:catalog/policy/product-teams-stay-accountable-for-their-ontologies`; Technical context map, Domain coupling, open host service).

6. Approved steps are offered to the Product Teams' DevOps on the row "pipeline tooling, CI checks and release practice"; the ontology quality tools themselves reach Catalog stewardship & change control on "ontology validation tooling" (decision, Knowledge Engineering 3).
7. A failed step is a finding the Product Team weighs; whether it blocks the team's pipeline is set by the team, and an adopted step is enforced by the team's own pipeline as one of Delivery pipeline operation's checks. No step is packaged with a blocking effect set by the Technical Team, and a failure is a non-conformance only where an approved standard requires the check (decisions, Knowledge Engineering 2; Product Development 8).
8. Approved steps are released like any pipeline tooling: directly on the row "pipeline tooling, CI checks and release practice", versioned with Semantic Versioning, approved by a Pipeline tooling engineer other than the builder; a release without a Semantic Versioning number is not available (decision, Delivery Practices & Tooling 4; open register, tech-033).
9. A fault in released pipeline steps, not being a packaged innovation, is handled by this subdomain, which warns the steps' adopters using the one register; it does not go through Adopter fault notification (decision, Experimentation & Innovation 4; open register 2, tech2-021; worded as `pipeline-tooling-provision` guarantee 8; no scenario states it).

Not promised, because nothing recorded supports it: how teams running a faulty version are given a corrected one (open question 5).

## Error behaviour

Codes marked (existing) are in the Technical Team's `contracts/errors.md`; the others are new and are reported in the run notes.

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| Pipeline steps are asked for before a release of the pipeline ontology checks has been made available | `tech.not-ready.pipeline-ontology-checks-not-published` (existing) | Nothing is packaged (guarantee 2) | Waits for, or asks Ontology quality & validation tooling for, a release |
| *Proposed.* Automation is to be packaged and none has been received from Automation & agent tooling | `tech.not-ready.pipeline-automation-not-received` | Nothing is packaged | Asks Automation & agent tooling for it |
| *Proposed.* Packaged steps are to be approved or declined and none await approval | `tech.not-ready.pipeline-steps-not-prepared` | Nothing changes | Has the release packaged first |
| Packaged steps are to be offered or read as approved and have not been approved | `tech.not-ready.pipeline-steps-not-approved` | Nothing is offered (guarantee 1) | Takes the packaging to the Pipeline tooling engineer |
| *Proposed.* The Pipeline tooling engineer declines the packaged steps | `tech.declined.pipeline-steps-not-accepted` | They stand for nothing; approved steps already held are unchanged (guarantee 1) | Changes the packaging and puts it again |
| Packaging is asked to change what a check tests | `tech.declined.packaging-changes-no-check` | The step tests what its check tests (guarantee 3) | Asks Ontology quality & validation tooling for a new release |
| *Proposed.* Approved steps are asked for and none exist | `tech.not-found.pipeline-steps-not-found` | Nothing is returned in their place | Waits for, or asks for, a packaging |
| The Technical Team is asked to run a team's pipeline or the steps for a team, change a team's ontology, approve or block a release, set whether a failed step blocks a team's pipeline, or require a team to adopt the steps | `tech.declined.outside-pipeline-ontology-checks` (existing) | Nothing of it is done (guarantees 4, 5 and 7) | The team runs its own pipeline, sets whether a failed step blocks it and decides its own release; only an approved standard binds a team |

## Rules enforced

- `tech:catalog/policy/product-teams-stay-accountable-for-their-ontologies`: guarantee 5 and `tech.declined.outside-pipeline-ontology-checks`.
- `tech:catalog/policy/tools-development-sandboxes-are-non-production`: guarantee 4.
- `tech:catalog/policy/one-register-of-recommendations-and-adoptions`: guarantee 9.

## Related capabilities

Edges to other capabilities of `tech:journey/ontology-quality-tool-release` only. Report only; proposed.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| `tech:capability/ontology-check-integration` | requires | `tech:capability/pipeline-ontology-checks` | Precondition 1 holds only because Pipeline ontology checks made a release available (its guarantee 2; cross-domain contract, Exposed) |
| `tech:capability/cross-context-validation` | precedes | `tech:capability/ontology-check-integration` | Journey order (stage 3, then stage 4). Not `requires`: validation is a precondition of the release, not of the packaging |
| `tech:capability/ontology-check-integration` | precedes | `pt:capability/delivery-pipeline-operation` | Journey order (stage 4, then stage 5). Not `requires`: a team adopts the steps by its own choice; they reach it on "pipeline tooling, CI checks" (guarantee 6) |

## Links

- Capability entry: [`../capabilities/ontology-check-integration.md`](../capabilities/ontology-check-integration.md)
- Specification: [`../specifications/ontology-check-integration.feature`](../specifications/ontology-check-integration.feature)
- Rules: [`product-teams-stay-accountable-for-their-ontologies`](../policies/product-teams-stay-accountable-for-their-ontologies.md); [`tools-development-sandboxes-are-non-production`](../policies/tools-development-sandboxes-are-non-production.md)
- Decisions: Technical domain map, purpose; Delivery Practices & Tooling; scope decisions "DevOps, CI/CD & reliability" and "Production operations"
- Cross-domain contracts it relies on: [`ontology-quality-validation-tooling-to-ci-cd-practices-pipeline-tooling-ontology-checks`](ontology-quality-validation-tooling-to-ci-cd-practices-pipeline-tooling-ontology-checks.md) (inbound). Onward, [`ci-cd-practices-pipeline-tooling-to-devops-pipeline-tooling-ci-checks`](ci-cd-practices-pipeline-tooling-to-devops-pipeline-tooling-ci-checks.md) (guarantee 6).

## Open questions

1. *Closed* (Knowledge Engineering 3): both routes; the packaged steps go on "pipeline tooling, CI checks" to DevOps (guarantee 6).
2. *Closed* (Knowledge Engineering 2; Product Development 8): the team sets whether a failed step blocks its pipeline (guarantee 7).
3. The line with Pipeline ontology checks (entry, open question 3).
4. The "automation" row has no cross-domain contract; what makes automation ready to package is not recorded.
5. Corrected versions after a fault (entry, open question 5). The warning is *closed* (Experimentation & Innovation 4; open register 2, tech2-021): it is guarantee 9, carried by the operation `issue-fault-warning`.
6. *Closed* (Delivery Practices & Tooling 4): a Pipeline tooling engineer other than the builder approves a release (guarantee 8). Who holds the role stays parked.
