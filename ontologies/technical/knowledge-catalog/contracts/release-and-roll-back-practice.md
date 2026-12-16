---
id: tech:catalog/contract/release-and-roll-back-practice
status: accepted
steward: tech:role/pipeline-tooling-engineer
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: tech:capability/release-and-roll-back-practice
graph_nodes: [tech:capability/release-and-roll-back-practice]
sources:
  - tech:catalog/capability/release-and-roll-back-practice
  - tech:catalog/specification/release-and-roll-back-practice
  - tech:catalog/policy/tools-development-sandboxes-are-non-production
  - tech:catalog/contract/ci-cd-practices-pipeline-tooling-to-devops-pipeline-tooling-ci-checks
  - tech:catalog/contract/pipeline-tooling-provision
  - pt:catalog/contract/release-planning-and-rollback
  - pt:catalog/contract/release-deployment
  - ontologies/technical/domain-models/domain-map.md
  - ontologies/technical/domain-models/context-map.md
  - ontologies/technical/domain-models/journey-map.md
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/product-team/domain-models/journey-map.md
  - ontologies/technical/knowledge-graph/graph.yaml
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (tech-075)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (tech-033)
  - ontologies/management/domain-models/reviews/open-register-2/confirm-apply/ROUND-2-OUTCOME.md (Q-126)
  - ontologies/management/domain-models/reviews/open-register-4/BOARD-ANSWERS.md (R-09, tech4-087)
  - ontologies/management/domain-models/reviews/open-register-5/FINAL-SET.md (tech5-063)
  - tech:catalog/policy/engineering-principles-delivery
---

# Release and roll-back practice: capability contract

Promises every Product Team that a practice for planning a release, judging its deployment risk and rolling it back, with any roll-back tooling it carries, is offered only once a person has accepted it, and that its tooling was built and tested only in a tools-development sandbox; and promises that the Technical Team plans, accepts the risk of, deploys and rolls back no release in any product, and that an offered practice binds no team. Written for `pt:journey/production-release`, stage 1 ("Planning of the release and its risk"). It sits in **CI/CD practices & pipeline tooling** (`tech:subdomain/ci-cd-practices-pipeline-tooling`). The name "release and roll-back practice" and the grouping of inputs and outputs are *Proposed*; the accepting role is decided (The Board, R-09).

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| A drafted release and roll-back practice | How to plan a release, judge its deployment risk and roll it back, drafted with AI help, with any roll-back tooling it carries | CI/CD practices & pipeline tooling, same subdomain (graph mode reason) | no | always |
| Deployment-risk judgement and roll-back criteria | Reliability practice's view of how deployment risk is judged and when a roll-back is called for | Reliability practice engineer (`tech:role/reliability-practice-engineer`; graph contributing role; same domain, shared model) | no | always, before acceptance: a required input, not an approval (fourth open register, R-09, tech4-087) |
| Release health signals | Which signals show that a release is failing, for roll-back decisions | Observability tooling engineer (`tech:role/observability-tooling-engineer`; graph contributing role; same domain) | no | when the practice relies on them |
| The ready sandbox | A tools-development sandbox for building and testing the roll-back tooling | Tools-development sandboxes (`tech:catalog/policy/tools-development-sandboxes-are-non-production`). *Proposed:* Open: no context-map row to this subdomain, as in `tech:catalog/contract/pipeline-tooling-provision` | no | when the practice carries tooling |
| A lesson from a failed or risky release | What a team's release showed about release practice (journey trigger) | DevOps, Product Team, on the existing row "pipeline tooling, CI checks and release practice", marked two-way ("lessons from release incidents back"); a direct input, with no Product Team innovation intake (open register, tech-075; needs agreement from `pt-product-development`) | no | when a team shares one |
| The acceptance or the decline of the practice | The decision on the drafted practice | Pipeline tooling engineer (`tech:role/pipeline-tooling-engineer`; accountable role, and the role that accepts or declines a practice: The Board, R-09, fourth open register, tech4-087) | no | always, before a practice is offered |
| That the offered practices are asked for | A Product Team looks for the practice and tooling on offer | DevOps, Product Team (`pt:journey/production-release`, stage 1) | no | when a team asks |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The drafted practice, awaiting acceptance | The draft | Pipeline tooling engineer | no |
| An offered release and roll-back practice | A practice a Product Team may use to plan, judge and roll back its own releases | Product Teams' DevOps, on the row "pipeline tooling, CI checks", widened to "pipeline tooling, CI checks and release practice" (open register 2, Q-126) | no |
| The release and roll-back tooling | Roll-back tooling the team runs in its own pipeline, released directly, versioned with Semantic Versioning (Delivery Practices & Tooling 4) | DevOps (Product Team), on the row "pipeline tooling, CI checks and release practice" (`tech:catalog/contract/ci-cd-practices-pipeline-tooling-to-devops-pipeline-tooling-ci-checks`) | no |
| That a practice is offered to no team | That the draft was declined or is not accepted | Whoever drafted or asked for it | no |

