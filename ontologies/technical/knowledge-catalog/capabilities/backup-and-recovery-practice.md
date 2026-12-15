---
id: tech:catalog/capability/backup-and-recovery-practice
status: accepted
steward: tech:role/reliability-practice-engineer
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [tech:capability/backup-and-recovery-practice]
sources:
  - ontologies/technical/domain-models/domain-map.md (Delivery Practices & Tooling; Reliability & observability practices; purpose, "Practices and tooling, not execution" and "Demonstrate, don't police"; scope decisions "DevOps, CI/CD & reliability" and "Production operations"; Decisions from review "Who approves technical standards?", "Who sets the backup and recovery requirements every product must meet?" and "How far do legal holds and the retention schedule reach?")
  - ontologies/technical/domain-models/context-map.md (domain coupling "Delivery Practices & Tooling → Product Teams", open host service; Product Teams, "Reliability & observability practices | observability practices & tooling | Out to the team")
  - ontologies/product-team/domain-models/context-map.md (section 4, "The Technical Team runs nothing for the team"; Technical Team, "SRE | observability practices & tooling | Into the Product Team")
  - ontologies/product-team/domain-models/journey-map.md (Assuring backup and recovery, stages 3 and 4)
  - ontologies/technical/knowledge-graph/graph.yaml (capability, mode, mode reason, roles and relations)
  - ontologies/product-team/knowledge-graph/graph.yaml (pt:journey/backup-and-recovery-assurance, stage roles)
  - mgmt:catalog/policy/corporate-continuity-plan-sits-in-enterprise-risk
  - tech:catalog/policy/tools-development-sandboxes-are-non-production
  - bss:catalog/policy/retention-schedule-and-legal-holds-reach-everything
  - mgmt:catalog/capability/backup-and-recovery-requirements-approval
  - tech:catalog/capability/backup-and-recovery-requirements-proposal
  - tech:catalog/capability/standards-check-definition
  - pt:catalog/contract/backup-and-restore-operation
  - pt:catalog/contract/recovery-exercising
  - tech:catalog/contract/reliability-observability-practices-to-sre-observability-practices-tooling
  - ontologies/technical/domain-models/decisions-steward-survey.md (Delivery Practices & Tooling 1)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (tech-042)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (tech-074)
  - ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (tech2-030)
  - ontologies/management/domain-models/reviews/open-register-4/FINAL-SET.md (tech4-058, tech4-061)
---

# Backup and recovery practice

Defines and demonstrates practices and tooling for backing up a product, restoring it and exercising its recovery, so that Product Teams can meet the approved backup and recovery requirements (graph description, meaning unchanged). It offers a practice and its tooling; it backs up, restores and rehearses no product, and what it offers binds no team.

## Where it sits

Subdomain **Reliability & observability practices** (`tech:subdomain/reliability-observability-practices`), in the Technical Team's **Delivery Practices & Tooling** domain. The domain map gives the subdomain "Reliability practices and monitoring tooling that teams operate themselves". The subdomain says where the responsibility sits; it does not act.

The graph relates the capability to three subdomains in other domains:

- **Technical standards** (Technical Team, Architecture & Standards), "proposal of the backup and recovery requirements". *Decided* (open register, tech-042, 9 December 2026): this capability, in Reliability & observability practices, **drafts** the backup and recovery requirements; `tech:capability/backup-and-recovery-requirements-proposal` only submits the draft to Standards; Business Support's Records management & retention and Security policy & risk review the draft before it goes to Standards. A Technical-internal context-map row from Reliability & observability practices to Technical standards carries the draft (the cartographer draws it; the Technical map only). Needs agreement from `bss-data-management-security` for the review.
- **Standards** (Management Team), "approval of the requirements". The approved requirements in force come in on the row from Standards (third open register, tech3-010); the check definitions of the approved requirements come back from Technical standards on the widened Technical-internal row (fourth open register, tech4-058; open question 4).
- **SRE** (Product Team), "backup, restore and recovery exercises for the team's product", and **DevOps**, where the Product Team's Backup and restore operation sits. The row from this subdomain to SRE becomes "reliability and observability practices & tooling" and carries recovery practice; backup and recovery *requirements* still travel the standards path (decision, Delivery Practices & Tooling 1; needs agreement from `pt-product-development`). Its Product Team end is SRE only and it is two-way; DevOps (Backup and restore operation) has no end of this row and reads the practice through SRE and the "pipeline tooling, CI checks" row (open register, tech-074).

The interface to Product Teams is an **open host service**: "Tooling the teams run themselves" (Technical context map, domain coupling).

## Roles

