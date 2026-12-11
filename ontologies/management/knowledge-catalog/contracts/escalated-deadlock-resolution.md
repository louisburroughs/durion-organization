---
id: mgmt:catalog/contract/escalated-deadlock-resolution
status: draft
steward: TBD
version: 0.1.0
supersedes:
contract_kind: capability
capability: mgmt:capability/escalated-deadlock-resolution
graph_nodes: [mgmt:capability/escalated-deadlock-resolution]
sources:
  - ontologies/management/domain-models/decisions-steward-survey.md (Strategy & Governance other 18)
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Service Management 6, Team Management 6)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Management 10, Management other 18)
  - mgmt:catalog/capability/escalated-deadlock-resolution
  - mgmt:catalog/specification/escalated-deadlock-resolution
  - mgmt:catalog/policy/escalated-deadlocks-resolved-in-governance
  - mgmt:catalog/policy/code-of-conduct-and-conflict-of-interest-rule-set-in-governance
  - mgmt:catalog/contract/common-consensus-decision-making
  - bss:catalog/policy/coaching-content-stays-behind-confidentiality-wall
  - pt:catalog/invariant/consensus-not-voting
  - ontologies/management/domain-models/domain-map.md
  - ontologies/management/domain-models/context-map.md
  - ontologies/management/domain-models/journey-map.md
  - ontologies/business-support/domain-models/domain-map.md
  - ontologies/management/domain-models/decisions-steward-survey.md (Strategy & Governance 3)
  - ontologies/management/domain-models/decisions-steward-survey.md (Strategy & Governance 6)
  - ontologies/management/domain-models/decisions-steward-survey.md (Strategy & Governance 7)
  - ontologies/management/domain-models/decisions-steward-survey.md (Strategy & Governance 17)
  - ontologies/management/domain-models/reviews/survey-knock-on/conflicts/OUTCOME.md (conflict 3)
  - ontologies/management/domain-models/reviews/survey-knock-on/conflicts/OUTCOME.md (conflict 4)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (tech-066)
  - ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (pt2-039)
  - ontologies/management/domain-models/decisions-steward-survey.md (Team Management 9, Team Management 10)
  - ontologies/management/domain-models/reviews/open-register-2/CONFIRMATIONS.md (16)
  - ontologies/management/domain-models/reviews/open-register-2/confirm-apply/BOARD-ANSWERS.md (C-02, C-07)
  - ontologies/management/domain-models/reviews/open-register-2/confirm-apply/ROUND-2-OUTCOME.md (Q-030, Q-086, Q-087)
  - ontologies/management/domain-models/reviews/open-register-3/REVISIT.md (E-0 to E-3)
  - ontologies/management/domain-models/reviews/open-register-3/CONFIRMATIONS-3.md (K-03, K-04, K-07)
  - ontologies/management/domain-models/reviews/open-register-3/FINAL-SET.md (P-17, P-40, R-20)
---

# Escalated deadlock resolution: capability contract

