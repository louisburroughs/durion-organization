---
id: tech:catalog/contract/membership-change-handling
status: accepted
steward: tech:role/membership-coordinator
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: tech:capability/membership-change-handling
graph_nodes: [tech:capability/membership-change-handling]
sources:
  - tech:catalog/capability/membership-change-handling
  - tech:catalog/specification/membership-change-handling
  - tech:catalog/policy/transfer-needs-selection-by-the-receiving-team
  - mgmt:catalog/invariant/only-management-ends-employment
  - pt:catalog/contract/technical-team-member-selection
  - ontologies/technical/domain-models/domain-map.md
  - ontologies/technical/domain-models/context-map.md
  - ontologies/technical/domain-models/journey-map.md
  - ontologies/technical/knowledge-graph/graph.yaml
  - ontologies/management/domain-models/context-map.md
  - ontologies/management/domain-models/journey-map.md
  - ontologies/technical/domain-models/decisions-steward-survey.md (Team Management 6)
  - ontologies/management/domain-models/decisions-steward-survey.md (Human Resources 10)
  - ontologies/technical/domain-models/decisions-steward-survey.md (Talent Development 4)
  - ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (tech2-034)
  - ontologies/management/domain-models/reviews/open-register-4/FINAL-SET.md (bss4-056)
  - ontologies/management/domain-models/reviews/open-register-5/BOARD-ANSWERS.md (R-01)
---

# Membership change handling: capability contract

Promises the Technical Team that a member's resignation received in the team is passed to Employment & separation for the employment side, and that the team's membership is adjusted when a member leaves or is selected by another team, and only then. Promises the Management Team that the team ends no employment and changes nothing of a member's role, pay, record or access. It sits in **Membership & hiring** (Technical Team, Team Management domain) and is used at stage 1 of `mgmt:journey/employee-transfer-between-teams`. The grouping of inputs and outputs is *Proposed*.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The member's resignation | That a Technical Team member has told the team the member is resigning. *Proposed:* What else it holds is Open (open question 4) | The member, received in Membership & hiring by the Membership coordinator (no role in the graph stands for a member) | yes; held in Membership & hiring | when a resignation starts it |
| The receiving team's selection | That a Product Team or the Business Support Team has selected the member, and which team | Advancement & transfer pathways (Talent pathway steward; graph, "source of transfer outcomes" and "Transfer outcomes from the advancement and transfer pathways"). No context-map row inside the team (open question 1) | yes; held in Advancement & transfer pathways | when a selection starts it |
| *Proposed.* The move date | From when the member is no longer a member of the Technical Team | Open: `tech:journey/membership-adjustment-after-transfer`, stage 2, "Agreement of the move date and handover", names the Membership coordinator and the Mentor; how and with whom it is agreed is not recorded (open question 2) | Open | Open |
| The team's membership | Who the members of the Technical Team are | Membership & hiring. *Proposed:* Where it is recorded is Open (open question 6) | yes; held in Membership & hiring | always |
| That the hand-over has been made | That the member's work and knowledge have been handed over for the move (`tech:capability/member-transfer-handover`) | Advancement & transfer pathways (Talent Development) | yes | for a transfer, before the membership is adjusted (Team Management 6) |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The resignation, passed on for the employment side | That a Technical Team member has resigned | Employment & separation, Management Team (Employment and separation officer; context maps, "A team member's resignation, passed on for the employment side") | yes; held in Membership & hiring, and in Employment & separation once passed on |
| The adjusted membership | That the member is no longer, or will no longer be, a member of the Technical Team | Membership & hiring | yes; held in Membership & hiring |
| The team's member count | How many members the Technical Team has at the end of a reporting period: a number only, no names. Only whether the team has fewer than 5 members enters a usage report, and the count is not copied into it (bss4-056) | Service usage & demand reporting, Business Support Team (Service demand analyst), for the small-group rule only (P-15) | no |
| Notice that a member is leaving | That the member's responsibilities need reallocating | Responsibilities & TMLUs (TMLU steward; graph, "Reallocation of a departing member's responsibilities") | yes |
| The adjusted membership, for reporting | That the member has left the team's membership after a selection | Advancement & transfer pathways (`tech:journey/membership-adjustment-after-transfer`, "Hands to": advancement and transfer reporting). No context-map row inside the team (open question 1) | yes |

Nothing is passed from here to the Management Team for a move between teams: every agreed move is reported to Advancement outcome intake (Talent retention), with the member's agreement and any withdrawal (Human Resources 10), and in the Technical Team that report comes from Advancement and transfer reporting in Advancement & transfer pathways, not from here (open question 3).

## Preconditions

