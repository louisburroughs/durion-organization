---
id: mgmt:catalog/contract/enterprise-risk-to-pt-project-management-team-risk-report
status: accepted
steward: mgmt:role/enterprise-risk-officer
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: cross-domain
context_map_link:
  from: pt:subdomain/project-management
  to: mgmt:subdomain/enterprise-risk
  carries: "One approved risk report per cycle from the team's Project management (\"no risk\" when none), with key-person dependency and continuity input, and a team vendor's risk; risk insight back"
  maps:
    - ontologies/management/domain-models/context-map.md
    - ontologies/product-team/domain-models/context-map.md
graph_nodes:
  - mgmt:subdomain/enterprise-risk
  - pt:subdomain/project-management
  - mgmt:capability/enterprise-risk-register
  - mgmt:capability/risk-insight-sharing
  - pt:capability/team-risk-reporting
sources:
  - ontologies/management/domain-models/context-map.md (section 3, Product Teams to Enterprise risk)
  - ontologies/product-team/domain-models/context-map.md (Management Team table, Project management)
  - ontologies/management/domain-models/decisions-steward-survey.md (Risk & Compliance 5, Risk & Compliance 7)
  - ontologies/management/domain-models/reviews/open-register-2/confirm-apply/BOARD-ANSWERS.md (C-14)
  - ontologies/management/domain-models/reviews/open-register-3/FINAL-SET.md (P-32, mgmt3-076; P-15; mgmt3-051)
  - ontologies/management/domain-models/reviews/open-register-4/FINAL-SET.md (mgmt4-040, mgmt4-041)
  - ontologies/management/domain-models/reviews/open-register-4/BOARD-ANSWERS.md (P-22, P-40)
  - ontologies/management/domain-models/reviews/open-register-5/FINAL-SET.md (mgmt5-035, pt5-044)
  - ontologies/management/domain-models/reviews/open-register-5/README.md (mgmt5-081)
  - mgmt:catalog/contract/enterprise-risk-register
  - mgmt:catalog/contract/risk-insight-sharing
  - mgmt:catalog/contract/enterprise-risk-to-bss-project-management-team-risk-report
  - pt:catalog/contract/team-risk-reporting
---

# Product Team risk report: cross-domain contract

A Product Team sends Enterprise risk one approved risk report a quarter from its Project management, and Enterprise risk sends back the risk insight that concerns the team. Written by `mgmt-risk-compliance` for the fifth open register (mgmt5-081), in the same form as the Business Support and Technical Teams' reports ([`enterprise-risk-to-bss-project-management-team-risk-report.md`](enterprise-risk-to-bss-project-management-team-risk-report.md)). The report's cycle and content are those The Board set (P-32, confirmed for the Product Team by P-40). The Product Team sends no other report between quarters (pt5-044).

## Context-map link realized

| Team | Subdomain | What flows | Direction |
| --- | --- | --- | --- |
| Product Teams (Project management) | Enterprise risk | One approved risk report per cycle from the team's Project management ("no risk" when none), with key-person dependency and continuity input, and a team vendor's risk; risk insight back | Two-way |

Shown in [`ontologies/management/domain-models/context-map.md`](../../domain-models/context-map.md) (section 3, Product Teams table) and, as the row Project management to Enterprise risk, in [`ontologies/product-team/domain-models/context-map.md`](../../../product-team/domain-models/context-map.md) (Management Team table).

## Owner

Enterprise risk subdomain, Risk & Compliance domain, Management Team, as the receiving end that sets what a team report holds and when it is due (P-32), and for the risk insight it sends back. The report itself, and the team's consensus on it, are the Product Team's (`pt:capability/team-risk-reporting`, Project management; `pt-management`). A subdomain says where the responsibility lives; the accountable role is a separate question.

## Exposed

| What | Kind of fact | Personal data | When it is available |
| --- | --- | --- | --- |
| A reminder that the report is due | That the team's report for the quarter has not arrived by its due date (`mgmt:operation/enterprise-risk-register/record-team-report-overdue`) | no | On the due date, 15 working days after quarter end, when no report has arrived (P-32) |
| The mark "not reported" | That the team has not reported for the quarter, 10 working days after the due date; not "no risk" | no | Held in the register; readable by the team (P-32) |
| Risk insight | What the enterprise risk picture shows that concerns the team: risks reaching it from elsewhere (`mgmt:capability/risk-insight-sharing`) | no | When there is insight that concerns the team. "Risk insight back" travels on the team-report rows only (mgmt3-051). Sent as the event `mgmt:event/risk-insight-sharing/risk-insight-issued`, emitted by `mgmt:operation/risk-insight-sharing/issue-risk-insight` and taken in by `pt:operation/team-risk-reporting/record-risk-insight` (fourth open register, mgmt4-041; fifth open register, mgmt5-035) |
| A second report for the same quarter declined | That the team's report for the quarter is already recorded, so a second periodic report is declined and the first stands; a correction is a note on the first report (fourth open register, mgmt4-040) | no | When a second periodic report for the same quarter arrives |

