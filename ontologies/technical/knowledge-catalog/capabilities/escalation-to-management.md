---
id: tech:catalog/capability/escalation-to-management
status: draft
steward: TBD
version: 0.1.0
graph_nodes: [tech:capability/escalation-to-management]
sources:
  - ontologies/management/domain-models/reviews/open-register-3/REVISIT.md (E-0 to E-3)
  - ontologies/management/domain-models/reviews/open-register-3/FINAL-SET.md (R-20, R-55)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (tech-066)
  - ontologies/management/domain-models/reviews/open-register-2/CONFIRMATIONS.md (16)
  - mgmt:rag/organizational-operating-model
  - ontologies/technical/domain-models/domain-map.md
  - ontologies/technical/domain-models/context-map.md
  - ontologies/technical/domain-models/journey-map.md
  - ontologies/technical/knowledge-graph/graph.yaml
  - ontologies/management/domain-models/domain-map.md
  - ontologies/management/domain-models/context-map.md
  - ontologies/management/domain-models/journey-map.md
  - ontologies/business-support/domain-models/domain-map.md
  - ontologies/business-support/domain-models/context-map.md
  - ontologies/business-support/domain-models/journey-map.md
  - mgmt:catalog/capability/common-consensus-decision-making
  - mgmt:catalog/contract/common-consensus-decision-making
  - tech:catalog/capability/consensus-decision-making
  - ontologies/technical/domain-models/decisions-steward-survey.md (Team Management 3)
  - ontologies/technical/domain-models/decisions-steward-survey.md (Talent Development 6)
  - ontologies/technical/domain-models/decisions-steward-survey.md (Experimentation & Innovation 12)
  - ontologies/management/domain-models/reviews/open-register-4/FINAL-SET.md (tech4-041, tech4-045, bss4-059, C54)
  - ontologies/management/domain-models/reviews/open-register-4/BOARD-ANSWERS.md (P-09, P-35, R-12)
  - ontologies/management/domain-models/reviews/open-register-5/FINAL-SET.md (tech5-035, tech5-036, tech5-037, tech5-038)
---

# Escalation to Management

Taking issues the Technical Team cannot resolve by consensus to the Management Team for resolution. *Keeping enough experienced mentors* lists it at its last stage, "Report of a persistent shortfall to the Management Team"; since Talent Development 6 the shortfall is reported by Advancement and transfer reporting and not escalated here.

## Where it sits

Subdomain **Consensus decisions & escalation**, in the Technical Team's **Team Management** domain ("Making the team's own collective decisions by consensus. Unresolved issues go to the Management Team", Technical domain map). The subdomain says where the responsibility sits; it does not act.

The graph relates the capability to:

- Governance, Management Team: "destination and resolution of escalated issues" ("resolving escalated deadlocks", Management domain map, Governance).
- Consensus facilitation & escalation support, Business Support Team: "support for the escalation and the steps before it".

The context maps carry escalation of **any matter** on one two-way row with Governance: the matter the team still cannot agree after Business Support's facilitation, sent for the Management Team's decision, and the decision back, with notice that a matter has stalled (Technical and Management context maps, E-0 to E-3). The decision is the Management Team's decision, taken in Escalated deadlock resolution (fourth open register, tech4-041). Two cross-domain contracts realize the row: one for hiring decisions, one for any other matter and the decision back (tech4-021).

## Roles

All candidates from the graph; none is agreed.

- **Accountable:** Consensus facilitator (`tech:role/consensus-facilitator`): "convening and facilitating the Technical Team's own consensus decisions, without authority over members, and ... preparing an unresolved issue for escalation to the Management Team" (graph).
- **Contributing:** none in the graph.
- **Sends the matter and records the Management Team's decision:** the Consensus facilitator (The Board's escalation answer E-3; R-55, 10 December 2026).
- **Who judges and owns the case:** the Technical Team's members ("Members judge that consensus has failed and own the case", graph mode reason). No role in the graph stands for "a member", so none is named.
- **In `tech:journey/mentor-capacity`, stage 5:** Talent pathway steward (`tech:role/talent-pathway-steward`) and Consensus facilitator.
- **On the other side:** R-12 (The Board, 11 December 2026): the Management Team's Consensus facilitator (`mgmt:role/management-consensus-facilitator`) receives the escalation, checks that facilitation took place (P-17), frames it for the Management Team's consensus under the conflict-of-interest rule and the executive decision list, and records the decision (and the referral to the board of directors if the Management Team cannot agree, K-07); the CEO stays accountable for the process (R-20); the Governance rules steward (`mgmt:role/governance-rules-steward`) contributes by checking whether the matter is reserved. In `tech:journey/unresolved-issue-escalation`, stage 3 still names the Chief executive officer and the Governance rules steward, with the gap "Which Management role resolves a Technical Team deadlock is not agreed"; aligning the stage to R-12 is a graph change for the steward.