## Preconditions

1. A drafted release and roll-back practice exists (specification, first and second scenarios, Given).
2. For a practice to be offered: the Pipeline tooling engineer has accepted it (scenario "A release and roll-back practice is offered only once the Pipeline tooling engineer has accepted it"; graph mode reason; role decided by The Board, R-09). Before acceptance, the Reliability practice engineer's deployment-risk judgement and roll-back criteria have been given, as a required input; that role contributes and does not accept (R-09, fourth open register, tech4-087).
3. For a practice that carries roll-back tooling: the tooling has been built and tested in a tools-development sandbox (scenario "Roll-back tooling is built and tested only in a tools-development sandbox"; `tech:catalog/policy/tools-development-sandboxes-are-non-production`, point 1).
4. *Proposed.* For offered practices to be listed: at least one practice has been offered (guarantee 3).

## Guarantees

1. A practice is offered only once the Pipeline tooling engineer has accepted it, and the Pipeline tooling engineer accepts only after the Reliability practice engineer's deployment-risk judgement and roll-back criteria have been given (first scenario; scenario "The Reliability practice engineer's judgement is a required input before acceptance"; The Board, R-09, fourth open register, tech4-087).
2. A drafted practice that is not accepted, or is declined, is offered to no team, and the practices already offered are unchanged (scenario "A drafted practice that is not accepted, or is declined, is offered to no team").
3. An accepted practice is offered to every Product Team, as a service published once (first scenario; Technical context map, open host service). The practice and the tooling it carries reach DevOps on the row "pipeline tooling, CI checks", whose label is widened to "pipeline tooling, CI checks and release practice" (open register 2, Q-126, confirmed by The Board on 10 December 2026; as Delivery Practices & Tooling 1 widened the SRE row for reliability practice).
4. Provided, not run: the roll-back tooling is built and tested only in a tools-development sandbox, and the Technical Team runs nothing in production (scenario "Roll-back tooling is built and tested only in a tools-development sandbox"; sandbox policy, point 1; Technical domain map, scope decision "Production operations").
5. The release decisions stay with the team: the Technical Team plans, accepts the deployment risk of, deploys and rolls back no release in any product; those are done in the Product Team's Release planning and rollback and Release deployment (scenario "The Product Team plans, accepts the risk of and rolls back its own releases"; `pt:catalog/contract/release-planning-and-rollback`, preconditions 2 and 4, guarantee 6; `pt:catalog/contract/release-deployment`).
6. An offered practice binds no team; a team uses it by its own choice, and no risk level or roll-back rule in it binds a team unless a standard approved in Standards does (scenario "An offered practice binds no team"; Technical domain map, purpose and Decisions from review, "Who approves technical standards?").

7. A lesson from a release or roll-back incident comes into this capability directly as an input, on the row "pipeline tooling, CI checks and release practice" marked two-way; it does not pass through Product Team innovation intake (open register, tech-075).
8. Roll-back tooling a practice carries is released as pipeline tooling: directly to Product Teams, versioned with Semantic Versioning, approved by a Pipeline tooling engineer other than the builder; a tooling release without a Semantic Versioning number is not available (Delivery Practices & Tooling 4; open register, tech-033; `tech.not-ready.pipeline-tooling-release-not-versioned`, `tech.declined.pipeline-tooling-release-approved-by-builder`).

