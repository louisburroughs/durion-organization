---
id: tech:catalog/contract/escalation-to-management
status: accepted
steward: tech:role/consensus-facilitator
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: tech:capability/escalation-to-management
graph_nodes: [tech:capability/escalation-to-management]
sources:
  - ontologies/management/domain-models/reviews/open-register-3/REVISIT.md (E-0 to E-3)
  - ontologies/management/domain-models/reviews/open-register-3/FINAL-SET.md (R-55, tech3-078)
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
  - ontologies/management/domain-models/reviews/open-register-2/confirm-apply/BOARD-ANSWERS.md (C-02, C-06, C-32)
  - ontologies/management/domain-models/reviews/open-register-2/confirm-apply/ROUND-2-OUTCOME.md (Q-045, Q-086, Q-087)
  - ontologies/management/domain-models/reviews/open-register-4/FINAL-SET.md (tech4-041, tech4-045, bss4-059, C54)
  - ontologies/management/domain-models/reviews/open-register-4/BOARD-ANSWERS.md (P-09, P-34, P-35, R-12)
  - tech:catalog/contract/consensus-decisions-escalation-to-governance-escalated-matters
  - ontologies/management/domain-models/reviews/open-register-5/FINAL-SET.md (tech5-035, tech5-036, tech5-037, tech5-038)
---

# Escalation to Management: capability contract