- **Accountable:** Reliability practice engineer (`tech:role/reliability-practice-engineer`).
- **Contributing:** Pipeline tooling engineer (`tech:role/pipeline-tooling-engineer`), "Automation of backup and restore exercises as pipeline jobs".
- **Named on the journey's stages:** stage 3, Standards proposer (`tech:role/standards-proposer`), Reliability practice engineer and Pipeline tooling engineer; stage 4, Site reliability engineer (`pt:role/site-reliability-engineer`), Standards steward (`mgmt:role/standards-steward`) and Reliability practice engineer. The Standards steward has no graph edge to this capability; its part at stage 4 is not recorded (open question 1).

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate, from the graph: mode **AI-assisted**, secondary **deterministic**; provider **in-house**. Reason given there: "A person must judge that the practice meets the approved requirements and demonstrate recovery; backup and restore tooling runs as code." *Proposed:* so an AI agent may help draft a practice and its tooling; a person holding the Reliability practice engineer role decides whether it is offered; the tooling, once offered, runs as code in each Product Team's own pipeline, never in the Technical Team's.

## Starts when

- Standards has decided on backup and recovery requirements and a practice and tooling for meeting them are to be defined (`pt:journey/backup-and-recovery-assurance`, stage 3, "Definition of testable checks, practice and tooling", after stage 2, "Decision in Standards").
- Approved requirements newly apply, or are revised (journey trigger), so an offered practice may need to change.

## Ends when

- A drafted practice and its tooling have been accepted by the Reliability practice engineer and are offered to every Product Team; or the draft has been declined and is offered to no team.
- At stage 4 ("Intake of the approved requirements and practice by the team"), the team takes up what is offered by its own choice. Taking it up, and backing up, restoring and rehearsing the product, are the Product Team's (`pt:capability/backup-and-restore-operation`, DevOps; `pt:capability/recovery-exercising`, SRE).

## Exceptions

Settled by a recorded decision or a catalog rule:

- **Provided, not run.** The Technical Team runs nothing in production; Product Teams build, deploy and run their own products (Technical domain map, purpose and scope decisions "DevOps, CI/CD & reliability" and "Production operations"; [policy](../policies/tools-development-sandboxes-are-non-production.md), point 1). "The Technical Team runs nothing for the team" (Product Team context map, section 4). So it backs up, restores and rehearses no product, and records no product's recovery result.
- **Demonstrated only in the Technical Team's own sandboxes.** A recovery is demonstrated in a tools-development sandbox, never in production or in a Product Team's sandbox ([policy](../policies/tools-development-sandboxes-are-non-production.md), points 1 and 2).
- **Offered, not required; the requirements are Standards'.** "Demonstrate, don't police ... Only standards approved by the Management Team's Standards subdomain are binding" (Technical domain map). The requirements are proposed in Technical standards and approved in Standards, and each Product Team meets them (Decisions from review, "Who sets the backup and recovery requirements every product must meet?"; [policy](../../../management/knowledge-catalog/policies/corporate-continuity-plan-sits-in-enterprise-risk.md), point 2). A practice adds no requirement and binds no team.
- **This capability drafts the requirements; it does not approve them** (open register, tech-042). The draft goes through `tech:capability/backup-and-recovery-requirements-proposal`, which only submits it; Records management & retention and Security policy & risk (Business Support) review it first; Standards approves.
- **The only drafting of the requirements is here** (open register 2, tech2-030). Backup and recovery requirements proposal's own drafting operation is removed; its inputs (backup and recovery patterns from Reference architectures & patterns, security and privacy policies from Technical standards, the approved requirements in force from Standards for a revision) come here, and its approval reads the draft from Reliability & observability practices after Business Support's review. How the corporate continuity plan reaches the drafting stays open.
- **Not presented as meeting what is not approved.** The practice exists "so that Product Teams can meet the approved backup and recovery requirements" (graph description), and the journey defines it after the decision in Standards (stages 2 and 3). A practice is not offered as meeting requirements Standards has not approved.
- **Retention and legal holds are not set here.** "Records management & retention sets the rules and whoever holds the record carries them out", for everything Durion holds, including customer data inside a product (Technical domain map, Decisions from review, "How far do legal holds and the retention schedule reach?"; [policy](../../../business-support/knowledge-catalog/policies/retention-schedule-and-legal-holds-reach-everything.md)). A practice sets no retention period and does not override a legal hold.
- **Not the corporate continuity plan**, which sits in Enterprise risk (same Management policy, point 1).
- **A drafted practice is not an offered one.** A person decides whether what AI drafts is offered (graph mode and reason; candidate).

Not settled; each is an open question:

- The Standards steward's part at stage 4, and whether publication of the approved requirements belongs in that stage (open question 1).
- Whether a practice may be offered before any requirements are approved (open question 2).
- The line with Standards check definition: whether the tooling runs the checks (open question 5).
- Whether a recovery must be demonstrated before a practice is accepted (open question 7).

## Rules it depends on

