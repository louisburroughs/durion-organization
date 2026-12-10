---
id: tech:catalog/contract/escalation-to-management
status: draft
steward: TBD
version: 0.1.0
supersedes:
contract_kind: capability
capability: tech:capability/escalation-to-management
graph_nodes: [tech:capability/escalation-to-management]
sources:
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (tech-066)
  - ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (tech2-019)
  - ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (pt2-039)
  - ontologies/management/domain-models/reviews/open-register-2/CONFIRMATIONS.md (16)
  - ontologies/management/domain-models/decisions-steward-survey.md (Strategy & Governance 6)
  - ontologies/management/domain-models/decisions-steward-survey.md (Strategy & Governance 7)
  - tech:catalog/capability/escalation-to-management
  - tech:catalog/specification/escalation-to-management
  - tech:catalog/capability/consensus-decision-making
  - mgmt:catalog/contract/common-consensus-decision-making
  - pt:catalog/invariant/consensus-not-voting
  - ontologies/technical/domain-models/domain-map.md
  - ontologies/technical/domain-models/context-map.md
  - ontologies/technical/domain-models/journey-map.md
  - ontologies/technical/knowledge-graph/graph.yaml
  - ontologies/management/domain-models/domain-map.md
  - ontologies/management/domain-models/context-map.md
  - ontologies/business-support/domain-models/domain-map.md
  - ontologies/technical/domain-models/decisions-steward-survey.md (Team Management 3)
  - ontologies/technical/domain-models/decisions-steward-survey.md (Talent Development 6)
  - ontologies/technical/domain-models/decisions-steward-survey.md (Experimentation & Innovation 12)
  - ontologies/management/domain-models/reviews/open-register-2/confirm-apply/BOARD-ANSWERS.md (C-02, C-06)
  - ontologies/management/domain-models/reviews/open-register-2/confirm-apply/ROUND-2-OUTCOME.md (Q-045, Q-086, Q-087)
---

# Escalation to Management: capability contract

Promises the Technical Team's members that an issue they cannot resolve by consensus is taken to the Management Team only on their own judgement that consensus has failed, that every such matter (a hiring decision, an overspend the team cannot cover, or any other) goes to consensus facilitation first, and that what comes back is direction and never the team's decision (Technical decisions from the steward survey, Team Management 3). Urgent cross-team issues that cannot wait for consensus are not escalated here: they stay in Emergency referral and response. It sits in **Consensus decisions & escalation** (Technical Team, Team Management domain). A persistent mentor shortfall is not escalated here: Advancement and transfer reporting carries it to the Management Team, and escalation follows only a failed consensus (Talent Development 6). `tech:journey/mentor-capacity` (stage 5) still lists this capability, which the decision changes (see the survey knock-on notes). The grouping of inputs and outputs is *Proposed*; the facts come from the cited sources.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The unresolved issue | A matter the team must decide collectively and has not decided | Consensus decisions & escalation (`tech:capability/consensus-decision-making`, its output "No decision") | depends on the matter; held in the team's own records | always |
| The members' judgement | That the team's members judge that consensus has failed | The team's members, with the Consensus facilitator (graph mode reason; no role in the graph stands for a member) | no | always |
| The steps already taken | Which steps the team has taken to resolve the issue (never the content of coaching) | Consensus decisions & escalation; assembled with AI assistance (graph mode reason) | depends on the matter | always |
| That consensus facilitation has been tried | That Business Support's consensus facilitation was tried on the matter and consensus is still not reached | Consensus facilitation & escalation support, Business Support Team (Technical context map, Business Support Team, row "Consensus facilitation when the team cannot reach consensus, on any matter"; Team Management 3) | no | always (Team Management 3) |
| An overspend the team cannot cover | That spending exceeds the operating budget and the team cannot cover it by its own adjustment | Team budget & profit-share allocation (`tech:capability/budget-tracking`) | no | when the matter is an overspend (Team Management 3) |
| The Management Team's outcome | What the Management Team returns on the escalated issue | Governance, Management Team (Technical context map, Management Team, row "Any matter escalated when consensus is still not reached after facilitation; the outcome back to the team, which must then agree itself") | depends on the matter | when an outcome is given |
| The board's answer | The board's answer on a matter the team sent to it through Governance | Governance, Management Team (`board-reporting` brings it in; `mgmt:operation/escalated-deadlock-resolution/hand-over-outcome` sends it on), on the row that carried the matter out (Technical context map, Management Team, the row "A matter the team still cannot agree after an escalation's outcome has returned it to the team, put to the board through Governance", made two-way: "...; the board's answer back through Governance"; second confirmation cycle, Q-086) | depends on the matter | when the board answers a matter the team sent to it |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The escalated issue | That the Technical Team has an issue it cannot resolve by consensus, what the issue is and which steps have been taken | Governance, Management Team. The context-map row "Any matter escalated when consensus is still not reached after facilitation" carries it for every matter (Team Management 3); a cross-domain contract is written for hiring decisions only (open question 1) | depends on the matter; what it may hold is Open (open question 6) |
| That the issue is escalated and still undecided | A fact about the issue | Consensus decisions & escalation (Consensus facilitator); the subdomain that raised the matter | no |
| The outcome as returned to the team | Direction to the team, for every matter: the outcome returns the matter to the team, which must then agree itself (Team Management 3) | Consensus decisions & escalation, for the team's own consensus and for recording (`tech:capability/team-decision-record-keeping`) | depends on the matter |
| A matter sent to the board | A matter the team still cannot agree after an escalation returned it, with each member's position; the status quo stands meanwhile | Governance, Management Team, which puts it to the board (open register 2, confirmation 6; second confirmation cycle, Q-087) | depends on the matter |
| The board's answer, as recorded | The board's answer, recorded as the board's answer and kept apart from the team's own consensus; it binds the team (second confirmation cycle, Q-086; The Board's answer C-02), except on a hiring decision: there the board's answer is direction, the team must still reach consensus, and nobody is handed over on the board's answer alone (The Board's answer C-32, 10 December 2026; the 5 December 2026 hiring rule stands) | Consensus decisions & escalation | depends on the matter |

