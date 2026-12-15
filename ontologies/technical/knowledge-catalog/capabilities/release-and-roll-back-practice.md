---
id: tech:catalog/capability/release-and-roll-back-practice
status: accepted
steward: tech:role/pipeline-tooling-engineer
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [tech:capability/release-and-roll-back-practice]
sources:
  - "ontologies/technical/domain-models/domain-map.md (Delivery Practices & Tooling, CI/CD practices & pipeline tooling; Scope decisions, \"DevOps, CI/CD & reliability\" and \"Production operations\"; Decisions from review, \"Who approves technical standards?\")"
  - "ontologies/technical/domain-models/context-map.md (Product Teams: CI/CD practices & pipeline tooling | pipeline tooling, CI checks | Out to the team; Domain coupling: Delivery Practices & Tooling to Product Teams, open host service, \"Tooling the teams run themselves\")"
  - "ontologies/product-team/domain-models/context-map.md (Technical Team: DevOps | pipeline tooling, CI checks | Into the Product Team)"
  - ontologies/product-team/domain-models/journey-map.md (Releasing a product version to production, stage 1)
  - ontologies/technical/domain-models/journey-map.md (Adopting release and roll-back practice, stage 1)
  - "ontologies/technical/knowledge-graph/graph.yaml (capability, basis \"proposal\"; owner and contributing roles; relation to DevOps)"
  - tech:catalog/policy/tools-development-sandboxes-are-non-production
  - tech:catalog/contract/ci-cd-practices-pipeline-tooling-to-devops-pipeline-tooling-ci-checks
  - tech:catalog/contract/pipeline-tooling-provision
  - pt:catalog/contract/release-planning-and-rollback
  - pt:catalog/contract/release-deployment
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (tech-075)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (tech-033)
  - ontologies/management/domain-models/reviews/open-register-2/confirm-apply/ROUND-2-OUTCOME.md (Q-126)
  - ontologies/management/domain-models/reviews/open-register-4/BOARD-ANSWERS.md (R-09, tech4-087)
---

# Release and roll-back practice

Durion can define and demonstrate practices and pipeline tooling for planning a release, judging its deployment risk and rolling it back (graph description). Each Product Team plans, deploys and rolls back its own releases; the Technical Team offers the practice and the tooling and runs nothing in production.

The graph marks this capability `basis: proposal`: it was proposed by the domain agent and is named in no domain map. The subdomain's responsibility, "Pipeline tooling and practices", and the scope decision "DevOps, CI/CD & reliability: Practices and tooling only" are the nearest recorded basis.

## Where it sits

Subdomain **CI/CD practices & pipeline tooling** (`tech:subdomain/ci-cd-practices-pipeline-tooling`), in the Technical Team's **Delivery Practices & Tooling** domain: "Product Teams run their own pipelines and operations. The Technical Team provides the practices and the tooling" (Technical domain map). The subdomain says where the responsibility sits; it does not act.

The graph relates the capability to the Product Team's **DevOps** (`pt:subdomain/devops`): "planning, deployment and roll-back of the team's own releases". The context-map row that reaches DevOps carries "pipeline tooling, CI checks" (both teams' maps; `tech:catalog/contract/ci-cd-practices-pipeline-tooling-to-devops-pipeline-tooling-ci-checks`). Whether a practice, as distinct from its tooling, travels on that row is not recorded (Open questions 2).

Within the domain, the Reliability practice engineer and the Observability tooling engineer, who contribute, work in **Reliability & observability practices**; the domain's subdomains share a model ("Pipeline, check, contract, signal", Technical context map, Partnership), so no cross-domain link is needed between them.

## Roles

