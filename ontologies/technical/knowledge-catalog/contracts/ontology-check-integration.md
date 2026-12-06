---
id: tech:catalog/contract/ontology-check-integration
status: draft
steward: TBD
version: 0.1.0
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
---

# Ontology check integration: capability contract

Promises Ontology quality & validation tooling that a release of its pipeline ontology checks is packaged as pipeline steps without changing what any check tests; and promises the Product Teams that packaged steps stand only once the Pipeline tooling engineer approves them, and that the Technical Team runs none of them, requires none of them and approves or blocks nothing in a team's release. The grouping of inputs and outputs is *Proposed*.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| A release of the pipeline ontology checks | The checks, packaged from validated measurements, with what each tests | Ontology quality & validation tooling (row "ontology checks"; [cross-domain contract](ontology-quality-validation-tooling-to-ci-cd-practices-pipeline-tooling-ontology-checks.md)) | no | for ontology checks |
| Agent automation to run in pipelines | Automation meant to run on delivery | Automation & agent tooling (row "automation"; no cross-domain contract) | no | when automation is packaged; not in this journey. Open: what makes it ready (open question 4) |
| The approval of the packaging | That the packaged pipeline steps are approved or declined | Pipeline tooling engineer (`tech:role/pipeline-tooling-engineer`) | no | always |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| Packaged pipeline steps, awaiting approval | The released checks (or automation) packaged to run as steps in a pipeline, each step tied to the check it runs | Pipeline tooling engineer | no |
| Approved pipeline steps | The packaged pipeline steps, once approved, held in CI/CD practices & pipeline tooling ready to be offered to Product Teams | CI/CD practices & pipeline tooling; to Product Teams: open, which row carries them (open question 1) | no |
| That the packaging was declined | That the packaged steps stand for nothing | Pipeline tooling engineer | no |

## Preconditions

1. For ontology checks: a release of the pipeline ontology checks has been made available by Ontology quality & validation tooling (scenario "A release of the pipeline ontology checks is packaged as pipeline steps for approval"; cross-domain contract, Exposed; `tech:catalog/contract/pipeline-ontology-checks`, guarantee 2).
2. For agent automation: automation has been received from Automation & agent tooling on the row "automation" (Technical context map). Open: what makes it ready to package (open question 4).
3. For an approval or a decline: packaged pipeline steps await approval (scenario "Packaged steps stand only once the Pipeline tooling engineer approves them").
4. For offering to Product Teams or reading as approved: the packaged steps have been approved (scenario "The Technical Team offers the steps and runs none of them").

## Guarantees

1. Packaged pipeline steps stand for nothing until the Pipeline tooling engineer approves them; declined steps stand for nothing and approved steps already held are unchanged (scenarios "A release of the pipeline ontology checks is packaged as pipeline steps for approval" and "Packaged steps stand only once the Pipeline tooling engineer approves them"; graph mode reason).
2. Nothing is packaged from checks that have not been released (scenario "Checks that have not been released are not packaged"; cross-domain contract, Error behaviour).
3. Each packaged step tests what its check tests; a change to what a check tests is left to Ontology quality & validation tooling (scenario "Packaging leaves what each check tests unchanged"; cross-domain contract, Permitted interactions).
4. The Technical Team runs no team's pipeline and nothing in production; whatever it runs while packaging runs only in its own tools-development sandboxes (scenario "The Technical Team offers the steps and runs none of them"; Technical domain map, scope decisions; `tech:catalog/policy/tools-development-sandboxes-are-non-production`).
5. No Product Team is required to adopt the steps; they change nothing in a team's ontology; the Technical Team approves or blocks nothing in a team's release (same scenario; `tech:catalog/policy/product-teams-stay-accountable-for-their-ontologies`; Technical context map, Domain coupling, open host service).

Not promised, because nothing recorded supports it: the row by which the steps reach a Product Team (open question 1); that a failed step stops a team's pipeline or release (open question 2); that teams running a faulty version are warned (open question 5).

## Error behaviour