Promises a team that a decision it escalated because it could not reach consensus, after Business Support's facilitation has failed, is decided in Governance by the Management Team's consensus and the decision returned to it, binding the team only on a decision that belongs to the team, and on a hiring decision being input that sends the matter back to the team (The Board, E-0, E-2 and K-03, 10 December 2026); that only the steps already taken are learned from Business Support and never the content of coaching; that the team is told if the Management Team stalls; and that The Board weighs in only when the Management Team cannot reach consensus, with the referral recorded by the Management Team's Consensus facilitator (E-0, E-3, K-07). The grouping of inputs and outputs is *Proposed*; the facts come from the cited sources.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The escalated decision | That a team could not reach consensus on a decision, and what the decision is, sent by the team's Consensus facilitator (E-3). Open: what else it may hold (entry, open question 3) | Consensus decisions & escalation of the Product Team (every Product Team and the Durion Product Team), the Business Support Team or the Technical Team (E-1) | depends on the matter; held in the team's own records | always |
| The steps already taken | Which earlier steps have been taken (direct discussion, renegotiation, conflict coaching), never the content of coaching; Business Support reports the steps it took part in, with the content-free fact of its suitability check (team, date and result, which may be "not the applicable step"; no person, content or reasons; kept only by Coaching & Advice and shown on escalation only, conflict 3), and the team supplies the steps Business Support never saw (Strategy & Governance 7, other 17) | Consensus facilitation & escalation support (Business Support Team), asked by this capability; the escalating team | no | always |
| That consensus facilitation has been tried | That Business Support's consensus facilitation was tried and consensus is still not reached; the only step Business Support requires or reports as required (conflict 4). Governance asks the team about direct discussion and records the answer as information; Business Support does not verify it | Consensus facilitation & escalation support (Business Support Team); the escalating team (direct discussion) | no | facilitation always (Strategy & Governance 7); direct discussion never required |
| The outcome of the check for conflicts of interest | That the Management Team applied the conflict-of-interest check, and whether a CEO or CTO is party and steps aside. Open: what the rule requires of anyone else with a stake (entry, open question 4) | Consensus decisions & escalation (Management Team; `mgmt:capability/decision-conflict-handling`) | yes; held in Consensus decisions & escalation (Management Team) | always (Strategy & Governance 3) |
| The Board's answer on a team's matter the Management Team could not agree | What The Board answered on a team's escalated matter on which the Management Team could not reach consensus, referred from the Management side (guarantees 13 and 15; E-0, E-3) | Governance (`mgmt:capability/board-reporting`, operation `record-board-decision`) | depends on the matter | when The Board has answered |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The outcome, returned to the team | One of two kinds. (a) The Management Team's decision: it binds the team only on a decision that belongs to the team, after the team and facilitation both failed; on a hiring decision it is input and the matter goes back to the team, which must still reach consensus (The Board, E-2 and K-03). (b) Where the Management Team could not reach consensus, The Board's answer, referred from the Management side: it binds the team, except on a hiring decision, where it is direction (C-02, C-32, as E-2 keeps them). The team's Consensus facilitator records either as the outcome it received, apart from the team's own consensus (E-3) | Consensus decisions & escalation of the team that escalated, on the row that carried the matter out, made two-way (the Management Team's decision back; the cartographer redraws these rows under E-0 to E-3) | depends on the matter |
| Notice that the matter has stalled | That the Management Team could not agree and its own-deadlock route applies, and, where it still cannot agree, that the matter has been referred to The Board | Consensus decisions & escalation of the team that escalated. No context-map row carries it (open question 1) | no |
| The referral of a team's matter to The Board | That the Management Team could not reach consensus on a team's escalated matter, the matter and the steps already taken, for The Board (E-0, E-3: recorded on the Management side) | Governance (`mgmt:capability/board-reporting`, operation `propose-board-pack`); the Management Team's Consensus facilitator records the referral (K-07; open question 7) | depends on the matter |
| The resolution, for recording | That the escalated decision was resolved and what the outcome is | Governance (record against the operating rules); Consensus decisions & escalation (Management Team; `mgmt:capability/team-decision-recording`) | depends on the matter |

## Preconditions

1. A member of a team has escalated a decision the team could not reach by consensus; any member may escalate once facilitation has failed, and a service complaint between teams comes the same way ("A decision a team escalated is resolved and the outcome returns to the team"; "Any member may escalate once facilitation has failed"; "A service complaint between teams uses the same route"; made true by `pt:capability/deadlock-escalation`, `bss:capability/escalation-to-management-team` or `tech:capability/escalation-to-management`).
2. The Management Team has asked Business Support and learned which steps have already been taken ("Only the steps already taken are learned, never the content of coaching"; policy, point 2; made true by `bss:capability/escalation-process-history`).
3. Business Support's consensus facilitation has been tried and consensus is still not reached ("A matter is taken up only after consensus facilitation"; policy, point 3; Strategy & Governance 7; conflict 4). There is no further test of being stuck: the team's own statement that facilitation brought no consensus is enough, and Business Support checks only that facilitation took place (The Board, P-17). Direct discussion is not a precondition ("Direct discussion is asked about and never blocks an escalation").
4. The Management Team has applied the conflict-of-interest check before it decides ("The conflict-of-interest check comes before the resolution"; Strategy & Governance 3).