- **Accountable:** Pipeline tooling engineer (`tech:role/pipeline-tooling-engineer`).
- **Contributing:** Reliability practice engineer (`tech:role/reliability-practice-engineer`): "Deployment-risk judgement and roll-back criteria from reliability practice". Observability tooling engineer (`tech:role/observability-tooling-engineer`): "Release health signals for roll-back decisions".
- **Users, in the Product Team** (`pt:journey/production-release`, stage 1): Delivery engineer (`pt:role/delivery-engineer`), who owns Release planning and rollback; Product engineer (`pt:role/product-engineer`); Site reliability engineer (`pt:role/site-reliability-engineer`).

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate, from the graph: mode **AI-assisted**, with **deterministic** as a secondary mode; provider **in-house**. Reason given there: "Defining how deployment risk is judged and demonstrating it to teams needs a person's judgement; the roll-back tooling itself is code." *Proposed:* an AI agent may help draft a practice in a session a person is driving, and a practice is offered to teams only once a person holding the accountable role, the Pipeline tooling engineer, has accepted it. The Reliability practice engineer's deployment-risk judgement and roll-back criteria are a required input before acceptance (The Board, R-09; Open questions 1).

## Starts when

- In `tech:journey/release-and-rollback-practice-adoption`, stage 1, "Definition of the practice": a failed or risky release in a Product Team, or a Technical Team experiment, shows a need (journey trigger). How a lesson from a team's failed release reaches this subdomain is not recorded (Open questions 3).
- In `pt:journey/production-release`, stage 1, "Planning of the release and its risk": a Product Team, planning a release, looks for the practice and tooling on offer. Using them is the team's choice (`pt:catalog/contract/release-planning-and-rollback`, guarantee 6).

## Ends when

A practice for planning a release, judging its deployment risk and rolling it back, with the roll-back tooling it carries where it has any, has been accepted and offered to every Product Team; or the draft has been declined and is offered to no team. Demonstrating it in a sandbox and linking release health to monitoring are later stages of `tech:journey/release-and-rollback-practice-adoption` (stages 2 and 3), in other capabilities. In `pt:journey/production-release` it ends when the team has the offered practice to plan with; the plan and its accepted risk are the team's own (Release planning and rollback).

## Exceptions

Settled by a recorded decision, a domain or context map, a catalog rule or the graph (candidate):

- **Nothing runs in production from the Technical Team.** It plans, accepts the deployment risk of, deploys and rolls back no release in any product. Roll-back tooling is built and tested only in a tools-development sandbox (`tech:catalog/policy/tools-development-sandboxes-are-non-production`, point 1; Technical domain map, scope decisions "DevOps, CI/CD & reliability" and "Production operations").
- **The release decisions stay with the team.** Accepting a release's deployment risk and approving a roll-back are done in the Product Team's Release planning and rollback (`pt:catalog/contract/release-planning-and-rollback`, preconditions 2 and 4); deployment is in Release deployment (`pt:catalog/contract/release-deployment`). A practice describes how to judge risk; it does not judge any release.
- **An offered practice binds no team.** The coupling to the Product Teams is an open host service, "Tooling the teams run themselves" (Technical context map); only a standard the Management Team's Standards subdomain approves binds a team (Technical domain map, Decisions from review, "Who approves technical standards?"). A practice offered here does not set a risk level or a roll-back rule every team must meet.
- **A drafted practice is offered to no team until a person accepts it** (graph mode reason, candidate). The Pipeline tooling engineer accepts or declines; the Reliability practice engineer's deployment-risk judgement and roll-back criteria are a required input before acceptance (The Board, R-09).
- **A practice reaches DevOps** on the row "pipeline tooling, CI checks and release practice" (open register 2, Q-126; Open questions 2).

Not settled; each is an open question:

- How the team agrees a release carrying higher risk, consensus or a delegated call: the Product Team's own gap (`pt:journey/production-release`, stage 1), which no practice offered here settles (Open questions 4).

Settled by the open register (9 December 2026): a lesson from a release or roll-back incident comes directly into this capability as an input on the DevOps row "pipeline tooling, CI checks", two-way (tech-075); the roll-back tooling is released as pipeline tooling, directly, versioned with Semantic Versioning and approved by a Pipeline tooling engineer other than the builder (Delivery Practices & Tooling 4; tech-033).

## Rules it depends on

