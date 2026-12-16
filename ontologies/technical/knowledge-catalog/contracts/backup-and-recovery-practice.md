---
id: tech:catalog/contract/backup-and-recovery-practice
status: accepted
steward: tech:role/reliability-practice-engineer
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: tech:capability/backup-and-recovery-practice
graph_nodes: [tech:capability/backup-and-recovery-practice]
sources:
  - tech:catalog/capability/backup-and-recovery-practice
  - tech:catalog/specification/backup-and-recovery-practice
  - tech:catalog/policy/tools-development-sandboxes-are-non-production
  - mgmt:catalog/policy/corporate-continuity-plan-sits-in-enterprise-risk
  - bss:catalog/policy/retention-schedule-and-legal-holds-reach-everything
  - tech:catalog/policy/engineering-principles-delivery
  - mgmt:catalog/contract/backup-and-recovery-requirements-approval
  - tech:catalog/contract/standards-check-definition
  - pt:catalog/contract/backup-and-restore-operation
  - pt:catalog/contract/recovery-exercising
  - tech:catalog/contract/reliability-observability-practices-to-sre-observability-practices-tooling
  - ontologies/technical/domain-models/domain-map.md
  - ontologies/technical/domain-models/context-map.md
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/product-team/domain-models/journey-map.md
  - ontologies/technical/knowledge-graph/graph.yaml
  - ontologies/technical/domain-models/decisions-steward-survey.md (Delivery Practices & Tooling 1)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (tech-042)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (tech-074)
  - ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (tech2-030)
  - ontologies/management/domain-models/reviews/open-register-3/FINAL-SET.md (tech3-010)
  - ontologies/management/domain-models/reviews/open-register-4/FINAL-SET.md (tech4-058, tech4-061)
---

# Backup and recovery practice: capability contract