It promises nothing about how a team agrees a higher-risk release, or withdrawing a superseded practice (open questions 4 and 7).

## Error behaviour

Codes marked (existing) are defined in a team's `contracts/errors.md`; the others are new and are proposed in this run's notes.

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| A practice is to be offered, or is asked for as offered, and the Pipeline tooling engineer has not accepted it (precondition 2) | `tech.not-ready.release-practice-not-accepted` | The practice is offered to no team (guarantee 2) | Takes the draft to the Pipeline tooling engineer |
| The Pipeline tooling engineer declines a drafted practice | `tech.declined.release-practice-not-accepted` | The practice is offered to no team; practices already offered are unchanged (guarantee 2) | Changes the draft and proposes it again |
| A practice is to be accepted and the Reliability practice engineer has not given the deployment-risk judgement and roll-back criteria (precondition 2; fourth open register, R-09) | `tech.not-ready.release-practice-reliability-input-not-given` (new; fifth open register, tech5-063) | The practice is not accepted and no team is offered it (guarantees 1 and 2) | Asks the Reliability practice engineer for the judgement and criteria, then tries again |
| *Proposed.* A drafted practice is asked about, accepted or declined and none exists (precondition 1) | `tech.not-found.release-practice-draft-not-found` | Nothing is changed | Has the practice drafted |
| *Proposed.* Offered practices are asked for and none has been offered (precondition 4) | `tech.not-found.no-release-practice-offered` | Nothing is returned as offered; no draft is returned in its place | Waits for, or asks for, a practice; the team's own release planning is unaffected |
| Roll-back tooling is to be built or tested and no tools-development sandbox is ready (precondition 3) | `tech.not-ready.tooling-sandbox-not-ready` (existing) | Nothing is built or tested anywhere else (guarantee 4) | Asks the Sandbox steward for a sandbox and tries again |
| The Technical Team is asked to run a team's pipeline, deploy for a team, or build or test in production | `tech.declined.pipeline-tooling-is-provided-not-run` (existing) | Nothing runs in any product or in production (guarantee 4) | The team runs the tooling in its own pipeline |
| The capability is asked to plan a team's release, accept its deployment risk, or decide or carry out a roll-back in a product | `tech.declined.release-decisions-stay-with-the-team` | None of it is done here (guarantee 5) | The Product Team does it in Release planning and rollback and Release deployment |
| The capability is asked to require a team to use a practice, or to treat a risk level or roll-back rule in it as binding | `tech.declined.release-practice-is-not-a-requirement` | No team is required to use it (guarantee 6) | A requirement on every team comes only from a standard approved in Standards, proposed through Technical standards |
| *Proposed.* A practice would settle how a higher-risk release is agreed in a team (who approves a release is settled: the Product engineer, Product Team Product Development 7 and 9) | `pt.undecided.release-approval-not-defined` (existing, narrowed) | Nothing is settled for the team by the practice (guarantee 5) | Stops and raises the open question with the Product Team (open question 4) |
| A release of the roll-back tooling carries no Semantic Versioning number | `tech.not-ready.pipeline-tooling-release-not-versioned` (existing) | The release is not available (guarantee 8) | Gives it a Semantic Versioning number |
| The engineer who built the roll-back tooling is asked to approve its release | `tech.declined.pipeline-tooling-release-approved-by-builder` (existing) | The release is not approved (guarantee 8) | Another Pipeline tooling engineer approves |

## Rules enforced

- [tech:catalog/policy/tools-development-sandboxes-are-non-production](../policies/tools-development-sandboxes-are-non-production.md) (point 1): precondition 3, guarantee 4, `tech.not-ready.tooling-sandbox-not-ready` and `tech.declined.pipeline-tooling-is-provided-not-run`.
- "Demonstrate, don't police" and "Only standards approved by the Management Team's Standards subdomain are binding" (Technical domain map, purpose; Decisions from review; no catalog rule entry): guarantee 6.
- Technical domain map, scope decisions "DevOps, CI/CD & reliability" and "Production operations"; `pt:catalog/contract/release-planning-and-rollback` and `pt:catalog/contract/release-deployment`: guarantee 5.
- The Board, R-09 (fourth open register, tech4-087): precondition 2, guarantees 1 and 2.
- [tech:catalog/policy/engineering-principles-delivery](../policies/engineering-principles-delivery.md) (EP-OPS-11, EP-OPS-14): which term each enforces is open (the EP-OPS-14 figures are still open).

