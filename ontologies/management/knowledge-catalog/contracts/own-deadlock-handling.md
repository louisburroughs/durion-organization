---
id: mgmt:catalog/contract/own-deadlock-handling
status: accepted
steward: mgmt:role/management-consensus-facilitator
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: mgmt:capability/own-deadlock-handling
graph_nodes: [mgmt:capability/own-deadlock-handling]
sources:
  - mgmt:catalog/capability/own-deadlock-handling
  - mgmt:catalog/specification/own-deadlock-handling
  - mgmt:catalog/contract/common-consensus-decision-making
  - ontologies/management/domain-models/domain-map.md
  - ontologies/management/domain-models/context-map.md
  - ontologies/management/domain-models/journey-map.md
  - ontologies/business-support/domain-models/domain-map.md
  - ontologies/management/domain-models/decisions-steward-survey.md (Team Management 2)
  - ontologies/management/domain-models/decisions-steward-survey.md (Strategy & Governance 6)
  - ontologies/management/domain-models/reviews/survey-knock-on/conflicts/OUTCOME.md (conflict 8)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (mgmt-085)
  - ontologies/management/domain-models/reviews/open-register/register-management.md (mgmt-037)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (mgmt-038)
  - ontologies/management/domain-models/decisions-steward-survey.md (Strategy & Governance 7)
  - ontologies/management/domain-models/reviews/open-register-2/CONFIRMATIONS.md (point 16)
  - ontologies/management/domain-models/reviews/open-register-3/FINAL-SET.md (P-28, E-0 to E-3)
  - ontologies/management/domain-models/reviews/open-register-4/FINAL-SET.md (mgmt4-035, bss4-042, bss4-059, C1)
  - ontologies/management/domain-models/reviews/open-register-5/FINAL-SET.md (mgmt5-021, mgmt5-022, mgmt5-038, bss5-060)
  - ontologies/management/domain-models/reviews/open-register-5/BOARD-ANSWERS.md (C-01)
  - ontologies/management/domain-models/reviews/open-register-5/CONFIRMATIONS-5.md (L-29, L-29a)
  - bss:catalog/contract/consensus-facilitation-escalation-support-to-mgmt-consensus-decisions-escalation-deadlock-coaching
---

# Own-deadlock handling: capability contract