1. The person concerned is a member of the Technical Team (specification, all scenarios, Given).
2. To pass a resignation on: the member has told the team the member is resigning, and the Membership coordinator has received it ("A member's resignation is received in the team and passed on for the employment side"; `tech:journey/member-resignation`, stage 1).
3. To adjust the membership for a transfer: a Product Team or the Business Support Team has selected the member ("A member selected by another team leaves the Technical Team's membership"; made true for a Product Team by `pt:capability/technical-team-member-selection`, `pt:catalog/contract/technical-team-member-selection`, guarantee 1; `tech:catalog/policy/transfer-needs-selection-by-the-receiving-team`).
4. To adjust the membership for a transfer: the hand-over has been made in Member transfer handover; a hand-over that stopped does not let the membership be adjusted ("The membership is not adjusted before the hand-over is made"; Team Management 6).

## Guarantees

1. A resignation received in the team is passed to Employment & separation for the employment side ("A member's resignation is received in the team and passed on for the employment side"; Technical domain map, Decisions from review, "Where is a team member's resignation handled?").
2. The capability ends no employment and settles nothing of the employment side: the ending of the employment, final pay and benefits are handled in the Management Team ("The team does not handle the employment side of a resignation"; `mgmt:catalog/invariant/only-management-ends-employment`).
3. When a receiving team has selected a member, the team's membership is adjusted so that the member is no longer a member of the Technical Team ("A member selected by another team leaves the Technical Team's membership"; `tech:journey/membership-adjustment-after-transfer`, outcome). *Proposed:* From when is Open (open question 2).
4. The membership is never adjusted for a transfer on availability alone: a member not selected remains a member ("The membership does not change for a member who is only available for selection"; `tech:catalog/policy/transfer-needs-selection-by-the-receiving-team`, point 2).
5. When a member is leaving, by resignation or by selection, the TMLU steward is told, so that the member's responsibilities can be reallocated (first and third scenarios; graph edge from `tech:role/tmlu-steward`). The capability reallocates nothing and closes no TMLU record itself.
6. The capability changes nothing of the member's role, pay, profit-share eligibility, employment record or access ("A member selected by another team leaves the Technical Team's membership"; `mgmt:journey/employee-transfer-between-teams`, stages 2 to 5, which sit in the Management Team and Business Support).
7. *Proposed.* No resignation is passed on and no membership is adjusted with no person present: a person holding the Membership coordinator role does it, with or without AI help (entry, How it is done; graph mode AI-assisted, a candidate; no scenario).
8. The membership is adjusted for a move only when the member has agreed to it; a move withdrawn before it takes effect leaves the member a member of the Technical Team (Human Resources 10: the member must agree, and a move may be withdrawn before it takes effect).
9. The team's member count is given as a number only, with no names, by the Membership coordinator (R-01, The Board, 11 December 2026); only whether the team has fewer than 5 members enters a usage report (bss4-056, fourth open register). No scenario yet.

## Error behaviour

Codes with the prefix `tech` are defined in the Technical Team's [`errors.md`](errors.md); seven below were new with this contract. Of the two named in open register 2 (tech2-034), `tech.not-ready.transfer-handover-not-made` was proposed in the survey knock-on for its row and is defined; `tech.declined.move-not-agreed-by-member` is a *Proposal*, now defined in `errors.md`.

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| The person concerned is not a member of the Technical Team | `tech.not-found.person-not-a-team-member` | Nothing is passed on and the membership is unchanged | Take it to the person's own team, where a resignation starts |
| A resignation is to be passed on and none has been received in the team | `tech.not-ready.resignation-not-received` | Nothing is passed to Employment & separation | The Membership coordinator receives the resignation from the member first |
| The membership is to be adjusted for a transfer and no agreed move has been received (the receiving team's selection and the member's consent, C-29; reworded by the third open register, tech3-041) | `tech.not-ready.transfer-selection-not-received` | The membership is unchanged; the member remains a member (guarantee 4) | Wait for the agreed move; the Technical Team decides no transfer. The member's own refusal is `tech.declined.move-not-agreed-by-member`. The code overlaps `tech.not-ready.member-not-selected-by-receiving-team`; a later merge is possible |
| The capability is asked to end, settle or change the employment side (ending the employment, final pay, benefits, role, pay, the employment record, access) | `tech.not-permitted.employment-side-outside-the-team` | Nothing of the employment side is changed (guarantees 2 and 6) | Employment & separation for a resignation; the stages of `mgmt:journey/employee-transfer-between-teams` for a move |
| *Proposed.* A member withdraws a resignation that has been passed on | `tech.withdrawn.resignation-withdrawn-by-member` | Open: the handling is not recorded | Open; tell Employment & separation and raise the open question (open question 5) |
| The membership is to be adjusted for a transfer and the hand-over has not been made, or has stopped | `tech.not-ready.transfer-handover-not-made` (open register 2, tech2-034) | The membership is unchanged; the member remains a member (precondition 4) | Complete the hand-over in Member transfer handover first |
| The membership is to be adjusted for a move the member has not agreed to, or that was withdrawn before it took effect | *Proposed:* `tech.declined.move-not-agreed-by-member` (open register 2, tech2-034; *Proposal*, defined in `errors.md`) | The membership is unchanged; the person remains a member (guarantee 8) | Nothing; a move the member agrees later starts again |
| *Proposed.* The membership is to be adjusted for a transfer and the move date is not agreed, or the team would delay or decline the move | `tech.undecided.transfer-move-date` | Open: no rule says how the date is agreed or whether the team can delay a move | Stop and raise the open question (open question 2) |
| *Proposed.* A member leaves, or a person joins, by a route no source describes (a departure other than by resignation or selection; an arrival from another team, including by a member exchange) | `tech.undecided.membership-change-route-not-defined` | Open; the membership is unchanged | Stop and raise the open question (open questions 5 and 7) |

