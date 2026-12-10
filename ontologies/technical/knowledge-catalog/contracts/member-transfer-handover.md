---
id: tech:catalog/contract/member-transfer-handover
status: draft
steward: TBD
version: 0.1.0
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
---

# Member transfer handover: capability contract

Promises the team a Technical Team member joins that it is handed, with the member taking part, what it needs to know about the member's skills and remaining development needs; and promises the member and every team that the hand-over is made only for an agreed move the member consents to and changes nothing in the member's employment, membership, role or pay. It runs for every agreed move the member consents to, and its receiver is the team the member joins (C-29, 10 December 2026). The grouping of inputs and outputs is *Proposed*.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The receiving team's selection | That a move of the member has been agreed, and which team the member joins: a selection by a Product Team or the Business Support Team, or another agreed move (a member exchange; a team rebuilt by Product portfolio management; a move to the Management Team) (C-29). An input fact, not a request to approve | Membership & hiring (Product Team), Membership coordinator (`pt:role/membership-coordinator`; `pt:capability/technical-team-member-selection`, output "The team's selection"); for a team rebuilt or formed by Product portfolio management, Product portfolio management (Management Team; Transfer candidate availability, guarantee 7); for a member exchange, the fact comes from `pt:capability/member-exchange` (tech3-037). For Business Support and for a move to the Management Team, where such a move is agreed: the source of the fact is open. No context-map row carries it (open question 2) | yes; held in Membership & hiring of the receiving team, and in Advancement & transfer pathways | always |
| Summary of assessed skills and remaining development needs | What the member's assessments and development plan show, as far as the receiving team needs to know it. Open: what that is (open question 4) | Capability assessor (`tech:role/capability-assessor`; graph: "Summary of assessed skills and remaining development needs") | yes; held in Advancement & transfer pathways | always |
| The member's part in the hand-over | That the member concerned consents to the move (C-29) and has taken part. Open: whether the member may object to what is handed over, and what follows a refusal (open question 3) | The member concerned; no role in the graph stands for a member | yes; held in Advancement & transfer pathways | always |
| Coordination with the selecting team | That the hand-over has been arranged with the receiving team | Talent pathway steward (`tech:role/talent-pathway-steward`; graph: "Coordination with the selecting team") | no | always |
| That a selection is withdrawn or the member has left | Open (open question 6) | Open | yes | open |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The hand-over to the receiving team | What the receiving team needs to know about the member's skills and remaining development needs | The team the member joins (C-29): Membership & hiring of a Product Team, including one in an exchange or rebuilt by Product portfolio management (Membership coordinator, `pt:role/membership-coordinator`), or of the Business Support Team (Business Support membership coordinator, `bss:role/bss-membership-coordinator`); in a member exchange, Membership & hiring of the team the member joins; for a move to the Management Team, **where such a move is agreed**, Membership & hiring (`mgmt:subdomain/membership-hiring`) (tech3-037; the receiving role is not named; whether such a move may happen is for The Board, A9). No context-map row carries it (open question 2) | yes; held in Advancement & transfer pathways, and by the receiving team once handed over |
| That the hand-over has been made | That the member's skills and remaining development needs have been handed over, without their content | Membership & hiring (Technical Team; graph: "adjustment of the Technical Team's membership after the move"); Advancement and transfer reporting (`tech:capability/advancement-and-transfer-reporting`), same subdomain | yes |

No output goes to the Management Team: the named transfer outcome is reported in Advancement and transfer reporting (Talent Development 5). No TMLU record is handed over (Talent Development 4).

## Preconditions

1. A move of the member has been agreed and the member consents to it (C-29). For a move to a Product Team or the Business Support Team, that team has selected the member (`tech:catalog/policy/transfer-needs-selection-by-the-receiving-team`; for a Product Team, made true by `pt:capability/technical-team-member-selection`, guarantee 1); for a team formed or rebuilt by Product portfolio management, Product portfolio management has selected the member (Transfer candidate availability, guarantee 7). Specification: "Nothing is handed over about a member no receiving team has selected"; "A hand-over is made for every agreed move the member consents to".
2. The Capability assessor's summary of the member's assessed skills and remaining development needs is available (graph edge from `tech:role/capability-assessor`; specification, "A selected member's skills and remaining development needs are handed over with the member").
3. The member concerned takes part in the hand-over (graph description and mode reason; specification, "A drafted summary is not the hand-over").

No move date, vacancy, published role, budget result or approval is a precondition: none is recorded for a transfer.

## Guarantees