Codes marked (existing) are in the Technical Team's `contracts/errors.md`; the others are new and are reported in the run notes.

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| Pipeline steps are asked for before a release of the pipeline ontology checks has been made available | `tech.not-ready.pipeline-ontology-checks-not-published` (existing) | Nothing is packaged (guarantee 2) | Waits for, or asks Ontology quality & validation tooling for, a release |
| Automation is to be packaged and none has been received from Automation & agent tooling | `tech.not-ready.pipeline-automation-not-received` | Nothing is packaged | Asks Automation & agent tooling for it |
| Packaged steps are to be approved or declined and none await approval | `tech.not-ready.pipeline-steps-not-prepared` | Nothing changes | Has the release packaged first |
| Packaged steps are to be offered or read as approved and have not been approved | `tech.not-ready.pipeline-steps-not-approved` | Nothing is offered (guarantee 1) | Takes the packaging to the Pipeline tooling engineer |
| The Pipeline tooling engineer declines the packaged steps | `tech.declined.pipeline-steps-not-accepted` | They stand for nothing; approved steps already held are unchanged (guarantee 1) | Changes the packaging and puts it again |
| Packaging is asked to change what a check tests | `tech.declined.packaging-changes-no-check` | The step tests what its check tests (guarantee 3) | Asks Ontology quality & validation tooling for a new release |
| Approved steps are asked for and none exist | `tech.not-found.pipeline-steps-not-found` | Nothing is returned in their place | Waits for, or asks for, a packaging |
| The Technical Team is asked to run a team's pipeline or the steps for a team, change a team's ontology, approve or block a release, or require a team to adopt the steps | `tech.declined.outside-pipeline-ontology-checks` (existing) | Nothing of it is done (guarantees 4 and 5) | The team runs its own pipeline and decides its own release; only an approved standard binds a team |
| Approved steps are to reach a Product Team and the row is not recorded | `tech.undecided.pipeline-ontology-checks-route-to-teams` (existing) | Nothing crosses on an assumed route; the steps stay held in CI/CD practices & pipeline tooling | Stops and raises the open question (open question 1) |
| A step is to be packaged so that a failed check stops, or does not stop, a team's pipeline or release | `tech.undecided.ontology-check-failure-effect-not-defined` (existing) | No step is packaged to stop a pipeline; the findings stand as findings | Stops and raises the open question (open question 2) |

## Rules enforced

- `tech:catalog/policy/product-teams-stay-accountable-for-their-ontologies`: guarantee 5 and `tech.declined.outside-pipeline-ontology-checks`.
- `tech:catalog/policy/tools-development-sandboxes-are-non-production`: guarantee 4.

## Related capabilities

Edges to other capabilities of `tech:journey/ontology-quality-tool-release` only. Report only; proposed.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| `tech:capability/ontology-check-integration` | requires | `tech:capability/pipeline-ontology-checks` | Precondition 1 holds only because Pipeline ontology checks made a release available (its guarantee 2; cross-domain contract, Exposed) |
| `tech:capability/cross-context-validation` | precedes | `tech:capability/ontology-check-integration` | Journey order (stage 3, then stage 4). Not `requires`: validation is a precondition of the release, not of the packaging |
| `tech:capability/ontology-check-integration` | precedes | `pt:capability/delivery-pipeline-operation` | Journey order (stage 4, then stage 5). Not `requires`: a team adopts the steps by its own choice, and the route to it is open (open question 1) |

## Links

- Capability entry: [`../capabilities/ontology-check-integration.md`](../capabilities/ontology-check-integration.md)
- Specification: [`../specifications/ontology-check-integration.feature`](../specifications/ontology-check-integration.feature)
- Rules: [`product-teams-stay-accountable-for-their-ontologies`](../policies/product-teams-stay-accountable-for-their-ontologies.md); [`tools-development-sandboxes-are-non-production`](../policies/tools-development-sandboxes-are-non-production.md)
- Decisions: Technical domain map, purpose; Delivery Practices & Tooling; scope decisions "DevOps, CI/CD & reliability" and "Production operations"
- Cross-domain contracts it relies on: [`ontology-quality-validation-tooling-to-ci-cd-practices-pipeline-tooling-ontology-checks`](ontology-quality-validation-tooling-to-ci-cd-practices-pipeline-tooling-ontology-checks.md) (inbound). Onward, possibly [`ci-cd-practices-pipeline-tooling-to-devops-pipeline-tooling-ci-checks`](ci-cd-practices-pipeline-tooling-to-devops-pipeline-tooling-ci-checks.md) (open question 1).

## Open questions

1. The route to Product Teams: "pipeline tooling, CI checks" (this subdomain to DevOps) or "ontology validation tooling" (Ontology quality & validation tooling to Catalog stewardship & change control). Needs agreement from `tech-knowledge-engineering` and `pt-product-ontology`.
2. Whether a failed step stops a team's pipeline or release (`pt:journey/pre-release-ontology-check`, stage 6, gap).
3. The line with Pipeline ontology checks (entry, open question 3).
4. The "automation" row has no cross-domain contract; what makes automation ready to package is not recorded.
5. Fault warnings and corrected versions (entry, open question 5).
6. The approving role is the graph owner, taken as *Proposed* (entry, open question 6).