Promises every Product Team that a backup and recovery practice and its tooling offered by the Technical Team were accepted by the Reliability practice engineer before they were offered, and are offered as a way to meet only requirements Standards has approved; and promises that the Technical Team backs up, restores and rehearses no product, demonstrates recovery only in its own tools-development sandboxes, binds no team, and sets no retention period. Written for `pt:journey/backup-and-recovery-assurance`, stages 3 and 4. The capability sits in **Reliability & observability practices** (`tech:subdomain/reliability-observability-practices`). The grouping of inputs and outputs and the names "backup and recovery practice" and "recovery demonstration" are *Proposed*.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| *Proposed.* A drafted backup and recovery practice | A practice for backing up, restoring and exercising the recovery of a product, with its tooling, drafted with AI | Reliability & observability practices, same subdomain (graph mode reason) | no | always |
| Backup and restore exercise automation | Backup and restore exercises as pipeline jobs that teams run in their own pipelines | Pipeline tooling engineer (`tech:role/pipeline-tooling-engineer`; graph, contributing role), CI/CD practices & pipeline tooling, same domain | no | when the practice comes with tooling |
| The approved backup and recovery requirements | What a product's backups and recovery must meet | Standards, Management Team (graph edge), on the row "The approved backup and recovery requirements in force, from Standards" into Reliability & observability practices (Technical context map; open register 2, tech2-030; Q-126; third open register, tech3-010) | no | always, before a practice is offered as meeting them. None is approved yet |
| Check definitions for the approved requirements | The requirements in testable form | Technical standards (`tech:capability/standards-check-definition`; `tech:catalog/contract/standards-check-definition`), on the Technical-internal row "drafted backup and recovery requirements, for submission; the check definitions of the approved requirements back", widened to both ways (fourth open register, tech4-058, option B); the back direction under the cross-domain contract `tech:catalog/contract/technical-standards-to-reliability-observability-practices-backup-and-recovery-check-definitions` (fifth open register, tech5-031; drafted by Technical standards as sender) | no | when the practice is offered as meeting approved requirements. Whether its tooling runs the checks stays open (entry, open question 5) |
| *Proposed.* A recovery demonstration | That backing up, restoring and recovering with the practice was demonstrated in a tools-development sandbox | Reliability & observability practices (graph mode reason "demonstrate recovery") | no | Open: whether before acceptance (entry, open question 7) |
| *Proposed.* The acceptance or the decline of the practice | The Reliability practice engineer's decision on the drafted practice | Reliability practice engineer (`tech:role/reliability-practice-engineer`) | no | always, before a practice is offered |
| Backup and recovery patterns | Proven patterns the drafted requirements draw on | Reference architectures & patterns (row "proven patterns"); taken over from the removed drafting operation of Backup and recovery requirements proposal (open register 2, tech2-030) | no | when drafting requirements and a pattern applies |
| Security and privacy policies built into the draft | Business Support's security and privacy policies, as built in by Security policy incorporation | Technical standards; taken over (open register 2, tech2-030) | no | when drafting requirements and a policy applies |
| The approved backup and recovery requirements in force | The requirements a revision starts from | Standards, Management Team; taken over (open register 2, tech2-030) | no | when revising requirements |
| *Proposed.* The corporate continuity plan the requirements sit beside | The plan in Enterprise risk | Open: graph source is Enterprise risk; no context-map row carries it (open register 2, tech2-030, stays open) | no | Open |
| That the offered practices are asked for | A Product Team looks for the backup and recovery practices on offer | SRE, Product Teams, on the row "reliability and observability practices & tooling" (decision, Delivery Practices & Tooling 1); DevOps asks through SRE and the "pipeline tooling, CI checks" row (open register, tech-074) | no | when a team asks |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| *Proposed.* The drafted practice, awaiting acceptance | The draft and its tooling | Reliability practice engineer | no |
| *Proposed.* A recorded recovery demonstration | That a recovery was demonstrated with the practice in a named tools-development sandbox, and whether it worked | Reliability & observability practices | no |
| An offered backup and recovery practice | A practice and its tooling a Product Team may use to meet the approved requirements in its own product | Product Teams' SRE, on the row "reliability and observability practices & tooling" (decision, Delivery Practices & Tooling 1), and through SRE and the "pipeline tooling, CI checks" row to DevOps (open register, tech-074); read in Backup and restore operation (DevOps) and Recovery exercising (SRE, `pt:catalog/contract/recovery-exercising`, Inputs, "Recovery exercise practice and tooling") | no |
| *Proposed.* That a practice is offered to no team | That the draft was declined or is not accepted | Whoever drafted or asked for it | no |
| Drafted backup and recovery requirements | The requirements this capability drafts, the only drafting of them, for `tech:capability/backup-and-recovery-requirements-proposal` to submit to Standards (open register, tech-042); Business Support's Records management & retention and Security policy & risk review the draft before it goes to Standards | Standards proposer (`tech:role/standards-proposer`), Technical standards, on the Technical-internal row "drafted backup and recovery requirements, for submission"; the draft is held here and `approve-backup-requirements-proposal` reads it from Reliability & observability practices after Business Support's review (open register 2, tech2-030; `tech-architecture-standards` holds the receiving side) | no |

## Preconditions

1. *Proposed.* A drafted backup and recovery practice exists (specification, first and second scenarios, Given).
2. *Proposed.* For a practice to be offered: the Reliability practice engineer has accepted it (scenario "A backup and recovery practice is offered only once the Reliability practice engineer has accepted it"; graph candidate mode).
3. For a practice to be offered as meeting the approved requirements: Standards has approved backup and recovery requirements (same scenario, Given; graph description; journey stage 2 before stage 3). None is approved yet; whether a practice may be offered before then is open (entry, open question 2).
4. For a recovery demonstration to be recorded: it ran in a Technical Team tools-development sandbox (scenario "A Product Team backs up, restores and rehearses its own product"; `tech:catalog/policy/tools-development-sandboxes-are-non-production`, points 1 and 2).
5. For offered practices to be listed: at least one practice has been offered (guarantee 3).

## Guarantees