Promises the Technical Team's members that an issue they cannot resolve by consensus is taken to the Management Team only on their own judgement that consensus has failed, and that every such matter (a hiring decision, an overspend the team cannot cover, or any other) goes to Business Support's consensus facilitation first (Technical decisions from the steward survey, Team Management 3). What comes back is the **Management Team's decision**: it binds the team only on a decision that belongs to the team, after the team and Business Support's facilitation have both failed (K-03); on a hiring decision it is input and the matter goes back to the team, which must still reach consensus (The Board, 10 December 2026, `open-register-3/REVISIT.md`, E-0 to E-3). The team never sends a matter to the board of directors itself. The decision is the Management Team's decision, taken in Escalated deadlock resolution (`mgmt:capability/escalated-deadlock-resolution`, in Governance; fourth open register, tech4-041); the Management Team's Consensus facilitator receives the matter (R-12, 11 December 2026). Urgent cross-team issues that cannot wait for consensus are not escalated here: they stay in Emergency referral and response. It sits in **Consensus decisions & escalation** (Technical Team, Team Management domain). A persistent mentor shortfall is not escalated here: Advancement and transfer reporting carries it to the Management Team, and escalation follows only a failed consensus (Talent Development 6). The grouping of inputs and outputs is *Proposed*; the facts come from the cited sources.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The unresolved issue | A matter the team must decide collectively and has not decided | Consensus decisions & escalation (`tech:capability/consensus-decision-making`, its output "No decision") | depends on the matter; held in the team's own records | always |
| The members' judgement | That the team's members judge that consensus has failed | The team's members, with the Consensus facilitator (graph mode reason; no role in the graph stands for a member) | no | always |
| The steps already taken | Which steps the team has taken to resolve the issue (never the content of coaching) | Consensus decisions & escalation; assembled with AI assistance (graph mode reason) | depends on the matter | always |
| That facilitation has been tried | That Business Support's consensus facilitation (a Coaching & Advice member, outside the debate, helps the team reach consensus) was tried on the matter and consensus is still not reached | Consensus facilitation & escalation support, Business Support Team (Technical context map, Business Support Team, row "Consensus facilitation when the team cannot reach consensus, on any matter"; Team Management 3; E-0). Read from the team's own closed facilitation request record (guarantee 12; tech4-045) | no | always (Team Management 3) |
| The team's facilitation request | That the team, or a member, asked Business Support for consensus facilitation on the matter, with the Service request intake reference | The Consensus facilitator (Consensus decisions & escalation) | no | when the team asks for facilitation (fourth open register, tech4-045) |
| Help has ended | Business Support's notice that the facilitation help on the request has ended; it carries no outcome and nothing said (`bss:event/consensus-facilitation/help-ended`) | Consensus facilitation & escalation support, Business Support Team | no | when Business Support sends it; never a precondition of the team's own decision (bss3-042; P-17) |
| An overspend the team cannot cover | That spending exceeds the operating budget and the team cannot cover it by its own adjustment | Team budget & profit-share allocation (`tech:capability/budget-tracking`) | no | when the matter is an overspend (Team Management 3) |
| The Management Team's decision | What the Management Team decides on the escalated matter, taken in Escalated deadlock resolution (tech4-041) | Governance, Management Team, through `mgmt:operation/escalated-deadlock-resolution/hand-over-outcome` (Technical context map, Management Team, row for any matter escalated after facilitation, with the decision back; cross-domain contract `consensus-decisions-escalation-to-governance-escalated-matters`) | depends on the matter | when the Management Team has decided |
| The board of directors' answer, given on the Management Team's referral | The board of directors' answer on the team's matter, where the Management Team itself could not agree and referred it (K-07); it reaches the team on the same row and by the same operation as the Management Team's decision (mgmt4-035 A; bss4-059; C54) | Governance, Management Team | depends on the matter | when the Management Team referred the matter and the board of directors has answered |
| Notice that the matter has stalled | That the escalated matter has stalled and which step it is at, and nothing else: given at once if the Management Team finds it cannot agree, and in any case after 10 working days with no Management decision, then every 10 working days (P-09, The Board, 11 December 2026) | Governance, Management Team (Management context map row "the decision back to the team, with notice that a matter has stalled") | no | when the matter stalls |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The escalated issue | That the Technical Team has an issue it cannot resolve by consensus, what the issue is and which steps have been taken | Governance, Management Team, for the Management Team's decision; the Management Team's Consensus facilitator receives it (R-12). The context-map row for any matter carries it (Team Management 3); cross-domain contracts: `consensus-decisions-escalation-to-governance-hiring-decisions-escalated` for a hiring decision, `consensus-decisions-escalation-to-governance-escalated-matters` for any other matter and the decision back (fourth open register, tech4-021) | only the personal data the matter needs (P-35 item 6): a member is named only at that member's request, a candidate only by applicant reference; it holds P-35's six items (guarantee 15) |
| The team's facilitation request, recorded and later closed | That the team asked for facilitation, with the Service request intake reference; closed when help has ended. It stores no outcome and nothing said in facilitation | Consensus decisions & escalation (Consensus facilitator) | no |
| That the issue is escalated and still undecided | A fact about the issue | Consensus decisions & escalation (Consensus facilitator); the subdomain that raised the matter | no |
| The Management Team's decision, as recorded | The decision, recorded by the Consensus facilitator as the Management Team's decision (or, where the Management Team referred the matter, as "The board of directors' answer, given on the Management Team's referral") and kept apart from the team's own consensus. It binds the team only on a decision that belongs to it, after the team and facilitation have both failed (K-03); on a hiring decision it is input, the matter goes back to the team, the team must still reach consensus, and no vacancy is opened and nobody is handed over on it alone (E-2; the 5 December 2026 hiring rule stands) | Consensus decisions & escalation, for carrying out, or, on a hiring decision, for the team's own consensus (`tech:capability/team-decision-record-keeping`) | depends on the matter |
| The withdrawal | That the escalated matter is settled in the team, and when; nothing more (*Proposed:* event `tech:event/escalation-to-management/escalation-withdrawn`, candidate wording; tech5-038) | Governance, Management Team (same row as the escalation) | no |

## Preconditions

