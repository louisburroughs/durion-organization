---
id: mgmt:catalog/contract/enterprise-risk-to-tech-project-management-team-risk-report
status: accepted
steward: mgmt:role/enterprise-risk-officer
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: cross-domain
context_map_link:
  from: tech:subdomain/project-management
  to: mgmt:subdomain/enterprise-risk
  carries: "One approved risk report per cycle from the team's Project management (\"no risk\" when none), with key-person dependency and continuity input; risk insight back"
  maps:
    - ontologies/management/domain-models/context-map.md
    - ontologies/technical/domain-models/context-map.md
graph_nodes:
  - mgmt:subdomain/enterprise-risk
  - tech:subdomain/project-management
  - mgmt:capability/enterprise-risk-register
  - mgmt:capability/risk-insight-sharing
  - tech:capability/team-risk-reporting
sources:
  - ontologies/management/domain-models/context-map.md (Technical Team table, Enterprise risk)
  - ontologies/technical/domain-models/context-map.md (Management Team table, Project management)
  - ontologies/management/domain-models/decisions-steward-survey.md (Risk & Compliance 5, Risk & Compliance 7)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (tech-068)
  - ontologies/management/domain-models/reviews/open-register-3/FINAL-SET.md (P-32, mgmt3-051; P-15)
  - ontologies/management/domain-models/reviews/open-register-4/FINAL-SET.md (mgmt4-040, mgmt4-041, bss4-060)
  - ontologies/management/domain-models/reviews/open-register-4/BOARD-ANSWERS.md (P-22, P-40)
  - ontologies/management/domain-models/reviews/open-register-5/FINAL-SET.md (tech5-034, bss5-059, mgmt5-035)
  - mgmt:catalog/contract/enterprise-risk-register
  - mgmt:catalog/contract/risk-insight-sharing
  - mgmt:catalog/contract/enterprise-risk-to-bss-project-management-team-risk-report
  - tech:catalog/contract/team-risk-reporting
---

# Technical Team risk report: cross-domain contract

The Technical Team sends Enterprise risk one approved risk report a quarter from its Project management, and Enterprise risk sends back the risk insight that concerns the team. Written by `tech-team-management` for the fifth open register (tech5-034, option A, consented to by `mgmt-risk-compliance` and `bss-team-management`), in the same form as the Business Support Team's report ([`enterprise-risk-to-bss-project-management-team-risk-report.md`](enterprise-risk-to-bss-project-management-team-risk-report.md)). The report's cycle and content are those The Board set (P-32, P-40). Agreed treatments get no separate row (tech5-034).

## Context-map link realized

| Team | Subdomain | What flows | Direction |
| --- | --- | --- | --- |
| Technical Team (Project management) | Enterprise risk | One approved risk report per cycle from the team's Project management ("no risk" when none), with key-person dependency and continuity input; risk insight back | Two-way |

Shown in [`ontologies/management/domain-models/context-map.md`](../../domain-models/context-map.md) (Technical Team table) and mirrored in [`ontologies/technical/domain-models/context-map.md`](../../../technical/domain-models/context-map.md) (Management Team table, Project management row, "risk insight back", mgmt4-041). Both rows are already two-way.

## Owner

Enterprise risk subdomain, Risk & Compliance domain, Management Team, as the receiving end that sets what a team report holds and when it is due (P-32), and for the risk insight it sends back. The report itself, and the team's consensus on it, are the Technical Team's (`tech:capability/team-risk-reporting`, Project management; owned by `tech-team-management`). A subdomain says where the responsibility lives; the accountable role is a separate question.

## Exposed

| What | Kind of fact | Personal data | When it is available |
| --- | --- | --- | --- |
| A reminder that the report is due | That the team's report for the quarter has not arrived by its due date (`mgmt:operation/enterprise-risk-register/record-team-report-overdue`) | no | On the due date, 15 working days after quarter end, when no report has arrived (P-32) |
| The mark "not reported" | That the team has not reported for the quarter, 10 working days after the due date; not "no risk" | no | Held in the register; readable by the team (P-32) |
| Risk insight | What the enterprise risk picture shows that concerns the team: risks reaching it from elsewhere (`mgmt:capability/risk-insight-sharing`) | no | When there is insight that concerns the team. Sent as the event `mgmt:event/risk-insight-sharing/risk-insight-issued`, emitted by `mgmt:operation/risk-insight-sharing/issue-risk-insight` and consumed by `tech:operation/team-risk-reporting/record-risk-insight`, the only consuming operation (tech5-034; mgmt5-035) |
| A second report for the same quarter declined | That the team's report for the quarter is already recorded, so a second periodic report is declined and the first stands; a correction is a note on the first report. A new risk goes into the next quarterly report (bss4-060, applied to the Technical Team as written by bss5-059) | no | When a second periodic report for the same quarter arrives |

