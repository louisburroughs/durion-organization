---
id: mgmt:catalog/contract/enterprise-risk-to-project-management-team-risk-report
status: accepted
steward: mgmt:role/enterprise-risk-officer
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: cross-domain
context_map_link:
  from: mgmt:subdomain/project-management
  to: mgmt:subdomain/enterprise-risk
  carries: "The Management Team's one approved risk report per cycle (\"no risk\" when none), from Team risk reporting, with its residual key-person dependency and continuity input; risk insight back"
  maps:
    - ontologies/management/domain-models/context-map.md
graph_nodes:
  - mgmt:subdomain/enterprise-risk
  - mgmt:subdomain/project-management
  - mgmt:capability/enterprise-risk-register
  - mgmt:capability/risk-insight-sharing
  - mgmt:capability/team-risk-reporting
sources:
  - ontologies/management/domain-models/context-map.md (section 1, Project management to Enterprise risk)
  - ontologies/management/domain-models/decisions-steward-survey.md (Risk & Compliance 5, Risk & Compliance 7)
  - ontologies/management/domain-models/reviews/open-register-2/confirm-apply/BOARD-ANSWERS.md (C-14)
  - ontologies/management/domain-models/reviews/open-register-2/confirm-apply/ROUND-2-OUTCOME.md (Q-083)
  - ontologies/management/domain-models/reviews/open-register-3/FINAL-SET.md (P-32, mgmt3-076; P-15; mgmt3-051; R-30, mgmt3-107)
  - ontologies/management/domain-models/reviews/open-register-4/FINAL-SET.md (mgmt4-040, mgmt4-041)
  - ontologies/management/domain-models/reviews/open-register-4/BOARD-ANSWERS.md (P-22)
  - ontologies/management/domain-models/reviews/open-register-5/FINAL-SET.md (mgmt5-035)
  - ontologies/management/domain-models/reviews/open-register-5/README.md (mgmt5-081)
  - mgmt:catalog/contract/enterprise-risk-register
  - mgmt:catalog/contract/risk-insight-sharing
  - mgmt:catalog/contract/team-risk-reporting
  - mgmt:catalog/contract/enterprise-risk-to-bss-project-management-team-risk-report
---

# Management Team risk report: cross-domain contract

The Management Team's one approved risk report a quarter goes from its Project management to Enterprise risk, and the risk insight that concerns the team comes back. Both ends sit in the Management Team, in two different domains (Team Management and Risk & Compliance), so only agreed messages cross between them. Written by `mgmt-risk-compliance` for the fifth open register (W row mgmt5-081), in the same form as the other teams' report contracts ([`enterprise-risk-to-bss-project-management-team-risk-report.md`](enterprise-risk-to-bss-project-management-team-risk-report.md)). The Management Team reports its own risk as the other three teams do (C-14; Q-083), on the cycle and content The Board set (P-32).

## Context-map link realized

| From | To | What flows | Direction |
| --- | --- | --- | --- |
| Project management | Enterprise risk | The Management Team's one approved risk report per cycle ("no risk" when none), from Team risk reporting, with its residual key-person dependency and continuity input; risk insight back | Two-way |

Shown in [`ontologies/management/domain-models/context-map.md`](../../domain-models/context-map.md) (section 1, inside the Management Team).

## Owner

Enterprise risk subdomain, Risk & Compliance domain, Management Team, as the receiving end that sets what a team report holds and when it is due (P-32), and for the risk insight it sends back. The report itself, and the team's consensus on it, are Team Management's (`mgmt:capability/team-risk-reporting`, Project management; `mgmt-team-management`). A subdomain says where the responsibility lives; the accountable role is a separate question (the Management work coordinator sends the report, R-30).

## Exposed

| What | Kind of fact | Personal data | When it is available |
| --- | --- | --- | --- |
| A reminder that the report is due | That the team's report for the quarter has not arrived by its due date (`mgmt:operation/enterprise-risk-register/record-team-report-overdue`) | no | On the due date, 15 working days after quarter end, when no report has arrived (P-32) |
| The mark "not reported" | That the team has not reported for the quarter, 10 working days after the due date; not "no risk" | no | Held in the register; readable by the team (P-32) |
| Risk insight | What the enterprise risk picture shows that concerns the team (`mgmt:capability/risk-insight-sharing`) | no | When there is insight that concerns the team. "Risk insight back" travels on the team-report rows only (mgmt3-051). Sent as the event `mgmt:event/risk-insight-sharing/risk-insight-issued`, emitted by `mgmt:operation/risk-insight-sharing/issue-risk-insight` and taken in by `mgmt:operation/team-risk-reporting/record-risk-insight` (fourth open register, mgmt4-041; fifth open register, mgmt5-035) |
| A second report for the same quarter declined | That the team's report for the quarter is already recorded, so a second periodic report is declined and the first stands; a correction is a note on the first report (fourth open register, mgmt4-040) | no | When a second periodic report for the same quarter arrives |

