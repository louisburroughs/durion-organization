---
id: bss:catalog/capability/consensus-facilitation
status: accepted
steward: bss:role/consensus-facilitator
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [bss:capability/consensus-facilitation]
sources: [ontologies/business-support/domain-models/domain-map.md, ontologies/business-support/domain-models/context-map.md, ontologies/business-support/knowledge-graph/graph.yaml, ontologies/business-support/domain-models/journey-map.md, ontologies/management/domain-models/domain-map.md, bss:catalog/policy/coaching-content-stays-behind-confidentiality-wall, pt:catalog/invariant/consensus-not-voting, mgmt:catalog/contract/common-consensus-decision-making, ontologies/business-support/domain-models/decisions-steward-survey.md (Coaching & Advice 1), ontologies/business-support/domain-models/decisions-steward-survey.md (Coaching & Advice 2), ontologies/business-support/domain-models/decisions-steward-survey.md (Coaching & Advice 3), ontologies/business-support/domain-models/decisions-steward-survey.md (Coaching & Advice 4), ontologies/business-support/domain-models/decisions-steward-survey.md (Coaching & Advice 5), ontologies/business-support/domain-models/decisions-steward-survey.md (Coaching & Advice 6), ontologies/business-support/domain-models/decisions-steward-survey.md (Team Management 6), ontologies/business-support/domain-models/decisions-steward-survey.md (Data Management & Security 16), ontologies/product-team/domain-models/decisions-steward-survey.md (Management 11), ontologies/management/domain-models/reviews/open-register-2/confirm-apply/ROUND-2-OUTCOME.md (Q-045), ontologies/management/domain-models/reviews/open-register-2/confirm-apply/ROUND-2-OUTCOME.md (Q-103), ontologies/management/domain-models/reviews/open-register-2/confirm-apply/BOARD-ANSWERS.md (C-09), ontologies/management/domain-models/reviews/open-register-3/REVISIT.md (E-0 to E-3), ontologies/management/domain-models/reviews/open-register-3/FINAL-SET.md (bss3-042, P-17), ontologies/business-support/domain-models/decisions-steward-survey.md (bss4-042), ontologies/management/domain-models/reviews/open-register-5/FINAL-SET.md (bss5-057)]
---

# Consensus facilitation

Facilitates a team's discussion so it can reach its own consensus decision.

## Where it sits

Consensus facilitation & escalation support, in the Coaching & Advice domain of the Business Support Team. (A subdomain says where the responsibility lives; it does not act.)

## Roles

- Accountable: `bss:role/consensus-facilitator`.
- Contributing: none recorded in the graph. In `bss:journey/new-team-self-management-start`, stage 5, the journey names the Product Team's own `pt:role/consensus-facilitator` beside it; that role belongs to the team's own decision-making (`pt:capability/consensus-decision-making`), not to this capability.

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate, from the graph: **AI-assisted**, **in-house**. "A person facilitates the live discussion and reads the room; AI helps with agendas, option summaries and recording proposals."

## Starts when

A team asks for help reaching consensus on a decision (graph, `bss:journey/consensus-facilitation`, trigger). Any member may ask alone; the team's agreement is not needed (steward survey, Coaching & Advice 3). The request is the team's own operation, made by a person (AI may only draft it), and it reaches Business Support through Service request intake as a catalog service (steward survey, Coaching & Advice 4).

In `bss:journey/new-team-self-management-start` that is stage 5, "Facilitation of the first consensus decisions": the team is a newly formed Product Team making its first collective decisions. A new team is offered facilitation at start-up and accepts it by asking (steward survey, Coaching & Advice 4). Facilitation does not wait for the team's first TMLUs (steward survey, Coaching & Advice 5). How Coaching & Advice learns that a team has been formed is not defined (journey map, stage 1, gap).

## Ends when

