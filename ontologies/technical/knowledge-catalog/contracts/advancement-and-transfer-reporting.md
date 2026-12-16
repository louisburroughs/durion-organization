---
id: tech:catalog/contract/advancement-and-transfer-reporting
status: accepted
steward: tech:role/talent-pathway-steward
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: tech:capability/advancement-and-transfer-reporting
graph_nodes: [tech:capability/advancement-and-transfer-reporting]
sources:
  - tech:catalog/capability/advancement-and-transfer-reporting
  - tech:catalog/specification/advancement-and-transfer-reporting
  - tech:catalog/policy/transfer-needs-selection-by-the-receiving-team
  - mgmt:catalog/policy/published-roles-and-base-pay
  - mgmt:catalog/contract/advancement-outcome-intake
  - tech:catalog/contract/transfer-candidate-availability
  - tech:catalog/contract/member-transfer-handover
  - tech:catalog/contract/mentor-capacity-monitoring
  - ontologies/technical/domain-models/domain-map.md
  - ontologies/technical/domain-models/context-map.md
  - ontologies/technical/domain-models/journey-map.md
  - ontologies/management/domain-models/context-map.md
  - ontologies/management/domain-models/journey-map.md
  - ontologies/technical/domain-models/decisions-steward-survey.md (Talent Development 1)
  - ontologies/technical/domain-models/decisions-steward-survey.md (Talent Development 4)
  - ontologies/technical/domain-models/decisions-steward-survey.md (Talent Development 5)
  - ontologies/technical/domain-models/decisions-steward-survey.md (Talent Development 6)
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Team Management 6)
  - ontologies/management/domain-models/decisions-steward-survey.md (Human Resources 9)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (tech-059)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (tech-063)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (tech-064)
  - ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (tech2-055)
  - ontologies/management/domain-models/reviews/open-register-2/register-technical.md (tech2-056)
  - tech:catalog/contract/advancement-transfer-pathways-to-talent-acquisition-agreed-advancement-criteria
  - ontologies/management/domain-models/reviews/open-register-3/FINAL-SET.md (P-80)
---

# Advancement and transfer reporting: capability contract