## Required

| What | Kind of fact | Personal data | When it is needed |
| --- | --- | --- | --- |
| The team risk report | The Management Team's approved report for the quarter, in its own terms: top risks, AI agent risk, delivery risk, security and vendor dependencies, key-person risk in aggregate, changes and treatments (P-32), "no risk" when there is none, with its residual key-person dependency and continuity input, responsibilities only (Risk & Compliance 5 and 7). Sent by `mgmt:operation/team-risk-reporting/hand-over-team-risk-report` and taken in by `mgmt:operation/enterprise-risk-register/record-risk-report`; *Proposed:* the event id is Team Management's to name (proposed below) | no; key-person risk in aggregate only, and no group of fewer than 5 (P-15) | Once a quarter, within 15 working days of quarter end (P-32) |

## Permitted interactions

Kind of interface: a published constraint (the report's cycle and content). It is not an approval gate: Enterprise risk approves nothing the team does, and a missing report blocks nothing.

| Who (subdomain or role) | May | May not |
| --- | --- | --- |
| Project management (Management Team) | Agree its report by its own consensus and send it in its own terms; say "no risk"; refer a risk that cannot wait as a possible emergency | Be asked to adopt the enterprise risk taxonomy (`mgmt:catalog/contract/enterprise-risk-register`, guarantee 2) |
| Enterprise risk | Record the report, translate it, remind the team and mark "not reported"; send risk insight back | Approve, change or reject the team's report; hold up the team's work because a report is missing (P-32); record a fact about one person (`mgmt.not-permitted.individual-data-in-risk-reporting`) |

## Shared meaning

| Term | Glossary | Note |
| --- | --- | --- |
| Team risk report | Management | Draft |
| Not reported | none | As in the Business Support contract: a register state, not "no risk" |
| Risk insight | Management | Draft |

## Error behaviour

| When | Code | What the other side does next |
| --- | --- | --- |
| The report holds a fact about one person | `mgmt.not-permitted.individual-data-in-risk-reporting` (existing) | Sends the aggregate |
| The report does not say which team it comes from | `mgmt.not-ready.risk-report-source-not-stated` (existing) | States the source and sends again |
| A second periodic report arrives for a quarter already reported | `mgmt.declined.team-risk-report-already-received` (existing) | Sends a correction as a note on the first report; puts a new risk in the next quarterly report, or, if it cannot wait, sends an emergency referral (mgmt4-040) |

## Links

- Capability contracts on each side: Enterprise risk: [`enterprise-risk-register`](enterprise-risk-register.md) (guarantee 13), [`risk-insight-sharing`](risk-insight-sharing.md). Team Management: [`team-risk-reporting`](team-risk-reporting.md).
- Decisions: steward survey Risk & Compliance 5 and 7; C-14; Q-083; third open register P-32, P-15, mgmt3-051, R-30; fourth open register mgmt4-040, mgmt4-041, P-22; fifth open register mgmt5-035, mgmt5-081.

## Proposals

- *Proposal (`mgmt-risk-compliance`), needs agreement from `mgmt-team-management`:* the report travels as `mgmt:event/team-risk-reporting/team-risk-report-handed-over`, emitted by `hand-over-team-risk-report` and consumed by `mgmt:operation/enterprise-risk-register/record-risk-report`. Builds on the other teams' report events of the same form. To adopt it, Team Management names the event in its tool design and Enterprise risk adds the `consumes` entry.

## Open questions

1. The event id for the report (Proposal). Until it is named, `enterprise-risk-register.yaml` does not list it among the consumed events.
2. Whether the Management Team's team-report row should carry a cross-domain contract at all was an open point of the fifth open register's first step (`apply/mgmt-risk-compliance.md`, open point 3). This contract is written on W row mgmt5-081, which names this agent, and on `mgmt-team-management`'s request in the same apply; no decision says otherwise.