## How it is done

Candidate, from the graph: mode **AI-assisted**; provider **in-house**. Reason given there: "Members judge that consensus has failed and own the case; AI can assemble the steps already taken and draft the referral."

So an AI agent may assemble the steps already taken and draft the referral in a session a person is driving; it neither judges that consensus has failed nor takes an issue to the Management Team.

## Starts when

The team cannot reach consensus on an issue after the steps available to it (`tech:journey/unresolved-issue-escalation`, trigger). In the journeys that use it:

- `tech:journey/mentor-capacity`, stage 5: not a start. A persistent mentor shortfall is carried to the Management Team by Advancement and transfer reporting; escalation follows only a failed consensus (Talent Development 6).
- A failed consensus on a new research agenda, after Business Support's consensus facilitation has advised; the previous agenda stands meanwhile (Experimentation & Innovation 12).
- `tech:journey/tmlu-commitment-shortfall`, stage 5: a shortfall or dispute over TMLU commitments is still unresolved.
- A hiring decision (to open a vacancy, or to select a candidate) on which consensus is still not reached after Business Support's consensus facilitation (Technical domain map, Decisions from review, 5 December 2026).

## Ends when

The issue has been taken to the Management Team (Governance) for a decision, and the Consensus facilitator has recorded the Management Team's decision when it comes back (The Board's escalation answer E-3; R-55; the operation `record-escalation-outcome`). `tech:journey/unresolved-issue-escalation` puts the carrying out in Team decision record keeping and Team work planning (stage 4).

The decision is not this capability: it is Escalated deadlock resolution (`mgmt:capability/escalated-deadlock-resolution`), in Governance, for which the CEO is accountable and whose outcome stays the Management Team's (R-20).

## Exceptions

Settled by a source:

- **A hiring decision goes to consensus facilitation first.** "Business Support's consensus facilitation first (Consensus facilitation & escalation support), then escalation to the Management Team (Governance)" (Technical domain map and Management domain map, Decisions from review, 5 December 2026).
- **The Management Team's decision binds the team only on a decision that belongs to the team, once the team and Business Support's facilitation have both failed to reach consensus; on a hiring decision it is input and the matter goes back to the team** (The Board, 10 December 2026, E-2 and K-03; K-03 replaces Strategy & Governance 6 for team decisions). A matter that does not belong to a team (a reserved matter) is not decided this way. It is recorded as the Management Team's decision, never as the team's own consensus.
- **The outcome of an escalated hiring decision is not the team's decision.** "It only returns the matter to the team. The escalation gives input; the team must then reach consensus itself before anything proceeds. No vacancy is opened and nobody is handed over for employment on the outcome of an escalation alone" (Management domain map, Decisions from review, 5 December 2026).
- **The matter stays undecided in the team meanwhile.** A matter without consensus is not a decision of the team, and no vote or tie-breaker settles it ([Consensus decision-making (common)](../../../management/knowledge-catalog/capabilities/common-consensus-decision-making.md), guarantees 2 and 3).
- **What Business Support tells the Management Team is the process history only.** "The Management Team talks with Business Support on escalation to learn which earlier steps have been taken. Only that process history is shared, not the content of coaching" (Business Support domain map, Decisions from review, "What is shared on escalation?"). That exchange is between Business Support and the Management Team; it is not this capability.
- **A matter that crosses teams or cannot wait for consensus** is a different capability: Emergency referral and response (`tech:capability/emergency-referral-and-response`).
- **A conduct complaint** is not escalated here; complaint intake sits in Employment & separation (Management Team) (`tech:journey/conflict-of-interest-declaration`, stage 3).
- **Every matter takes the hiring route.** Any matter the Technical Team cannot settle by consensus, an overspend it cannot cover included, goes to Business Support's consensus facilitation, then to the Management Team for a decision; urgent cross-team issues stay in Emergency referral and response (Technical decisions from the steward survey, Team Management 3; E-0). The decision binds the team only on a decision that belongs to it, after the team and facilitation have both failed (E-2, K-03), and on a hiring decision it is input that goes back to the team; this replaces Team Management 3's wording that the outcome returns every matter to the team.
- **A team never sends a matter to the board of directors.** the board of directors weighs in only when the Management Team itself cannot reach consensus, and that referral is recorded on the Management side (E-0, E-3).

