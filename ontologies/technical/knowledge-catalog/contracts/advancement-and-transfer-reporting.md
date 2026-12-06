---
id: tech:catalog/contract/advancement-and-transfer-reporting
status: draft
steward: TBD
version: 0.1.0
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
---

# Advancement and transfer reporting: capability contract

Promises the Management Team that what reaches it as an advancement or transfer outcome, or as a ready member long unselected, has been approved by the Talent pathway steward; and promises members and every team that a report decides no advancement, no transfer and no pay, and requires nobody to select anybody. The grouping of inputs and outputs is *Proposed*.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| That a member has advanced | That a member's advancement has been recognised. Open: who decides it (entry, open question 3) | Open; Advancement & transfer pathways (`tech:journey/member-advancement`, stage 2) | yes; held in Advancement & transfer pathways | when an advancement is reported |
| That a member has transferred | That a Product Team or the Business Support Team has selected the member, and which team | The receiving team's selection, as Member transfer handover takes it (`tech:catalog/contract/member-transfer-handover`, input "The receiving team's selection") | yes; held in Advancement & transfer pathways | when a transfer is reported |
| That the hand-over has been made | That the member's skills and remaining development needs have been handed over, without their content | Member transfer handover (`tech:capability/member-transfer-handover`), same subdomain (its contract's second output) | yes | when a transfer is reported |
| Ready members still available | Which members remain available and unselected | Transfer candidate availability (`tech:capability/transfer-candidate-availability`), same subdomain (its contract's fourth output) | yes | when long-unselected members are reported |
| What counts as a long time unselected | The measure a ready member's wait is compared against. Open: no source sets it or says who does (entry, open question 2) | Open | no | when long-unselected members are reported |
| A reporting point | That a reporting point agreed with the Management Team is reached. Open: when reporting happens (entry, open question 5) | Open | no | Open |
| A persistent mentor shortfall | Open: whether this capability reports it (entry, open question 4) | Open: Mentor capacity monitoring (`tech:capability/mentor-capacity-monitoring`), Mentoring & skill growth | no | Open |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| A compiled report, awaiting approval | Outcome figures and long-unselected members, compiled; it reports nothing | Talent pathway steward (`tech:role/talent-pathway-steward`) | yes |
| An advancement or transfer outcome | That a member has advanced, or has transferred to a team that selected the member. Open: whether about a named member or in aggregate, and what it says about role and pay (entry, open questions 1 and 6) | Talent retention (Management Team), by the context-map row "advancement & transfer outcomes"; received in Advancement outcome intake (`mgmt:capability/advancement-outcome-intake`) | yes, when it is about a member; held in Advancement & transfer pathways and, once received, in Talent retention |
| Ready members long unselected | That ready members have remained unselected for a long time. Open: named or counted (entry, open question 1) | Talent retention (Management Team), on the same row | Open |
| The approved report, back into the team's talent practices | What the report showed | Talent pathway steward; Capability assessor (`tech:journey/advancement-and-transfer-reporting`, stage 4); same domain | Open |

## Preconditions

1. There is an outcome to report: a member's advancement has been recognised, or a receiving team has selected a member and the member has moved with a hand-over (`tech:catalog/policy/transfer-needs-selection-by-the-receiving-team`; `tech:journey/transfer-to-product-team`, outcome and stage 7; specification, first and second scenarios). Open: who decides an advancement (entry, open question 3).
2. For long-unselected members: what counts as a long time unselected has been set, and the members still available are known (Transfer candidate availability; specification, third scenario). Open: no capability, rule or decision sets the measure (entry, open question 2); until one does, that part stops on `tech.undecided.long-unselected-not-defined`.
3. A report has been compiled (graph mode reason; specification, "A compiled report reports nothing until the Talent pathway steward has approved it").
4. The Talent pathway steward has approved the report (graph mode; same scenario).

## Guarantees

1. Nothing is reported to the Management Team until the Talent pathway steward has approved the report; a compiled report reports nothing ("A compiled report reports nothing until the Talent pathway steward has approved it").
2. An approved report of a transfer outcome or an advancement outcome reaches the Management Team, in Talent retention, where it can be taken in ("A transfer outcome is reported to the Management Team once the report is approved"; "An advancement outcome is reported once the report is approved").
3. A transfer is reported as an outcome only for a member a receiving team has selected (first scenario; `tech:catalog/policy/transfer-needs-selection-by-the-receiving-team`).
4. Once a measure of a long time has been set, an approved report does not leave out ready members who have stayed unselected that long ("Ready members who have stayed unselected for a long time are not left out of the report").
5. A report decides nothing: no advancement, no transfer and no pay; a reported member remains a member of the Technical Team until a team selects the member, and no team is required to select anybody ("Reporting decides nothing").

## Error behaviour

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| A report is to reach the Management Team and the Talent pathway steward has not approved it | `tech.not-ready.outcome-report-not-approved` | Nothing is reported (guarantee 1) | Puts the compiled report to the Talent pathway steward |
| A report is to be approved and none has been compiled | `tech.not-ready.outcome-report-not-compiled` | Nothing is approved or reported | Compiles the report first |
| The Talent pathway steward declines the compiled report | `tech.declined.outcome-report-not-accepted` | The compiled report does not stand and nothing is reported | Changes the report and proposes it again |
| An advancement or a transfer is to be reported as an outcome and the advancement has not been recognised, or no receiving team has selected the member | `tech.not-ready.outcome-not-reached` | It is not reported as an outcome (guarantee 3) | Leaves the selection to the receiving team; for an advancement, waits for it to be recognised |
| A report is asked for and there is no advancement or transfer outcome and no long-unselected member to report | `tech.not-found.nothing-to-report` | Open: whether a report saying so is given | Nothing; asks again at the next reporting point |
| An advancement is to be reported and nothing says who decides an advancement | `tech.undecided.advancement-decision-not-defined` | Nothing is reported as an advancement | Stops and raises the open question (entry, open question 3) |
| Long-unselected members are to be compiled and no measure of a long time has been set | `tech.undecided.long-unselected-not-defined` | No member is reported as long unselected | Stops and raises the open question (entry, open question 2) |
| A report is to name a member, or to be given only in aggregate, and no rule says which crosses or for which use | `tech.undecided.outcome-report-individual-or-aggregate` | Nothing about a named member crosses on an assumption | Stops and raises the open question (entry, open question 1). The receiving side stops on `mgmt.undecided.individual-or-aggregate-outcome` |
| A persistent mentor shortfall is to be reported to the Management Team through this capability | `tech.undecided.mentor-shortfall-report-not-defined` | Nothing is reported under this contract | Stops and raises the open question (entry, open question 4) |
| The capability is asked to decide an advancement, a transfer or pay, or to have a reported member selected, placed or moved | `tech.declined.outside-advancement-and-transfer-reporting` | Nothing changes (guarantee 5) | The receiving team selects; pay and reward decisions sit in Talent retention |

## Rules enforced

- `tech:catalog/policy/transfer-needs-selection-by-the-receiving-team`: precondition 1, guarantees 3 and 5.
- `mgmt:catalog/policy/published-roles-and-base-pay`: guarantee 5 (a report sets no pay).

## Related capabilities

Edges to other capabilities of `tech:journey/mentor-capacity` and `tech:journey/transfer-to-product-team` only. Report only; proposed.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| Advancement and transfer reporting | parallel_with | Escalation to management (`tech:capability/escalation-to-management`) | Both are used in stage 5 of `tech:journey/mentor-capacity`; no source shows either producing a precondition of the other, and which of them carries a persistent shortfall is open (open question 3) |
| Mentor capacity monitoring (`tech:capability/mentor-capacity-monitoring`) | precedes | Advancement and transfer reporting | Order only: stage 1 before stage 5 of `tech:journey/mentor-capacity`. Not `requires`: whether a shortfall is an input here is open |
| Advancement outcome intake (`mgmt:capability/advancement-outcome-intake`) | requires | Advancement and transfer reporting | Its contract's precondition 1 ("The Technical Team has reported an advancement or transfer outcome") holds only because of guarantee 2 here; stage 7 of `tech:journey/transfer-to-product-team` |
| Member transfer handover (`tech:capability/member-transfer-handover`) | precedes | Advancement and transfer reporting | Stage 4 before stage 7; its contract's output "That the hand-over has been made" comes here. Left as `precedes`: an advancement is reported with no hand-over |
| Technical Team member selection (`pt:capability/technical-team-member-selection`) | precedes | Advancement and transfer reporting | Stage 3 before stage 7. Precondition 1 rests on a selection; left as `precedes` because a selection by the Business Support Team, or an advancement, are other sources of an outcome |
| Transfer candidate availability (`tech:capability/transfer-candidate-availability`) | precedes | Advancement and transfer reporting | Stage 2 before stage 7; its contract's output "Ready members still available" comes here (precondition 2) |

No edge to Readiness review, Membership change handling, Responsibility cover planning, TMLU record keeping, New member onboarding or TMLU negotiation is reported: no source shows them giving this capability anything.

## Links

- Capability entry: [`../capabilities/advancement-and-transfer-reporting.md`](../capabilities/advancement-and-transfer-reporting.md)
- Specification: [`../specifications/advancement-and-transfer-reporting.feature`](../specifications/advancement-and-transfer-reporting.feature)
- Rules: [`../policies/transfer-needs-selection-by-the-receiving-team.md`](../policies/transfer-needs-selection-by-the-receiving-team.md); [`published-roles-and-base-pay`](../../../management/knowledge-catalog/policies/published-roles-and-base-pay.md) (Management Team)
- Decisions: Technical domain map, Decisions from review, "Who decides a transfer?". None recorded on reporting itself.
- Cross-domain contracts it relies on: [`advancement-transfer-pathways-to-talent-retention-advancement-transfer-outcomes.md`](advancement-transfer-pathways-to-talent-retention-advancement-transfer-outcomes.md) (draft, written with this contract)

## Open questions

1. Individual or aggregate (entry, open question 1): the second and third outputs and the "Personal data" column rest on it. No law is stated; evidence is needed for the US (federal and the states involved, not listed) and Canada.
2. Precondition 2 cannot be met today: no measure of a long time unselected exists (entry, open question 2). Guarantee 4 holds only once it does.
3. A persistent mentor shortfall (entry, open question 4): `tech:journey/mentor-capacity`, stage 5, uses this capability, and nothing here promises to report a shortfall. Until decided, the capability stops on `tech.undecided.mentor-shortfall-report-not-defined`.
4. Who decides an advancement (entry, open question 3): the first input is open.
5. When reporting happens, and whether a report is given when there is nothing to report (entry, open question 5).
6. What a transfer outcome says about role and pay, and whether the report is the notice of the agreed move that Member transfer handover leaves undecided (`tech.undecided.move-notice-to-management-not-defined`; entry, open question 6).
7. The fourth output and any use by Organizational well-being or people-risk reporting rest on a candidate journey only; no context-map row carries them (entry, open question 9).
8. Whether approval and compiling are two steps by different role holders; the graph names one role.