Promises the Management Team's members, and whoever waits on one of the team's own decisions, that a matter the team cannot decide by consensus follows one route: Business Support's coaching first, then the CEO or the CTO; that the answer settles the matter or is direction according to the matter's subject (Decisions from review, 7 December 2026); and that the route never passes for the team's consensus where a recorded decision says it does not. Which subject a matter falls under follows the classification The Board settled on 9 December 2026 (guarantees 13 and 14); there is no weight test: every matter coaching did not resolve may be referred (The Board, P-28, 10 December 2026; guarantee 4). The grouping of inputs and outputs is *Proposed*.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The matter without consensus | A question before the Management Team for its own collective decision, on which it has not reached consensus | Consensus decisions & escalation (Consensus decision-making) | depends on the matter; yes for a selection (the candidates), held in Membership & hiring | always |
| That the team has not reached consensus | That consensus was sought by direct discussion and not reached; it is then a deadlock to take to coaching (guarantee 16; The Board, C-01, 11 December 2026) | Consensus decisions & escalation; Management Team consensus facilitator | yes (that members disagree); held in Consensus decisions & escalation | always |
| The outcome of coaching | That the team reached consensus after coaching, or that coaching has not resolved the matter. Never the content of coaching. It is the Management Team's own statement; Business Support is not a source (fourth open register C1, bss4-042) | The Management Team's members, recorded by the Management Team consensus facilitator | no | before a referral |
| That the help has ended | Event `bss:event/consensus-facilitation/help-ended`: the request reference and the fact that help has ended; it closes the team's record of the request, says nothing about the outcome, and is never a precondition of the team's decision | Consensus facilitation & escalation support, Business Support Team (context-map row "Coaching through the Management Team's own deadlocks"; cross-domain contract `bss:catalog/contract/consensus-facilitation-escalation-support-to-mgmt-consensus-decisions-escalation-deadlock-coaching`) | no | when Business Support's help has ended |
| The steps already taken | Which steps were taken before the referral (the process history), given on request to the Management Team consensus facilitator for the referral to the CEO or the CTO, not to Governance (the request is sent by `request-steps-already-taken`; fifth open register mgmt5-038); a decider who was coached as a member gets the same history as anyone else (fourth open register bss4-042, points 1 and 3) | Consensus facilitation & escalation support, Business Support Team (event `bss:event/escalation-process-history/steps-already-taken`, same row and contract) | no | at the referral |
| Whose matter | Whether a referral to the board of directors, or the board's answer, concerns the Management Team's own matter or a team's escalated matter (with the escalating team and the escalated-deadlock record) | Management Team consensus facilitator (fourth open register mgmt4-035 A) | no | at a referral to the board and at its answer |
| The CEO's or the CTO's decision | What was answered on the deadlock | Chief executive officer (strategy and product direction), Chief technology officer (technical matters), both (reserved matters); on people and hiring, finance and sales, direction from either, except on opening a vacancy, where the answer binds (L-29a) (Decisions from review, 7 December 2026). The subject follows the recorded classification (mgmt-085; guarantee 13) | depends on the matter | when the matter was referred |
| The board's answer | What Durion's board of directors (the board) answered on a matter still without consensus after direction: binding, or direction on a hiring decision (guarantee 17) | The board of directors (D-02 says "the board"; two-boards rule, The Board, 11 December 2026), over the context-map row Board of directors & advisors -> Consensus decisions & escalation (E-1) | depends on the matter | when the matter was referred to the board |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The matter brought for coaching | That the Management Team has a deadlock and asks to be coached through it | Consensus facilitation & escalation support, Business Support Team (same row) | depends on the matter |
| The request for the steps already taken | The matter's reference and the request for its process history, before the referral to the CEO or the CTO; never coaching content (event `mgmt:event/own-deadlock-handling/steps-already-taken-requested`; fifth open register mgmt5-038, bss5-021) | Consensus facilitation & escalation support, Business Support Team (same row; taken up by Business Support's `issue-steps-already-taken`) | no |
| The referral | The matter and the steps already taken, never coaching content | Chief executive officer or Chief technology officer, by the matter's subject; both for a reserved matter. After direction without consensus, the board of directors (guarantee 17; recorded on the Management side, E-3) | depends on the matter |
| The outcome of the deadlock | That the team resolved the matter by consensus after coaching; or the CEO's or the CTO's answer that settles it (strategy and product direction; technical matters; a reserved matter, both); or, on people and hiring, finance and sales, the direction returned to the team | Consensus decisions & escalation (Consensus decision-making); Project management (Team work planning) | depends on the matter |
| The board's answer, given on the Management Team's referral | On a team's escalated matter only: the board's answer, passed to `mgmt:operation/escalated-deadlock-resolution/hand-over-outcome`, which returns it to the team; never sent to the team directly (guarantee 18) | Governance (Escalated deadlock resolution) | depends on the matter |

## Preconditions

1. The matter is one of the Management Team's own collective decisions (specification, every scenario; entry, Where it sits). A matter another team escalated is not handled here ("Another team's deadlock is not handled as the Management Team's own"), except that the Management Team's own consensus on resolving it, when that fails, is handled here ("The Management Team cannot agree on an escalated deadlock"; steward survey decision, Strategy & Governance 6).
2. The team has sought consensus on the matter and has not reached it ("A deadlock goes first to Business Support for coaching"; `mgmt:journey/mgmt-own-deadlock`, stage 1; made true by `mgmt:capability/consensus-decision-making`).
3. For a referral to the CEO or the CTO: the matter has been taken to Business Support for coaching and the coaching has not resolved it ("A matter coaching has not resolved goes to the CEO or the CTO to decide"; Management domain map, Decisions from review, "How are the Management Team's own deadlocks resolved?").