## Rules enforced

- `mgmt:catalog/invariant/only-management-ends-employment`: guarantee 2 and the error `tech.not-permitted.employment-side-outside-the-team`.
- `tech:catalog/policy/transfer-needs-selection-by-the-receiving-team`: precondition 3, guarantee 4 and the error `tech.not-ready.transfer-selection-not-received`.

Guarantees 1 and 5 rest on a recorded decision and a graph edge, cited above. No rule stands behind guarantee 7; it rests on the graph's mode and mode reason, which are candidates.

## Related capabilities

Edges to capabilities of `mgmt:journey/employee-transfer-between-teams`, and the TMLU record keeping edge (Talent Development 4).

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| `tech:capability/membership-change-handling` | requires | `pt:capability/technical-team-member-selection` | Precondition 3: for a move to a Product Team, the selection is that capability's (`tech:journey/membership-adjustment-after-transfer`, stage 1 and "Comes from"). Not for a resignation, and not for a selection by the Business Support Team |
| `tech:capability/membership-change-handling` | requires | `tech:capability/member-transfer-handover` | Precondition 4: membership adjustment requires the hand-over to be made (Team Management 6). For a transfer only, not a resignation |
| `tech:capability/membership-change-handling` | precedes | `tech:capability/tmlu-record-keeping` | The member's Technical Team TMLU ends and its record stays closed in the team (Talent Development 4; open question 8) |

Not reported: an edge to `pt:capability/member-exchange` (same stage; no source relates the two, open question 7), and any edge to `mgmt:capability/advancement-outcome-intake` or the later stages (nothing from this capability reaches them; open question 3).

## Links

- Capability entry: [`../capabilities/membership-change-handling.md`](../capabilities/membership-change-handling.md)
- Specification: [`../specifications/membership-change-handling.feature`](../specifications/membership-change-handling.feature)
- Rules: [`only-management-ends-employment`](../../../management/knowledge-catalog/invariants/only-management-ends-employment.md); [`../policies/transfer-needs-selection-by-the-receiving-team.md`](../policies/transfer-needs-selection-by-the-receiving-team.md)
- Decisions: Technical Team domain map and Management domain map, Decisions from review: "Where is a team member's resignation handled?"; Technical Team domain map, Decisions from review: "Who decides a transfer?".
- Cross-domain contracts it relies on: [`membership-hiring-to-employment-separation-team-members-resignation.md`](membership-hiring-to-employment-separation-team-members-resignation.md) (the resignation passed on). None for the selection in or the adjusted membership back: no context-map row carries them (open question 1).

## Open questions

1. No context-map row links Membership & hiring with Advancement & transfer pathways (the selection in; the adjusted membership back for reporting), nor with a receiving team's Membership & hiring. Those rows of the tables above rest on the graph and the journeys only.
2. How the move date is agreed and with whom, whether the Technical Team can delay or decline the move of a selected member, and whether either is a consensus decision of the team.
3. *Settled in part (Human Resources 10):* Advancement outcome intake in Talent retention receives every agreed move, with the member's agreement and any withdrawal. For the Technical Team the report comes from Advancement and transfer reporting, so this capability gives the Management Team nothing for a move. A move into the Technical Team (an exchange or a rebuild) has no context-map row.
4. What a resignation passed on holds, whether the member's reason is ever taken in, and any time within which it is passed on.
5. A withdrawn resignation; a departure other than by resignation or selection, and how the team learns of it.
6. Where the team's membership is recorded.
7. Whether this capability adjusts the membership for a person coming into the team, including the other half of a member exchange.
8. *Closed (Talent Development 4):* the member's Technical Team TMLU ends and its record stays closed in the team; closing finishes before the outcome is reported (TMLU record keeping).
9. Law on resignation and internal transfer: none is stated. US federal law first, then the states involved, which are not listed; Canada differs by province. The RAG holds no source.