## Preconditions

1. The team has sought consensus on the issue and has not reached it ("An issue the team cannot resolve by consensus is taken to the Management Team"; made true by `tech:capability/consensus-decision-making`, whose slot contract gives "No decision"). This holds for every matter; a persistent mentor shortfall is reported, not escalated (Talent Development 6).
2. The team's members judge that consensus has failed ("A drafted referral is not an escalation"; graph mode reason, a candidate). How the judgement is reached is Open (open question 8).
3. For every matter, a hiring decision and an overspend the team cannot cover included: Business Support's consensus facilitation has been tried and consensus is still not reached ("A hiring decision is escalated only after consensus facilitation"; "Any matter is escalated only after consensus facilitation"; Technical domain map and Management domain map, Decisions from review, 5 December 2026; Team Management 3).

## Guarantees

1. An issue that meets the preconditions is taken to the Management Team (Governance) for resolution ("An issue the team cannot resolve by consensus is taken to the Management Team"; Technical domain map, "Unresolved issues go to the Management Team").
2. The issue stays undecided in the team while it is escalated; no vote or tie-breaker settles it (same scenario; `pt:catalog/invariant/consensus-not-voting`; `mgmt:catalog/contract/common-consensus-decision-making`, guarantees 2 and 3).
3. No matter is escalated before Business Support's consensus facilitation has been tried ("A hiring decision is escalated only after consensus facilitation"; "Any matter is escalated only after consensus facilitation"; Team Management 3).
4. The outcome of an escalated matter is direction to the team and is never recorded or used as the team's decision: the team must reach consensus itself. For a hiring decision, no vacancy is opened and nobody is handed over for employment on the outcome alone ("The outcome of an escalated hiring decision returns the matter to the team"; "The outcome of any escalated matter returns it to the team"; Management domain map, Decisions from review, 5 December 2026; Team Management 3). On a matter other than a hiring decision this is also the Management Team's settled position: the outcome is direction that returns the matter to the team, binding only on a reserved matter, and a reserved matter is referred, not escalated (Management steward survey, Strategy & Governance 6 and 7; open register 2, pt2-039).
5. Nothing is taken to the Management Team on a draft alone: an AI agent may assemble the steps already taken and draft the referral, and the members judge and own the case ("A drafted referral is not an escalation").
6. It resolves nothing itself: the resolution sits in Governance (`mgmt:capability/escalated-deadlock-resolution`; Management domain map, Governance, "resolving escalated deadlocks"). No scenario.
7. An urgent cross-team issue that cannot wait for consensus is not escalated here; it stays in Emergency referral and response (`tech:capability/emergency-referral-and-response`; Team Management 3). No scenario.
8. Nothing is escalated on which the team has not failed to reach consensus: a persistent mentor shortfall is carried to the Management Team by Advancement and transfer reporting, not here (Talent Development 6).
10. If the team still cannot reach consensus after an escalation has returned a matter, there is no second escalation to Governance: nothing is decided for the team and the status quo stands, and the team sends the matter, with each member's position, to Governance, which puts it to The Board; Business Support's consensus facilitation may be offered again. It applies to every matter ("A team that still cannot agree after the matter is returned goes to The Board"; open register tech-066; the team's step is only the sending, putting the matter to the board is Governance's: open register 2, confirmation 6; second confirmation cycle, Q-087).
9. A failed consensus on a new research agenda takes the same route: the previous agenda stands meanwhile, Business Support's consensus facilitation advises, then Governance gives a new perspective and returns the matter to the team, which must agree itself (Experimentation & Innovation 12).
11. The board's answer on a matter the team sent to it comes back through Governance on the row that carried the matter out; the team records it as the board's answer, kept apart from its own consensus, and the answer binds the team ("The board's answer binds the team"; second confirmation cycle, 10 December 2026: Q-086 and The Board's answer C-02), except on a hiring decision: there the board's answer is direction, the team must still reach consensus, and nobody is handed over on the board's answer alone (The Board's answer C-32, 10 December 2026; the 5 December 2026 hiring rule stands). Principle 10 forbids a tie-breaker inside the team, not above it.