- [Tools-development sandboxes are non-production](../policies/tools-development-sandboxes-are-non-production.md) (Technical Team, draft), points 1 and 2.
- [The corporate continuity plan sits in Enterprise risk](../../../management/knowledge-catalog/policies/corporate-continuity-plan-sits-in-enterprise-risk.md) (Management Team, draft), points 1 and 2.
- [The retention schedule and legal holds reach everything Durion holds](../../../business-support/knowledge-catalog/policies/retention-schedule-and-legal-holds-reach-everything.md) (Business Support Team, draft).
- "Demonstrate, don't police" and "Only standards approved by the Management Team's Standards subdomain are binding" (Technical domain map, purpose). Recorded; no Technical catalog entry.
- [Engineering principles: delivery](../policies/engineering-principles-delivery.md) (Technical Team, accepted), EP-OPS-11 (recovery data is deleted only after a restore from what remains has been shown to work).
- No law is stated. Whether any law or customer contract requires backups or recovery of a given form (US federal and the states involved, which are not listed; Canada) is not in the RAG; a practice offered here states none.

## Used by

| Journey | Stage |
| --- | --- |
| `pt:journey/backup-and-recovery-assurance`, Assuring backup and recovery | 3, Definition of testable checks, practice and tooling; 4, Intake of the approved requirements and practice by the team |
| `pt:journey/production-environment-establishment`, Establishing the product's production environment | 4, Set-up of backups and the first recovery rehearsal |

The specification and contract are written for the first journey.

## Specification

[`../specifications/backup-and-recovery-practice.feature`](../specifications/backup-and-recovery-practice.feature)

## Contract

[`../contracts/backup-and-recovery-practice.md`](../contracts/backup-and-recovery-practice.md) (draft). The practice reaches SRE and DevOps on the row the cross-domain contract [`reliability-observability-practices-to-sre-observability-practices-tooling.md`](../contracts/reliability-observability-practices-to-sre-observability-practices-tooling.md) realizes, renamed "reliability and observability practices & tooling" (decision, Delivery Practices & Tooling 1).

## Personal data

None is held here. A practice says how a team backs up and restores its product; it holds no customer, user or member data, and nothing the Technical Team operates holds a product's backups. Backups themselves may hold customer personal data; they stay in the product (`pt:catalog/capability/backup-and-restore-operation`, open question 6). A demonstration in a tools-development sandbox uses no production or customer data on any recorded rule; which data may enter a sandbox is not stated (policy, "Not settled by this rule").

## Open questions

1. **For the steward: stage 4.** The journey names this capability at stage 4, "Intake of the approved requirements and practice by the team", with the Site reliability engineer and the Standards steward. This capability only offers; intake is the team's. The Standards steward has no edge to this capability, and publishing approved requirements sits in `mgmt:capability/standards-publication-and-versioning`, which the journey does not use. Whether stage 4 should use Standards publication and versioning (and a Product Team capability for intake) instead of, or beside, this one would change the stage's capabilities and roles. Needs agreement from `mgmt-shared-operations` and `pt-product-development`.
2. **For the steward: a practice before any approved requirements.** None are approved yet (Product Team glossary, "Approved backup and recovery requirements": "Their content is not written"). Whether a general backup and recovery practice may be offered before then, or nothing is offered until Standards approves requirements, would change the outcome of the specification's first scenario.
3. *Closed* (Delivery Practices & Tooling 1): the practice and tooling reach SRE and DevOps on the row renamed "reliability and observability practices & tooling". Still needs agreement from `pt-product-development`.
4. **Route in.** *Closed* (open register, tech-042; third open register, tech3-010; fourth open register, tech4-058, 11 December 2026): a Technical-internal row from Reliability & observability practices to Technical standards carries the drafted requirements. The approved requirements in force come in on the row from Standards to Reliability & observability practices (open register 2, tech2-030; Q-126), and `tech.undecided.approved-backup-requirements-route-to-practice` is no longer cited. The check definitions come back from `tech:capability/standards-check-definition` on the same Technical-internal row, widened to both ways: "drafted backup and recovery requirements, for submission; the check definitions of the approved requirements back" (option B, agreed with `tech-architecture-standards`). The practice and tooling reach SRE and DevOps on the row "reliability and observability practices & tooling" (decision, Delivery Practices & Tooling 1).
5. **Line with Standards check definition** (`tech:capability/standards-check-definition`, same stage): a check definition states the requirements in testable form; this capability offers a way to meet them. Whether its tooling runs those checks is not recorded.
6. **Line with the observability tooling capabilities.** *Closed* (fourth open register, tech4-061, 11 December 2026): Monitoring tooling provision supplies all observability and monitoring tooling. Backup and restore tooling is neither, and stays here, as this capability's description says. `tech.undecided.observability-tooling-split` is retired.
7. **What is checked before acceptance**, including whether a recovery must be demonstrated in a sandbox first (graph mode reason names both judging and demonstrating, without an order).
8. **Rehearsals against production.** Whether a team's rehearsal may touch production is open on the Product Team side (`pt.undecided.recovery-rehearsal-against-production`); a practice offered here does not settle it.
9. **Withdrawing a superseded practice** when requirements are revised is not covered.
10. **Role question, parked:** who holds the Reliability practice engineer role is for the Management domain map's open questions.