## Related capabilities

Edges to other capabilities of `pt:journey/production-release`. Report only; proposed.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| Release and roll-back practice | parallel_with | Release planning and rollback (`pt:capability/release-planning-and-rollback`) | Both at stage 1, "Planning of the release and its risk". The team uses an offered practice by choice (guarantee 6; that contract's guarantee 6 and its input "Release and roll-back practices", needed "when the team chooses"), so no `requires` is shown |

Not reported: edges with Delivery pipeline operation, Release deployment or Reliability monitoring. The tooling may run in the team's pipeline, but no source shows this capability giving them anything directly, and using the tooling is the team's choice. In `tech:journey/release-and-rollback-practice-adoption`, this capability comes before Architecture demonstration and Sandbox provisioning (stage 2) and Monitoring tooling provision (stage 3); those edges belong to that journey.

## Links

- Capability entry: [`../capabilities/release-and-roll-back-practice.md`](../capabilities/release-and-roll-back-practice.md)
- Specification: [`../specifications/release-and-roll-back-practice.feature`](../specifications/release-and-roll-back-practice.feature)
- Rules: [`../policies/tools-development-sandboxes-are-non-production.md`](../policies/tools-development-sandboxes-are-non-production.md)
- Decisions: Technical domain map, purpose; Scope decisions, "DevOps, CI/CD & reliability" and "Production operations"; Decisions from review, "Who approves technical standards?".
- Cross-domain contracts it relies on: [`ci-cd-practices-pipeline-tooling-to-devops-pipeline-tooling-ci-checks`](ci-cd-practices-pipeline-tooling-to-devops-pipeline-tooling-ci-checks.md) (draft). Its Exposed table does not yet list the release and roll-back tooling; it belongs on the same row (that contract's open question 1). On the Product Team side: [`release-planning-and-rollback`](../../../product-team/knowledge-catalog/contracts/release-planning-and-rollback.md), [`release-deployment`](../../../product-team/knowledge-catalog/contracts/release-deployment.md).

## Open questions

1. *Closed* (The Board, R-09, 11 December 2026; fourth open register, tech4-087): the Pipeline tooling engineer stays accountable and is the role that accepts or declines a practice; the Reliability practice engineer stays a contributor, and its deployment-risk judgement and roll-back criteria are a required input before acceptance (precondition 2, guarantee 1). `tech.undecided.release-practice-checks-before-acceptance` is no longer raised here. An acceptance attempted before that input is given raises `tech.not-ready.release-practice-reliability-input-not-given` (fifth open register, tech5-063, 11 December 2026).
2. *Closed* (open register 2, Q-126, 10 December 2026; `pt-product-development` can live with it): practices, as well as tooling, reach DevOps on the row "pipeline tooling, CI checks", whose label is widened to "pipeline tooling, CI checks and release practice" in both teams' context maps (guarantee 3); `tech.undecided.release-practice-route-to-devops` is no longer raised here (entry, open question 2).
3. *Closed* (open register, tech-075): a lesson arrives directly on the row "pipeline tooling, CI checks", two-way (guarantee 7).
4. How a team agrees a higher-risk release: the Product Team's own gap, which no practice settles (entry, open question 4).
5. *Closed* (Delivery Practices & Tooling 4; open register, tech-033): released as pipeline tooling, directly, Semantic Versioning, approver other than the builder (guarantee 8).
6. The line with Reliability practice guidance and Incident practice guidance for roll-back during an incident (entry, open question 6).
7. Withdrawing a superseded practice (entry, open question 7).
8. No law is stated: whether any law (US federal, the states involved; Canada) or customer contract requires a recorded risk acceptance or roll-back plan for a production release has no source in the RAG.