## Error behaviour

Codes with the prefix `tech` are defined in the Technical Team's [`errors.md`](errors.md); all `tech` codes below are new with this contract. No code is raised for criteria of a persistent deadlock: any member may escalate once facilitation has failed (Management Strategy & Governance 7; second confirmation cycle, Q-045).

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| The team has not sought consensus on the issue | `tech.not-ready.consensus-not-sought` | Nothing is escalated | Take the matter to the team's consensus decision (Consensus decision-making) |
| The team's members have not judged that consensus has failed (a draft exists, or one role alone proposes to escalate) | `tech.not-ready.failed-consensus-not-judged-by-members` | Nothing is taken to the Management Team; a draft stays in the team | Put the question to the team's members |
| A matter is to be escalated and Business Support's consensus facilitation has not been tried | `tech.not-ready.consensus-facilitation-not-tried` | The matter is not escalated and stays undecided | Ask Business Support for consensus facilitation first |
| A matter is to be escalated on which the team has not failed to reach consensus (for example a persistent mentor shortfall) | `tech.not-ready.consensus-not-sought` | Nothing is escalated (guarantee 8) | Take the matter to the team's consensus decision; a persistent mentor shortfall is reported in Advancement and transfer reporting (Talent Development 6) |
| The outcome of an escalated matter is to be recorded or used as the team's decision | `tech.declined.escalation-outcome-not-the-teams-decision` | Nothing stands as the team's decision; for a hiring decision, no vacancy is opened and nobody is handed over | Take the matter, with the direction, back to the team's consensus decision |
| An outcome is to be recorded and no issue has been escalated | `tech.not-found.no-escalated-issue` | Nothing is recorded | Check which issue is meant |
| A board's answer is to be recorded and the team has sent no such matter to the board | `tech.not-found.no-escalated-issue` | Nothing is recorded | Check which matter is meant |
| The team reaches consensus on the issue, or the matter falls away, after it has been escalated | `tech.withdrawn.escalated-issue-resolved-in-team` | Open; the handling is not recorded | Tell Governance; raise the open question (open question 9) |

An issue that is not a hiring decision raises no code of its own: it takes the same route as a hiring decision, on the context-map row for any matter (Team Management 3; `tech.undecided.escalation-procedure-not-defined` is no longer used here, open register 2, confirmation 16).

Business Support not telling the Management Team the process history is not an error of this capability: that exchange is between the two of them.

## Rules enforced

No policy or invariant in the Technical Team's catalog governs this capability.

- `pt:catalog/invariant/consensus-not-voting` (as far as the sources extend it to every team): guarantee 2.
- Guarantees 3 and 4 and precondition 3 rest on the decisions of 5 December 2026 (Technical and Management domain maps, Decisions from review), as carried by `mgmt:catalog/contract/common-consensus-decision-making`, guarantee 8; no policy or invariant in a catalog states them yet.
- Guarantee 5 and precondition 2 rest on the graph's mode and mode reason, which are candidates.

## Related capabilities