- [Tools-development sandboxes are non-production](../policies/tools-development-sandboxes-are-non-production.md) (Technical Team, draft), point 1: the roll-back tooling is built and tested only there; nothing runs in production.
- Technical domain map, scope decisions "DevOps, CI/CD & reliability" and "Production operations"; purpose, "Demonstrate, don't police"; Decisions from review, "Who approves technical standards?"; Technical context map, open host service: recorded, no team-wide catalog entry.
- [Engineering principles: delivery](../policies/engineering-principles-delivery.md) (Technical Team, accepted), EP-OPS-11 and EP-OPS-14.
- No law is stated. Whether any law (US federal, the states involved, or Canada) or a customer contract requires a recorded deployment-risk acceptance or a prepared roll-back for a production release has no source in the RAG.

## Used by

- `pt:journey/production-release`, "Releasing a product version to production", stage 1, Planning of the release and its risk. The specification and contract are written for this journey.
- Also, in the graphs, not taken through phase 5 here: `tech:journey/release-and-rollback-practice-adoption` (stage 1, Definition of the practice); it was read for the trigger and the roles.

## Specification

[`../specifications/release-and-roll-back-practice.feature`](../specifications/release-and-roll-back-practice.feature)

## Contract

[`../contracts/release-and-roll-back-practice.md`](../contracts/release-and-roll-back-practice.md) (draft). The tooling reaches the Product Teams' DevOps on the row carried by [`../contracts/ci-cd-practices-pipeline-tooling-to-devops-pipeline-tooling-ci-checks.md`](../contracts/ci-cd-practices-pipeline-tooling-to-devops-pipeline-tooling-ci-checks.md) (draft), whose Exposed table does not yet list it.

## Personal data

None is needed. A practice describes how releases are planned, judged and rolled back; it holds no record of any team's releases or of any person.

## Open questions

1. **Who accepts a practice.** *Closed* (The Board, R-09, 11 December 2026; fourth open register, tech4-087): the Pipeline tooling engineer stays accountable and is the role that accepts or declines a practice. The Reliability practice engineer stays a contributor; its deployment-risk judgement and roll-back criteria are a required input before acceptance. Accountable and contributing are different responsibilities, so no mismatch with the role map remains.
2. **Route to DevOps.** *Closed* (open register 2, Q-126, confirmed by The Board on 10 December 2026; `pt-product-development` can live with it): practices travel on the row "pipeline tooling, CI checks" too, its label widened to "pipeline tooling, CI checks and release practice" in both teams' context maps, as Delivery Practices & Tooling 1 widened the SRE row for reliability practice. The same question on the Product Team side (`pt:catalog/contract/release-planning-and-rollback`, open question 5) is the Product Team's to close.
3. *Closed* (open register, tech-075): a lesson from a release or roll-back incident goes directly into this capability as an input, the same route Delivery Practices & Tooling 3 gives for reliability incidents, with no Product Team innovation intake. It arrives on the existing DevOps row "pipeline tooling, CI checks", marked two-way ("lessons from release incidents back"). Needs agreement from `pt-product-development`. Earlier text: The adoption journey starts from a failed or risky release in a Product Team and "comes from" a post-incident review in SRE; no context-map row carried a lesson from SRE into CI/CD practices & pipeline tooling.
4. **Higher-risk releases.** How a Product Team agrees a release carrying higher risk is the Product Team's undecided gap; a practice may describe options but cannot decide it.
5. *Closed* (Delivery Practices & Tooling 4, applied here under open register tech-033): the roll-back tooling is pipeline tooling. CI/CD practices & pipeline tooling releases it directly to Product Teams on the "pipeline tooling, CI checks" row, versioned with Semantic Versioning, approved by a Pipeline tooling engineer other than the builder. Earlier text: whether the roll-back tooling is released here or through Pipeline tooling provision, and how it is versioned (`tech.undecided.pipeline-tooling-release-practice-not-defined`, no longer used by this capability).
6. **Line with Reliability practice guidance and Incident practice guidance** (Reliability & observability practices): roll-back during an incident is part of the team's incident handling; which capability's practice covers it is not recorded.
7. **Withdrawing a superseded practice:** no source.
8. **Role question, parked:** who holds the Pipeline tooling engineer role is for the Management domain map's open questions.