The team has made its own consensus decision, or knows it is deadlocked and what steps remain (graph, `bss:journey/consensus-facilitation`, outcome; a candidate). Business Support reports to the team when its help ends, so that the team's record of the request closes (steward survey, Coaching & Advice 4). Whether the team reached consensus is not noted in Business Support: it is the team's (steward survey, Coaching & Advice 2). What else is kept of a facilitation, and for how long, is Open (open question 4). For a new team, the journey has "No criterion for when start-up coaching ends; the team decides" (journey map, stage 6, gap).

## Exceptions

- The team does not ask: nothing is facilitated, and the team decides without it. Facilitation is a service, never a condition of a decision (context map, design principle 2).
- The facilitator, or AI, is asked to decide the matter, or to settle it for the team: declined. The decision is the team's own, and a matter is a decision only when the team has reached consensus on it (domain map, "Helping teams reach consensus"; `pt:catalog/invariant/consensus-not-voting`).
- A vote or a tie-breaker is proposed to end the discussion: it settles nothing (`pt:catalog/invariant/consensus-not-voting`).
- The facilitated discussion ends without consensus: the matter stays undecided. For every matter of a team other than the Management Team the route is set (The Board, 10 December 2026, E-0 to E-3, `ontologies/management/domain-models/reviews/open-register-3/REVISIT.md`, superseding the earlier route): Business Support first (the step The Board calls mediation; for every team but Business Support's own, it is this consensus facilitation), then the **Management Team for a decision**. That decision binds the team only on a decision that belongs to the team, and only after the team and facilitation have both failed to reach consensus (on a hiring decision it is input only, and the matter goes back to the team, which must still reach consensus itself; this includes opening a vacancy, which waits until the team agrees, The Board, round 5b, 15 December 2026). The board of directors weighs in only when the Management Team cannot reach consensus; a team never sends a matter to the board of directors itself. The team's own Consensus facilitator sends the matter to the Management Team and records its decision; Business Support sends nothing and approves nothing. Any member may escalate once facilitation was tried and brought no consensus, on the team's own statement; Business Support checks only that facilitation took place (The Board, P-17, bss3-064; steward survey, Conflict 4; Q-045). The escalation procedure itself is not this capability's (open question 5).
- Somebody outside the facilitation asks what was said, or whether the team reached consensus: not permitted (`bss:catalog/policy/coaching-content-stays-behind-confidentiality-wall`). On escalation the Management Team learns which steps have been taken, never what was said (`bss:capability/escalation-process-history`; steward survey, Coaching & Advice 2).
- The team is the Business Support Team itself: a Coaching & Advice member who is not party to the matter steps outside the debate and helps the team reach consensus, taking no side (domain map, Decisions from review, 7 December 2026; steward survey, Coaching & Advice 6, which settles the point parked on 5 December 2026). If that does not bring consensus, the matter goes to the Management Team for a decision, as for any team (E-0 to E-3).
- A transferred member and the team cannot agree the member's first TMLU: the transfer stands, a Coaching & Advice member who steps outside the debate and helps the team reach consensus, then the matter goes to the Management Team for a decision (E-0 to E-2, superseding "Governance for a new perspective" of Team Management 6 as far as the route goes; that decision cannot set the member's TMLU: it is not agreed until the member agrees, The Board, K-05, 10 December 2026).
- A data quality problem the data's owner has not fixed: it stays open and reported by Data governance & stewardship, and the owning team is facilitated only if it asks (steward survey, Data Management & Security 16).
- The facilitated discussion has failed: the Consensus facilitator may offer the team the check of remaining steps (`bss:capability/escalation-readiness-guidance`), which any member may also ask for (Product Team steward survey, Management 11). It is guidance, never a condition.
- The team is the Management Team: its own deadlocks come to this subdomain as coaching, and what does not resolve goes to the CEO or the CTO (domain map; `mgmt:capability/own-deadlock-handling`). Covered in open question 7 (fourth open register, bss4-042).
- The matter is a disagreement between people rather than a collective decision: that is Conflict coaching & advice, another subdomain. Business Support is never a neutral go-between within a team (domain map, Decisions from review).
- A member has a personal stake in the matter: the conflict-of-interest rule comes from Governance and is not in a catalog; this entry states nothing about it.