1. *Proposed.* A practice is offered only once the Reliability practice engineer has accepted it (scenario "A backup and recovery practice is offered only once the Reliability practice engineer has accepted it").
2. *Proposed.* A drafted practice that is not accepted, or is declined, is offered to no team, and the practices already offered are unchanged (scenario "A drafted practice that is not accepted, or is declined, is offered to no team").
3. An accepted practice and its tooling are offered to every Product Team, as a service published once (first scenario; Technical context map, domain coupling, open host service), on the row "reliability and observability practices & tooling" to SRE and DevOps; the backup and recovery requirements themselves travel the standards path, not this row (decision, Delivery Practices & Tooling 1).
4. Provided, not run: the Technical Team backs up, restores and rehearses no product, runs no tooling in a team's pipeline and records no product's recovery result (scenario "A Product Team backs up, restores and rehearses its own product"; `tech:catalog/policy/tools-development-sandboxes-are-non-production`, point 1; Technical domain map, scope decisions "DevOps, CI/CD & reliability" and "Production operations"; Product Team context map, section 4).
5. Recovery is demonstrated only in the Technical Team's tools-development sandboxes, never in production or in a Product Team's sandbox (same scenario; same policy, points 1 and 2).
6. An offered practice binds no team and adds nothing to the approved requirements; only the requirements approved in Standards bind (scenario "An offered practice binds no team and adds nothing to the approved requirements"; Technical domain map, purpose and Decisions from review; `mgmt:catalog/policy/corporate-continuity-plan-sits-in-enterprise-risk`, point 2).
7. A practice sets no retention period for backups, overrides no legal hold and sets nothing in the corporate continuity plan (scenario "A practice leaves retention and legal holds to Records management & retention"; `bss:catalog/policy/retention-schedule-and-legal-holds-reach-everything`; Technical domain map, Decisions from review, "How far do legal holds and the retention schedule reach?"; Management policy above, point 1).

8. This capability drafts the backup and recovery requirements, and is the only place they are drafted, and approves none: `tech:capability/backup-and-recovery-requirements-proposal` reads the draft from this subdomain and only submits it (open register 2, tech2-030: its own drafting operation is removed and its inputs merged here); Records management & retention and Security policy & risk (Business Support) review the draft before it goes to Standards; Standards approves (open register, tech-042; needs agreement from `bss-data-management-security` for the review).

It promises nothing about what the requirements hold, how often a team backs up or rehearses, whether a rehearsal may touch production, what is checked before acceptance, or how a superseded practice is withdrawn (entry, open questions 2, 7, 8 and 9).

## Error behaviour

All `tech.` codes are new and proposed in this run's notes, except those marked existing. The `pt.` code exists. No scenario covers the `not-found` and `undecided` rows.

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| *Proposed.* A drafted practice is asked about, demonstrated, accepted or declined and none exists (precondition 1) | `tech.not-found.backup-recovery-practice-draft-not-found` | Nothing is changed | Has the practice drafted |
| *Proposed.* A practice is to be offered and the Reliability practice engineer has not accepted it (precondition 2) | `tech.not-ready.backup-recovery-practice-not-accepted` | The practice is offered to no team (guarantee 2) | Takes the draft to the Reliability practice engineer |
| *Proposed.* The Reliability practice engineer declines a drafted practice | `tech.declined.backup-recovery-practice-not-accepted` | The practice is offered to no team; practices already offered are unchanged (guarantee 2) | Changes the draft and proposes it again |
| A practice is to be offered as meeting requirements Standards has not approved (precondition 3) | `tech.not-ready.backup-recovery-requirements-not-approved` | Nothing is offered as meeting them | Waits for Standards' decision (`mgmt:capability/backup-and-recovery-requirements-approval`) |
| *Proposed.* It is needed whether a practice may be offered before any requirements are approved | `tech.undecided.backup-recovery-practice-before-approved-requirements` | Nothing is offered on an assumption | Stops and raises the open question (entry, open question 2) |
| A recovery demonstration is to run in production, in a team's product or in a Product Team's sandbox (precondition 4) | `tech.declined.demonstration-outside-tools-development-sandbox` (existing) | Nothing runs there (guarantee 5) | Asks for a tools-development sandbox |
| *Proposed.* Offered practices are asked for and none has been offered (precondition 5) | `tech.not-found.no-backup-recovery-practice-offered` | Nothing is returned as offered; a draft is not returned in its place | Waits for, or asks for, a practice; the team's own backups are unaffected |
| The capability is asked to back up, restore or rehearse a product, run tooling in a team's pipeline or record a product's recovery result | `tech.declined.product-backup-and-recovery-stays-with-team` (existing) | Nothing is done in any product (guarantee 4) | Takes it to the Product Team that owns the product (Backup and restore operation; Recovery exercising) |
| The capability is asked to require a team to use a practice, or to treat it as adding to the approved requirements | `tech.declined.backup-recovery-practice-is-not-a-requirement` | No team is required to use it (guarantee 6) | A requirement comes only from Standards, proposed through Technical standards |
| A practice is asked to set a retention period for backups or to lift or override a legal hold | `tech.declined.backup-retention-is-set-in-records-management` | Nothing is set or lifted here (guarantee 7) | Takes it to Records management & retention (Business Support Team) |
| *Proposed.* Drafted requirements are to draw on the corporate continuity plan and no row carries it to this subdomain | `tech.undecided.backup-requirements-input-route` (existing; meaning to be reworded for the drafting here, open register 2, tech2-030) | Nothing is drawn on an assumed route | Stops and raises the open question (open question 8) |
| Drafting the requirements is asked to set or change the corporate continuity plan | `tech.declined.continuity-plan-not-set-here` (existing) | The plan is unchanged (guarantee 7) | Takes it to Enterprise risk (Corporate continuity planning) |
| *Proposed.* It is needed what is checked, and whether a recovery is demonstrated, before a practice is accepted | `tech.undecided.backup-recovery-practice-checks-before-acceptance` | Nothing is accepted on an assumed check | Stops and raises the open question (entry, open question 7) |
| *Proposed.* A practice would say whether a team's rehearsal may touch production | `pt.undecided.recovery-rehearsal-against-production` (existing) | Nothing is offered on an assumption | Stops and raises the open question (entry, open question 8) |