1. The receiving team has, from a hand-over the member took part in, what it needs to know about the member's skills and remaining development needs, and the member knows what was handed over ("A selected member's skills and remaining development needs are handed over with the member").
2. Nothing about a member is handed over unless a move has been agreed that the member consents to, and it is handed only to the team the member joins ("Nothing is handed over about a member no receiving team has selected"; "A hand-over is made for every agreed move the member consents to"; C-29; entry, Personal data).
3. Nothing is handed over without the member taking part. A drafted summary, whoever or whatever drafted it, is not the hand-over and stays in the Technical Team ("A drafted summary is not the hand-over").
4. The hand-over decides no transfer, ends and changes no employment, and adjusts no membership, role, pay, employment record or access: those sit in the receiving team's selection, in Membership change handling and in the Management Team ("The hand-over leaves the member's employment and membership as they are").
5. No TMLU record goes with the hand-over: the Technical Team TMLU ends and its record stays closed in Responsibilities & TMLUs, and the receiving team negotiates its own; the hand-over tells the Management Team nothing, the transfer outcome being reported in Advancement and transfer reporting ("No TMLU and no notice to the Management Team go with the hand-over"; Talent Development 4 and 5).

## Error behaviour

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| A hand-over is asked for a member with no agreed move: no Product Team and not the Business Support Team has selected the member, and no other move has been agreed (C-29) | `tech.not-ready.member-not-selected-by-receiving-team` | Nothing is handed over; the member remains a member of the Technical Team (guarantee 2) | Leaves the selection, or the agreement of the move, to those who make it |
| The Capability assessor's summary of assessed skills and remaining development needs is not available | `tech.not-ready.skills-and-needs-summary-not-available` | Nothing is handed over | Asks the Capability assessor for the summary |
| The member concerned has not taken part | `tech.not-ready.member-not-taking-part-in-hand-over` | Nothing is handed over; a draft stays in the Technical Team (guarantee 3) | Arranges the hand-over with the member |
| The capability is asked to decide a transfer, adjust membership, or change the member's role, pay, employment record or access | `tech.declined.outside-member-transfer-handover` | Nothing changes (guarantee 4) | Goes to the receiving team's selection, to Membership change handling, or to the Management Team |
| The member does not agree with what is to be handed over, or has declined the move; what follows is not decided (tech3-044; basis C-29) | `tech.undecided.member-does-not-agree-to-hand-over` | Nothing is handed over | Stops and raises the open question (open question 3) |
| The hand-over is asked to tell the Management Team of the agreed move, or to pass the member's TMLU record to the receiving team | `tech.declined.outside-member-transfer-handover` | The Management Team is told nothing by this capability and the TMLU record stays closed in the Technical Team (guarantee 5) | The transfer outcome is reported in Advancement and transfer reporting; the receiving team negotiates its own TMLU |
| More than skills and remaining development needs is asked for, or a role other than the receiving team's asks to see what was handed over | `tech.undecided.hand-over-content-not-defined` | Nothing more is handed over or shown | Stops and raises the open question (open question 4) |
| The selection is withdrawn, or the member leaves, before the hand-over. Open: the handling (open question 6) | `tech.withdrawn.selection-withdrawn-before-hand-over` | Nothing is handed over | Open |

`tech.undecided.hand-over-outside-receiving-teams` is no longer raised here: the hand-over runs for every agreed move the member consents to, to the team the member joins (C-29, 10 December 2026).

## Rules enforced

