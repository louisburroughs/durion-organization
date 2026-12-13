---
id: pt:catalog/contract/deadlock-escalation
status: draft
steward: TBD
version: 0.1.0
supersedes:
contract_kind: capability
capability: pt:capability/deadlock-escalation
graph_nodes: [pt:capability/deadlock-escalation]
sources:
  - pt:catalog/capability/deadlock-escalation
  - pt:catalog/specification/deadlock-escalation
  - pt:catalog/invariant/consensus-not-voting
  - pt:catalog/contract/consensus-decision-making
  - pt:catalog/contract/facilitation-and-mediation-requests
  - bss:catalog/policy/coaching-content-stays-behind-confidentiality-wall
  - bss:catalog/contract/escalation-readiness-guidance
  - tech:catalog/contract/escalation-to-management
  - ontologies/product-team/knowledge-graph/graph.yaml
  - ontologies/product-team/domain-models/domain-map.md
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/management/domain-models/domain-map.md
  - ontologies/management/domain-models/context-map.md
  - ontologies/management/domain-models/journey-map.md
  - ontologies/business-support/domain-models/domain-map.md
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Management 10)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (pt-073)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (tech-066)
  - ontologies/management/domain-models/decisions-steward-survey.md (Strategy & Governance 6)
  - ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (pt2-039)
  - ontologies/management/domain-models/decisions-steward-survey.md (Strategy & Governance 7)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Management 11)
  - ontologies/management/domain-models/reviews/open-register-2/CONFIRMATIONS.md (points 6, 15 and 16)
  - ontologies/management/domain-models/reviews/open-register-2/confirm-apply/ROUND-2-OUTCOME.md (Q-046, Q-086, Q-087)
  - ontologies/management/domain-models/reviews/open-register-2/confirm-apply/ROUND-3-OUTCOME.md (Q-049)
  - ontologies/management/domain-models/reviews/open-register-2/confirm-apply/BOARD-ANSWERS.md (C-02, C-06, C-31, C-32)
  - ontologies/management/domain-models/reviews/open-register-3/REVISIT.md (E-0 to E-3)
  - ontologies/management/domain-models/reviews/open-register-3/FINAL-SET.md (section 2; P-17; R-34, R-40, R-42)
  - ontologies/management/domain-models/reviews/open-register-4/FINAL-SET.md (pt4-038, bss4-059, C54)
  - ontologies/management/domain-models/reviews/open-register-4/BOARD-ANSWERS.md (P-09, P-34, P-35, R-12)
---

# Deadlock escalation: capability contract

