---
id: bss:catalog/contract/escalation-to-management-team
status: draft
steward: TBD
version: 0.1.0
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
---

# Escalation to Management Team: capability contract

Promises the Business Support Team's members that an issue they cannot resolve by consensus is taken to the Management Team only once direct discussion and consensus facilitation have failed, that what comes back is direction and never the team's decision (binding only on a reserved matter), that a matter the team still cannot agree goes to The Board with each member's position, and that an emergency that crosses teams is referred and never led by the team. It sits in **Consensus decisions & escalation** (Business Support Team, Team Management domain). In `mgmt:journey/escalated-deadlock-resolution` it is used at stage 3. The grouping of inputs and outputs is *Proposed*; the facts come from the cited sources.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The unresolved issue | A matter the team must decide collectively and has not decided | Consensus decisions & escalation (`bss:capability/consensus-decision-making`, "No consensus") | depends on the matter; held in the team's own records | always, for an escalation |
| The members' judgement | That the team's members judge that consensus has failed | The team's members, with the Business Support consensus steward (graph mode reason; no role in the graph stands for a member) | no | always, for an escalation |
| The steps already taken | Which steps the team has taken to resolve the issue (never the content of coaching) | Consensus decisions & escalation; the escalation record is drafted with AI assistance (graph mode reason) | depends on the matter | always, for an escalation |
| That direct discussion and consensus facilitation have been tried | That the members discussed the matter directly and consensus facilitation was tried on it (coaching only where it applies), and consensus is still not reached | Consensus facilitation & escalation support (Business Support context map, row "the team's own failed hiring consensus, for consensus facilitation"; for Business Support's own disagreement, a Coaching & Advice member not party to it, steward survey, Coaching & Advice 6) | no | always, for an escalation (Management Strategy & Governance 7) |
| An issue that crosses teams or cannot wait for consensus | That the team has such an issue, and what it is | Consensus decisions & escalation. No context-map row carries it from this subdomain (open question 2) | depends on the matter | for an emergency referral |
| The Management Team's outcome | What the Management Team returns on the escalated issue | Governance, Management Team. No context-map row carries it back (open question 1) | depends on the matter | when an outcome is given |
| The board's answer | The board's answer on a matter the team still could not agree after the outcome returned it | Governance, Management Team, which brings it in from the board and sends it on, on the row that carried the matter out made two-way: "...; the board's answer back through Governance" (open register 2 confirm-apply, Q-086 option B). Received and recorded in Consensus decisions & escalation by `bss:operation/consensus-decision-making/record-consensus-outcome` as the board's answer | depends on the matter | when the board has answered |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The escalated issue | That the Business Support Team has an issue it cannot resolve by consensus, what the issue is and which steps have been taken | Governance, Management Team. A context-map row carries it for hiring decisions only (open question 1) | depends on the matter; what it may hold is Open (open question 7) |
| That the issue is escalated and still undecided | A fact about the issue | Consensus decisions & escalation (Business Support consensus steward) | no |
| The emergency referral | That the team has an issue that crosses teams or cannot wait for consensus | Enterprise risk, Management Team. The route from this subdomain is Open (open question 2) | depends on the matter |
| The outcome as returned to the team | Direction to the team that returns the matter to it, on any matter; binding only on a reserved matter (Management Strategy & Governance 6) | Consensus decisions & escalation, for the team's own consensus and for recording (`bss:capability/team-decision-log`) | depends on the matter |
| A matter the team still cannot agree after the outcome | The returned matter, with each member's position | The Board (`mgmt:role/board-member`), through Governance, Management Team, which puts the matter to the board (open register 2, confirmation point 6) | depends on the matter |

## Preconditions

1. The team has sought consensus on the issue and has not reached it ("An issue the team cannot resolve by consensus is taken to the Management Team"; made true by `bss:capability/consensus-decision-making`). It does not apply to an emergency referral, whose own condition is Open (open question 2).
2. Consensus has failed in the members' judgement: any member may escalate once consensus facilitation has failed ("A drafted escalation record is not an escalation and holds no coaching content"; "Any member may escalate once facilitation has failed"; Management Strategy & Governance 7).
3. Direct discussion and consensus facilitation have been tried on the matter, whatever it is, and consensus is still not reached; coaching only where it applies ("A hiring decision is escalated only after consensus facilitation"; "A matter that is not a hiring decision is escalated only after direct discussion and consensus facilitation"; Business Support domain map and Management domain map, Decisions from review, 5 December 2026; Management Strategy & Governance 7, open register 2, pt2-039). For the Business Support Team's own disagreement it is made true by a Coaching & Advice member who is not party to the matter (steward survey, Coaching & Advice 6, 7 December 2026).
4. The matter is not a reserved matter: a reserved matter is referred to the Management Team, not escalated (Management Strategy & Governance 7).

## Guarantees

1. An issue that meets the preconditions is taken to the Management Team (Governance) for resolution ("An issue the team cannot resolve by consensus is taken to the Management Team"; Business Support domain map, "Unresolved issues go to the Management Team").
2. The issue stays undecided in the team while it is escalated; no vote or tie-breaker settles it (same scenario; `pt:catalog/invariant/consensus-not-voting`; `bss:catalog/capability/consensus-decision-making`, Exceptions).
3. No matter is escalated before direct discussion and consensus facilitation have been tried ("A hiring decision is escalated only after consensus facilitation"; "A matter that is not a hiring decision is escalated only after direct discussion and consensus facilitation"; Management Strategy & Governance 7).
4. The outcome of an escalation is direction that returns the matter to the team and is never recorded or used as the team's decision: the team must reach consensus itself; for a hiring decision, no vacancy is opened and nobody is handed over for employment on the outcome alone ("The outcome of an escalated hiring decision returns the matter to the team"; "The outcome on any other matter returns it to the team"; Management domain map, Decisions from review, 5 December 2026; Management Strategy & Governance 6). The outcome binds the team only on a reserved matter (same decision).
5. Nothing is taken to the Management Team on a draft alone: an AI agent may draft the escalation record, and the members judge and present the issue ("A drafted escalation record is not an escalation and holds no coaching content").
6. The escalation record names the steps already taken and nothing that was said in coaching (same scenario; `bss:catalog/policy/coaching-content-stays-behind-confidentiality-wall`; Business Support domain map, Decisions from review, "What is shared on escalation?").
7. An issue that crosses teams or cannot wait for consensus is referred to the Management Team, which declares and coordinates the emergency and makes the binding decisions; the team declares no emergency that crosses teams itself ("An emergency that crosses teams is referred, not led, by the team"; Business Support domain map, Decisions from review, "Does Business Support lead emergencies that cross teams?").
8. It resolves nothing itself: the resolution sits in Governance (`mgmt:capability/escalated-deadlock-resolution`; Management domain map, Governance, "resolving escalated deadlocks"). No scenario.
9. A matter the team still cannot agree after the outcome has returned it goes to The Board with each member's position, through Governance, which puts the matter to the board (open register 2, confirmation point 6), and stays undecided in the team meanwhile ("A matter the team still cannot agree after an escalation goes to The Board"; open register 2, pt2-039; Management Strategy & Governance 6; Technical `decisions-steward-survey.md`, Team Management 3; open register, FINAL-SET tech-066). The board's answer comes back through Governance and binds the team; it is recorded as the board's answer, kept apart from the team's own consensus (The Board, C-02 A, 10 December 2026; Q-086 option B; `bss:catalog/contract/consensus-decision-making`, guarantee 9). Except on a hiring decision (The Board, C-32, 10 December 2026): there the board's answer is direction, the team must still reach consensus itself, and nobody is handed over on the board's answer alone (the decision of 5 December 2026 stands).

## Error behaviour

Codes with the prefix `bss` are defined in the Business Support Team's [`errors.md`](errors.md). Every `bss` code below is new with this contract unless marked (exists). `bss.undecided.own-escalation-procedure-not-defined`, `bss.undecided.own-service-complaint-escalation-route` and `bss.undecided.own-escalation-outcome-for-other-matters` are no longer used here: Management Strategy & Governance 6 and 7 settle what they stood for (open register 2, pt2-039). `bss.undecided.own-persistent-deadlock-criteria` is no longer used either: any member may escalate once consensus facilitation has failed, so no persistent-deadlock criteria are needed (steward survey, Conflict 4 and Coaching & Advice 1; open register 2, confirmation point 16); an escalation before facilitation was tried gets `bss.not-ready.own-consensus-facilitation-not-tried`.

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| The team has not sought consensus on the issue | `bss.not-ready.own-consensus-not-sought` | Nothing is escalated | Take the matter to the team's consensus decision (Consensus decision-making) |
| The team's members have not judged that consensus has failed (a draft exists, and no member has escalated after facilitation failed) | `bss.not-ready.own-failed-consensus-not-judged-by-members` | Nothing is taken to the Management Team; a draft stays in the team | Put the question to the team's members; any member may escalate once facilitation has failed |
| A matter (a hiring decision or any other) is to be escalated and direct discussion and consensus facilitation have not been tried | `bss.not-ready.own-consensus-facilitation-not-tried` | The matter is not escalated and stays undecided | Discuss it directly, then ask for consensus facilitation first (Management Strategy & Governance 7) |
| The outcome of an escalation, on any matter, is to be recorded or used as the team's decision | `bss.declined.own-escalation-outcome-not-the-teams-decision` | Nothing stands as the team's decision; for a hiring decision, no vacancy is opened and nobody is handed over. On a reserved matter the outcome binds (guarantee 4) | Take the matter, with the direction, back to the team's consensus decision; if the team still cannot agree, send it to The Board with each member's position (guarantee 9) |
| An outcome is to be recorded, or an escalation read, and no issue has been escalated | `bss.not-found.own-escalated-issue-not-found` | Nothing is recorded | Check which issue is meant |
| The team reaches consensus on the issue, or the matter falls away, after it has been escalated | `bss.withdrawn.own-escalated-issue-resolved-in-team` | Open; the handling is not recorded | Tell Governance; raise the open question (open question 10) |
| The team is asked to declare or lead an emergency that crosses teams | `bss.declined.own-cross-team-emergency-not-led-by-team` | No emergency is declared by the team | Refer the issue to the Management Team (Enterprise risk) |
| An emergency referral is to leave this subdomain, and no rule says by which link or what makes an issue one that cannot wait | `bss.undecided.own-emergency-referral-route` | Open | Stop and raise the open question (open question 2). A security incident is referred from Security operations & incident response |
| The escalation record is to hold what was said in coaching | `bss.not-permitted.coaching-content-behind-confidentiality-wall` (exists) | The record names steps only | Name the steps already taken |

## Rules enforced

No policy or invariant in the Business Support Team's catalog was written for this capability.

- `pt:catalog/invariant/consensus-not-voting` (as far as the sources extend it to every team): guarantee 2.
- `bss:catalog/policy/coaching-content-stays-behind-confidentiality-wall`: guarantee 6.
- Guarantees 3 and 4 and precondition 3 rest on the decisions of 5 December 2026 (Business Support and Management domain maps, Decisions from review), as carried by `mgmt:catalog/contract/common-consensus-decision-making`, guarantee 8, and, for matters that are not hiring decisions, on Management `decisions-steward-survey.md`, Strategy & Governance 6 and 7 (open register 2, pt2-039); no policy or invariant in a catalog states them yet. Preconditions 2 and 4 rest on Strategy & Governance 7; guarantee 9 on pt2-039.
- Guarantee 7 rests on the Business Support domain map, Decisions from review, "Does Business Support lead emergencies that cross teams?"; no policy in a catalog states it yet.
- Guarantee 5 and precondition 2 rest on the graph's mode and mode reason, which are candidates.

## Related capabilities

Edges to capabilities of `mgmt:journey/escalated-deadlock-resolution` only.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| `bss:capability/consensus-facilitation` | precedes | `bss:capability/escalation-to-management-team` | Precondition 3: facilitation comes before escalation, for a hiring decision (stage 1 before stage 3; decision of 5 December 2026) and for every other matter (Management Strategy & Governance 7; open register 2, pt2-039). Still not `requires`: an emergency referral, which this capability also makes, does not wait for facilitation (guarantee 7). Facilitation of Business Support's own disagreement, by a Coaching & Advice member not party to it, is settled (steward survey, Coaching & Advice 6). The same order is already written in `bss:catalog/contract/consensus-decision-making`, Related capabilities |
| `bss:capability/escalation-to-management-team` | precedes | `mgmt:capability/escalated-deadlock-resolution` | Guarantees 1 and 8: the issue is taken to Governance, where the resolution sits (stage 3 before stage 6; Management domain map, "resolving escalated deadlocks"). Whether resolution `requires` this capability's output is for that capability's contract |
| `bss:capability/escalation-to-management-team` | precedes | `bss:capability/escalation-process-history` | The Management Team asks Business Support which earlier steps were taken once an issue escalates (stage 3 before stage 4; Business Support domain map, "What is shared on escalation?"). Mere order |

No edge to `bss:capability/escalation-readiness-guidance` beyond sharing stage 3: nothing waits for that guidance (`bss.not-ready.escalation-readiness-check-not-requested`). No edge to `pt:capability/deadlock-escalation` or `tech:capability/escalation-to-management`: they are the other teams' versions of the same step.

## Links

- Capability entry: [`../capabilities/escalation-to-management-team.md`](../capabilities/escalation-to-management-team.md)
- Specification: [`../specifications/escalation-to-management-team.feature`](../specifications/escalation-to-management-team.feature)
- Rules: [Consensus, not voting](../../../product-team/knowledge-catalog/invariants/consensus-not-voting.md); [Consensus decision-making (common)](../../../management/knowledge-catalog/contracts/common-consensus-decision-making.md); [Coaching content stays behind the confidentiality wall](../policies/coaching-content-stays-behind-confidentiality-wall.md)
- Decisions: Business Support domain map, Decisions from review, "Where does one of the team's own hiring decisions go when the team cannot reach consensus on it?" (5 December 2026), "What is shared on escalation?", "Does Business Support lead emergencies that cross teams?". Management domain map, Decisions from review, the rows of 5 December 2026 on the route and on what the outcome of an escalation yields.
- Cross-domain contracts it relies on: [`consensus-decisions-escalation-to-governance-own-hiring-decisions-escalated.md`](consensus-decisions-escalation-to-governance-own-hiring-decisions-escalated.md) (draft), for hiring decisions. None for any other matter, none for the outcome coming back, and none for an emergency referral from this subdomain: no context-map row carries them (open questions 1 and 2).

## Open questions

1. No context-map row carries the escalation of a matter that is not a hiring decision from this subdomain, and none carries the Management Team's outcome back to the team for any matter. The Outputs and Inputs rows for them rest on the domain map and the graph relation only.
2. No context-map row carries an emergency referral from this subdomain (the Business Support map's row starts in Security operations & incident response), and nothing says what makes an issue one that "cannot wait for consensus".
3. Settled; no longer open: Business Support's own disagreement is facilitated by a Coaching & Advice member who is not party to it (steward survey, Coaching & Advice 6, 7 December 2026).
4. Settled; no longer open: no criteria for a "persistent deadlock" are needed. The steps that must come first are settled (open question 5), and any member may escalate once consensus facilitation has failed (precondition 2; steward survey, Conflict 4 and Coaching & Advice 1; open register 2, confirmation point 16).
5. Settled; no longer open: direct discussion and consensus facilitation come before escalation on every matter (coaching only where it applies), and the Management Team's outcome on a matter that is not a hiring decision is direction that returns the matter to the team, binding only on a reserved matter (Management `decisions-steward-survey.md`, Strategy & Governance 6 and 7; open register 2, pt2-039).
6. Settled; no longer open: an unresolved service complaint between teams uses the same route (Strategy & Governance 7; open register 2, pt2-039). The stage 4 gap of `bss:journey/service-complaint-resolution` is listed for the graph.
7. What an escalation record holds, and how a matter resting on a member's TMLU or on candidates is put without content that stays in the team.
8. Which Management role receives and resolves a Business Support escalation. (Governance resolves it by Management Team consensus, Strategy & Governance 6; the role is a role question.)
9. Settled in part: any member may escalate once facilitation has failed (Strategy & Governance 7). How the members otherwise show that consensus has failed is not recorded.
10. What happens when the team resolves the issue itself after escalating. Settled: a team that still cannot reach consensus after the matter is returned to it sends it to The Board with each member's position (guarantee 9; open register 2, pt2-039), and the board's answer binds the team (The Board, C-02 A), except on a hiring decision, where it is direction and the team must still reach consensus (The Board, C-32). No operation records the referral to The Board (the Product Team and Technical Team each have one: Q-087; none was proposed for Business Support).
11. Whether the escalation record drafted here and the process history reported from Consensus facilitation & escalation support (`bss:capability/escalation-process-history`) are one report when the escalating team is Business Support itself.
12. Guarantee 8 has no scenario.
