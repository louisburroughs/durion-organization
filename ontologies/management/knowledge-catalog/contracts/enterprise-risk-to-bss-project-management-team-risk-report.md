---
id: mgmt:catalog/contract/enterprise-risk-to-bss-project-management-team-risk-report
status: accepted
steward: mgmt:role/enterprise-risk-officer
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: cross-domain
context_map_link:
  from: bss:subdomain/project-management
  to: mgmt:subdomain/enterprise-risk
  carries: "One approved risk report per cycle from the team's Project management (\"no risk\" when none), with key-person dependency and continuity input; risk insight back"
  maps:
    - ontologies/management/domain-models/context-map.md
    - ontologies/business-support/domain-models/context-map.md
graph_nodes:
  - mgmt:subdomain/enterprise-risk
  - bss:subdomain/project-management
  - mgmt:capability/enterprise-risk-register
  - mgmt:capability/risk-insight-sharing
  - bss:capability/team-risk-reporting
sources:
  - ontologies/management/domain-models/context-map.md (section 3, Business Support Team to Enterprise risk)
  - ontologies/management/domain-models/decisions-steward-survey.md (Risk & Compliance 5, Risk & Compliance 7)
  - ontologies/management/domain-models/reviews/open-register-2/confirm-apply/BOARD-ANSWERS.md (C-14)
  - ontologies/management/domain-models/reviews/open-register-2/confirm-apply/ROUND-2-OUTCOME.md (Q-083)
  - ontologies/management/domain-models/reviews/open-register-3/FINAL-SET.md (bss3-044; P-32, mgmt3-076; P-15; mgmt3-051)
  - mgmt:catalog/contract/enterprise-risk-register
  - mgmt:catalog/contract/risk-insight-sharing
  - bss:catalog/contract/team-risk-reporting
  - ontologies/management/domain-models/reviews/open-register-4/FINAL-SET.md (mgmt4-040, mgmt4-041, bss4-060, bss4-061)
---

# Business Support Team risk report: cross-domain contract

The Business Support Team sends Enterprise risk one approved risk report a quarter from its Project management, and Enterprise risk sends back the risk insight that concerns the team. Written by `mgmt-risk-compliance` for the third open register (bss3-044), in the same form as the other teams' reports reach Enterprise risk (C-14, Q-083). The report's cycle and content are those The Board set (P-32).

## Context-map link realized

| Team | Subdomain | What flows | Direction |
| --- | --- | --- | --- |
| Business Support Team (Project management) | Enterprise risk | One approved risk report per cycle from the team's Project management ("no risk" when none), with key-person dependency and continuity input; risk insight back | Two-way |

Shown in [`ontologies/management/domain-models/context-map.md`](../../domain-models/context-map.md) (section 3, Business Support Team table). bss3-044 adds the mirror row (Project management to Enterprise risk, two-way) in [`ontologies/business-support/domain-models/context-map.md`](../../../business-support/domain-models/context-map.md); the cartographer draws it.

## Owner

Enterprise risk subdomain, Risk & Compliance domain, Management Team, as the receiving end that sets what a team report holds and when it is due (P-32), and for the risk insight it sends back. The report itself, and its approval by the Business Support work coordinator (`bss:role/bss-work-coordinator`), are the Business Support Team's (`bss:capability/team-risk-reporting`, Project management; owned by `bss-team-management`). A subdomain says where the responsibility lives; the accountable role is a separate question.

## Exposed

| What | Kind of fact | Personal data | When it is available |
| --- | --- | --- | --- |
| A reminder that the report is due | That the team's report for the quarter has not arrived by its due date (`mgmt:operation/enterprise-risk-register/record-team-report-overdue`) | no | On the due date, 15 working days after quarter end, when no report has arrived (P-32) |
| The mark "not reported" | That the team has not reported for the quarter, 10 working days after the due date; not "no risk" | no | Held in the register; readable by the team (P-32) |
| Risk insight | What the enterprise risk picture shows that concerns the team: risks reaching it from elsewhere (`mgmt:capability/risk-insight-sharing`) | no | When there is insight that concerns the team. "Risk insight back" travels on the team-report rows only (mgmt3-051). Sent as the event `mgmt:event/risk-insight-sharing/risk-insight-issued`, emitted by `mgmt:operation/risk-insight-sharing/issue-risk-insight`; consumed by `bss:operation/team-risk-reporting/record-risk-insight` (bss4-061; fourth open register, mgmt4-041) |
| A second report for the same quarter declined | That the team's report for the quarter is already recorded, so a second periodic report is declined and the first stands; a correction is a note on the first report (fourth open register, mgmt4-040, bss4-060) | no | When a second periodic report for the same quarter arrives |