Promises the Management Team that what reaches it as an advancement or transfer outcome, or as a ready member long unselected, has been approved by the Talent pathway steward; and promises members and every team that a report decides no advancement, no transfer and no pay, and requires nobody to select anybody. The grouping of inputs and outputs is *Proposed*.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| That a member has advanced | That the Technical Team has decided the member's advancement by consensus (Talent Development 1) | Consensus decisions & escalation (Team Management; Consensus decision-making and Team decision record keeping), `tech:journey/member-advancement`, stage 2. On the inside-the-team row between Advancement & transfer pathways and Consensus decisions & escalation ("advancement decision by consensus back") | yes; held in Advancement & transfer pathways | when an advancement is reported |
| That the member's Technical Team TMLU is closed | That on the transfer out the member's TMLU has ended and its record is closed (Talent Development 4) | Responsibilities & TMLUs (Team Management; TMLU record keeping). On the row "TMLU closed on transfer" from Responsibilities & TMLUs | yes | when a transfer is reported (precondition 5) |
| That a member has transferred | That a Product Team or the Business Support Team has selected the member, and which team | The receiving team's selection, as Member transfer handover takes it (`tech:catalog/contract/member-transfer-handover`, input "The receiving team's selection") | yes; held in Advancement & transfer pathways | when a transfer is reported |
| Whether the first TMLU with the receiving team is agreed | That the member and the Business Support Team have agreed the member's first TMLU there, or not yet (Business Support Team Management 6) | The receiving team (Business Support Team, Responsibilities & TMLUs). On the Business Support row "A transfer reported with the first TMLU marked pending" | no | when a transfer to the Business Support Team is reported |
| That the hand-over has been made | That the member's skills and remaining development needs have been handed over, without their content | Member transfer handover (`tech:capability/member-transfer-handover`), same subdomain (its contract's second output) | yes | when a transfer is reported |
| Ready members still available | Which members remain available and unselected | Transfer candidate availability (`tech:capability/transfer-candidate-availability`), same subdomain (its contract's fourth output) | yes | when long-unselected members are reported |
| What counts as a long time unselected | A ready member left unselected for long is one whose readiness finding still stands (not lapsed), who is listed as available in Transfer candidate availability, and whom no team has selected for the whole of the set period (tech-064). The definition is set; the period is 12 months, the same period after which a readiness finding lapses (P-80, third open register, 10 December 2026; draft) | Policy content (P-80) | no | when long-unselected members are reported |
| Agreed advancement criteria | That the Technical Team has agreed and published advancement and transfer criteria; names no member (tech-063) | Advancement criteria definition (`tech:capability/advancement-criteria-definition`), same subdomain | no | when criteria are agreed |
| A request about the role and pay framework | A request that the Management Team change the published role and pay framework, made when criteria do not match it (tech-059) | Advancement criteria definition, same subdomain | no | when criteria do not match the published framework |
| *Proposed.* A reporting point | That a reporting point agreed with the Management Team is reached. Open: when reporting happens (entry, open question 5) | Open | no | Open |
| A persistent mentor shortfall | That a mentor shortfall persists against the measure the team sets, as stated there; names no member (Talent Development 6) | Mentor capacity monitoring (`tech:capability/mentor-capacity-monitoring`), Mentoring & skill growth, same domain | no | when a persistent shortfall is reported |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| A compiled report, awaiting approval | Outcome figures and long-unselected members, compiled; it reports nothing | Talent pathway steward (`tech:role/talent-pathway-steward`) | yes |
| An advancement or transfer outcome | That a named member has advanced, or has transferred to a team that selected the member (Talent Development 5). *Proposed:* Open: what it says about role and pay (entry, open question 6) | Talent retention (Management Team), by the context-map row "advancement & transfer outcomes"; received in Advancement outcome intake (`mgmt:capability/advancement-outcome-intake`) | yes; held in Advancement & transfer pathways and, once received, in Talent retention |
| Ready members long unselected | How many ready members have remained unselected for a long time, as defined in tech-064; names nobody (Talent Development 5) | Talent retention (Management Team), on the same row | no |
| Agreed advancement criteria | The criteria and paths the team has agreed; no member names (tech-063) | The Management Team (Talent retention, on the same row) and Talent acquisition's role and pay frameworks (`mgmt:capability/role-and-pay-frameworks`), under `tech:catalog/contract/advancement-transfer-pathways-to-talent-acquisition-agreed-advancement-criteria` (event `tech:event/advancement-and-transfer-reporting/advancement-criteria-reported`; on the context-map row "Agreed advancement criteria (no member names) ..." (tech2-056)) | no |
| A request about the role and pay framework | The Technical Team's request, in the next report, that the Management Team change the framework (tech-059); a request for a missing role also goes to Talent acquisition, and the Management Team decides | The Management Team (Talent retention, on the same row); Talent acquisition, under the same cross-domain contract and event as the criteria | no |
| A persistent mentor shortfall, reported | That a mentor shortfall persists, and by how much against the team's measure; names nobody (Talent Development 6) | Talent retention (Management Team), on the row "advancement & transfer outcomes, including a persistent mentor shortfall" | no |
| The approved report, back into the team's talent practices | What the report showed | Talent pathway steward; Capability assessor (`tech:journey/advancement-and-transfer-reporting`, stage 4); same domain | yes, for the named outcomes |

Assessments, development plans, readiness findings and course records are not in any output: they stay in the Technical Team's own record (Talent Development 5).

## Preconditions

1. There is an outcome to report: the Technical Team has decided a member's advancement by consensus (Talent Development 1), or a receiving team has selected a member and the member has moved with a hand-over (`tech:catalog/policy/transfer-needs-selection-by-the-receiving-team`; `tech:journey/transfer-to-product-team`, outcome and stage 7; specification, first and third scenarios).
2. For long-unselected members: the period that makes a wait long has been set, and the members still available are known (Transfer candidate availability; specification, "Ready members who have stayed unselected for a long time are not left out of the report"). The definition of a long-unselected member is decided (tech-064), and the period is 12 months (P-80, third open register). `tech.undecided.long-unselected-not-defined` is no longer raised here.
3. *Proposed.* A report has been compiled (graph mode reason; specification, "A compiled report reports nothing until the Talent pathway steward has approved it").
4. *Proposed.* The Talent pathway steward has approved the report (graph mode; same scenario).
5. For a transfer: the member's Technical Team TMLU has ended and its record is closed in Responsibilities & TMLUs (Talent Development 4; specification, "A transfer is not reported before the member's Technical Team TMLU is closed").
6. For a persistent mentor shortfall: Mentor capacity monitoring has stated that it persists against the measure the team sets (Talent Development 6; specification, "A persistent mentor shortfall is reported, not escalated").

## Guarantees

1. *Proposed.* Nothing is reported to the Management Team until the Talent pathway steward has approved the report; a compiled report reports nothing ("A compiled report reports nothing until the Talent pathway steward has approved it").
2. An approved report of a transfer outcome or an advancement outcome reaches the Management Team, in Talent retention, where it can be taken in ("A transfer outcome is reported to the Management Team once the report is approved"; "An advancement outcome is reported once the report is approved").
3. A transfer is reported as an outcome only for a member a receiving team has selected (first scenario; `tech:catalog/policy/transfer-needs-selection-by-the-receiving-team`).
4. An approved report does not leave out ready members whose readiness finding still stands, who are listed as available and whom no team has selected for the whole period of 12 months (P-80); they are reported as a count (tech-064; "Ready members who have stayed unselected for a long time are not left out of the report").
5. A report decides nothing: no advancement, no transfer and no pay; a reported member remains a member of the Technical Team until a team selects the member, and no team is required to select anybody ("Reporting decides nothing").
6. A report names a member only for an advancement or a transfer; long-unselected members and a persistent mentor shortfall are given as counts; no assessment, plan, readiness finding or course record is in a report ("Ready members who have stayed unselected for a long time are not left out of the report"; "Records of development stay in the Technical Team"; Talent Development 5; Human Resources 9: only role-changing outcomes cross by name).
7. A transfer outcome is reported only after the member's Technical Team TMLU is closed ("A transfer is not reported before the member's Technical Team TMLU is closed"; Talent Development 4).
8. A persistent mentor shortfall stated by Mentor capacity monitoring is reported to the Management Team; reporting it is not an escalation, which follows only a failed consensus ("A persistent mentor shortfall is reported, not escalated"; Talent Development 6).
9. The capability's part ends when the approved report is sent to the Management Team (Talent Development 5).
10. A transfer to the Business Support Team stands and is reported even when the member and that team have not yet agreed the member's first TMLU there; the report then marks that first TMLU as pending ("A transfer is reported with the receiving team's first TMLU marked pending"; Business Support Team Management 6).
11. An approved report also tells the Management Team of agreed advancement criteria, naming no member, and is also sent to Talent acquisition's role and pay frameworks ("Agreed criteria are reported without member names"; tech-063).
12. A request that the Management Team change the published role and pay framework, made because criteria do not match it, is carried in the next report; the framework stays as published until the Management Team changes it. A request for a missing role also goes to Talent acquisition and the Management Team decides ("A request about the framework is carried in the next report"; tech-059).

## Error behaviour

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| *Proposed.* A report is to reach the Management Team and the Talent pathway steward has not approved it | `tech.not-ready.outcome-report-not-approved` | Nothing is reported (guarantee 1) | Puts the compiled report to the Talent pathway steward |
| *Proposed.* A report is to be approved and none has been compiled | `tech.not-ready.outcome-report-not-compiled` | Nothing is approved or reported | Compiles the report first |
| *Proposed.* The Talent pathway steward declines the compiled report | `tech.declined.outcome-report-not-accepted` | The compiled report does not stand and nothing is reported | Changes the report and proposes it again |
| An advancement or a transfer is to be reported as an outcome and the team has not decided the advancement by consensus, or no receiving team has selected the member | `tech.not-ready.outcome-not-reached` | It is not reported as an outcome (guarantee 3) | Leaves the selection to the receiving team; for an advancement, takes it to the team's consensus |
| A transfer is to be reported and the member's Technical Team TMLU has not been closed | `tech.not-ready.tmlu-not-closed-before-transfer-report` | The transfer is not reported (guarantee 7) | Has the TMLU record closed in Responsibilities & TMLUs (TMLU record keeping) |
| *Proposed.* A report is asked for and there is no advancement or transfer outcome, no long-unselected member and no persistent mentor shortfall to report | `tech.not-found.nothing-to-report` | Open: whether a report saying so is given | Nothing; asks again at the next reporting point |
| A report is to name a member for anything other than an advancement or a transfer, or to carry an assessment, plan, readiness finding or course record | `tech.declined.outside-advancement-and-transfer-reporting` | Nothing about a named member crosses; those records stay in the Technical Team (guarantee 6) | Gives counts instead |
| A persistent mentor shortfall is to be escalated to the Management Team through this capability, with no failed consensus | `tech.declined.outside-advancement-and-transfer-reporting` | The shortfall is reported, not escalated (guarantee 8) | Escalation to management only after the team's consensus fails |
| The capability is asked to decide an advancement, a transfer or pay, or to have a reported member selected, placed or moved | `tech.declined.outside-advancement-and-transfer-reporting` | Nothing changes (guarantee 5) | The receiving team selects; pay and reward decisions sit in Talent retention |

## Rules enforced

- `tech:catalog/policy/transfer-needs-selection-by-the-receiving-team`: precondition 1, guarantees 3 and 5.
- `mgmt:catalog/policy/published-roles-and-base-pay`: guarantee 5 (a report sets no pay).
- Technical steward survey decisions of 7 December 2026: Talent Development 1 (precondition 1), 4 (precondition 5, guarantee 7), 5 (guarantees 6 and 9) and 6 (precondition 6, guarantee 8).
- Business Support steward survey decision of 7 December 2026: Team Management 6 (guarantee 10). Management steward survey decision of 7 December 2026: Human Resources 9 (guarantee 6).

## Related capabilities

Edges to other capabilities of `tech:journey/mentor-capacity` and `tech:journey/transfer-to-product-team` only. Report only; proposed.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| Mentor capacity monitoring (`tech:capability/mentor-capacity-monitoring`) | triggers | Advancement and transfer reporting | A persistent shortfall stated there is reported here (precondition 6; Talent Development 6). Replaces the earlier `precedes`; not `requires`: most reports carry no shortfall. Proposed with the decision |
| TMLU record keeping (`tech:capability/tmlu-record-keeping`) | precedes | Advancement and transfer reporting | Precondition 5: the TMLU record is closed before a transfer is reported (Talent Development 4; stage 5 before stage 7). Left as `precedes`: an advancement is reported with no closing. Proposed with the decision |
| Advancement outcome intake (`mgmt:capability/advancement-outcome-intake`) | requires | Advancement and transfer reporting | Its contract's precondition 1 ("The Technical Team has reported an advancement or transfer outcome") holds only because of guarantee 2 here; stage 7 of `tech:journey/transfer-to-product-team` |
| Member transfer handover (`tech:capability/member-transfer-handover`) | precedes | Advancement and transfer reporting | Stage 4 before stage 7; its contract's output "That the hand-over has been made" comes here. Left as `precedes`: an advancement is reported with no hand-over |
| Technical Team member selection (`pt:capability/technical-team-member-selection`) | precedes | Advancement and transfer reporting | Stage 3 before stage 7. Precondition 1 rests on a selection; left as `precedes` because a selection by the Business Support Team, or an advancement, are other sources of an outcome |
| Transfer candidate availability (`tech:capability/transfer-candidate-availability`) | precedes | Advancement and transfer reporting | Stage 2 before stage 7; its contract's output "Ready members still available" comes here (precondition 2) |
| Advancement criteria definition (`tech:capability/advancement-criteria-definition`) | precedes | Advancement and transfer reporting | Agreed criteria, and a request about the role and pay framework when they do not match it, go into the next report (guarantees 11 and 12; open register tech-063, tech-059). Order, not `requires`: a report also runs for transfers with no new criteria; not `triggers`: agreeing criteria does not start a report. Decided (open register 2, tech2-055) |

The earlier `parallel_with` edge to Escalation to management (`tech:capability/escalation-to-management`) no longer holds: a persistent shortfall is reported here, and escalation follows only a failed consensus (Talent Development 6), so the two are not alternatives in stage 5 of `tech:journey/mentor-capacity`.

No edge to Readiness review, Membership change handling, Responsibility cover planning, New member onboarding or TMLU negotiation is reported: no source shows them giving this capability anything. A readiness finding is never reported (guarantee 6).

## Links

- Capability entry: [`../capabilities/advancement-and-transfer-reporting.md`](../capabilities/advancement-and-transfer-reporting.md)
- Specification: [`../specifications/advancement-and-transfer-reporting.feature`](../specifications/advancement-and-transfer-reporting.feature)
- Rules: [`../policies/transfer-needs-selection-by-the-receiving-team.md`](../policies/transfer-needs-selection-by-the-receiving-team.md); [`published-roles-and-base-pay`](../../../management/knowledge-catalog/policies/published-roles-and-base-pay.md) (Management Team)
- Decisions: Technical domain map, Decisions from review, "Who decides a transfer?". None recorded on reporting itself.
- Cross-domain contracts it relies on: [`advancement-transfer-pathways-to-talent-retention-advancement-transfer-outcomes.md`](advancement-transfer-pathways-to-talent-retention-advancement-transfer-outcomes.md) (draft, written with this contract); [`advancement-transfer-pathways-to-talent-acquisition-agreed-advancement-criteria.md`](advancement-transfer-pathways-to-talent-acquisition-agreed-advancement-criteria.md) (draft, open register 2, tech2-056)

## Open questions

0. *Closed (tech-063):* the report that informs the Management Team of agreed criteria is this one (guarantee 11). The second destination, Talent acquisition's role and pay frameworks, now has its event and cross-domain contract (tech2-056).
1. *Closed (Talent Development 5):* named for an advancement or a transfer, counts otherwise (guarantee 6). No law is stated; evidence is still needed for the US (federal and the states involved, not listed) and Canada on passing named outcomes between teams. Needs agreement from `mgmt-human-resources` and `bss-data-management-security`.
2. *Closed (tech-064; P-80, third open register, 10 December 2026):* what a ready member left unselected for long is, is decided, and the period is 12 months. `tech.undecided.long-unselected-not-defined` is no longer raised. *Settled (The Board, K-22, 10 December 2026):* a readiness finding that is renewed before it lapses counts as current, so the 12-month wait can pass and a member can be reported as long unselected.
3. *Closed (Talent Development 6):* a persistent mentor shortfall is reported (precondition 6, guarantee 8). Needs agreement from `tech-team-management`.
4. *Closed (Talent Development 1):* the team decides an advancement by consensus.
5. When reporting happens, and whether a report is given when there is nothing to report (entry, open question 5).
6. What a transfer outcome says about role and pay (entry, open question 6). Decided that the named transfer outcome is how the Management Team's transfer journey learns of the move: this capability is added before Advancement outcome intake in stage 1 of `mgmt:journey/employee-transfer-between-teams` (Talent Development 5), so Member transfer handover tells the Management Team nothing.
7. The fourth output and any use by Organizational well-being or people-risk reporting rest on a candidate journey only; no context-map row carries them (entry, open question 9).
8. Whether approval and compiling are two steps by different role holders; the graph names one role.