## Rules enforced

- [tech:catalog/policy/tools-development-sandboxes-are-non-production](../policies/tools-development-sandboxes-are-non-production.md) (points 1 and 2): precondition 4, guarantees 4 and 5, `tech.declined.demonstration-outside-tools-development-sandbox`, `tech.declined.product-backup-and-recovery-stays-with-team`.
- [mgmt:catalog/policy/corporate-continuity-plan-sits-in-enterprise-risk](../../../management/knowledge-catalog/policies/corporate-continuity-plan-sits-in-enterprise-risk.md) (points 1 and 2): guarantees 6 and 7.
- [bss:catalog/policy/retention-schedule-and-legal-holds-reach-everything](../../../business-support/knowledge-catalog/policies/retention-schedule-and-legal-holds-reach-everything.md): guarantee 7, `tech.declined.backup-retention-is-set-in-records-management`.
- "Demonstrate, don't police" and "Only standards approved by the Management Team's Standards subdomain are binding" (Technical domain map, purpose; no catalog rule entry): guarantee 6, `tech.declined.backup-recovery-practice-is-not-a-requirement`.
- [Engineering principles: delivery](../policies/engineering-principles-delivery.md), EP-OPS-11: recovery data is deleted only after a restore from what remains has been shown to work (entry, "Rules it depends on").
- The capability's candidate mode (graph): precondition 2, guarantees 1 and 2. A candidate, not a rule.

## Related capabilities

Edges to other capabilities of `pt:journey/backup-and-recovery-assurance`. Report only; proposed.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| Backup and recovery requirements approval (`mgmt:capability/backup-and-recovery-requirements-approval`) | precedes | Backup and recovery practice | Stage 2 before stage 3; precondition 3 holds only once requirements are approved, but they reach teams through Standards publication and versioning, outside this journey, and the route to this subdomain is open. Not `requires` |
| Backup and recovery practice | parallel_with | Standards check definition (`tech:capability/standards-check-definition`) | Both in stage 3; neither's contract lists an input from the other on a recorded row |
| Backup and recovery practice | precedes | Backup and restore operation (`pt:capability/backup-and-restore-operation`) | Stage 4 before stage 5. A team uses a practice by choice (guarantee 6) and that contract lists no input from this capability, so not `requires` |
| Backup and recovery practice | precedes | Backup and recovery requirements proposal (`tech:capability/backup-and-recovery-requirements-proposal`) | This capability drafts the requirements and the proposal capability only submits the draft to Standards (open register FINAL-SET.md, tech-042) |

