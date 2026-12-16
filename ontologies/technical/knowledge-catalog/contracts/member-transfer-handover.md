---
id: tech:catalog/contract/member-transfer-handover
status: accepted
steward: tech:role/mentor
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: tech:capability/member-transfer-handover
graph_nodes: [tech:capability/member-transfer-handover]
sources:
  - tech:catalog/capability/member-transfer-handover
  - tech:catalog/specification/member-transfer-handover
  - tech:catalog/policy/transfer-needs-selection-by-the-receiving-team
  - mgmt:catalog/invariant/only-management-ends-employment
  - pt:catalog/policy/team-selects-members-from-the-technical-team
  - pt:catalog/contract/technical-team-member-selection
  - ontologies/technical/domain-models/domain-map.md
  - ontologies/technical/domain-models/context-map.md
  - ontologies/technical/domain-models/journey-map.md
  - ontologies/management/domain-models/journey-map.md
  - ontologies/product-team/domain-models/journey-map.md
  - ontologies/technical/domain-models/decisions-steward-survey.md (Talent Development 4)
  - ontologies/technical/domain-models/decisions-steward-survey.md (Talent Development 5)
  - ontologies/technical/domain-models/decisions-steward-survey.md (Team Management 6)
  - tech:catalog/contract/membership-change-handling
  - ontologies/management/domain-models/reviews/open-register-2/confirm-apply/ROUND-3-OUTCOME.md (Q-126, Hand-over)
  - ontologies/management/domain-models/reviews/open-register-2/confirm-apply/BOARD-ANSWERS.md (C-29)
  - ontologies/management/domain-models/reviews/open-register-3/FINAL-SET.md (tech3-029, tech3-037, tech3-044, A9)
  - ontologies/management/domain-models/reviews/open-register-4/FINAL-SET.md (tech4-069, tech4-070, tech4-071, pt4-037)
  - ontologies/management/domain-models/reviews/open-register-4/ROUND-2.md (tech4-069, tech4-070, tech4-071, full wording)
  - ontologies/management/domain-models/reviews/open-register-4/BOARD-ANSWERS.md (R-03)
  - ontologies/management/domain-models/reviews/open-register-4/ROUND-2-OUTCOME.md (C50, C51)
  - tech:catalog/contract/advancement-transfer-pathways-to-membership-hiring-member-hand-over
  - bss:catalog/contract/advancement-transfer-pathways-to-bss-membership-hiring-member-hand-over
---

# Member transfer handover: capability contract