## Rules it depends on

- [`../policies/coaching-content-stays-behind-confidentiality-wall.md`](../policies/coaching-content-stays-behind-confidentiality-wall.md) (`bss:catalog/policy/coaching-content-stays-behind-confidentiality-wall`).
- [`../../../product-team/knowledge-catalog/invariants/consensus-not-voting.md`](../../../product-team/knowledge-catalog/invariants/consensus-not-voting.md) (`pt:catalog/invariant/consensus-not-voting`), for a Product Team's decision.
- Steward survey, Coaching & Advice 1 (decided 7 December 2026): every matter a team cannot settle by consensus goes to consensus facilitation first. What follows it is now The Board's escalation path of 10 December 2026 (E-0 to E-3, `open-register-3/REVISIT.md`): the Management Team decides, binding only on a decision that belongs to the team, after the team and facilitation have both failed (not on a hiring decision); the board of directors only when the Management Team cannot agree. It supersedes "escalation to Governance; the outcome only returns the matter to the team". No policy or invariant in a catalog states it yet.
- The Board, P-17 (third open register, bss3-064): no test of when a team is stuck; Business Support checks only that facilitation took place.
- Steward survey, Coaching & Advice 3, 4, 5 and 6 (decided 7 December 2026): who may ask, how a request arrives and closes, that facilitation does not wait for first TMLUs, and facilitation inside the Business Support Team.
- Context-map design principle 2, "Enable, don't gate" (`ontologies/business-support/domain-models/context-map.md`). Not a catalog entry of its own.

## Used by

- `bss:journey/new-team-self-management-start`, stage 5, "Facilitation of the first consensus decisions"
- `bss:journey/consensus-facilitation`, stages 2 and 3
- `bss:journey/consensus-decision`, stage 3
- `pt:journey/consensus-decision`, stage 3
- `tech:journey/team-consensus-decision`, stage 3
- `tech:journey/tmlu-commitment-shortfall`, stage 2
- `mgmt:journey/mgmt-consensus-decision`, stage 3
- `mgmt:journey/escalated-deadlock-resolution`, stage 1
- `mgmt:journey/mgmt-own-deadlock`, stage 2

This entry, its specification and its contract were written for the first of these. The others are not covered where they differ (open question 7).

## Specification

[`../specifications/consensus-facilitation.feature`](../specifications/consensus-facilitation.feature)

## Contract