Not settled; each is an open question:

- *Settled (Management Strategy & Governance 7; Team Management 3; open register 2, confirmation 16):* no separate criteria for a persistent deadlock are asked; any member may escalate once consensus facilitation has failed.
- *Superseded (The Board, 10 December 2026, `open-register-3/REVISIT.md`, E-0 to E-3):* open register tech-066 (the team sends the matter to the board of directors with each member's position) and the second confirmation cycle's Q-086, Q-087, C-02 and C-06 (the board's answer recorded by the team with `record-board-answer`) no longer apply: the Management Team decides, and the operations `record-board-referral` and `record-board-answer` are removed from the tool design.
- **Settled (The Board, K-04, 10 December 2026):** when a hiring decision still has no consensus after the Management Team's input, no vacancy is opened and nobody is handed over until the team agrees; the team may withdraw the need.
- **The team withdraws an escalation it settles itself (tech5-038, fifth open register, 11 December 2026).** When the team reaches consensus on an escalated issue before the Management Team's decision comes back, the Consensus facilitator records the team's consensus, then withdraws the escalation; Governance is told only that the matter is settled in the team, and when.
- **Settled (The Board, K-05):** a Management Team decision cannot stand in for a member's own agreement to a TMLU; the TMLU is not agreed until the member agrees.
- **Facilitation, not mediation (The Board, K-01):** Business Support's step is a Coaching & Advice member, outside the debate, helping the team reach consensus; Business Support carries no messages between sides.
- **The team's facilitation request (fourth open register, tech4-045):** the Consensus facilitator records the team's request for facilitation and closes it when Business Support's "help has ended" arrives, whether or not consensus was reached. Help ended is never a precondition of the team's own decision.
- **The board of directors' answer on the Management Team's referral (bss4-059; C54):** it comes back on the same row as the Management Team's decision and is recorded as "The board of directors' answer, given on the Management Team's referral", apart from the team's own consensus; it binds the team on a decision that belongs to it, and on a hiring decision it is input.
- **A stalled matter (P-09, 11 December 2026):** the team is told at once if the Management Team finds it cannot agree, and in any case after 10 working days with no decision, then every 10 working days; the notice says only that the matter has stalled and at which step, and the matter stays undecided.

## Rules it depends on

No rule in the Technical Team's catalog governs this capability, and none was written.

- [Consensus, not voting](../../../product-team/knowledge-catalog/invariants/consensus-not-voting.md) (Product Team catalog), as far as the sources extend it to every team: an unresolved matter is undecided, never outvoted.
- [Consensus decision-making (common)](../../../management/knowledge-catalog/capabilities/common-consensus-decision-making.md), guarantee 8 of its contract: the route for a hiring decision and what its outcome yields.
- Recorded decisions with no catalog entry, cited directly: Technical domain map, Decisions from review, "Where does a hiring decision go when the team cannot reach consensus on it?" (5 December 2026); Management domain map, Decisions from review, "When a hiring decision has gone through consensus facilitation and escalation, does the outcome count as the team's own decision?" (5 December 2026); Business Support domain map, Decisions from review, "What is shared on escalation?".

The operating model's section "Consensus, not voting" ("an unresolved issue must be escalated to the Management Team") is evidence, not policy.

## Used by

- `tech:journey/mentor-capacity`, "Keeping enough experienced mentors", stage 5, Report of a persistent shortfall to the Management Team.
- Other journeys in the graphs, not taken through phase 5 yet: `tech:journey/unresolved-issue-escalation` (stage 2), `tech:journey/tmlu-commitment-shortfall` (5); Business Support's `bss:journey/escalation-support` (1); the Management Team's `mgmt:journey/escalated-deadlock-resolution` (3). The full list is in [`../../domain-models/journey-map.md`](../../domain-models/journey-map.md).

## Specification

[`../specifications/escalation-to-management.feature`](../specifications/escalation-to-management.feature)

## Contract

[`../contracts/escalation-to-management.md`](../contracts/escalation-to-management.md) (draft). The crossing of an escalated hiring decision to the Management Team: [`../contracts/consensus-decisions-escalation-to-governance-hiring-decisions-escalated.md`](../contracts/consensus-decisions-escalation-to-governance-hiring-decisions-escalated.md) (draft); of any other matter, with the decision back: [`../contracts/consensus-decisions-escalation-to-governance-escalated-matters.md`](../contracts/consensus-decisions-escalation-to-governance-escalated-matters.md) (draft).

## Personal data

What an escalated issue holds depends on the matter. A hiring decision concerns candidates; a TMLU commitment shortfall concerns a member; a mentor shortfall names no member (Technical Team glossary, "Mentor shortfall"). The issue and the steps already taken are held in the team's own records, in Consensus decisions & escalation, and, once escalated, in Governance; none is stored in this repository. The content of a TMLU stays in the team's own TMLU records ([The team keeps its own TMLU records](../../../product-team/knowledge-catalog/policies/team-keeps-its-own-tmlu-records.md)); how an escalated TMLU matter is put without it is not recorded (Open questions 7).

## Open questions

1. *Closed (fourth open register, tech4-021):* the route for every matter is decided (Team Management 3; E-0 to E-3), the two-way row carries it, and a cross-domain contract now covers any other matter and the decision back. `tech.undecided.escalation-procedure-not-defined` is no longer used. *Closed (tech5-037, fifth open register):* the decision comes back as `mgmt:event/escalated-deadlock-resolution/management-decision-returned`, one event for all three teams, saying whether the matter was a hiring decision (input) or not (binding).
2. *Closed (Talent Development 6):* a persistent mentor shortfall is not escalated here; Advancement and transfer reporting carries it, and escalation follows only a failed consensus. `tech:journey/mentor-capacity`, stage 5, still lists this capability, which the decision changes (survey knock-on notes).
3. **Closed (Management Strategy & Governance 7; open register 2, confirmation 16):** the criteria for persistent deadlock are not asked: facilitation must come first and any member may escalate once it has failed (`mgmt:catalog/contract/common-consensus-decision-making`, open question 2). The escalation procedure is settled by Team Management 3 and the row for any matter (open register 2, confirmation 16).
4. *Closed (Team Management 3, 7 December 2026):* Business Support's consensus facilitation comes first for every matter.
5. *Closed (The Board, 10 December 2026, E-2 and K-03):* the Management Team's decision binds the team only on a decision that belongs to it, after the team and facilitation have both failed; on a hiring decision it is input and the matter goes back to the team. A reserved matter is not decided this way. This replaces Team Management 3's wording (the outcome returns every matter to the team) and, for team decisions, Strategy & Governance 6. The outcome of `tech:journey/unresolved-issue-escalation` is worded to it.
6. *Superseded (E-0):* open register tech-066's answer (the team sends the matter to the board of directors with each member's position) no longer applies; a team never sends a matter to the board of directors. What follows if the team still cannot agree after the input on a hiring decision is settled by K-04: no vacancy is opened and nobody is handed over until the team agrees; the team may withdraw the need.
7. **What an escalation holds**, and how a matter that rests on a member's TMLU or on candidates is put to the Management Team without content that stays in the team. P-35 (The Board, 11 December 2026) sets six items for the Product Team's escalation (pt4-076). *Closed (tech5-036, fifth open register):* P-35 applies to the Technical Team as written; each team keeps its own escalation contract, with the items worded alike (tech5-035).
8. *Closed (tech4-041 a; R-12):* Governance's Escalated deadlock resolution stands for the Management Team's decision; the Management Team's Consensus facilitator receives the matter; the CEO is accountable for the process and the outcome stays the Management Team's (R-20). Stage 3 of `tech:journey/unresolved-issue-escalation` is to be aligned to R-12 (graph change, for the steward).
9. **Whether the team itself tells the Management Team which steps it has taken.** The graph's mode reason has AI "assemble the steps already taken"; the recorded decision has the Management Team learn the process history from Business Support.
10. *Closed (E-3; R-55):* the Consensus facilitator records the Management Team's decision, in this capability (`record-escalation-outcome`).
11. **Whether a member may escalate alone**, or only the team: the mode reason says "members judge"; nothing says how many, or how the judgement is reached when the team cannot agree even on that.
12. **Role question, parked:** who holds the Consensus facilitator role, and whether it rotates, is for the Management domain map's open questions.