Promises the team a Technical Team member joins that it is handed, with the member taking part, what it needs to know about the member's skills and remaining development needs; and promises the member and every team that the hand-over is made only for an agreed move the member consents to and changes nothing in the member's employment, membership, role or pay. It runs for every agreed move the member consents to, and its receiver is the team the member joins (C-29, 10 December 2026). The grouping of inputs and outputs is *Proposed*.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The receiving team's selection | That a move of the member has been agreed, and which team the member joins: a selection by a Product Team or the Business Support Team, or another agreed move (a member exchange; a team rebuilt by Product portfolio management; a move to the Management Team) (C-29). An input fact, not a request to approve | Membership & hiring (Product Team), Membership coordinator (`pt:role/membership-coordinator`; `pt:capability/technical-team-member-selection`, output "The team's selection"); for a team rebuilt or formed by Product portfolio management, Product portfolio management (Management Team; Transfer candidate availability, guarantee 7); for a member exchange, the fact comes from `pt:capability/member-exchange` (tech3-037). A Product Team's selection of a Technical Team member is a hiring decision: an escalated selection returns to the team with the Management Team's input, and no hand-over follows until the team reaches consensus (K-03, K-04; fourth open register, pt4-037). For a move to the Management Team, the Management Team's approval comes back on the two-way K-26 row (Technical context map, Management Team: "approval, decline or the member's withdrawal back"). For the Business Support Team, its selection by its own consensus (`bss:capability/member-selection`; C50; contract `advancement-transfer-pathways-to-bss-membership-hiring-member-hand-over`) | yes; held in Membership & hiring of the receiving team, and in Advancement & transfer pathways | always |
| Summary of assessed skills and remaining development needs | What the member's assessments and development plan show, as far as the receiving team needs to know it. Open: what that is (open question 4) | Capability assessor (`tech:role/capability-assessor`; graph: "Summary of assessed skills and remaining development needs") | yes; held in Advancement & transfer pathways | always |
| The member's part in the hand-over | That the member concerned consents to the move (C-29) and has taken part, and which parts of the summary, if any, the member still objects to after going through it with the Mentor and the Capability assessor, with any short statement the member adds (fourth open register, tech4-071) | The member concerned; no role in the graph stands for a member | yes; held in Advancement & transfer pathways | always |
| That the member declines the move | That the member does not consent to the move; no reasons are passed on (tech4-071) | The member concerned, through the Talent pathway steward (`tech:role/talent-pathway-steward`) | yes | conditional |
| Coordination with the selecting team | That the hand-over has been arranged with the receiving team | Talent pathway steward (`tech:role/talent-pathway-steward`; graph: "Coordination with the selecting team") | no | always |
| *Proposed.* That a selection is withdrawn or the member has left | Open (open question 6) | Open | yes | open |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The hand-over to the receiving team | What the receiving team needs to know about the member's skills and remaining development needs, leaving out any part the member still objects to, with any short statement the member adds (tech4-071). Event `tech:event/member-transfer-handover/hand-over-made-to-receiving-team` (tech4-069) | The team the member joins (C-29): Membership & hiring of a Product Team, including one in an exchange or rebuilt by Product portfolio management (Membership coordinator, `pt:role/membership-coordinator`), on the widened two-way row and the cross-domain contract [`advancement-transfer-pathways-to-membership-hiring-member-hand-over`](advancement-transfer-pathways-to-membership-hiring-member-hand-over.md) (tech4-070); or of the Business Support Team (Business Support membership coordinator, `bss:role/bss-membership-coordinator`), on the widened two-way row and the cross-domain contract [`advancement-transfer-pathways-to-bss-membership-hiring-member-hand-over`](../../../business-support/knowledge-catalog/contracts/advancement-transfer-pathways-to-bss-membership-hiring-member-hand-over.md) (C50); for a move to the Management Team (allowed, K-26), Membership & hiring (`mgmt:subdomain/membership-hiring`), received by the Management membership steward (`mgmt:role/management-membership-steward`, accountable; the Management consensus facilitator contributing; R-03) and read by `mgmt:operation/new-member-onboarding/read-onboarding-context` (tech4-069), on the widened two-way K-26 row and the cross-domain contract [`advancement-transfer-pathways-to-mgmt-membership-hiring-member-hand-over`](advancement-transfer-pathways-to-mgmt-membership-hiring-member-hand-over.md) (tech5-045) | yes; held in Advancement & transfer pathways, and by the receiving team once handed over |
| That the member has declined the move | Only that the member has declined; no reasons (tech4-071) | The selecting team's Membership & hiring, from the Talent pathway steward | yes |
| That the hand-over has been made | That the member's skills and remaining development needs have been handed over, without their content | Membership & hiring (Technical Team; graph: "adjustment of the Technical Team's membership after the move"); *Proposed:* Advancement and transfer reporting (`tech:capability/advancement-and-transfer-reporting`), same subdomain | yes |

No output goes to the Management Team: the named transfer outcome is reported in Advancement and transfer reporting (Talent Development 5). No TMLU record is handed over (Talent Development 4).

## Preconditions

1. A move of the member has been agreed and the member consents to it (C-29). For a move to a Product Team or the Business Support Team, that team has selected the member (`tech:catalog/policy/transfer-needs-selection-by-the-receiving-team`; for a Product Team, made true by `pt:capability/technical-team-member-selection`, guarantee 1); for a team formed or rebuilt by Product portfolio management, Product portfolio management has selected the member (Transfer candidate availability, guarantee 7). Specification: "Nothing is handed over about a member no receiving team has selected"; "A hand-over is made for every agreed move the member consents to".
2. The Capability assessor's summary of the member's assessed skills and remaining development needs is available (graph edge from `tech:role/capability-assessor`; specification, "A selected member's skills and remaining development needs are handed over with the member").
3. *Proposed:* The member concerned takes part in the hand-over (graph description and mode reason; specification, "A drafted summary is not the hand-over"), and has gone through the summary with the Mentor and the Capability assessor (tech4-071).

No move date, vacancy, published role, budget result or approval is a precondition: none is recorded for a transfer.

## Guarantees