[`../contracts/consensus-facilitation.md`](../contracts/consensus-facilitation.md) (draft). Cross-domain contracts, one per drawn row, each carrying the event "help has ended" (third open register, bss3-042): [to a Product Team](../contracts/consensus-facilitation-escalation-support-to-consensus-decisions-escalation-consensus-facilitation.md), [to the Technical Team](../contracts/consensus-facilitation-escalation-support-to-tech-consensus-decisions-escalation-consensus-facilitation.md), [to the Business Support Team's own Consensus decisions & escalation](../contracts/consensus-facilitation-escalation-support-to-bss-consensus-decisions-escalation-consensus-facilitation.md), [to the Management Team](../contracts/consensus-facilitation-escalation-support-to-mgmt-consensus-decisions-escalation-deadlock-coaching.md).

## Open questions

1. Closed (steward survey, Coaching & Advice 4; second confirmation cycle, Q-103 and The Board's C-09, 10 December 2026): consensus facilitation is a catalog service reached through Service request intake, and the context-map rows are drawn (Business Support map: Product Teams table, "Consensus facilitation on every matter …"; Technical Team table, "Consensus facilitation when the Technical Team's own consensus fails on any matter …"; the Business Support Team's own Consensus decisions & escalation row; Management Team table). `bss.undecided.consensus-facilitation-for-team-without-link` is retired with no replacement. The cross-domain contracts for those rows are written (third open register, bss3-042), with one event, `bss:event/consensus-facilitation/help-ended`.
2. Closed (steward survey, Coaching & Advice 4): a new team is offered facilitation at start-up and accepts it by asking. How Coaching & Advice learns that a team has been formed is still not defined.
3. What counts as consensus, and who must take part, are not defined (`mgmt:catalog/contract/common-consensus-decision-making`, open question 1). The facilitation cannot say more closely than the team itself when consensus is reached.
4. Partly closed (steward survey, Coaching & Advice 2 and 4): Business Support reports to the team when its help ends, and no outcome is noted. What else is kept of a facilitation, and for how long, is not recorded.
5. Closed for persistent deadlock (second confirmation cycle, Q-045; The Board, P-17, bss3-064, third open register): no test applies; any member may escalate once facilitation was tried and brought no consensus, and Business Support checks only that facilitation took place. The route for every matter is The Board's path of 10 December 2026 (E-0 to E-3), and escalation readiness guidance is kept. The escalation procedure itself sits with the teams' own escalation capabilities (each team's Consensus facilitator sends and records) and the Management Team, not here.
6. What AI may be given of what the team says. The graph has AI helping with agendas, option summaries and recording proposals; no source says what it may hear or read, and no law on the point is in the RAG (US federal and the states involved, which are not listed; Canada).
7. Other uses: a failed consensus in the Technical Team and in the Business Support Team, and the step before an escalated deadlock is resolved. None of these is covered here where it differs. **An unfulfilled TMLU commitment: closed (fifth open register, bss5-057, option A).** No separate route; four points differ. (1) Facilitation: the same as any matter (P-17: no test, any member may ask). It helps the team and the member reach consensus on what the team does about the unfulfilled commitment (for example renegotiation or moving the work); the member's commitment changes only by the member's own agreement in a revised TMLU (K-05), which TMLU facilitation may support. The facilitator holds no TMLU and carries no messages (K-01). (2) Steps already taken (`bss:capability/escalation-process-history`): the same output, no new step kind. Renegotiation and conflict coaching are already named information-only steps; consensus facilitation stays the only required one. Nothing of the TMLU itself or its record is given (teams keep their own TMLU records). (3) The Management Team's decision: it binds on the team's matter after the team and facilitation have both failed, but it cannot set or change the member's commitments (K-05); where a way through needs a changed commitment, it goes back to the team and the member as a TMLU revision. (4) Boundary, information only: a case that may lead to termination leaves this route; that is Employment & separation, with Governance's original TMLUs for termination cases (Management domain map, Governance), not Coaching & Advice. **The Management Team's own deadlocks: closed (fourth open register, bss4-042).** The service, the event (`bss:event/consensus-facilitation/help-ended`) and the confidentiality wall are the same as in the Product Team case. Four things differ. (1) The process history goes to the Management Team's Consensus facilitator (`mgmt:role/management-consensus-facilitator`) for the referral to the CEO or the CTO at stage 3 of `mgmt:journey/mgmt-own-deadlock`, not to Governance; it carries only the named steps about which Business Support holds a fact (coaching through the deadlock took place; conflict coaching took place), never what was said or whether consensus was reached, and individual management coaching of a member is never a named step. (2) After coaching, that facilitator refers the matter to the CEO or the CTO by subject (P-28: no weight test), then to the board of directors (E-1, K-07); Business Support checks only that coaching took place, and sends, refers and weighs nothing. (3) A CEO or CTO who was coached as a member gets the same process history as anyone else; the coach does not brief the decider on what was said. (4) Business Support gives nothing to the board of directors; a referral to the board of directors carries the history the Management side already holds (K-07, E-3). Whether coaching resolved the deadlock is the Management Team's own statement, made by its Consensus facilitator (C1).
8. Whether what is said in a facilitated discussion of a whole team is "coaching content" in the sense of the confidentiality wall. The policy covers every Coaching & Advice engagement and this capability sits in that domain, so the scenarios apply it; no source speaks of facilitation by name. The decision itself is the team's and is not behind the wall.