1. The team has sought consensus on the issue and has not reached it ("An issue the team cannot resolve by consensus is taken to the Management Team"; made true by `tech:capability/consensus-decision-making`, whose slot contract gives "No decision"). This holds for every matter; a persistent mentor shortfall is reported, not escalated (Talent Development 6).
2. The team's members judge that consensus has failed ("A drafted referral is not an escalation"). A deadlock counts as persistent once facilitation has been tried and has ended and the team states it still has no consensus (P-34); any member may escalate once facilitation has failed (Management Strategy & Governance 7).
3. For every matter, a hiring decision and an overspend the team cannot cover included: Business Support's consensus facilitation (a Coaching & Advice member, outside the debate, helps the team reach consensus) has been tried and consensus is still not reached ("A hiring decision is escalated only after consensus facilitation"; "Any matter is escalated only after consensus facilitation"; Technical domain map and Management domain map, Decisions from review, 5 December 2026; Team Management 3; E-0).
4. For a withdrawal: the issue is escalated and still undecided, and the team's own consensus on it is recorded in Team decision record keeping (`tech:capability/team-decision-record-keeping`; tech5-038, as pt4-038 for the Product Team). No scenario yet.

## Guarantees

1. An issue that meets the preconditions is taken to the Management Team (Governance) for a decision ("An issue the team cannot resolve by consensus is taken to the Management Team"; E-0). The Consensus facilitator sends it (E-3; R-55).
2. The issue stays undecided in the team while it is escalated; no vote or tie-breaker inside the team settles it (same scenario; `pt:catalog/invariant/consensus-not-voting`; `mgmt:catalog/contract/common-consensus-decision-making`, guarantees 2 and 3).
3. No matter is escalated before Business Support's consensus facilitation has been tried ("A hiring decision is escalated only after consensus facilitation"; "Any matter is escalated only after consensus facilitation"; Team Management 3).
4. The Management Team's decision binds the team only on a decision that belongs to the team, after the team and Business Support's facilitation have both failed to reach consensus (E-2, K-03). A matter that does not belong to a team (a reserved matter) is not decided this way. It cannot stand in for a member's own agreement to a TMLU (K-05). It is recorded as the Management Team's decision, never as the team's own consensus. On a hiring decision it is input and the matter goes back to the team: the team must reach consensus itself, and no vacancy is opened and nobody is handed over for employment on it alone ("The outcome of an escalated hiring decision returns the matter to the team"; Management domain map, Decisions from review, 5 December 2026; C-32, kept by E-2). This supersedes the earlier position that the outcome is direction on every matter, binding only on a reserved matter (Team Management 3 as worded; Management Strategy & Governance 6, replaced by K-03 for team decisions; open register 2, pt2-039; `REVISIT.md` section 3).
5. Nothing is taken to the Management Team on a draft alone: an AI agent may assemble the steps already taken and draft the referral, and the members judge and own the case ("A drafted referral is not an escalation").
6. It decides nothing itself: the decision is the Management Team's decision, taken in Escalated deadlock resolution (`mgmt:capability/escalated-deadlock-resolution`, in Governance; tech4-041). The Management Team's Consensus facilitator (`mgmt:role/management-consensus-facilitator`) receives the matter, checks that facilitation took place, frames it for the Management Team's consensus and records the decision (R-12); the CEO stays accountable for that process and the outcome stays the Management Team's (R-20). No scenario.
7. An urgent cross-team issue that cannot wait for consensus is not escalated here; it stays in Emergency referral and response (`tech:capability/emergency-referral-and-response`; Team Management 3). No scenario.
8. Nothing is escalated on which the team has not failed to reach consensus: a persistent mentor shortfall is carried to the Management Team by Advancement and transfer reporting, not here (Talent Development 6).
9. A failed consensus on a new research agenda takes the same route: the previous agenda stands meanwhile, Business Support's consensus facilitation advises, then the Management Team decides (Experimentation & Innovation 12, as changed by E-0 to E-2).
10. The team never sends a matter to the board of directors. The board of directors weighs in only when the Management Team itself cannot reach consensus, and that referral and the board of directors' answer are recorded on the Management side (E-0, E-3). This supersedes open register tech-066, open register 2 tech2-019 and confirmation 6, and the second confirmation cycle's Q-086 and Q-087 as far as they had the team send a matter to the board of directors ("A team never sends a matter to the board of directors").
11. The Consensus facilitator records the Management Team's decision when it comes back, kept apart from the team's own consensus (E-3; R-55). It records nothing on a matter the team did not escalate.
12. When the team, or a member, asks Business Support for consensus facilitation, the Consensus facilitator records the request with its Service request intake reference; Business Support's "help has ended" closes that record, whether or not the facilitation brought consensus. The record stores no outcome and nothing said in facilitation, and help ended is never a precondition of the team's own decision (fourth open register, tech4-045; bss3-042; P-17). A closed request is the team's evidence that facilitation was tried (precondition 3).
13. Where the Management Team could not agree and referred the matter to the board of directors, the board of directors' answer reaches the team on the same row as the Management Team's decision and is recorded as "The board of directors' answer, given on the Management Team's referral", apart from the team's own consensus. It binds the team on a decision that belongs to it, and on a hiring decision it is input (K-03, K-04; mgmt4-035 A; bss4-059; C54). The team itself sends nothing to the board of directors (guarantee 10).
14. A notice that the matter has stalled is recorded as the matter's state (escalated and still undecided, at the step named), never as a decision; the matter stays undecided in the team (guarantee 2; P-09).
15. An escalation holds P-35's six items, in order, and nothing more: (1) the decision needed, the options and the date needed; (2) why it belongs to the team and is not a reserved matter; (3) the steps taken, including that facilitation was held and has ended (date of the help-ended notice), with no content of coaching or facilitation; (4) the positions on the matter, without naming members unless a member asks to be named; (5) whether it is a hiring decision, so the outcome is input (K-03); (6) only the personal data the matter needs. A matter resting on a member's TMLU is put without the TMLU's content. The items are worded alike in the Product Team's and Business Support's escalation contracts; each team keeps its own contract (P-35, The Board, 11 December 2026; applied to the Technical Team by tech5-036 and tech5-035, fifth open register). No scenario yet.
16. When the team reaches consensus on an escalated issue itself before the Management Team's decision comes back, the team's consensus stands: the Consensus facilitator records it in Team decision record keeping, then withdraws the escalation, and Governance is told only that the matter is settled in the team, and when. A decision handed back before the withdrawal stands as recorded (binding, or input on a hiring decision). A decision that arrives after the withdrawal is not recorded (tech5-038, candidate wording, as pt4-038). No scenario yet.
17. The Management Team's decision comes back as one event for all three teams, `mgmt:event/escalated-deadlock-resolution/management-decision-returned`, emitted by `mgmt:operation/escalated-deadlock-resolution/hand-over-outcome` and consumed by `record-escalation-outcome`; it says whether the matter was a hiring decision (input) or not (binding) (tech5-037; the id agreed under pt5-042). No scenario.