## Required

| What | Kind of fact | Personal data | When it is needed |
| --- | --- | --- | --- |
| The team risk report | The team's approved report for the quarter, in its own terms, saying it comes from the Business Support Team: top risks, AI agent risk, delivery risk, security and vendor dependencies, key-person risk in aggregate, changes and treatments (P-32), "no risk" when there is none, with its residual key-person dependency and continuity input, responsibilities only (Risk & Compliance 5 and 7). Emitted on approval by `bss:operation/team-risk-reporting/approve-team-risk-report`; *Proposed:* the event id is Business Support's to name (proposed below) | no; key-person risk in aggregate only, and no group of fewer than 5 (P-15) | Once a quarter, within 15 working days of quarter end (P-32) |

## Permitted interactions

Kind of interface: a service with a published constraint (the report's cycle and content, legal and financial risk being part of what the Management Team holds). It is not an approval gate: Enterprise risk approves nothing the team does, and a missing report blocks nothing.

| Who (subdomain or role) | May | May not |
| --- | --- | --- |
| Business Support Team (Project management) | Send its report, approved by the Business Support work coordinator, in its own terms; say "no risk". Whether the report also needs the team's consensus: open (`bss:catalog/contract/team-risk-reporting`, open question 4) | Be asked to adopt the enterprise risk taxonomy (`mgmt:catalog/contract/enterprise-risk-register`, guarantee 2) |
| Enterprise risk | Record the report, translate it, remind the team and mark "not reported"; send risk insight back | Approve, change or reject the team's report; hold up the team's work because a report is missing (P-32); record a fact about one person (`mgmt.not-permitted.individual-data-in-risk-reporting`) |

## Shared meaning

| Term | Glossary | Note |
| --- | --- | --- |
| Team risk report | Management, Business Support | Draft |
| *Proposed.* Not reported | none | Proposed here: a register state, not "no risk" |
| Risk insight | Management | Draft |

## Error behaviour

| When | Code | What the other side does next |
| --- | --- | --- |
| The report holds a fact about one person | `mgmt.not-permitted.individual-data-in-risk-reporting` (existing) | Sends the aggregate |
| The report does not say it comes from the Business Support Team | `mgmt.not-ready.risk-report-source-not-stated` (existing) | States the source and sends again |
| A second periodic report arrives for a quarter already reported | `mgmt.declined.team-risk-report-already-received` (existing) | Sends a correction as a note on the first report; puts a new risk in the next quarterly report, or, if it cannot wait, sends an emergency referral (bss4-060) |

## Links

- Capability contracts on each side: Enterprise risk: [`enterprise-risk-register`](enterprise-risk-register.md) (guarantees 9 and 13), [`risk-insight-sharing`](risk-insight-sharing.md). Business Support: [`team-risk-reporting`](../../../business-support/knowledge-catalog/contracts/team-risk-reporting.md).
- Decisions: steward survey Risk & Compliance 5 and 7; second confirmation cycle C-14 and Q-083; third open register bss3-044, P-32, P-15, mgmt3-051.

## Proposals

- *Proposal (`mgmt-risk-compliance`), needs agreement from `bss-team-management`:* the report travels as `bss:event/team-risk-reporting/team-risk-report-approved`, emitted by `approve-team-risk-report` and consumed by `mgmt:operation/enterprise-risk-register/record-risk-report`. Builds on bss3-044 and the event pattern of the Product Team's AI agent risk report. To adopt it, Business Support names the event in its tool design and Enterprise risk adds the `consumes` entry.

## Open questions

1. The event id for the report (Proposals). Both sides' tool designs (`team-risk-reporting.yaml`, `enterprise-risk-register.yaml`) now use `bss:event/team-risk-reporting/team-risk-report-approved`, pending a decision.
2. *Decided 11 December 2026 (fourth open register, mgmt4-041; bss4-061):* the risk insight goes as the event `mgmt:event/risk-insight-sharing/risk-insight-issued` on this row's back direction. Settled: Business Support takes it in with `record-risk-insight` (bss4-061).
3. Whether a service-level risk is reported in this report or from Service Management (Business Support `team-risk-reporting`, open question 7; for `bss-team-management` and `bss-service-management`).