## Required

| What | Kind of fact | Personal data | When it is needed |
| --- | --- | --- | --- |
| The team risk report | The team's approved report for the quarter, in its own terms, saying which Product Team it comes from: top risks, AI agent risk, delivery risk, security and vendor dependencies, key-person risk in aggregate, changes and treatments (P-32), the team's own vendor risk result (decided 9 December 2026, open point 2), "no risk" when there is none, with its residual key-person dependency and continuity input, responsibilities only (Risk & Compliance 5 and 7). Sent by `pt:operation/team-risk-reporting/hand-over-team-risk-report`; *Proposed:* the event id is the Product Team's to name (proposed below) | no; key-person risk in aggregate only, and no group of fewer than 5 (P-15) | Once a quarter, within 15 working days of quarter end (P-32, P-40) |

## Permitted interactions

Kind of interface: a service with a published constraint (the report's cycle and content). It is not an approval gate: Enterprise risk approves nothing the team does, and a missing report blocks nothing. Product Teams are customers.

| Who (subdomain or role) | May | May not |
| --- | --- | --- |
| Product Team (Project management) | Agree its report by its own consensus and send it in its own terms; say "no risk"; refer a risk that cannot wait as a possible emergency (pt5-044) | Be asked to adopt the enterprise risk taxonomy (`mgmt:catalog/contract/enterprise-risk-register`, guarantee 2) |
| Enterprise risk | Record the report, translate it, remind the team and mark "not reported"; send risk insight back | Approve, change or reject the team's report or the vendor risk result in it; hold up the team's work because a report is missing (P-32); record a fact about one person (`mgmt.not-permitted.individual-data-in-risk-reporting`) |

## Shared meaning

| Term | Glossary | Note |
| --- | --- | --- |
| Team risk report | Management, Product Team | Draft |
| Not reported | none | As in the Business Support contract: a register state, not "no risk" |
| Risk insight | Management | Draft |

## Error behaviour

| When | Code | What the other side does next |
| --- | --- | --- |
| The report holds a fact about one person | `mgmt.not-permitted.individual-data-in-risk-reporting` (existing) | Sends the aggregate |
| *Proposed.* The report does not say which team it comes from | `mgmt.not-ready.risk-report-source-not-stated` (existing) | States the source and sends again |
| A second periodic report arrives for a quarter already reported | `mgmt.declined.team-risk-report-already-received` (existing) | Sends a correction as a note on the first report; puts a new risk in the next quarterly report under "changes since the last report", or, if it cannot wait, sends an emergency referral (pt5-044) |

## Links

- Capability contracts on each side: Enterprise risk: [`enterprise-risk-register`](enterprise-risk-register.md) (guarantees 9, 13, 14 and 15), [`risk-insight-sharing`](risk-insight-sharing.md). Product Team: [`team-risk-reporting`](../../../product-team/knowledge-catalog/contracts/team-risk-reporting.md).
- Decisions: steward survey Risk & Compliance 5 and 7; C-14; third open register P-32, P-15, mgmt3-051; fourth open register mgmt4-040, mgmt4-041, P-22, P-40; fifth open register mgmt5-035, pt5-044, mgmt5-081.

## Proposals

- *Proposal (`mgmt-risk-compliance`), needs agreement from `pt-management`:* the report travels as `pt:event/team-risk-reporting/team-risk-report-handed-over`, emitted by `hand-over-team-risk-report` and consumed by `mgmt:operation/enterprise-risk-register/record-risk-report`. Builds on the Business Support and Technical events of the same form. To adopt it, the Product Team names the event in its tool design and Enterprise risk adds the `consumes` entry.

## Open questions

1. The event id for the report (Proposals). Until it is named, `enterprise-risk-register.yaml` does not list it among the consumed events.
2. Whether the `pt.undecided.team-risk-reporting-cycle-not-defined` code can now retire: the cycle is stated in `mgmt:catalog/capability/enterprise-risk-register` and its contract (guarantee 13), so the condition of pt5-022 is met; retiring it is the Product Team's steward's.