Principle 10 forbids a tie-breaker inside the team, not above it.

## Error behaviour

Codes with the prefix `tech` are defined in the Technical Team's [`errors.md`](errors.md). No code is raised for criteria of a persistent deadlock: any member may escalate once facilitation has failed (Management Strategy & Governance 7; second confirmation cycle, Q-045).

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| The team has not sought consensus on the issue | `tech.not-ready.consensus-not-sought` | Nothing is escalated | Take the matter to the team's consensus decision (Consensus decision-making) |
| The team's members have not judged that consensus has failed (a draft exists, or one role alone proposes to escalate) | `tech.not-ready.failed-consensus-not-judged-by-members` | Nothing is taken to the Management Team; a draft stays in the team | Put the question to the team's members |
| A matter is to be escalated and Business Support's consensus facilitation has not been tried | `tech.not-ready.consensus-facilitation-not-tried` | The matter is not escalated and stays undecided | Ask Business Support for consensus facilitation first |
| A matter is to be escalated on which the team has not failed to reach consensus (for example a persistent mentor shortfall) | `tech.not-ready.consensus-not-sought` | Nothing is escalated (guarantee 8) | Take the matter to the team's consensus decision; a persistent mentor shortfall is reported in Advancement and transfer reporting (Talent Development 6) |
| The Management Team's decision is to be recorded as the team's own consensus, or its input on a hiring decision is to be used as the team's decision | `tech.declined.escalation-outcome-not-the-teams-decision` | Nothing is recorded as the team's own consensus; for a hiring decision, no vacancy is opened and nobody is handed over | Record it as the Management Team's decision; on a hiring decision, take the input back to the team's consensus decision |
| A decision is to be recorded and no issue has been escalated | `tech.not-found.no-escalated-issue` | Nothing is recorded | Check which issue is meant |
| *Proposed.* Help has ended arrives for a facilitation request this team has no record of | `tech.not-found.facilitation-request-not-recorded` (*Proposed*, tech4-045) | Nothing is closed | The Consensus facilitator checks the reference with Business Support |
| A Management Team decision (or the board of directors' answer on its referral) arrives after the team withdrew the escalation because it reached consensus itself | `tech.withdrawn.escalated-issue-resolved-in-team` (tech5-038, as pt4-038) | The decision is not recorded; the team's consensus stands (guarantee 16) | Nothing; Governance has the withdrawal |
| A withdrawal is asked for and no such issue is escalated | `tech.not-found.no-escalated-issue` (tech5-038) | Nothing is withdrawn | Check which issue is meant |

An issue that is not a hiring decision raises no code of its own: it takes the same route as a hiring decision, on the context-map row for any matter (Team Management 3; `tech.undecided.escalation-procedure-not-defined` is no longer used here, open register 2, confirmation 16).

Business Support not telling the Management Team the process history is not an error of this capability: that exchange is between the two of them.

## Rules enforced

No policy or invariant in the Technical Team's catalog governs this capability.

- `pt:catalog/invariant/consensus-not-voting` (as far as the sources extend it to every team): guarantee 2.
- Guarantees 3 and 4 and precondition 3 rest on the decisions of 5 December 2026 (Technical and Management domain maps, Decisions from review), as carried by `mgmt:catalog/contract/common-consensus-decision-making`, guarantee 8, and on The Board's escalation answers of 10 December 2026 (`open-register-3/REVISIT.md`, E-0 to E-3); no policy or invariant in a catalog states them yet.
- Guarantee 5 and precondition 2 rest on the specification's scenario "A drafted referral is not an escalation".

## Related capabilities

Edges in the graph.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| `tech:capability/consensus-decision-making` | precedes | `tech:capability/escalation-to-management` | Precondition 1: an issue is escalated after the team has sought consensus and not reached it (stage 3 before stage 5; Technical domain map, "Unresolved issues go to the Management Team"). Escalation follows only a failed consensus (Talent Development 6); whether the edge becomes `requires` is for the graph |
| `tech:capability/escalation-to-management` | triggers | `mgmt:capability/escalated-deadlock-resolution` | Guarantee 6 (tech4-041) |
| `tech:capability/budget-tracking` | triggers | `tech:capability/escalation-to-management` | An overspend the team cannot cover goes on the consensus route, through facilitation, to escalation (Team Management 3) |

No edge to `tech:capability/advancement-and-transfer-reporting`: the persistent shortfall is reported there, not escalated here (Talent Development 6).

## Links

- Capability entry: [`../capabilities/escalation-to-management.md`](../capabilities/escalation-to-management.md)
- Specification: [`../specifications/escalation-to-management.feature`](../specifications/escalation-to-management.feature)
- Rules: [Consensus, not voting](../../../product-team/knowledge-catalog/invariants/consensus-not-voting.md); [Consensus decision-making (common)](../../../management/knowledge-catalog/contracts/common-consensus-decision-making.md)
- Decisions: The Board's escalation answers, 10 December 2026 (`ontologies/management/domain-models/reviews/open-register-3/REVISIT.md`, section 3). Technical domain map, Decisions from review, "Where does a hiring decision go when the team cannot reach consensus on it?" (5 December 2026). Management domain map, Decisions from review, "When a team other than a Product Team cannot reach consensus on a hiring decision ..., where does it go?" and "When a hiring decision has gone through consensus facilitation and escalation, does the outcome count as the team's own decision?" (5 December 2026). Business Support domain map, Decisions from review, "What is shared on escalation?".
- Cross-domain contracts it relies on: [`consensus-decisions-escalation-to-governance-hiring-decisions-escalated.md`](consensus-decisions-escalation-to-governance-hiring-decisions-escalated.md) (draft), for hiring decisions; [`consensus-decisions-escalation-to-governance-escalated-matters.md`](consensus-decisions-escalation-to-governance-escalated-matters.md) (draft, fourth open register, tech4-021), for any other matter and for the Management Team's decision, the board of directors' answer on its referral and the stalled notice coming back; Business Support's `bss:catalog/contract/consensus-facilitation-escalation-support-to-tech-consensus-decisions-escalation-consensus-facilitation`, for the facilitation request and help ended.

## Open questions

1. *Closed (fourth open register, tech4-021):* the route is decided for every matter (Team Management 3; E-0) and the context-map row for any matter carries it both ways; the cross-domain contract for any other matter and the decision back is written (`consensus-decisions-escalation-to-governance-escalated-matters`). No contract is written for a matter sent to the board of directors by the team, which never happens (E-0). *Closed (tech5-037):* the decision comes back as `mgmt:event/escalated-deadlock-resolution/management-decision-returned` (guarantee 17).
2. *Closed (Talent Development 6):* a persistent mentor shortfall is not escalated here; Advancement and transfer reporting carries it, and escalation follows only a failed consensus.
3. *Closed (Management Strategy & Governance 7; open register 2, confirmation 16):* direct discussion and consensus facilitation come before escalation, and any member may escalate once facilitation has failed, so no separate criteria for a persistent deadlock are asked and no code is raised for them. *The escalation procedure is closed* (Team Management 3 and the row for any matter; open register 2, confirmation 16).
4. *Closed (Team Management 3, 7 December 2026):* Business Support's consensus facilitation comes first for every matter.
5. *Closed (The Board, 10 December 2026, E-2 and K-03):* the Management Team's decision binds the team only on a decision that belongs to it, after the team and facilitation have both failed; on a hiring decision it is input and the matter goes back to the team, which must still reach consensus (guarantee 4). A matter that does not belong to a team (a reserved matter) is not decided this way. K-03 replaces Strategy & Governance 6 for team decisions.
6. What an escalation holds, and how a matter resting on a member's TMLU or on candidates is put, without content that stays in the team. *Narrowed (P-35, The Board, 11 December 2026, asked for the Product Team, pt4-076):* an escalation holds six items, in order: the decision needed, the options and the date needed; why it belongs to the team and is not a reserved matter; the steps taken, including that facilitation was held and has ended (date of the help-ended notice), with no content of coaching or facilitation; the positions, without naming members unless a member asks to be named; whether it is a hiring decision, so the outcome is input (K-03); only the personal data the matter needs. *Closed (tech5-036, fifth open register, 11 December 2026):* P-35 applies to the Technical Team as written (guarantee 15).
7. *Closed (fourth open register, tech4-041 a; R-12, 11 December 2026):* the matter stays with Governance: `mgmt:capability/escalated-deadlock-resolution` stands for the Management Team's decision. The Management Team's Consensus facilitator receives the matter and records the decision; the CEO is accountable for the process and the outcome stays the Management Team's (R-20).
8. *Closed (P-34, The Board, 11 December 2026; Management Strategy & Governance 7):* a deadlock counts as persistent once facilitation has been tried and has ended and the team states it still has no consensus; any member may escalate once facilitation has failed (precondition 2).
9. What happens when the team resolves the issue itself after escalating. *Settled (K-04):* when a hiring decision still has no consensus after the Management Team's input, no vacancy is opened and nobody is handed over until the team agrees; the team may withdraw the need. The earlier answer (the team sends the matter to the board of directors with each member's position; open register tech-066, tech2-019, Q-087) is superseded by E-0. *Settled (tech5-038, fifth open register):* when the team reaches consensus itself, its consensus stands and the escalation is withdrawn (guarantee 16; operation `withdraw-escalation`). What happens if the matter falls away without a consensus is not stated beyond K-04 for a hiring decision.
10. Guarantee 6 has no scenario.