- `tech:catalog/policy/transfer-needs-selection-by-the-receiving-team`: precondition 1, guarantee 2 and the error `tech.not-ready.member-not-selected-by-receiving-team`.
- `mgmt:catalog/invariant/only-management-ends-employment`: guarantee 4 (a hand-over ends nobody's employment).
- `pt:catalog/policy/team-selects-members-from-the-technical-team`: the selection behind precondition 1 is the receiving Product Team's own; this contract takes it as a fact and approves nothing.
- Technical steward survey decisions of 7 December 2026, Talent Development 4 and 5: guarantee 5.
- C-29 (The Board, 10 December 2026; open-register-2 `ROUND-3-OUTCOME.md`, Q-126, Hand-over): precondition 1 and guarantee 2.

## Related capabilities

Edges to other capabilities of `mgmt:journey/employee-transfer-between-teams`, and the edge from Membership change handling decided in Team Management 6. Report only; proposed.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| `pt:capability/technical-team-member-selection` | precedes | `tech:capability/member-transfer-handover` | Already in the Product Team graph (from that capability's contract, guarantee 5). Precondition 1 here rests on it for a Product Team; left as `precedes` because a selection by the Business Support Team is another source of the same fact |
| `tech:capability/membership-change-handling` | requires | `tech:capability/member-transfer-handover` | The membership adjustment requires the hand-over: a membership change for a transfer is recorded only once the hand-over has been made (Technical steward survey, Team Management 6; `tech:catalog/contract/membership-change-handling`, precondition 4). Replaces the earlier `parallel_with` and `precedes` |
| `tech:capability/member-transfer-handover` | precedes | `mgmt:capability/advancement-outcome-intake` | Stage 1 before stage 2 of this journey; `tech:journey/transfer-to-product-team`, stage 4 before stage 7. Mere order: the outcome reaches that capability from Advancement and transfer reporting, not from the hand-over |
| `pt:capability/member-exchange` | precedes | `tech:capability/member-transfer-handover` | In an exchange the member consents to, the agreed exchange comes before the hand-over to the team the member joins (basis C-29; third open register, tech3-029). Proposed edge; not yet in the graph |

No edge to the capabilities of stages 3 to 5: no source shows the hand-over giving them anything.

## Links

- Capability entry: [`../capabilities/member-transfer-handover.md`](../capabilities/member-transfer-handover.md)
- Specification: [`../specifications/member-transfer-handover.feature`](../specifications/member-transfer-handover.feature)
- Rules: [`../policies/transfer-needs-selection-by-the-receiving-team.md`](../policies/transfer-needs-selection-by-the-receiving-team.md); [`only-management-ends-employment`](../../../management/knowledge-catalog/invariants/only-management-ends-employment.md); [`team-selects-members-from-the-technical-team`](../../../product-team/knowledge-catalog/policies/team-selects-members-from-the-technical-team.md)
- Decisions: Technical domain map, Decisions from review, "Who decides a transfer?"
- Cross-domain contracts it relies on: none. No context-map row carries the hand-over (open question 2). [`advancement-transfer-pathways-to-membership-hiring-members-available-for-selection.md`](advancement-transfer-pathways-to-membership-hiring-members-available-for-selection.md) covers availability before the selection, not the hand-over after it.

## Open questions

1. *Closed (Talent Development 5):* this capability tells the Management Team nothing; Advancement and transfer reporting reports the named transfer outcome, after the TMLU is closed (Talent Development 4). `tech.undecided.move-notice-to-management-not-defined` is no longer raised here.
2. No context-map row carries the hand-over to the receiving team, the receiving team's selection back to Advancement & transfer pathways, or anything between Advancement & transfer pathways and the Technical Team's own Membership & hiring (entry, open question 2). No cross-domain contract and no event could be written.
3. What follows when the member does not agree with what is to be handed over, or has declined the move (entry, open question 3; tech3-044). Decided only that the hand-over runs for a move the member consents to (C-29), so nothing is handed over without that consent.
4. What the receiving team "needs to know", what is held back, who may see it and for how long (entry, open question 6). No law is stated; evidence is needed for the US (federal and the states involved, not listed) and Canada.
5. *Closed (C-29, 10 December 2026):* a hand-over is made for every agreed move the member consents to, including a member exchange, a team rebuilt by Product portfolio management and a move to the Management Team, and its receiver is the team the member joins; `tech.undecided.hand-over-outside-receiving-teams` is no longer raised. Settled in the third open register (tech3-037, tech3-029): for a move to the Management Team, where such a move is agreed, the receiver is `mgmt:subdomain/membership-hiring`; in an exchange, the fact comes from `pt:capability/member-exchange`, which `precedes` this capability, and the receiver is the Membership & hiring of the team the member joins. Still open: the receiving role; where the fact of a move to the Management Team comes from; and whether a Technical Team member may move into the Management Team at all, which is for The Board (A9). If The Board says no, the Management-receiver cells are removed.
6. A selection withdrawn, or a member who leaves, before the hand-over (entry, open question 7); `tech.withdrawn.selection-withdrawn-before-hand-over` is named with no rule behind it.
7. *Partly closed (Team Management 6):* the adjustment of the Technical Team's membership requires the hand-over, so the hand-over comes first. Where the agreement of the move date falls is still open (entry, open question 8).
8. Which role is accountable: the Mentor (graph) or the Talent pathway steward (the journeys' stage roles) (entry, open question 4).
9. The Business Support side: its member selection does not mention Technical Team members and its context map does not mirror the availability row (entry, open question 9).