1. The receiving team has, from a hand-over the member took part in, what it needs to know about the member's skills and remaining development needs, and the member knows what was handed over ("A selected member's skills and remaining development needs are handed over with the member").
2. Nothing about a member is handed over unless a move has been agreed that the member consents to, and it is handed only to the team the member joins ("Nothing is handed over about a member no receiving team has selected"; "A hand-over is made for every agreed move the member consents to"; C-29; entry, Personal data).
3. *Proposed.* Nothing is handed over without the member taking part. A drafted summary, whoever or whatever drafted it, is not the hand-over and stays in the Technical Team ("A drafted summary is not the hand-over").
4. The hand-over decides no transfer, ends and changes no employment, and adjusts no membership, role, pay, employment record or access: those sit in the receiving team's selection, in Membership change handling and in the Management Team ("The hand-over leaves the member's employment and membership as they are").
5. No TMLU record goes with the hand-over: the Technical Team TMLU ends and its record stays closed in Responsibilities & TMLUs, and the receiving team negotiates its own; the hand-over tells the Management Team nothing, the transfer outcome being reported in Advancement and transfer reporting ("No TMLU and no notice to the Management Team go with the hand-over"; Talent Development 4 and 5).
6. **A member who declines the move** (fourth open register, tech4-071, 11 December 2026): nothing is handed over and no move takes place (C-29); the member stays in the Technical Team; their readiness finding stands until it lapses (P-80, K-22); the Talent pathway steward tells the selecting team only that the member has declined, with no reasons; the selection ends and the team may select someone else. A decline is not held against the member: it is not counted, and nothing about it goes into the readiness record or to the Management Team ("A member who declines the move is not handed over and nothing is held against them").
7. **A member who consents but objects to part of the hand-over** (tech4-071): the member, the Mentor and the Capability assessor go through the summary; what the member still objects to is left out, and the member may add a short statement; the hand-over goes ahead with the rest. If the receiving team says it cannot go ahead without what was left out, that is its own decision about its selection, taken by its consensus ("What the member still objects to is left out of the hand-over").

## Error behaviour

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| A hand-over is asked for a member with no agreed move: no Product Team and not the Business Support Team has selected the member, and no other move has been agreed (C-29) | `tech.not-ready.member-not-selected-by-receiving-team` | Nothing is handed over; the member remains a member of the Technical Team (guarantee 2) | Leaves the selection, or the agreement of the move, to those who make it |
| The Capability assessor's summary of assessed skills and remaining development needs is not available | `tech.not-ready.skills-and-needs-summary-not-available` | Nothing is handed over | Asks the Capability assessor for the summary |
| *Proposed.* The member concerned has not taken part | `tech.not-ready.member-not-taking-part-in-hand-over` | Nothing is handed over; a draft stays in the Technical Team (guarantee 3) | Arranges the hand-over with the member |
| The capability is asked to decide a transfer, adjust membership, or change the member's role, pay, employment record or access | `tech.declined.outside-member-transfer-handover` | Nothing changes (guarantee 4) | Goes to the receiving team's selection, to Membership change handling, or to the Management Team |
| The member declines the move (tech4-071; basis C-29) | `tech.withdrawn.member-declined-move` | Nothing is handed over; the member stays; the readiness finding stands until it lapses; nothing about the decline is recorded against the member (guarantee 6) | The Talent pathway steward tells the selecting team only that the member has declined; the team may select someone else |
| The hand-over is to include a part of the summary the member still objects to, after going through it with the Mentor and the Capability assessor (tech4-071) | `tech.not-ready.hand-over-content-not-agreed-by-member` | That part is not handed over; the rest may be, with any short statement the member adds (guarantee 7) | Hands over the rest; if the receiving team says it cannot go ahead without that part, that is its own decision about its selection, taken by its consensus |
| The hand-over is asked to tell the Management Team of the agreed move, or to pass the member's TMLU record to the receiving team | `tech.declined.outside-member-transfer-handover` | The Management Team is told nothing by this capability and the TMLU record stays closed in the Technical Team (guarantee 5) | The transfer outcome is reported in Advancement and transfer reporting; the receiving team negotiates its own TMLU |
| *Proposed.* More than skills and remaining development needs is asked for, or a role other than the receiving team's asks to see what was handed over | `tech.undecided.hand-over-content-not-defined` | Nothing more is handed over or shown | Stops and raises the open question (open question 4) |
| *Proposed.* The selection is withdrawn, or the member leaves, before the hand-over. Open: the handling (open question 6) | `tech.withdrawn.selection-withdrawn-before-hand-over` | Nothing is handed over | Open |