Edges to capabilities of `tech:journey/mentor-capacity` only.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| `tech:capability/consensus-decision-making` | precedes | `tech:capability/escalation-to-management` | Precondition 1: an issue is escalated after the team has sought consensus and not reached it (stage 3 before stage 5; Technical domain map, "Unresolved issues go to the Management Team"). Escalation follows only a failed consensus (Talent Development 6); whether the edge becomes `requires` is for the graph |

No edge to `tech:capability/advancement-and-transfer-reporting`: the persistent shortfall is reported there, not escalated here, and the `parallel_with` edge between the two is to be removed (Talent Development 6; listed in Talent Development's pass 1 notes for the graph). `mgmt:capability/escalated-deadlock-resolution` follows this capability and is not a capability of this journey.

## Links

- Capability entry: [`../capabilities/escalation-to-management.md`](../capabilities/escalation-to-management.md)
- Specification: [`../specifications/escalation-to-management.feature`](../specifications/escalation-to-management.feature)
- Rules: [Consensus, not voting](../../../product-team/knowledge-catalog/invariants/consensus-not-voting.md); [Consensus decision-making (common)](../../../management/knowledge-catalog/contracts/common-consensus-decision-making.md)
- Decisions: Technical domain map, Decisions from review, "Where does a hiring decision go when the team cannot reach consensus on it?" (5 December 2026). Management domain map, Decisions from review, "When a team other than a Product Team cannot reach consensus on a hiring decision ..., where does it go?" and "When a hiring decision has gone through consensus facilitation and escalation, does the outcome count as the team's own decision?" (5 December 2026). Business Support domain map, Decisions from review, "What is shared on escalation?".
- Cross-domain contracts it relies on: [`consensus-decisions-escalation-to-governance-hiring-decisions-escalated.md`](consensus-decisions-escalation-to-governance-hiring-decisions-escalated.md) (draft), for hiring decisions. None yet for any other matter or for the outcome coming back, although the context-map row for any matter carries both (open question 1).

## Open questions

1. *Narrowed (open register 2, confirmation 16):* the route is decided for every matter (Team Management 3) and the context-map row "Any matter escalated when consensus is still not reached after facilitation; the outcome back to the team, which must then agree itself" carries it both ways. What is left is work, not a decision: the cross-domain contract covers hiring decisions only and is not yet written for other matters or for the outcome coming back.
2. *Closed (Talent Development 6):* a persistent mentor shortfall is not escalated here; Advancement and transfer reporting carries it, and escalation follows only a failed consensus. `tech:journey/mentor-capacity`, stage 5, still lists this capability.
3. *Closed (Management Strategy & Governance 7; open register 2, confirmation 16):* direct discussion and consensus facilitation come before escalation, and any member may escalate once facilitation has failed, so no separate criteria for a persistent deadlock are asked and no code is raised for them. *The escalation procedure is closed* (Team Management 3 and the row for any matter; open register 2, confirmation 16).
4. *Closed (Team Management 3, 7 December 2026):* Business Support's consensus facilitation comes first for every matter.
5. *Closed (Team Management 3; Management Strategy & Governance 6; open register 2, pt2-039):* the Management Team's outcome returns the matter to the team for every matter, which must then agree itself; it binds only on a reserved matter, which is referred rather than escalated. *The board's answer is closed too (second confirmation cycle, Q-086 and C-02):* it comes back through Governance, is recorded as the board's answer apart from the team's consensus, and binds the team (guarantee 11), except on a hiring decision: there the board's answer is direction, the team must still reach consensus, and nobody is handed over on the board's answer alone (The Board's answer C-32, 10 December 2026; the 5 December 2026 hiring rule stands).
6. What an escalation holds, and how a matter resting on a member's TMLU or on candidates is put without content that stays in the team.
7. Which Management role receives and resolves a Technical Team escalation.
8. How the members' judgement that consensus has failed is reached, and whether one member may escalate.
9. What happens when the team resolves the issue itself after escalating. *The second half is closed (open register tech-066):* if the team still cannot reach consensus after a matter is returned to it, there is no second escalation; the status quo stands and the matter goes through Governance to The Board with each member's position (guarantee 10). The referral is recorded by `record-board-referral` in the tool design (open register 2, tech2-019), its output going to Governance (Q-087), on the Technical context map row "A matter the team still cannot agree after an escalation's outcome has returned it to the team, put to the board through Governance"; the board's answer is recorded by `record-board-answer` (Q-086; The Board's answer C-06). The first half (the team resolves the issue itself after escalating) stays open.
10. Guarantee 6 has no scenario.
