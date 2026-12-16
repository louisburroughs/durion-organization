---
id: bss:catalog/contract/escalation-to-management-team
status: accepted
steward: bss:role/bss-consensus-steward
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: bss:capability/escalation-to-management-team
graph_nodes: [bss:capability/escalation-to-management-team]
sources:
  - bss:catalog/capability/escalation-to-management-team
  - bss:catalog/specification/escalation-to-management-team
  - bss:catalog/capability/consensus-decision-making
  - bss:catalog/contract/consensus-decision-making
  - mgmt:catalog/contract/common-consensus-decision-making
  - pt:catalog/invariant/consensus-not-voting
  - bss:catalog/policy/coaching-content-stays-behind-confidentiality-wall
  - ontologies/business-support/domain-models/domain-map.md
  - ontologies/business-support/domain-models/context-map.md
  - ontologies/business-support/domain-models/journey-map.md
  - ontologies/business-support/knowledge-graph/graph.yaml
  - ontologies/management/domain-models/domain-map.md
  - ontologies/management/domain-models/context-map.md
  - ontologies/management/domain-models/journey-map.md
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Coaching & Advice 6)
  - ontologies/management/domain-models/decisions-steward-survey.md (Strategy & Governance 6)
  - ontologies/management/domain-models/decisions-steward-survey.md (Strategy & Governance 7)
  - ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (pt2-039)
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Conflict 4)
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Coaching & Advice 1)
  - ontologies/management/domain-models/reviews/open-register-2/CONFIRMATIONS.md (points 6 and 16)
  - ontologies/management/domain-models/reviews/open-register-2/confirm-apply/ROUND-2-OUTCOME.md (Q-086)
  - ontologies/management/domain-models/reviews/open-register-2/confirm-apply/BOARD-ANSWERS.md (C-02)
  - ontologies/management/domain-models/reviews/open-register-3/REVISIT.md (E-0 to E-3)
  - ontologies/management/domain-models/reviews/open-register-3/FINAL-SET.md (section 2; bss3-043; R-12; P-17)
  - ontologies/management/domain-models/reviews/open-register-3/CONFIRMATIONS-3.md (K-02, K-03, K-04)
  - ontologies/management/domain-models/reviews/open-register-4/FINAL-SET.md (bss4-059, bss4-060; W rows bss4-016)
  - ontologies/management/domain-models/reviews/open-register-4/BOARD-ANSWERS.md (P-09, R-12)
  - bss:catalog/contract/consensus-decisions-escalation-to-governance-escalated-matters
---

# Escalation to Management Team: capability contract