`tech.undecided.hand-over-outside-receiving-teams` is no longer raised here: the hand-over runs for every agreed move the member consents to, to the team the member joins (C-29, 10 December 2026).

## Rules enforced

- `tech:catalog/policy/transfer-needs-selection-by-the-receiving-team`: precondition 1, guarantee 2 and the error `tech.not-ready.member-not-selected-by-receiving-team`.
- `mgmt:catalog/invariant/only-management-ends-employment`: guarantee 4 (a hand-over ends nobody's employment).
- `pt:catalog/policy/team-selects-members-from-the-technical-team`: the selection behind precondition 1 is the receiving Product Team's own; this contract takes it as a fact and approves nothing.
- Technical steward survey decisions of 7 December 2026, Talent Development 4 and 5: guarantee 5.
- C-29 (The Board, 10 December 2026; open-register-2 `ROUND-3-OUTCOME.md`, Q-126, Hand-over): precondition 1 and guarantee 2.
- Fourth open register, 11 December 2026: tech4-071 (guarantees 6 and 7; the register notes it may be policy content, and if The Board treats it so the same text stands as its option A); pt4-037 with K-03 and K-04 (a selection is a hiring decision; first input).

## Related capabilities

Edges to other capabilities of `mgmt:journey/employee-transfer-between-teams`, and the edge from Membership change handling decided in Team Management 6. Report only; proposed.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| `pt:capability/technical-team-member-selection` | precedes | `tech:capability/member-transfer-handover` | Already in the Product Team graph (from that capability's contract, guarantee 5). Precondition 1 here rests on it for a Product Team; left as `precedes` because a selection by the Business Support Team is another source of the same fact |
| `tech:capability/membership-change-handling` | requires | `tech:capability/member-transfer-handover` | The membership adjustment requires the hand-over: a membership change for a transfer is recorded only once the hand-over has been made (Technical steward survey, Team Management 6; `tech:catalog/contract/membership-change-handling`, precondition 4). Replaces the earlier `parallel_with` and `precedes` |
| `tech:capability/member-transfer-handover` | precedes | `mgmt:capability/advancement-outcome-intake` | Stage 1 before stage 2 of this journey; `tech:journey/transfer-to-product-team`, stage 4 before stage 7. Mere order: the outcome reaches that capability from Advancement and transfer reporting, not from the hand-over |
| `pt:capability/member-exchange` | precedes | `tech:capability/member-transfer-handover` | In an exchange the member consents to, the agreed exchange comes before the hand-over to the team the member joins (basis C-29; third open register, tech3-029). Now in the graph |

No edge to the capabilities of stages 3 to 5: no source shows the hand-over giving them anything.

## Links

- Capability entry: [`../capabilities/member-transfer-handover.md`](../capabilities/member-transfer-handover.md)
- Specification: [`../specifications/member-transfer-handover.feature`](../specifications/member-transfer-handover.feature)
- Rules: [`../policies/transfer-needs-selection-by-the-receiving-team.md`](../policies/transfer-needs-selection-by-the-receiving-team.md); [`only-management-ends-employment`](../../../management/knowledge-catalog/invariants/only-management-ends-employment.md); [`team-selects-members-from-the-technical-team`](../../../product-team/knowledge-catalog/policies/team-selects-members-from-the-technical-team.md)
- Decisions: Technical domain map, Decisions from review, "Who decides a transfer?"
- Cross-domain contracts it relies on: [`advancement-transfer-pathways-to-membership-hiring-member-hand-over.md`](advancement-transfer-pathways-to-membership-hiring-member-hand-over.md) (draft; the hand-over to a Product Team, tech4-070). [`advancement-transfer-pathways-to-membership-hiring-members-available-for-selection.md`](advancement-transfer-pathways-to-membership-hiring-members-available-for-selection.md) covers availability before the selection, not the hand-over after it. [`advancement-transfer-pathways-to-mgmt-membership-hiring-member-hand-over.md`](advancement-transfer-pathways-to-mgmt-membership-hiring-member-hand-over.md) (draft; the hand-over to the Management Team, tech5-045). [`advancement-transfer-pathways-to-bss-membership-hiring-member-hand-over`](../../../business-support/knowledge-catalog/contracts/advancement-transfer-pathways-to-bss-membership-hiring-member-hand-over.md) (draft; the hand-over to the Business Support Team, C50, bss5-022).

## Open questions

1. *Closed (Talent Development 5):* this capability tells the Management Team nothing; Advancement and transfer reporting reports the named transfer outcome, after the TMLU is closed (Talent Development 4). `tech.undecided.move-notice-to-management-not-defined` is no longer raised here.
2. *Partly closed (fourth open register, tech4-069 and tech4-070, 11 December 2026):* the two-way Product Team row "Advancement & transfer pathways" is widened to carry the hand-over for a member the team has selected and who consents (C-29), with the contract [`advancement-transfer-pathways-to-membership-hiring-member-hand-over`](advancement-transfer-pathways-to-membership-hiring-member-hand-over.md) and the event `tech:event/member-transfer-handover/hand-over-made-to-receiving-team`; the Product Team part of "no context-map row carries it" is removed. *Closed for the Business Support row (C50; bss5-022):* both maps carry the widened two-way row and the contract [`advancement-transfer-pathways-to-bss-membership-hiring-member-hand-over`](../../../business-support/knowledge-catalog/contracts/advancement-transfer-pathways-to-bss-membership-hiring-member-hand-over.md) is written; *closed for the Management row (tech5-045, fifth open register, 11 December 2026):* the K-26 row is widened to two-way and carries the hand-over on the contract [`advancement-transfer-pathways-to-mgmt-membership-hiring-member-hand-over`](advancement-transfer-pathways-to-mgmt-membership-hiring-member-hand-over.md), consumed by `mgmt:operation/new-member-onboarding/read-onboarding-context` (tech4-069). Still open: any link between Advancement & transfer pathways and the Technical Team's own Membership & hiring.
3. *Closed (fourth open register, tech4-071, 11 December 2026):* a member who declines the move is not handed over and nothing is held against them (guarantee 6, `tech.withdrawn.member-declined-move`); what a consenting member still objects to is left out (guarantee 7, `tech.not-ready.hand-over-content-not-agreed-by-member`). `tech.undecided.member-does-not-agree-to-hand-over` is no longer raised here. The decline notice is announced by the event `tech:event/member-transfer-handover/member-declined-move`, emitted by `hand-over-skills-and-development-needs` when it stops on that code, with no operation of the Talent pathway steward's own (tech5-043, fifth open register, 11 December 2026).
4. What the receiving team "needs to know", what is held back, who may see it and for how long (entry, open question 6). No law is stated; evidence is needed for the US (federal and the states involved, not listed) and Canada.
5. *Closed (C-29, 10 December 2026):* a hand-over is made for every agreed move the member consents to, including a member exchange, a team rebuilt by Product portfolio management and a move to the Management Team, and its receiver is the team the member joins; `tech.undecided.hand-over-outside-receiving-teams` is no longer raised. Settled in the third open register (tech3-037, tech3-029): for a move to the Management Team, where such a move is agreed, the receiver is `mgmt:subdomain/membership-hiring`; in an exchange, the fact comes from `pt:capability/member-exchange`, which `precedes` this capability, and the receiver is the Membership & hiring of the team the member joins. The Board allowed a move into the Management Team on 10 December 2026 (K-26, A9): it goes through the Management Team's own hiring, like any other candidate. *Closed (R-03, The Board, 11 December 2026):* the receiving role is the Management membership steward (`mgmt:role/management-membership-steward`), which receives the hand-over as a candidate for Member selection, with the Management consensus facilitator contributing. The fact of the move comes back as the approval on the K-26 row.
6. A selection withdrawn, or a member who leaves, before the hand-over (entry, open question 7); `tech.withdrawn.selection-withdrawn-before-hand-over` is named with no rule behind it.
7. *Partly closed (Team Management 6):* the adjustment of the Technical Team's membership requires the hand-over, so the hand-over comes first. Where the agreement of the move date falls is still open (entry, open question 8).
8. *Closed (C50; bss5-022):* Business Support's row is widened to two-way in both maps, adding the hand-over for a member Business Support has selected and who consents (C-29), and the contract [`advancement-transfer-pathways-to-bss-membership-hiring-member-hand-over`](../../../business-support/knowledge-catalog/contracts/advancement-transfer-pathways-to-bss-membership-hiring-member-hand-over.md) is written; selecting a Technical member is a hiring decision for Business Support too (K-03, K-04; pt4-037). Still open, for `bss-team-management`: whether `bss:capability/member-selection` names Technical Team members.