Not reported: an edge with Recovery exercising (`pt:capability/recovery-exercising`); its contract takes "Recovery exercise practice and tooling" only "when it exists", and Backup and restore operation already comes between them.

## Links

- Capability entry: [`../capabilities/backup-and-recovery-practice.md`](../capabilities/backup-and-recovery-practice.md)
- Specification: [`../specifications/backup-and-recovery-practice.feature`](../specifications/backup-and-recovery-practice.feature)
- Rules: [`../policies/tools-development-sandboxes-are-non-production.md`](../policies/tools-development-sandboxes-are-non-production.md); [`corporate-continuity-plan-sits-in-enterprise-risk`](../../../management/knowledge-catalog/policies/corporate-continuity-plan-sits-in-enterprise-risk.md); [`retention-schedule-and-legal-holds-reach-everything`](../../../business-support/knowledge-catalog/policies/retention-schedule-and-legal-holds-reach-everything.md)
- Decisions: Technical domain map, scope decisions "DevOps, CI/CD & reliability" and "Production operations"; Decisions from review, "Who approves technical standards?", "Who sets the backup and recovery requirements every product must meet?", "How far do legal holds and the retention schedule reach?"
- Cross-domain contracts it relies on: [`reliability-observability-practices-to-sre-observability-practices-tooling.md`](reliability-observability-practices-to-sre-observability-practices-tooling.md), the row renamed "reliability and observability practices & tooling" (decision, Delivery Practices & Tooling 1). Inside the Technical Team, the check definitions back from Technical standards: [`technical-standards-to-reliability-observability-practices-backup-and-recovery-check-definitions.md`](technical-standards-to-reliability-observability-practices-backup-and-recovery-check-definitions.md) (fifth open register, tech5-031). On the Product Team side: [`backup-and-restore-operation`](../../../product-team/knowledge-catalog/contracts/backup-and-restore-operation.md), [`recovery-exercising`](../../../product-team/knowledge-catalog/contracts/recovery-exercising.md).

## Open questions

1. Stage 4: the Standards steward's part and whether Standards publication and versioning belongs there (entry, open question 1; for the steward).
2. Whether a practice may be offered before any requirements are approved (entry, open question 2; for the steward).
3. *Closed* (Delivery Practices & Tooling 1): the row renamed "reliability and observability practices & tooling" carries the practice to SRE; DevOps has no end of it and reads it through SRE and the "pipeline tooling, CI checks" row (open register, tech-074). Still needs agreement from `pt-product-development`.
4. *Closed* (third open register, tech3-010, 10 December 2026; fourth open register, tech4-058, 11 December 2026): the approved requirements in force come in on the row from Standards to Reliability & observability practices (open register 2, tech2-030; Q-126), and `tech.undecided.approved-backup-requirements-route-to-practice` is no longer cited here. The check definitions come back from Technical standards (`tech:capability/standards-check-definition`) on the Technical-internal row that carries the drafted requirements out (open register, tech-042), widened to both ways: "drafted backup and recovery requirements, for submission; the check definitions of the approved requirements back" (option B, agreed with `tech-architecture-standards`).
5. The line with Standards check definition: whether this capability's tooling runs those checks (entry, open question 5). *Closed* for Monitoring tooling provision (fourth open register, tech4-061): Monitoring tooling provision supplies all observability and monitoring tooling; backup and restore tooling is neither, and stays with this capability as its description says ("practices and tooling for backing up a product, restoring it and exercising its recovery"); `tech.undecided.observability-tooling-split` is retired and no longer cited here.
6. What is checked before acceptance, and whether a demonstration comes first (entry, open question 7).
7. Withdrawing a superseded practice (entry, open question 9).
8. How the corporate continuity plan reaches the drafting of the requirements: no context-map row carries it from Enterprise risk (open register 2, tech2-030, which left this input open).
9. *Closed* (open register 2, tech2-030, 10 December 2026): the drafting of the requirements sits only here; Backup and recovery requirements proposal's drafting operation is removed and its inputs merged into `propose-backup-recovery-requirements`.