## Required

| What | Kind of fact | Personal data | When it is needed |
| --- | --- | --- | --- |
| The team risk report | The team's approved report for the quarter, in its own terms, saying it comes from the Technical Team: top risks, AI agent risk, delivery risk, security and vendor dependencies, key-person risk in aggregate, changes and treatments (P-32), "no risk" when there is none, with its residual key-person dependency and continuity input, responsibilities only (Risk & Compliance 5 and 7). Emitted on approval by `tech:operation/team-risk-reporting/approve-team-risk-report` (*Proposed:* event id: see Proposals) | no; key-person risk in aggregate only, and no group of fewer than 5 (P-15) | Once a quarter, within 15 working days of quarter end (P-32; P-40) |

## Permitted interactions

Kind of interface: a service with a published constraint (the report's cycle and content). It is not an approval gate: Enterprise risk approves nothing the team does, and a missing report blocks nothing.

| Who (subdomain or role) | May | May not |
| --- | --- | --- |
| Technical Team (Project management); the Work coordinator sends the report after the team's consensus, recorded by the Consensus facilitator (P-40; R-26, R-34) | Agree its report by its own consensus and send it in its own terms; say "no risk" | Be asked to adopt the enterprise risk taxonomy (`mgmt:catalog/contract/enterprise-risk-register`, guarantee 2); send a separate report between quarters (bss5-059) |
| Enterprise risk | Record the report, translate it, remind the team and mark "not reported"; send risk insight back | Approve, change or reject the team's report; hold up the team's work because a report is missing (P-32); record a fact about one person (`mgmt.not-permitted.individual-data-in-risk-reporting`) |

## Shared meaning

| Term | Glossary | Note |
| --- | --- | --- |
| Team risk report | Management, Technical | Draft |
| Not reported | none | A register state, not "no risk" (as in the Business Support contract) |
| Risk insight | Management | Draft |

## Error behaviour

| When | Code | What the other side does next |
| --- | --- | --- |
| The report holds a fact about one person | `mgmt.not-permitted.individual-data-in-risk-reporting` (existing) | Sends the aggregate |
| The report does not say it comes from the Technical Team | `mgmt.not-ready.risk-report-source-not-stated` (existing) | States the source and sends again |
| A second periodic report arrives for a quarter already reported | `mgmt.declined.team-risk-report-already-received` (existing) | Sends a correction as a note on the first report; puts a new risk in the next quarterly report, or, if it cannot wait, sends an emergency referral (bss4-060; bss5-059) |

## Links

- Capability contracts on each side: Enterprise risk: [`enterprise-risk-register`](enterprise-risk-register.md), [`risk-insight-sharing`](risk-insight-sharing.md). Technical Team: [`team-risk-reporting`](../../../technical/knowledge-catalog/contracts/team-risk-reporting.md).
- Decisions: open register tech-068; steward survey Risk & Compliance 5 and 7; third open register P-32, P-15, mgmt3-051; fourth open register mgmt4-040, mgmt4-041, bss4-060, P-22, P-40; fifth open register tech5-034, bss5-059, mgmt5-035.

## Proposals

- *Proposal (`tech-team-management`), agreed by `mgmt-risk-compliance` in the fifth open register apply (11 December 2026); still a Proposal until confirmed:* the report travels as `tech:event/team-risk-reporting/team-risk-report-approved`, emitted by `approve-team-risk-report` and consumed by `mgmt:operation/enterprise-risk-register/record-risk-report`. Builds on the Business Support event of the same form (`bss:event/team-risk-reporting/team-risk-report-approved`). To adopt it, Enterprise risk adds the `consumes` entry in `enterprise-risk-register.yaml`.

## Open questions

1. The event id for the report (Proposals): agreed by the receiving side, and `enterprise-risk-register.yaml` lists it among the consumed events; `risk-insight-sharing.yaml` lists the insight's emits entry on this contract (fifth open register apply). The Technical side's `emits` entry and `record-risk-insight`'s `consumes` entry are `tech-team-management`'s.
2. Which risks from other Technical journeys (a breached sandbox isolation, a mandatory change, budget tracking) go into the report (`tech:catalog/contract/team-risk-reporting`, open question 5).