## Guarantees

1. An escalated decision that meets the preconditions is decided in Governance by the Management Team's consensus and the outcome is returned to the team that escalated it ("A decision a team escalated is resolved and the outcome returns to the team"; "The Management Team's decision binds the team"; E-0; K-03 limits the binding to a decision that belongs to the team after facilitation failed).
2. Only the steps already taken are learned from Business Support; the content of coaching is never asked for, received or used in the resolution ("Only the steps already taken are learned, never the content of coaching"; "The steps Business Support never saw come from the team").
3. A matter is not taken up before consensus facilitation has been tried; it stays undecided in the team ("A matter is taken up only after consensus facilitation"). No escalation is blocked or delayed for want of direct discussion ("Direct discussion is asked about and never blocks an escalation").
3a. Only Coaching & Advice keeps the fact of a suitability check; it reaches Governance on escalation only, with no person, content or reasons, and Governance keeps no copy ("Only Coaching & Advice keeps the fact of a suitability check, and it is shown on escalation only").
4. The Management Team's decision binds the team on a decision that belongs to it, after the team and Business Support's facilitation both failed; the team records it as the Management Team's decision, apart from its own consensus. On a hiring decision it is input and the matter goes back to the team: the team must reach consensus itself, and no vacancy is opened and nobody is handed over for employment on the outcome alone ("The Management Team's decision binds the team"; "The outcome of an escalated hiring decision is direction to the team"; The Board, E-2, 10 December 2026, superseding Strategy & Governance 6 where it made the outcome direction, binding only on a reserved matter; K-03 settles the limits).
5. A resolution is the Management Team's consensus; a summary of the steps already taken is never given or returned as the outcome ("A summary of the steps already taken is not a resolution").
6. Only a decision a team itself escalated is taken up: the capability is not an approval gate on a team's decisions (entry, Rules it depends on; context-map design rule). A reserved matter is referred, not handled as an escalated deadlock ("A reserved matter is referred, not escalated"); a matter that does not belong to a team is not decided this way (K-03).
7. A CEO or CTO who is party to the matter steps aside for the other ("A CEO or CTO who is party to the matter steps aside").
8. If the Management Team cannot agree, its own-deadlock route applies and the escalating team is told that the matter has stalled ("The Management Team cannot agree on the resolution"). The Board weighs in only when the Management Team cannot reach consensus; the referral is made and recorded on the Management side, never by the team (E-0, E-3; guarantee 13).
9. A risk treatment that the owning team and Enterprise risk have not agreed goes to Governance, which gives direction; a treatment that meets a legal obligation binds, and a risk above appetite is never accepted (Strategy & Governance other 18). Governance's direction returns the matter to the team, which then agrees the treatment by consensus; Governance imposes no treatment. If the team still does not treat a risk above appetite, the risk stays open and goes at once to Governance and the board (guarantee 7 of `risk-appetite-reporting`). The direction comes back on row 293 (Product Teams and Governance), widened "; direction on a risk treatment the team and Enterprise risk did not agree, returned to the team", mirror Product Team line 258 (Q-030 option A, confirmed by The Board in the second confirmation cycle).
10. A disagreement over a service agreement between Business Support and Shared services management is accepted; Governance gives a perspective and returns the matter to the two sides without deciding (Service Management 6, recorded in `ontologies/business-support/domain-models/decisions-steward-survey.md`).
11. A first TMLU escalated after facilitation is decided like any escalated matter (Team Management 6, Business Support, read with E-0 and E-2: the Management Team's decision binds under K-03: only after facilitation has failed, and not on a hiring decision). The earlier wording, "gets a new perspective and is returned to the team", is listed as a collision for The Board's confirmation.
12. An escalation about an unfulfilled commitment is sent back without a TMLU review (Management 10 and other 18, Product Team).
13. A team never sends a dispute to The Board itself, and there is no second escalation from the team. Where the Management Team cannot reach consensus on a team's escalated matter, the matter is referred to The Board from the Management side and the referral is recorded there; Governance puts it to the board through Board reporting (`mgmt:operation/board-reporting/propose-board-pack`); the status quo stands meanwhile ("A team does not send a matter to The Board"; "The Board weighs in only when the Management Team cannot agree"; The Board, E-0 and E-3, 10 December 2026, superseding FINAL-SET tech-066, open register 2 pt2-039, confirmation 6 and the team-to-board half of Q-087).
15. The Board's answer on such a matter comes back through Governance: Board reporting brings it in, and this capability returns it to the team on the row that already carries the Management Team's decision back to that team. It binds the team; the team's Consensus facilitator records it as The Board's answer, kept apart from the team's own consensus, and never as "what the team decided" ("The Board's answer comes back through Governance and binds the team"; C-02; Q-086 option B; E-3). On a hiring decision The Board's answer is direction and does not bind: the team must still reach consensus itself, and nobody is handed over on The Board's answer alone (C-32, kept by E-2).
14. Anyone may raise a personal stake of someone who would take part in the resolution; that person declares it and stands aside, and the handling is judged and recorded only if the stake is disputed. A disputed stake goes to Governance's intake under Governance's conflict-of-interest rule, or, where it is the stake of someone working in Governance, to complaint intake in Employment & separation; a CEO or CTO who is party steps aside for the other (guarantee 7) (Team Management 10; Team Management 9 as amended; Confirmation 16 of the second open register). Standing aside means the person may give facts when asked, then leaves the discussion and takes no part in the consensus, and the record notes in one line that and why they stood aside (The Board, P-40, 10 December 2026).

## Error behaviour

All `mgmt` codes below were new with this contract, except `mgmt.not-permitted.matter-reserved-outside-team`, which exists; `mgmt.not-ready.escalation-conflict-of-interest-check-not-applied` is new with the decisions of 7 December 2026. No longer used, and retired under Confirmation 16 of the second open register (10 December 2026): `mgmt.undecided.escalation-outcome-for-other-matters` and `mgmt.undecided.escalated-deadlock-resolving-authority` (Strategy & Governance 6 settles both); `mgmt.undecided.persistent-deadlock-criteria` (Strategy & Governance 7: any member may escalate once facilitation has failed, so failed facilitation is the whole criterion, and its absence is `mgmt.not-ready.consensus-facilitation-not-tried`); `mgmt.undecided.conflict-of-interest-in-escalated-resolution` (Team Management 10 and Team Management 9 as amended: guarantee 14; its retirement confirmed by The Board in the second confirmation cycle, C-07).

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| A resolution or an outcome is asked for and no team has escalated the decision | `mgmt.not-found.no-escalated-decision` | Nothing is resolved or returned (guarantee 6) | Check which decision is meant; the team escalates it if it so judges |
| A resolution is to be given and the steps already taken have not been learned from Business Support | `mgmt.not-ready.steps-already-taken-not-learned` | Nothing is resolved | Talk with Business Support first (Consensus facilitation & escalation support) |
| A matter is brought and Business Support's consensus facilitation has not been tried | `mgmt.not-ready.consensus-facilitation-not-tried` | The matter is not taken up and stays undecided in the team. Direct discussion not held is never a reason for this code (conflict 4) | The team asks Business Support for consensus facilitation first |
| A resolution is to be given and the conflict-of-interest check has not been applied | `mgmt.not-ready.escalation-conflict-of-interest-check-not-applied` | Nothing is resolved (precondition 4) | Apply the check in Consensus decisions & escalation (Management Team) first |
| A reserved matter is brought as an escalated deadlock | `mgmt.not-permitted.matter-reserved-outside-team` | It is not handled as an escalated deadlock (guarantee 6) | Refer it to the Management Team as a reserved matter |
| The content of coaching is asked for, offered or to be used in the resolution | `mgmt.not-permitted.coaching-content-in-escalation` | The content is not received, recorded or used (guarantee 2) | Carry on with the steps already taken only |
| An outcome is to be recorded or returned that the Management Team has not reached by consensus | `mgmt.not-permitted.resolution-not-given-by-accountable-role` | Nothing is returned to the team as a resolution (guarantee 5) | Put the escalated decision to the Management Team's consensus |
| The outcome of an escalated hiring decision is to be recorded or used as the team's decision (meaning narrowed to hiring decisions by E-2: any other outcome binds) | `mgmt.declined.escalation-outcome-not-the-teams-decision` | Nothing stands as the team's decision; no vacancy is opened and nobody is handed over | The team takes the direction back to its own consensus decision |
| A team, rather than the Management Team, refers a matter to The Board | `mgmt.not-permitted.board-referral-from-team` (*new*) | Nothing is put to The Board; the matter stays with the Management Team's decision, or, where none has been given, with this capability (guarantee 13; E-0) | The team's Consensus facilitator sends the matter to the Management Team, or records the Management Team's decision already given |
| The team reaches consensus itself, or the matter falls away, after it has been escalated | `mgmt.withdrawn.escalated-decision-resolved-in-team` | Open; the handling is not recorded | Open (entry, open question 5) |

## Rules enforced

- `mgmt:catalog/policy/escalated-deadlocks-resolved-in-governance`: guarantee 1 (point 1), precondition 2 and guarantee 2 (point 2), precondition 3 and guarantee 3 (point 3), guarantee 4 (point 4).
- `bss:catalog/policy/coaching-content-stays-behind-confidentiality-wall`: guarantee 2 and the error on coaching content.
- `pt:catalog/invariant/consensus-not-voting` (as far as the sources extend it to every team): guarantee 4, the team's own decision stays its own consensus; the Management Team's binding decision is recorded apart from it (E-2, E-3).
- `mgmt:catalog/policy/code-of-conduct-and-conflict-of-interest-rule-set-in-governance`: the input on conflicts of interest; no guarantee can be written until the rule's content is recorded.
- Guarantee 5 rests on the graph's mode and mode reason, which are candidates.

## Related capabilities

Edges to capabilities of `mgmt:journey/escalated-deadlock-resolution` only.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| Deadlock escalation (`pt:capability/deadlock-escalation`) | triggers | Escalated deadlock resolution | Precondition 1: a Product Team's escalation starts the resolution (context map, Product Teams and Governance, "escalated deadlocks in") |
| Escalation to Management Team (`bss:capability/escalation-to-management-team`) | triggers | Escalated deadlock resolution | Precondition 1: the Business Support Team's escalation starts the resolution (context map row, own hiring decisions escalated; Business Support domain map, "Unresolved issues go to the Management Team") |
| Escalation to Management (`tech:capability/escalation-to-management`) | triggers | Escalated deadlock resolution | Precondition 1: the Technical Team's escalation starts the resolution (context map row, own hiring decisions escalated; `tech:catalog/contract/escalation-to-management`, guarantee 1) |
| Escalated deadlock resolution | requires | Escalation process history (`bss:capability/escalation-process-history`) | Precondition 2: the Management Team talks with Business Support first to learn the steps already taken (Business Support domain map, Decisions from review; context map, Business Support Team to Governance) |
| Escalated deadlock resolution | requires | Decision conflict handling (`mgmt:capability/decision-conflict-handling`) | Precondition 4: the conflict-of-interest check is applied before the resolution (Strategy & Governance 3); replaces the earlier "precedes" |
| Escalated deadlock resolution | precedes | Own-deadlock handling (`mgmt:capability/own-deadlock-handling`) | Guarantee 8: only when the Management Team cannot agree (Strategy & Governance 6) |
| Escalated deadlock resolution | precedes | Team decision recording (`mgmt:capability/team-decision-recording`) | Stage 6 before stage 7: the resolution is recorded after it is given |
| Escalated deadlock resolution | precedes | Team decision record (`pt:capability/team-decision-record`) | Stage 6 before stage 7: the team records what was returned to it. Mere order; for a hiring decision the outcome is not the team's decision (guarantee 4) |
| Board reporting (`mgmt:capability/board-reporting`) | precedes | Escalated deadlock resolution | Only for The Board's answer on a team's matter the Management Team could not reach consensus on: the answer comes in through Board reporting before `hand-over-outcome` returns it (guarantee 15; mgmt3-026, condition reworded under E-0 and E-3). Same subdomain; listed for the graph |

Already in the graph: `bss:capability/consensus-facilitation` precedes this capability. The resolution is the Management Team's consensus (Strategy & Governance 6); the edge to the Management Team's Consensus decision-making (stage 6) is reported in the survey knock-on notes.

## Links

- Capability entry: [`../capabilities/escalated-deadlock-resolution.md`](../capabilities/escalated-deadlock-resolution.md)
- Specification: [`../specifications/escalated-deadlock-resolution.feature`](../specifications/escalated-deadlock-resolution.feature)
- Rules: [`../policies/escalated-deadlocks-resolved-in-governance.md`](../policies/escalated-deadlocks-resolved-in-governance.md), [`../policies/code-of-conduct-and-conflict-of-interest-rule-set-in-governance.md`](../policies/code-of-conduct-and-conflict-of-interest-rule-set-in-governance.md), [Coaching content stays behind the confidentiality wall](../../../business-support/knowledge-catalog/policies/coaching-content-stays-behind-confidentiality-wall.md), [Consensus, not voting](../../../product-team/knowledge-catalog/invariants/consensus-not-voting.md)
- Decisions: Management domain map, Decisions from review (5 December 2026): "When a team other than a Product Team cannot reach consensus on a hiring decision ..., where does it go?" and "When a hiring decision has gone through consensus facilitation and escalation, does the outcome count as the team's own decision?". Business Support domain map, Decisions from review, "What is shared on escalation?".
- Cross-domain contracts it relies on: [`consensus-decisions-escalation-to-governance-hiring-decisions-escalated`](../../../technical/knowledge-catalog/contracts/consensus-decisions-escalation-to-governance-hiring-decisions-escalated.md) (Technical Team, draft; the escalating side owns what is exposed). None written from this side: Governance exposes only the outcome, and no context-map row carries it back (open question 1).

## Open questions

1. The outcome goes back on the row that carried the matter out, made two-way (the Management Team's decision, or The Board's answer where the Management Team could not agree). The cartographer redraws each team's escalation rows under E-0 to E-3 (team's Consensus decisions & escalation to Business Support's mediation, then to the Management Team for a decision). No cross-domain contract is written for the outcome from this side; the receiving operations are the teams' (`pt:operation/deadlock-escalation/record-escalation-outcome`, `bss:operation/consensus-decision-making/record-consensus-outcome`; on the Technical side `tech:operation/escalation-to-management/record-board-answer` is to be replaced by an operation that records the Management Team's decision, E-3, the Technical Team's to change).
2. No context-map row carries the escalation of a Business Support or Technical Team matter that is not a hiring decision; precondition 1 rests on those teams' domain maps for such matters.
3. Settled: the resolution is the Management Team's consensus (Strategy & Governance 6), and it binds the team only on a decision that belongs to it, not on hiring, where it is input (The Board, E-2 and K-03, 10 December 2026, superseding "direction, binding only on a reserved matter"). The notice that a matter has stalled has no context-map row either.
4. The Technical Team's contract uses `tech.*` codes for the same conditions on the team's side (facilitation not tried, outcome not the team's decision, resolved in the team); whether one shared code should serve both sides is for the error scheme.
5. The first half of guarantee 6 (not an approval gate) has no scenario.
6. Whether the steps already taken reach Governance from Business Support directly or with the team's escalation as well: the Technical Team's contract lists them as an input of the team's escalation too.
7. Settled in part (K-07): the role that records the referral of a team's matter to The Board is the Management Team's Consensus facilitator (`mgmt:role/management-consensus-facilitator`). Still open: which Management capability holds the operation (this capability, Board reporting or Own-deadlock handling; no operation exists for a team's matter, and `hand-over-matter-to-board` of Own-deadlock handling is for the Management Team's own matters), and whether the CEO-or-CTO step of the own-deadlock route comes before The Board for a team's matter.
8. Settled (K-04): on a hiring decision still without consensus after the Management Team's input, no vacancy is opened and nobody is handed over until the team agrees; the team may withdraw the need.