Promises the team's members that an issue they cannot resolve by consensus is sent to the Management Team for a decision only on a member's decision to escalate once Business Support's consensus facilitation (a Coaching & Advice member outside the debate helps the team reach consensus; K-01) has failed, that every matter goes to consensus facilitation first, that nothing said in coaching goes with it, and that the Management Team's decision comes back and is recorded as the Management Team's: it binds the team only on a decision that belongs to the team, after the team and facilitation have both failed, and not on a hiring decision, where it is input and the matter goes back to the team, which must still reach consensus itself; if it still does not, no vacancy is opened, nobody is handed over and the team may withdraw the need; and it can never set a member's TMLU (The Board, K-03 to K-05, 10 December 2026, `CONFIRMATIONS-3.md`). The team never sends a matter to the board of directors; the board of directors weighs in only when the Management Team cannot reach consensus (The Board, E-0 to E-3, 10 December 2026, third open register `REVISIT.md`; they supersede tech-066, pt-116, pt2-039, Strategy & Governance 6 and 7 as far as they concern the outcome and the board, second-register confirmation 6, and C-02, C-06 item 2 and C-32 as far as they concern the board's answer binding a team). It also promises that an escalation holds the six items of P-35 and nothing more, that the team may withdraw an escalation once it reaches consensus itself, and that the board's answer, where the Management Team referred the matter, comes back on the same row and is recorded as such (The Board, P-35, 11 December 2026; fourth open register, pt4-038, bss4-059 and C54). It sits in **Consensus decisions & escalation** (Product Team, Management domain). `mgmt:journey/escalated-deadlock-resolution` uses it at stage 3. The grouping of inputs and outputs is *Proposed*; the facts come from the cited sources.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The unresolved issue | A matter the team must decide collectively and has not decided | Consensus decisions & escalation (`pt:capability/consensus-decision-making`, "No decision") | depends on the matter; held in the team's own records | always |
| A member's decision to escalate | That a member of the team has decided to escalate the issue; any member may, once consensus facilitation has failed, on the team's own statement, with no test of being stuck (Management decisions steward survey, Strategy & Governance 7; P-17) | A member of the team, recorded by the Consensus facilitator (`pt:role/consensus-facilitator`; no role is added for a member as such, R-34) | no | always |
| The steps already taken | Which steps the team has taken to resolve the issue (direct discussion, renegotiation, facilitation, conflict coaching), including that facilitation was held and has ended, with the date of the help-ended notice; never the content of coaching or facilitation (P-35 item 3) | Consensus decisions & escalation; assembled with AI assistance (graph mode reason) | no | always |
| The positions on the matter | The positions held in the team, without naming members unless a member asks to be named (P-35 item 4) | Consensus decisions & escalation | only where a member asks to be named | always |
| That consensus facilitation has been tried | That Business Support's consensus facilitation was tried on the matter and has ended, and consensus is still not reached. A deadlock counts as persistent once this holds and the team says so; there is no separate test (P-34, 11 December 2026) | Consensus facilitation & escalation support, Business Support Team, on the Product Team context-map row "Requests for consensus facilitation on any matter ...; facilitation, and notice that help has ended, back" (Consensus decisions & escalation, two-way) | no | always (Strategy & Governance 7; for a hiring decision also the decision of 5 December 2026) |
| The Management Team's decision | The Management Team's decision on the escalated issue, reached by Management Team consensus (E-0, E-3) | Governance, Management Team (context-map row "limits, contract signature, escalations", two-way; `mgmt:operation/escalated-deadlock-resolution/hand-over-outcome`) | depends on the matter | when the decision is given |
| The board's answer, given on the Management Team's referral | Where the Management Team could not reach consensus and referred the matter to the board of directors (K-07), the board's answer. The referral itself is recorded on the Management side | Governance, Management Team, on the same row that carries the Management Team's decision back; there is no row between a team and the board of directors (bss4-059; mgmt4-035; C54) | depends on the matter | when the Management Team referred the matter |
| A stall notice | That the escalated matter has stalled, and at which step: at once if the Management Team finds it cannot agree, and in any case after 10 working days with no Management decision and again every 10 working days (P-09) | Governance, Management Team (same row) | no | when the matter stalls |
| The team's own consensus after escalating | That the team has reached consensus on the escalated issue itself, recorded in Team decision record (`pt:capability/team-decision-record`) | Consensus decisions & escalation (Consensus facilitator) | no | when the team reaches consensus before the decision comes back (pt4-038) |

The inputs "Each member's position" and "The board's answer" were removed on 10 December 2026 (third open register, E-0 to E-3): a team never sends a matter to the board of directors.

Guidance from Business Support on which resolution steps remain (`bss:capability/escalation-readiness-guidance`) may inform the members; it is not an input this capability waits for.

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The escalated issue | That the team has an issue it cannot resolve by consensus, set out in P-35's six items, in order: (1) the decision needed, the options and the date needed; (2) why it belongs to the team and is not a reserved matter; (3) the steps taken, including that facilitation was held and has ended (date of the help-ended notice), with no content of coaching or facilitation; (4) the positions on the matter, without naming members unless a member asks to be named; (5) whether it is a hiring decision, so the outcome is input (K-03); (6) only the personal data the matter needs | Governance, Management Team (context-map row "limits, contract signature, escalations"; Management map: "escalated deadlocks in"); sent by the Consensus facilitator (`pt:role/consensus-facilitator`; E-3, R-42) and received by the Management Team's Consensus facilitator (`mgmt:role/management-consensus-facilitator`; R-12) | only what the matter needs: a candidate is named only by applicant reference, and nothing about health, family or other protected matters (P-35 item 6) |
| That the issue is escalated and still undecided | A fact about the issue | Consensus decisions & escalation (Consensus facilitator) | no |
| The withdrawal | That the escalated matter is settled in the team, and when; nothing more (event `pt:event/deadlock-escalation/escalation-withdrawn`; pt4-038) | Governance, Management Team (same row) | no |
| The Management Team's decision, or the board's answer, as recorded | Recorded as the Management Team's decision, or as "The board's answer, given on the Management Team's referral", apart from the team's own consensus. On a decision that belongs to the team, after the team and facilitation have both failed, it binds the team; on a hiring decision it is input that returns the matter to the team's own consensus (E-2; K-03, K-04; bss4-059; decisions of 5 December 2026) | Consensus decisions & escalation, for the team (`pt:capability/consensus-decision-making` on a hiring decision); recorded by the Consensus facilitator (E-3, R-40) | depends on the matter |
| That the issue has stalled | That the escalated matter has stalled, and at which step (P-09) | Consensus decisions & escalation (Consensus facilitator) | no |

The outputs "The unresolved matter, for the board" and "The board's answer, as recorded", and the event `pt:event/deadlock-escalation/unresolved-matter-handed-over`, were removed on 10 December 2026 (third open register, E-0 to E-3).

## Preconditions

1. The team has sought consensus on the issue and has not reached it (scenario "An issue the team cannot resolve by consensus is taken to the Management Team"; made true by `pt:capability/consensus-decision-making`, error row `pt.declined.consensus-not-reached`). A reserved matter is referred, not escalated, so it never comes here (Strategy & Governance 7; Q-046, second confirmation cycle).
2. A member of the team has decided to escalate; any member may do so alone once consensus facilitation has failed, on the team's own statement; Business Support checks only that facilitation took place (scenario "A drafted escalation is not an escalation"; graph mode reason, a candidate; Management decisions steward survey, Strategy & Governance 7; P-17, third open register).
3. For every matter: direct discussion (the team has sought consensus, precondition 1) and Business Support's consensus facilitation have been tried and consensus is still not reached; coaching is a step only where it applies (Strategy & Governance 7). For a hiring decision this was already decided (scenario "A hiring decision is escalated only after consensus facilitation"; Management domain map, Decisions from review, 5 December 2026; `pt:catalog/contract/consensus-decision-making`, guarantee 8).
4. For a commitment a member has not fulfilled: a TMLU review or a direct renegotiation has been held first (scenario "An unfulfilled commitment is escalated only after a TMLU review or renegotiation"; made true by `pt:capability/tmlu-review` or `pt:capability/tmlu-negotiation`; steward survey, Management 10). Business Support's coaching stays offered and is never a condition.

5. For a withdrawal: the issue is escalated and still undecided, and the team's own consensus on it is recorded in Team decision record (scenario "The team withdraws an escalation once it reaches consensus itself"; pt4-038, fourth open register).

An earlier precondition 5 (for sending a matter to the board) was removed on 10 December 2026: a team never sends a matter to the board of directors (E-0). The precondition 5 above is new (11 December 2026).

## Guarantees

1. An issue that meets the preconditions is sent to the Management Team (Governance) for a decision, by the Consensus facilitator (E-0, E-3; scenario "An issue the team cannot resolve by consensus is taken to the Management Team"; domain map, "unresolved issues go to the Management Team").
2. The issue stays undecided in the team while it is escalated; no vote or tie-breaker settles it (same scenario; `pt:catalog/invariant/consensus-not-voting`).
3. No matter is escalated before Business Support's consensus facilitation has been tried (scenario "A hiring decision is escalated only after consensus facilitation", for a hiring decision; Strategy & Governance 7 for every matter, no scenario yet).
4. The Management Team's decision is routed back to the team. For a hiring decision it is input and is never recorded or used as the team's decision: the team must reach consensus itself, and no vacancy is opened and nobody is handed over for employment on the decision alone; if the team still has no consensus, the same holds and the team may withdraw the need (scenarios "The Management Team's decision on an escalated hiring decision is input" and "A hiring decision still without consensus after the Management Team's input"; Management domain map, Decisions from review, 5 December 2026; E-2; K-03, K-04). On a decision that belongs to the team, and is not a hiring decision, the Management Team's decision binds the team once the team and facilitation have both failed; Governance reaches it by Management Team consensus (scenario "The Management Team's decision on a decision that belongs to the team binds it only after the team and facilitation have failed"; E-2 and K-03, which supersede Strategy & Governance 6 and pt2-039 where they made it direction, binding only on a reserved matter). A Management decision never stands in for a member's agreement to a TMLU (K-05; scenario "A Management decision does not stand in for a member's agreement to a TMLU"). A matter that does not belong to a team (a reserved matter) is not decided this way (K-03).
5. Nothing is taken to the Management Team on a draft alone: an AI agent may assemble the record of steps already taken and draft the escalation, and a member decides to escalate and the members own the case (scenario "A drafted escalation is not an escalation").
6. The escalation and the record of steps already taken name the steps and never hold the content of coaching (scenario "The escalation names the steps taken and never the content of coaching"; `bss:catalog/policy/coaching-content-stays-behind-confidentiality-wall`).
7. It resolves nothing itself: the resolution sits in Governance (`mgmt:capability/escalated-deadlock-resolution`; Management domain map, "It resolves issues escalated when teams cannot reach consensus"). No scenario.
8. An unfulfilled commitment is not escalated before a TMLU review or a direct renegotiation; conflict coaching is never required first (scenario "An unfulfilled commitment is escalated only after a TMLU review or renegotiation"; steward survey, Management 10).
9. The team never sends a matter to the board of directors. The board of directors weighs in only when the Management Team cannot reach consensus, and that referral is recorded on the Management side (scenario "The team never sends a matter to the board of directors"; E-0, E-3). Replaces the earlier guarantee that a matter still unagreed after the return went to the board through Governance (Q-087; tech-066; second-register confirmation 6).
10. The Management Team's decision is recorded by the Consensus facilitator as the Management Team's decision, kept apart from the team's own consensus (scenarios "The Management Team's decision on a decision that belongs to the team binds it only after the team and facilitation have failed" and "The Management Team's decision on an escalated hiring decision is input"; E-2, E-3; R-40). Replaces the earlier guarantee on recording the board's answer (Q-086; C-02; C-32 as far as it concerned the board's answer).
11. An escalation holds P-35's six items, in order, and nothing more: no content of coaching or facilitation, no member named unless that member asks, a candidate only by applicant reference, and nothing about health, family or other protected matters (scenario "An escalation holds the six items and nothing more"; P-35, The Board, 11 December 2026).
12. When the team reaches consensus on an escalated issue itself before the Management Team's decision comes back, the team's consensus stands: the Consensus facilitator records it in Team decision record and withdraws the escalation, and Governance is told only that the matter is settled in the team, and when. A decision handed back before the withdrawal stands as recorded (binding, or input on a hiring decision). A decision that arrives after the withdrawal is not recorded (scenario "The team withdraws an escalation once it reaches consensus itself"; pt4-038, fourth open register). Escalated deadlock resolution stops on the withdrawal (`mgmt-strategy-governance`, pt4-038).
13. Where the Management Team could not reach consensus and referred the matter to the board of directors, the board's answer reaches the team on the same row that carries the Management Team's decision back, and the Consensus facilitator records it as "The board's answer, given on the Management Team's referral", apart from the team's own consensus. It binds the team on a decision that belongs to it; on a hiring decision it is input (scenario "The board's answer on a referral is recorded as such"; bss4-059; C54; K-03, K-04).
14. The team is told when an escalated matter stalls, and at which step: at once if the Management Team finds it cannot agree, and in any case after 10 working days with no Management decision and again every 10 working days. A stall notice decides nothing and the issue stays escalated (P-09, The Board, 11 December 2026). No scenario.

## Error behaviour

Codes with the prefix `pt` are new with this contract unless marked (exists); the others exist in the named team's `errors.md`.

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| The team has not sought consensus on the issue | `pt.not-ready.consensus-not-sought` | Nothing is escalated | Take the matter to the team's consensus decision (Consensus decision-making) |
| No member has decided to escalate (only a draft exists, prepared by an AI agent or a role) | `pt.not-ready.escalation-not-decided-by-members` | Nothing is taken to the Management Team; a draft stays in the team | Put the draft to the team's members; any member may decide to escalate once facilitation has failed (Strategy & Governance 7) |
| A matter is to be escalated and Business Support's consensus facilitation has not been tried | `pt.not-ready.consensus-facilitation-not-tried` | The matter is not escalated and stays undecided | Ask Business Support for consensus facilitation first (Facilitation and mediation requests; Strategy & Governance 7, and for a hiring decision the decision of 5 December 2026) |
| An unfulfilled commitment is to be escalated and no TMLU review or direct renegotiation has been held | `pt.not-ready.tmlu-review-not-held` (exists) | Nothing is escalated (guarantee 8) | Hold a TMLU review or renegotiate the commitment directly first (steward survey, Management 10) |
| The record of steps or the escalation would hold what was said in coaching | `bss.not-permitted.coaching-content-behind-confidentiality-wall` (exists) | No coaching content is held or passed on (guarantee 6) | Name the steps only |
| A reserved matter is to be escalated (for example a constraint referred from compliant-path design) | `pt.not-permitted.matter-reserved-outside-team` (exists) | Nothing is escalated | Take it to where it is reserved (referred, not escalated; Strategy & Governance 7; Q-046) |
| A matter that is not reserved is to be escalated without a failed consensus after consensus facilitation | `pt.not-ready.consensus-facilitation-not-tried` | Nothing is escalated | As in the row above for that code (Q-046) |
| The Management Team's decision on an escalated matter is to be recorded or used as the team's own consensus decision | `pt.declined.escalation-outcome-not-the-teams-decision` (meaning to be reworded, see open question 14) | Nothing stands as the team's own consensus; the decision is recorded as the Management Team's (guarantee 10); for a hiring decision no vacancy is opened and nobody is handed over on it (guarantee 4) | Record it as the Management Team's decision; on a hiring decision take the matter, with the input, back to the team's consensus decision |
| The Management Team's decision is to be recorded, or an escalation read, and no such issue has been drafted or escalated | `pt.not-found.no-escalated-issue` | Nothing is recorded | Check which issue is meant |
| A Management Team decision (or the board's answer) arrives after the team withdrew the escalation because it reached consensus itself | `pt.withdrawn.escalated-issue-resolved-in-team` (meaning reworded, fourth open register, pt4-038) | The decision is not recorded; the team's consensus stands (guarantee 12) | Nothing; Governance has the withdrawal |
| A withdrawal is asked for and no such issue is escalated | `pt.not-found.no-escalated-issue` | Nothing is withdrawn | Check which issue is meant |

The row for `pt.undecided.escalation-content` was removed on 11 December 2026: P-35 sets what an escalation holds (guarantee 11; fourth open register, pt4-076). The earlier rows for `pt.undecided.persistent-deadlock-criteria`, `pt.undecided.escalation-procedure-not-defined` and `pt.undecided.who-decides-to-escalate` were removed on 10 December 2026: Strategy & Governance 7 settles which steps come first and who may escalate, the row to Governance carries the escalation, and confirmation 6 the route to the board (second-register confirmations 15 and 16). The row for `pt.undecided.escalation-without-failed-consensus` was removed in the second confirmation cycle (Q-046, 10 December 2026): a reserved matter is referred, not escalated (Strategy & Governance 7), and any other matter without a failed consensus is caught by `pt.not-ready.consensus-facilitation-not-tried`.

Business Support telling the Management Team the steps already taken is not this capability: that exchange is between the two of them (Business Support domain map, "What is shared on escalation?").

## Rules enforced

- `pt:catalog/invariant/consensus-not-voting`: guarantee 2.
- `bss:catalog/policy/coaching-content-stays-behind-confidentiality-wall`: guarantee 6.
- Precondition 3 and guarantees 3 and 4 rest on the decisions of 5 December 2026 (Management domain map, Decisions from review); guarantee 4 for other matters, and guarantees 9 and 10, rest on The Board's escalation answers E-0 to E-3 (third open register, `REVISIT.md`, 10 December 2026); precondition 2, and precondition 3 and guarantee 3 for other matters, rest on Strategy & Governance 7 and P-17 (with P-34). Guarantee 11 rests on P-35, guarantee 14 on P-09 (The Board, 11 December 2026), and precondition 5 and guarantees 12 and 13 on the fourth open register's team items pt4-038 and bss4-059. No policy or invariant in a catalog states them yet.
- Guarantee 5 rests on the graph's mode and mode reason, which are candidates.

## Related capabilities

Edges to capabilities of `mgmt:journey/escalated-deadlock-resolution` only. Proposed; the two edges with `bss:capability/consensus-facilitation` and `pt:capability/facilitation-and-mediation-requests` follow Q-049 (edge type a Proposal, confirmed by The Board, C-31, 10 December 2026) and are for the steward to put in the graph.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| `pt:capability/deadlock-escalation` | requires | `pt:capability/consensus-decision-making` | Precondition 1 holds only because the team sought consensus and that capability gave "consensus not reached" (journey stage 1 before stage 3; trigger "A team cannot reach consensus on a matter") |
| `pt:capability/facilitation-and-mediation-requests` | precedes | `pt:capability/deadlock-escalation` | Stage 1 before stage 3. Every request for consensus facilitation goes through this capability (Management 11); the condition on escalation is carried by `deadlock-escalation` `requires` `bss:capability/consensus-facilitation`. Order only (Q-049) |
| `pt:capability/tmlu-review` | precedes | `pt:capability/deadlock-escalation` | Precondition 4 and guarantee 8, for an unfulfilled commitment only and not `requires`; the edge is not drawn the other way round (open register, pt-073) |
| `pt:capability/deadlock-escalation` | requires | `bss:capability/consensus-facilitation` | Precondition 3, guarantee 3 and the error row `pt.not-ready.consensus-facilitation-not-tried`: consensus facilitation has been **tried** (not that it succeeded), for every matter (Strategy & Governance 7; Business Support Coaching & Advice 1; `facilitation-and-mediation-requests` guarantee 4). Not for a reserved matter, which is referred, not escalated. Consensus facilitation only, not conflict coaching, mediation or escalation-readiness guidance. Replaces `bss:capability/consensus-facilitation` `precedes` this capability (Q-049) |
| `pt:capability/deadlock-escalation` | parallel_with | `bss:capability/escalation-readiness-guidance` | Same stage 3; the guidance tells the team which steps remain and nothing waits for it (`bss:catalog/contract/escalation-readiness-guidance`, guarantee 3 and `bss.not-ready.escalation-readiness-check-not-requested`) |
| `pt:capability/deadlock-escalation` | triggers | `mgmt:capability/escalated-deadlock-resolution` | Guarantee 1: the escalated issue is what Governance resolves (graph relation "receipt and resolution of escalations"; stage 3 to stage 6) |
| `bss:capability/escalation-process-history` | requires | `pt:capability/deadlock-escalation` | Stage 3 before stage 4: the history is told only on escalation, and for a Product Team's issue this capability produces the escalation (`bss:catalog/contract/escalation-process-history`, precondition 1). Replaces the earlier `precedes` from this capability. The team does not start that exchange, so not `triggers` |

No typed edge goes from this capability to `mgmt:capability/board-reporting`: a team never sends a matter to the board of directors (E-0); a referral to the board of directors when the Management Team cannot reach consensus is the Management side's. No edge to `bss:capability/escalation-to-management-team` or `tech:capability/escalation-to-management` (same stage): they are the other teams' counterparts, used by whichever team is deadlocked. No edge to `pt:capability/team-decision-record` (stage 7) beyond the order of the stages: that record holds a decision the team reached by consensus, and whether an escalation's outcome is recorded there is not stated.

## Links

- Capability entry: [`../capabilities/deadlock-escalation.md`](../capabilities/deadlock-escalation.md)
- Specification: [`../specifications/deadlock-escalation.feature`](../specifications/deadlock-escalation.feature)
- Rules: [`../invariants/consensus-not-voting.md`](../invariants/consensus-not-voting.md), [`coaching-content-stays-behind-confidentiality-wall`](../../../business-support/knowledge-catalog/policies/coaching-content-stays-behind-confidentiality-wall.md)
- Decisions: Product Team domain map, Management domain row "Consensus decisions & escalation" and open question 2. Management domain map, Decisions from review, 5 December 2026 ("When a team other than a Product Team cannot reach consensus on a hiring decision ..., where does it go?", which names the Product Team route; "When a hiring decision has gone through consensus facilitation and escalation, does the outcome count as the team's own decision?"). Business Support domain map, Decisions from review, "What is shared on escalation?".
- Capability contracts it follows or hands to: [`consensus-decision-making.md`](consensus-decision-making.md), [`facilitation-and-mediation-requests.md`](facilitation-and-mediation-requests.md); Business Support Team: [`escalation-readiness-guidance`](../../../business-support/knowledge-catalog/contracts/escalation-readiness-guidance.md); Technical Team's counterpart: [`escalation-to-management`](../../../technical/knowledge-catalog/contracts/escalation-to-management.md). `mgmt:capability/escalated-deadlock-resolution` is being written in the same run.
- Cross-domain contracts it relies on: [`consensus-decisions-escalation-to-governance-escalations.md`](consensus-decisions-escalation-to-governance-escalations.md) (draft), for the escalation crossing to Governance and the Management Team's decision coming back. [`consensus-decisions-escalation-to-governance-matters-for-the-board.md`](consensus-decisions-escalation-to-governance-matters-for-the-board.md) is retired (E-0).

## Open questions

1. Settled (Management decisions steward survey, Strategy & Governance 7; second-register confirmation 16): direct discussion and consensus facilitation come before escalation, and any member may escalate once facilitation has failed. Settled (P-17, third open register; pt2-067 and bss3-064): there is no test for a "persistent deadlock"; Business Support checks only that facilitation took place.
2. Settled: the Product Team context-map row "Requests for consensus facilitation on any matter, and for a check of remaining steps; facilitation, and notice that help has ended, back" (Consensus decisions & escalation, two-way, Business Support Team) carries the input "That consensus facilitation has been tried".
3. Settled (Strategy & Governance 7): for every matter, direct discussion and consensus facilitation come first, and coaching only where it applies; for an unfulfilled commitment also a TMLU review or direct renegotiation, never conflict coaching as a condition (precondition 4; steward survey, Management 10). Strategy & Governance 7 also says Escalated deadlock resolution asks Business Support for the steps already taken; whether the Management Team may send an escalation back for more steps is for `mgmt-strategy-governance`.
4. Settled (Strategy & Governance 7): any member may escalate, alone, once facilitation has failed.
5. Settled (P-35, The Board, 11 December 2026; pt4-076): an escalation holds six items, in order (guarantee 11). A matter resting on a member's TMLU is put without the TMLU's content: only the personal data the matter needs, and a member is named only if that member asks.
6. Settled (E-2, The Board, 10 December 2026, superseding Strategy & Governance 6 and pt2-039 on this point): on a matter that is not a hiring decision the Management Team's decision binds the team (guarantee 4). The row for `pt.undecided.escalation-outcome-for-other-matters` was removed earlier.
7. Settled (pt4-038, fourth open register, 11 December 2026): when the team resolves the issue itself after escalating, the team's consensus stands and the escalation is withdrawn (guarantee 12; operation `withdraw-escalation`). What happens if the matter falls away without a consensus (for example the need is withdrawn) is not stated beyond K-04 for a hiring decision. The earlier settlement that a matter the team still cannot agree after the return goes to the board with each member's position (tech-066; Q-086; Q-087; C-02; C-06 item 2) is superseded by E-0 to E-3: the Management Team decides, and the board of directors weighs in only when the Management Team cannot reach consensus.
8. Settled (Q-046, second confirmation cycle, 10 December 2026): a reserved matter is not referred here; it is referred, not escalated (Strategy & Governance 7), and raises `pt.not-permitted.matter-reserved-outside-team`. `pt.undecided.escalation-without-failed-consensus` is no longer raised. The stage 6 gap of `bss:journey/compliant-path-design` stays `bss-legal`'s and is not touched by this.
9. Settled (R-12, The Board, 11 December 2026; pt4-085): `mgmt:role/management-consensus-facilitator` receives the escalation, checks that facilitation took place (P-17), frames it for the Management Team's consensus and records the decision, and any referral to the board of directors (K-07). The CEO stays accountable for the process (R-20).
10. Guarantees 7 and 14 have no scenario.
11. No legal point is stated; none has a source in the RAG.
12. Closed (E-0; R-40, R-42): no matter is sent to the board by the team; the Consensus facilitator sends the escalation and records the Management Team's decision.
13. Settled (The Board, K-04, 10 December 2026): when a hiring decision still has no consensus after the Management Team's input, no vacancy is opened and nobody is handed over until the team agrees; the team may withdraw the need. The earlier route (to the board through Governance, C-32) stays superseded (guarantee 4).
14. (Reworded in `errors.md` on 10 December 2026; wording now follows K-03.) The meaning of `pt.declined.escalation-outcome-not-the-teams-decision` still speaks of "input that returns the matter to the team" on every matter and of the board's answer; it is to be reworded in `errors.md` to: the Management Team's decision is recorded as the Management Team's, never as the team's own consensus; it binds the team except on a hiring decision (E-2). For the Product Team steward.