## Guarantees

1. A deadlocked matter is taken first to Business Support for coaching through it; it does not go to the CEO or the CTO before that ("A deadlock goes first to Business Support for coaching"; Management domain map, Decisions from review).
2. No vote or tie-breaker inside the team settles a deadlocked matter (same scenario; `pt:catalog/invariant/consensus-not-voting`, extended to the Management Team by its domain map).
3. Where the team reaches consensus after coaching, the matter is a decision of the team and is not referred ("The team resolves the matter itself after coaching").
4. Where coaching has not resolved the matter, it goes to the CEO or the CTO to decide ("A matter coaching has not resolved goes to the CEO or the CTO to decide"; Management domain map). There is no weight test: every matter coaching did not resolve may be referred; weight only decides who answers, and a reserved matter needs both the CEO and the CTO (third open register, P-28 (mgmt3-072), The Board, 10 December 2026; guarantee 11).
5. The referral carries the steps already taken and no content of the coaching (same scenario; `mgmt:journey/mgmt-own-deadlock`, stage 3; Business Support domain map, Consensus facilitation & escalation support).
6. For a hiring decision (the choice of a candidate for a vacancy that already exists), what the CEO or the CTO decides is direction to the team, not the team's decision: no candidate is selected until the team itself reaches consensus ("On a hiring decision the CEO's or the CTO's decision is direction to the team"; decision of 5 December 2026; common consensus contract, guarantee 8). On opening a vacancy the answer binds: the CEO's or the CTO's answer, or the board's where the matter reaches it, binds the team (The Board, L-29a, 11 December 2026). Without the team's consensus or that binding answer, no vacancy is opened (L-29). The decision of 5 December 2026 had treated opening a vacancy as direction too; L-29a replaces that for opening a vacancy.
7. A deadlock another team escalated is never handled as the Management Team's own; it is resolved in Governance by the Management Team's consensus ("Another team's deadlock is not handled as the Management Team's own"; Management context map, "escalated deadlocks in"; steward survey decision, Strategy & Governance 6). Only when the Management Team cannot agree on it is it referred from here, straight to the board of directors with no CEO or CTO step: that step belongs only to the Management Team's own matters (The Board, E-0 and E-1, 10 December 2026; K-07; fifth open register mgmt5-022). The escalating team is told that the matter has stalled by Governance's `send-stall-notice` (fifth open register mgmt5-006, pt5-042).
8. *Proposed.* A person does every step; no AI agent recognizes a deadlock, refers a matter or decides it (entry, How it is done; no scenario). Rests on the capability's candidate mode, which is not agreed.
9. On strategy and product direction the CEO's answer settles the matter, and on technical matters the CTO's answer settles it; the team does not have to reach consensus on it again ("On strategy or technical matters the executive's answer settles the matter"; Decisions from review, 7 December 2026).
10. On people and hiring, finance and sales the CEO's or the CTO's answer is direction to the team; the matter is settled only when the team itself reaches consensus ("On people and hiring, finance or sales the answer is direction to the team"; same decision; guarantee 6 is its hiring case).
11. A reserved matter is not settled by the answer of only one of the CEO and the CTO, and no tie-breaker settles it ("A reserved matter needs both the CEO and the CTO"; same decision).
12. Retired (approval round 5c, The Board, 15 December 2026): mgmt5-022 and K-03 leave no CEO or CTO step on a team's escalated matter.
13. A matter is classified by the recorded subjects (open register mgmt-085, 9 December 2026): technical matters are Standards and Shared services management where the matter is technical, plus the Technical Team's standards proposals (CTO settles); strategy and product direction (CEO settles); people and hiring (direction only); the reserved debt, equity and sale of the company (both, no tie-breaker); finance and sales, including a team's pricing or contract above the limit (direction only). Governance keeps the classification on the executive decision list and the board approves a change to it.
14. A matter that fits no subject, or two (Governance's own operating rules, Risk & Compliance outside an emergency, Workplace technology, Procurement), is direction only, and is never settled by a tie-break inside the team.
15. *Proposed.* A reserved matter on which the CEO and the CTO do not agree is not settled, and nothing breaks the tie ("Both executives disagree on a reserved matter"; open register mgmt-037).
16. Direct discussion and the team's attempt at consensus come first, then Business Support's coaching; once coaching has failed, any member may refer the matter, and no other test of a "persistent" deadlock applies (steward survey decision, Strategy & Governance 7, applied to the Management Team's own route; second open register, Confirmation 16). A matter on Governance's executive decision list, or a reserved matter, is referred as the list says and is not escalated (same decision; Team Management 13).
17. On the team's own matter, if the team still cannot reach consensus after direction, the matter goes to the board of directors (the board), whose answer binds the team, except on a hiring decision, where the board's answer is direction only and the team must still reach consensus (D-02 and C-02, 10 December 2026; C-32). Opening a vacancy and the hiring decision are two separate decisions, each blocked by its own lack of consensus (The Board, L-29, 11 December 2026). Without consensus on opening a vacancy, no vacancy is opened. A hiring decision is the choice of a candidate for a vacancy that already exists; without consensus on it, no candidate is selected or handed over. On opening a vacancy the answer binds: the CEO's or the CTO's answer, or the board's where the matter reaches it, binds the team (The Board, L-29a, 11 December 2026). On a hiring decision still without consensus after the board's direction (or the CEO's or the CTO's direction), the matter stays with the Management Team until the team agrees; the team may withdraw the need; there is no further step (fifth open register mgmt5-021, option B; L-29). The referral to the board and the board's answer are recorded on the Management side, in Consensus decisions & escalation (The Board, E-1 and E-3, 10 December 2026: the Management Team's own disagreements keep the path coaching, then the CEO or the CTO, then the board; referrals to the board are recorded on the Management side).
18. Every referral to the board of directors on the Management side is recorded here, by the same two operations, whether the matter is the Management Team's own or a team's escalated matter on which the Management Team could not reach consensus (K-07); the record says whose matter it is. On a team's matter, the board's answer is passed to Escalated deadlock resolution's hand-over-outcome, which returns it to the team on the existing row that carries the Management Team's decision back (as `board-answer-returned`; fifth open register pt5-042); it is recorded as "The board's answer, given on the Management Team's referral", binds the team on a decision that belongs to it, and on a hiring decision is input (fourth open register mgmt4-035 A and bss4-059; K-03, K-04). No scenario.

It promises nothing about how the outcome is recorded (Team decision recording, open question 1).

## Error behaviour

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| A deadlock is raised on a matter the team has not yet tried to decide by consensus | `mgmt.not-ready.consensus-not-yet-sought` | Nothing is taken to coaching or referred | Bring the matter to the team's consensus decision first |
| A referral to the CEO or the CTO is asked for and the matter has not been taken to Business Support for coaching | `mgmt.not-ready.deadlock-not-yet-coached` | Nothing is referred | Take the matter to Business Support for coaching first |
| A referral is asked for and nothing says whether coaching has resolved the matter | `mgmt.not-ready.coaching-outcome-not-known` | Nothing is referred | Establish the outcome of the coaching with the team; once coaching has failed, any member may refer (guarantee 16) |
| A referral would carry content of the coaching | `mgmt.not-permitted.coaching-content-in-referral` | Nothing is referred | Refer with the steps already taken only |
| The matter is a deadlock another team escalated | `mgmt.not-permitted.deadlock-not-the-teams-own` | Nothing is handled here | Take it to Escalated deadlock resolution, in Governance |
| *Proposed.* On the team's own matter, the CEO or the CTO who would decide is among the members who disagree, or has a personal stake in the matter | `mgmt.undecided.deadlock-decider-party-to-matter` | Open. A team's escalated matter has no CEO or CTO step (guarantee 7; guarantee 12 retired) | Stops and raises the open question; a personal stake is Decision conflict handling's |
| *Proposed.* A matter returned as direction (people and hiring, finance or sales) and the team still cannot reach consensus | `mgmt.undecided.no-consensus-after-direction` | The matter is not settled; without consensus on a hiring decision (the choice of a candidate for a vacancy that already exists) no candidate is selected. Opening a vacancy is a separate decision on which the answer binds, so it does not raise this code (guarantees 6, 10 and 17; L-29, L-29a) | Takes it to the board of directors (guarantee 17); the referral and the board's answer are recorded on the Management side by the Management Team consensus facilitator (E-3, K-07). On any matter but a hiring decision the board's answer binds the team, opening a vacancy included (D-02, C-02; L-29a). On a hiring decision: keeps working towards consensus, or withdraws the need; no candidate is selected or handed over meanwhile (C-32; fifth open register mgmt5-021; L-29) |
| *Proposed.* A reserved matter has been answered by only one of the CEO and the CTO, or they do not agree | `mgmt.undecided.reserved-matter-executives-disagree` (new; defined in errors.md by the Management steward) | The matter is not settled (guarantees 11 and 15) | Stops and raises the open question (open question 6) |
| *Proposed.* Business Support cannot coach the team (for example no coach is free) | Open: no code is defined in a Business Support contract for the Management Team's deadlocks | Open | Open |

## Rules enforced

- No policy or invariant states the route. Guarantees 1, 3 and 4 rest on the decision "How are the Management Team's own deadlocks resolved?"; guarantee 6 on the decision of 5 December 2026; guarantees 9 to 11 on its refinement of 7 December 2026 (Management domain map, Decisions from review; steward survey Team Management 2).
- `pt:catalog/invariant/consensus-not-voting` (worded for a Product Team; extended to the Management Team by its domain map): guarantee 2.
- `mgmt:catalog/policy/hiring-within-corporate-procedures` (every team selects its own members): guarantee 6.

## Related capabilities

Edges to capabilities of `mgmt:journey/escalated-deadlock-resolution` only.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| Consensus decision-making (`mgmt:capability/consensus-decision-making`) | precedes | Own-deadlock handling | Precondition 2: the team has sought consensus and not reached it. Only when consensus fails, so `precedes` and not `requires` or `triggers` (as the common consensus contract treats Consensus facilitation for the other teams) |
| Escalated deadlock resolution (`mgmt:capability/escalated-deadlock-resolution`) | precedes | Own-deadlock handling | Same stage 6; `mgmt:journey/mgmt-own-deadlock` "comes from" escalated-deadlock-resolution when the Management Team's own consensus fails. Mere order, and only then. Rests on fifth open register mgmt5-022 and K-03 |
| Own-deadlock handling | precedes | Team decision recording (`mgmt:capability/team-decision-recording`) | Stage 6 before stage 7; in `mgmt:journey/mgmt-own-deadlock`, stage 4 before stage 5. Mere order: how a CEO or CTO outcome is recorded is open there. Team decision recording is kept and narrowed to the record, not folded (conflict 8, A), so the edge stays |

No edge to Decision conflict handling: it is in stage 5 here and in the same stage 4 of `mgmt:journey/mgmt-own-deadlock`, and no source orders the two.

## Links

- Capability entry: [`../capabilities/own-deadlock-handling.md`](../capabilities/own-deadlock-handling.md)
- Specification: [`../specifications/own-deadlock-handling.feature`](../specifications/own-deadlock-handling.feature)
- Rules: [`consensus-not-voting`](../../../product-team/knowledge-catalog/invariants/consensus-not-voting.md) (Product Team); [`../policies/hiring-within-corporate-procedures.md`](../policies/hiring-within-corporate-procedures.md)
- Decisions: Management domain map, Decisions from review: "How are the Management Team's own deadlocks resolved?"; "How do the executives fit a Management Team that decides by consensus?"; "When a hiring decision has gone through consensus facilitation and escalation, does the outcome count as the team's own decision?" (5 December 2026)
- Cross-domain contracts it relies on: [`consensus-facilitation-escalation-support-to-mgmt-consensus-decisions-escalation-deadlock-coaching`](../../../business-support/knowledge-catalog/contracts/consensus-facilitation-escalation-support-to-mgmt-consensus-decisions-escalation-deadlock-coaching.md) (Business Support; the coaching row, "help has ended" and, once its Exposed row is added, the steps already taken: bss4-042).

## Open questions

1. *Settled:* which matters fall under which subject (open register mgmt-085, 9 December 2026; guarantees 13 and 14), and which are weighty enough to refer: all of them, with no weight test; weight only decides who answers, and a reserved matter needs both the CEO and the CTO (third open register, P-28, mgmt3-072, The Board, 10 December 2026; guarantee 4). `mgmt.undecided.deadlock-decider-not-set` is no longer raised here.
2. *Settled (steward survey decision, Strategy & Governance 7; second open register, Confirmation 16):* a failed consensus after direct discussion is taken to coaching, and once coaching has failed any member may refer the matter (guarantee 16); `mgmt.undecided.persistent-deadlock-criteria` is no longer raised here.
3. *Settled (Decisions from review, 7 December 2026; steward survey Team Management 2):* guarantees 9 to 11.
4. *Partly settled (third open register bss3-042; fourth open register bss4-042 and C1):* Business Support's cross-domain contract carries the coaching row and "help has ended", which `record-coaching-outcome` consumes; the steps already taken come under the same contract to the Management Team consensus facilitator, which `request-executive-decision` consumes. Settled (fifth open register mgmt5-038, bss5-021): the request for the steps already taken is sent by `request-steps-already-taken`, from the Management Team consensus facilitator. The referral to the board and its answer are on the row Board of directors & advisors -> Consensus decisions & escalation (E-1). Still open: no row carries the referral to the CEO or the CTO, or Governance's operating rules.
5. *Settled (steward survey decision, Strategy & Governance 6):* the Management Team resolves another team's escalated deadlock by its own consensus, and when that fails the matter goes straight to the board of directors (guarantee 7; guarantee 12 retired in approval round 5c). Which role tells the escalating team that the matter has stalled is Governance's.
6. A deadlock on the team's own matter that the decider is party to is still open. A team that still cannot reach consensus after direction: settled on 10 December 2026 (The Board, D-02) and now written as guarantee 17; kept by The Board's escalation answers of the same day (E-1: the Management Team's own disagreements keep their path). *Settled (fifth open register mgmt5-021, option B):* on a hiring decision still without consensus after the board's direction (or the CEO's or the CTO's direction), the matter stays with the Management Team until the team agrees; the team may withdraw the need; no further step (guarantee 17). Opening a vacancy and the hiring decision are separate decisions, each blocked by its own lack of consensus: a hiring decision is the choice of a candidate for a vacancy that already exists, and without consensus on it no candidate is selected or handed over; without consensus on opening a vacancy no vacancy is opened, and there the CEO's or the CTO's answer, or the board's, binds the team (The Board, L-29 and L-29a, 11 December 2026). (A reserved matter on which the CEO and the CTO do not agree now has a code, guarantee 15.)
7. Guarantee 8 rests on a candidate mode.
8. Whether any law or corporate document bears on a deadlock among those who run the corporation (United States: Delaware; Canada would differ) is not in the RAG.
9. *Settled (fifth open register mgmt5-022; The Board, E-0 and E-1, 10 December 2026; Management domain map, open question 1, mgmt4-022):* a team's matter goes to Business Support facilitation, then the Management Team decides; the CEO or CTO step belongs only to the Management Team's own matters. Where the Management Team cannot reach consensus on a team's escalated matter, it refers it to the board of directors (guarantees 7 and 18; K-07). C27 is closed.