Promises the Business Support Team's members that an issue they cannot resolve by consensus is taken to the Management Team only once direct discussion and facilitation have failed, that the Management Team decides it and its decision binds the team only on a decision that belongs to the team, and only after the team and facilitation have both failed to reach consensus (not on a hiring decision) (where it is input and the matter goes back to the team and the team must still reach consensus), that the team never sends a matter to the board of directors itself, and that an emergency that crosses teams is referred and never led by the team. It sits in **Consensus decisions & escalation** (Business Support Team, Team Management domain). In `mgmt:journey/escalated-deadlock-resolution` it is used at stage 3. The grouping of inputs and outputs is *Proposed*; the facts come from the cited sources.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The unresolved issue | A matter the team must decide collectively and has not decided | Consensus decisions & escalation (`bss:capability/consensus-decision-making`, "No consensus") | depends on the matter; held in the team's own records | always, for an escalation |
| The members' judgement | That the team's members judge that consensus has failed | The team's members, with the Business Support consensus steward (graph mode reason; no role in the graph stands for a member) | no | always, for an escalation |
| The steps already taken | Which steps the team has taken to resolve the issue (never the content of coaching) | Consensus decisions & escalation; *Proposed:* the escalation record is drafted with AI assistance (graph mode reason) | depends on the matter | always, for an escalation |
| That direct discussion and consensus facilitation have been tried | That the members discussed the matter directly and consensus facilitation was tried on it (coaching only where it applies), and consensus is still not reached | Consensus facilitation & escalation support (Business Support context map, row "the team's own failed consensus on any matter, for consensus facilitation"; for Business Support's own disagreement, a Coaching & Advice member not party to it, steward survey, Coaching & Advice 6) | no | always, for an escalation (Management Strategy & Governance 7) |
| An issue that crosses teams or cannot wait for consensus | That the team has such an issue, and what it is; a risk found between quarterly risk reports that cannot wait for the next report included (fourth open register, bss4-060) | Consensus decisions & escalation, sent on the row "Referral of a possible emergency, to Enterprise risk" (Business Support context map, Management Team table). What makes an issue one that cannot wait is Open (open question 2) | depends on the matter | for an emergency referral |
| The Management Team's decision | The Management Team's decision on the escalated issue, made by its own consensus; binding on the team on a decision that belongs to the team, except on a hiring decision, where it is input and the matter goes back to the team (The Board, E-2, 10 December 2026; K-03) | Governance, Management Team, on the two-way escalation rows (Business Support context map, Management Team table) and the cross-domain contracts `consensus-decisions-escalation-to-governance-own-hiring-decisions-escalated` (hiring) and `consensus-decisions-escalation-to-governance-escalated-matters` (any other matter) | depends on the matter | when the Management Team has decided |
| The board's answer | The board's answer on a matter the Management Team could not agree and referred to it (K-07); binding as the Management Team's decision would be; on a hiring decision it is input (K-03, K-04) | Governance, Management Team, on the same row as the Management Team's decision; no row runs between the team and the board of directors (fourth open register, bss4-059). Event `mgmt:event/escalated-deadlock-resolution/board-answer-returned` (fifth open register, pt5-042) | depends on the matter | when the board of directors has answered |
| That the matter has stalled | That the Management Team has not decided the escalated matter, and at which step it is; nothing else. Sent at once if the Management Team finds it cannot agree, and in any case after 10 working days with no decision and every 10 working days after that (The Board, P-09, fourth open register) | Governance, Management Team, as `mgmt:event/escalated-deadlock-resolution/escalation-stalled` from `send-stall-notice` (fifth open register, mgmt5-006, pt5-042) | no | when the matter stalls |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The escalated issue | That the Business Support Team has an issue it cannot resolve by consensus, what the issue is and which steps have been taken | Governance, Management Team, where the Management Team's Consensus facilitator (`mgmt:role/management-consensus-facilitator`) receives it (The Board, R-12, fourth open register), on the two-way escalation rows; as `bss:event/escalation-to-management-team/own-hiring-decision-escalated` for a hiring decision and `bss:event/escalation-to-management-team/matter-escalated` for any other matter (fourth open register, bss4-016) | depends on the matter; *Proposed:* what it may hold is Open (open question 7) |
| That the issue is escalated and still undecided | A fact about the issue | Consensus decisions & escalation (Business Support consensus steward) | no |
| The emergency referral | That the team has an issue that crosses teams or cannot wait for consensus | Enterprise risk, Management Team, on the row "Referral of a possible emergency, to Enterprise risk" and the cross-domain contract [`consensus-decisions-escalation-to-enterprise-risk-emergency-referral`](consensus-decisions-escalation-to-enterprise-risk-emergency-referral.md), *Proposed:* event `bss:event/escalation-to-management-team/emergency-referred` (a Proposal; fifth open register, W row bss5-022). What makes an issue one that cannot wait is Open (open question 2) | depends on the matter |
| The Management Team's decision, or the board's answer, as recorded | The Management Team's decision, recorded by the consensus steward as the Management Team's, or the board's answer, recorded as "The board's answer, given on the Management Team's referral" (bss4-059); either kept apart from the team's own consensus; it binds the team only on a decision that belongs to the team, and only after the team and facilitation have both failed to reach consensus (on a hiring decision it is input only, and the matter goes back to the team, which must still reach consensus itself) (E-2, E-3) | Consensus decisions & escalation, for recording (`bss:capability/team-decision-log`) and, on a hiring decision, for the team's own consensus | depends on the matter |

## Preconditions

1. The team has sought consensus on the issue and has not reached it ("An issue the team cannot resolve by consensus is taken to the Management Team"; made true by `bss:capability/consensus-decision-making`). It does not apply to an emergency referral, whose own condition is Open (open question 2).
2. Consensus has failed in the members' judgement: any member may call for escalation once consensus facilitation was tried and brought no consensus, on the team's own statement, and Business Support checks only that facilitation took place (The Board, P-17, 10 December 2026; Management Strategy & Governance 7); the consensus steward sends the matter (E-3) ("Any member may escalate once facilitation has failed").
3. Direct discussion and consensus facilitation have been tried on the matter, whatever it is, and consensus is still not reached; coaching only where it applies ("A hiring decision is escalated only after consensus facilitation"; "A matter that is not a hiring decision is escalated only after direct discussion and consensus facilitation"; Business Support domain map and Management domain map, Decisions from review, 5 December 2026; Management Strategy & Governance 7, open register 2, pt2-039). For the Business Support Team's own disagreement it is made true by a Coaching & Advice member who is not party to the matter (steward survey, Coaching & Advice 6, 7 December 2026).
4. The matter is not a reserved matter: a reserved matter is referred to the Management Team, not escalated (Management Strategy & Governance 7).

## Guarantees

1. An issue that meets the preconditions is sent by the consensus steward to the Management Team (Governance) for a decision ("An issue the team cannot resolve by consensus is taken to the Management Team"; Business Support domain map, "Unresolved issues go to the Management Team"; The Board, E-0 and E-3, 10 December 2026).
2. The issue stays undecided in the team while it is escalated; no vote or tie-breaker settles it (same scenario; `pt:catalog/invariant/consensus-not-voting`; `bss:catalog/capability/consensus-decision-making`, Exceptions).
3. No matter is escalated before direct discussion and consensus facilitation have been tried ("A hiring decision is escalated only after consensus facilitation"; "A matter that is not a hiring decision is escalated only after direct discussion and consensus facilitation"; Management Strategy & Governance 7).
4. The Management Team's decision is recorded by the consensus steward as the Management Team's decision, never as the team's own consensus. It binds the team on a decision that belongs to the team. On a hiring decision it is input: the matter goes back to the team, which must reach consensus itself, and no vacancy is opened and nobody is handed over for employment on it alone ("The Management Team's decision binds the team"; "The Management Team's decision on a hiring decision is input"; The Board, E-2 and E-3, 10 December 2026; K-03 and K-04; Management domain map, Decisions from review, 5 December 2026). E-2 replaces "direction, binding only on a reserved matter" (Management Strategy & Governance 6).
5. *Proposed.* Nothing is taken to the Management Team on a draft alone: an AI agent may draft the escalation record, and the members judge and present the issue ("A drafted escalation record is not an escalation and holds no coaching content").
6. The escalation record names the steps already taken and nothing that was said in coaching (same scenario; `bss:catalog/policy/coaching-content-stays-behind-confidentiality-wall`; Business Support domain map, Decisions from review, "What is shared on escalation?").
7. An issue that crosses teams or cannot wait for consensus is referred to the Management Team, which declares and coordinates the emergency and makes the binding decisions; the team declares no emergency that crosses teams itself ("An emergency that crosses teams is referred, not led, by the team"; Business Support domain map, Decisions from review, "Does Business Support lead emergencies that cross teams?").
8. It resolves nothing itself: the resolution sits in Governance (`mgmt:capability/escalated-deadlock-resolution`; Management domain map, Governance, "resolving escalated deadlocks"). No scenario.
9. The team never sends a matter to the board of directors. The board of directors weighs in only when the Management Team cannot reach consensus, and that referral and the board's answer are recorded on the Management side ("The team does not send a matter to the board of directors"; The Board, E-0 and E-3, 10 December 2026; `open-register-3/REVISIT.md`). This replaces the earlier guarantee that a matter the team still could not agree went to the board of directors with each member's position through Governance (pt2-039; open register 2, confirmation point 6; C-02 A; Q-086 option B; C-32 as far as it concerns the board's answer binding a team; Technical Team Management 3; tech-066).
10. Where the Management Team could not agree and referred the matter to the board of directors, the board's answer reaches the team on the row that carries the Management Team's decision back; no row runs between the team and the board of directors. The consensus steward records it as "The board's answer, given on the Management Team's referral", apart from the team's own consensus and never as what the team decided. It binds the team on a decision that belongs to the team; on a hiring decision it is input and the matter goes back to the team (fourth open register, bss4-059, closing C17 and C54; K-03, K-04, K-07). Scenario "The board's answer on the Management Team's referral is recorded as such".
11. While the matter is escalated and the Management Team has not decided, a notice that it has stalled changes nothing in the team: the matter stays escalated and undecided (guarantee 2). The notice says only that the matter has stalled and at which step (The Board, P-09, fourth open register). No scenario.

## Error behaviour

Codes with the prefix `bss` are defined in the Business Support Team's [`errors.md`](errors.md). Every `bss` code below is new with this contract unless marked (exists). `bss.undecided.own-escalation-procedure-not-defined`, `bss.undecided.own-service-complaint-escalation-route` and `bss.undecided.own-escalation-outcome-for-other-matters` are no longer used here: Management Strategy & Governance 6 and 7 settle what they stood for (open register 2, pt2-039). `bss.undecided.own-persistent-deadlock-criteria` is no longer used either: any member may escalate once consensus facilitation has failed, so no persistent-deadlock criteria are needed (steward survey, Conflict 4 and Coaching & Advice 1; open register 2, confirmation point 16); an escalation before facilitation was tried gets `bss.not-ready.own-consensus-facilitation-not-tried`.

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| The team has not sought consensus on the issue | `bss.not-ready.own-consensus-not-sought` | Nothing is escalated | Take the matter to the team's consensus decision (Consensus decision-making) |
| The team's members have not judged that consensus has failed (a draft exists, and no member has escalated after facilitation failed) | `bss.not-ready.own-failed-consensus-not-judged-by-members` | Nothing is taken to the Management Team; a draft stays in the team | Put the question to the team's members; any member may escalate once facilitation has failed |
| A matter (a hiring decision or any other) is to be escalated and direct discussion and consensus facilitation have not been tried | `bss.not-ready.own-consensus-facilitation-not-tried` | The matter is not escalated and stays undecided | Discuss it directly, then ask for consensus facilitation first (Management Strategy & Governance 7) |
| The Management Team's decision, or the board's answer, is to be recorded as the team's own consensus, or, on a hiring decision, used as the team's decision | `bss.declined.own-escalation-outcome-not-the-teams-decision` | It is recorded as the Management Team's decision (or as "The board's answer, given on the Management Team's referral"), never as the team's own consensus; on a hiring decision no vacancy is opened and nobody is handed over on it alone. On a decision that belongs to the team it binds the team (guarantees 4 and 10) | Record it as the Management Team's decision or the board's answer; on a hiring decision, take the matter, with the input, back to the team's consensus decision. Nothing goes to the board of directors from the team (guarantee 9) |
| *Proposed.* An outcome is to be recorded, or an escalation read, and no issue has been escalated | `bss.not-found.own-escalated-issue-not-found` | Nothing is recorded | Check which issue is meant |
| *Proposed.* The team reaches consensus on the issue, or the matter falls away, after it has been escalated | `bss.withdrawn.own-escalated-issue-resolved-in-team` | Open; the handling is not recorded | Tell Governance; raise the open question (open question 10) |
| The team is asked to declare or lead an emergency that crosses teams | `bss.declined.own-cross-team-emergency-not-led-by-team` | No emergency is declared by the team | Refer the issue to the Management Team (Enterprise risk) |
| *Proposed.* An emergency referral is to leave this subdomain, and no rule says by which link or what makes an issue one that cannot wait | `bss.undecided.own-emergency-referral-route` | Open | Stop and raise the open question (open question 2). A security incident is referred from Security operations & incident response |
| The escalation record is to hold what was said in coaching | `bss.not-permitted.coaching-content-behind-confidentiality-wall` (exists) | The record names steps only | Name the steps already taken |

## Rules enforced

No policy or invariant in the Business Support Team's catalog was written for this capability.

- `pt:catalog/invariant/consensus-not-voting` (as far as the sources extend it to every team): guarantee 2.
- `bss:catalog/policy/coaching-content-stays-behind-confidentiality-wall`: guarantee 6.
- Guarantee 3 and precondition 3 rest on the decisions of 5 December 2026 (Business Support and Management domain maps, Decisions from review), as carried by `mgmt:catalog/contract/common-consensus-decision-making`, guarantee 8, and on Management `decisions-steward-survey.md`, Strategy & Governance 7. Guarantees 1, 4 and 9 rest on The Board's escalation answers E-0 to E-3 (10 December 2026; `open-register-3/REVISIT.md`), which replace Strategy & Governance 6 and pt2-039 on this point; no policy or invariant in a catalog states them yet. Guarantee 10 rests on the consent to bss4-059 (fourth open register) with K-03, K-04 and K-07; guarantee 11 on The Board's P-09 (fourth open register). Precondition 2 rests on P-17 and Strategy & Governance 7; precondition 4 on Strategy & Governance 7 (a point to confirm against E-2).
- Guarantee 7 rests on the Business Support domain map, Decisions from review, "Does Business Support lead emergencies that cross teams?"; no policy in a catalog states it yet.
- Guarantee 5 rests on the graph's mode and mode reason, which are candidates.

## Related capabilities

Edges to capabilities of `mgmt:journey/escalated-deadlock-resolution` only.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| `bss:capability/consensus-facilitation` | precedes | `bss:capability/escalation-to-management-team` | Precondition 3: facilitation comes before escalation, for a hiring decision (stage 1 before stage 3; decision of 5 December 2026) and for every other matter (Management Strategy & Governance 7; open register 2, pt2-039). Still not `requires`: an emergency referral, which this capability also makes, does not wait for facilitation (guarantee 7). Facilitation of Business Support's own disagreement, by a Coaching & Advice member not party to it, is settled (steward survey, Coaching & Advice 6). The same order is already written in `bss:catalog/contract/consensus-decision-making`, Related capabilities |
| `bss:capability/escalation-to-management-team` | triggers | `mgmt:capability/escalated-deadlock-resolution` | The escalation starts the resolution (Decided by The Board, 13 December 2026 (contract-table review, graph-change, retyped from `precedes`)). Before: Guarantees 1 and 8: the issue is taken to Governance, where the resolution sits (stage 3 before stage 6; Management domain map, "resolving escalated deadlocks"). Whether resolution `requires` this capability's output is for that capability's contract |
| `bss:capability/escalation-process-history` | requires | `bss:capability/escalation-to-management-team` | The history is told only once the team has escalated; for the Business Support Team's own issue this capability produces the escalation (`bss:catalog/contract/escalation-process-history`, precondition 1, and the graph edge resting on it; stage 3 before stage 4; Business Support domain map, "What is shared on escalation?"). Replaces the earlier `precedes` row from this capability, which stated the same pair as mere order |

No edge to `bss:capability/escalation-readiness-guidance` beyond sharing stage 3: nothing waits for that guidance (`bss.not-ready.escalation-readiness-check-not-requested`). No edge to `pt:capability/deadlock-escalation` or `tech:capability/escalation-to-management`: they are the other teams' versions of the same step.

## Links

- Capability entry: [`../capabilities/escalation-to-management-team.md`](../capabilities/escalation-to-management-team.md)
- Specification: [`../specifications/escalation-to-management-team.feature`](../specifications/escalation-to-management-team.feature)
- Rules: [Consensus, not voting](../../../product-team/knowledge-catalog/invariants/consensus-not-voting.md); [Consensus decision-making (common)](../../../management/knowledge-catalog/contracts/common-consensus-decision-making.md); [Coaching content stays behind the confidentiality wall](../policies/coaching-content-stays-behind-confidentiality-wall.md)
- Decisions: Business Support domain map, Decisions from review, "Where does one of the team's own hiring decisions go when the team cannot reach consensus on it?" (5 December 2026), "What is shared on escalation?", "Does Business Support lead emergencies that cross teams?". Management domain map, Decisions from review, the rows of 5 December 2026 on the route and on what the outcome of an escalation yields.
- Cross-domain contracts it relies on: [`consensus-decisions-escalation-to-governance-own-hiring-decisions-escalated.md`](consensus-decisions-escalation-to-governance-own-hiring-decisions-escalated.md) (draft), for hiring decisions, and [`consensus-decisions-escalation-to-governance-escalated-matters.md`](consensus-decisions-escalation-to-governance-escalated-matters.md) (draft), for any other matter; both carry the decision back (fourth open register, bss4-016). For an emergency referral: [`consensus-decisions-escalation-to-enterprise-risk-emergency-referral.md`](consensus-decisions-escalation-to-enterprise-risk-emergency-referral.md) (draft; fifth open register, W row bss5-022).

## Open questions

1. Settled; no longer open: the escalation rows to Governance are two-way for every matter (Business Support context map, Management Team table: the team's own unresolved matters; a first TMLU not agreed; The Board, E-0 to E-3), and both now have a cross-domain contract (fourth open register, bss4-016). The decision comes back as `mgmt:event/escalated-deadlock-resolution/management-decision-returned`, the board's answer as `board-answer-returned` and the stall notice as `escalation-stalled` (fifth open register, pt5-042, mgmt5-006).
2. The row for an emergency referral from this subdomain exists (Business Support context map, Management Team table, "Referral of a possible emergency, to Enterprise risk"), and a risk between quarterly reports that cannot wait goes on it (fourth open register, bss4-060). The cross-domain contract and event are written (fifth open register, W row bss5-022). Still open: what makes an issue one that "cannot wait for consensus", and whether the declaration comes back on the row (emergency-referral contract, open question 1).
3. Settled; no longer open: Business Support's own disagreement is facilitated by a Coaching & Advice member who is not party to it (steward survey, Coaching & Advice 6, 7 December 2026).
4. Settled; no longer open: no criteria for a "persistent deadlock" are needed. The steps that must come first are settled (open question 5), and any member may escalate once consensus facilitation has failed (precondition 2; steward survey, Conflict 4 and Coaching & Advice 1; open register 2, confirmation point 16).
5. Settled; no longer open: direct discussion and consensus facilitation come before escalation on every matter (coaching only where it applies; Strategy & Governance 7), and the Management Team's decision binds the team only on a decision that belongs to the team, and only after the team and facilitation have both failed to reach consensus (on a hiring decision it is input only, and the matter goes back to the team, which must still reach consensus itself) (The Board, E-2, 10 December 2026).
6. Settled; no longer open: an unresolved service complaint between teams uses the same route (Strategy & Governance 7; open register 2, pt2-039). The stage 4 gap of `bss:journey/service-complaint-resolution` is listed for the graph.
7. What an escalation record holds, and how a matter resting on a member's TMLU or on candidates is put without content that stays in the team.
8. Settled; no longer open: the Management Team's Consensus facilitator (`mgmt:role/management-consensus-facilitator`) receives a team's escalation, checks that facilitation took place, frames it for the Management Team's consensus and records the decision and any referral to the board of directors (The Board, R-12, option A, fourth open register). The Management Team decides by its own consensus (E-0).
9. Settled: any member may call for escalation once facilitation was tried and brought no consensus, on the team's own statement (The Board, P-17); the consensus steward sends it (E-3).
10. What happens when the team resolves the issue itself after escalating is not recorded. Settled: the team sends nothing to the board of directors (E-0, E-3). The operation `record-board-referral` agreed in round 2 of the third open register (bss3-043) is not added: E-0 to E-3 supersede it.
11. Whether the escalation record drafted here and the process history reported from Consensus facilitation & escalation support (`bss:capability/escalation-process-history`) are one report when the escalating team is Business Support itself.
12. Guarantees 8 and 11 have no scenario.
13. Settled; no longer open: The board's answer reaches the team on the row that carries the Management Team's decision back, and is recorded as "The board's answer, given on the Management Team's referral" (guarantee 10; fourth open register, bss4-059).
