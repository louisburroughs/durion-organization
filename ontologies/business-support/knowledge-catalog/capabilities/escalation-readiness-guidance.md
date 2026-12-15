---
id: bss:catalog/capability/escalation-readiness-guidance
status: accepted
steward: bss:role/consensus-facilitator
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [bss:capability/escalation-readiness-guidance]
sources: [ontologies/business-support/domain-models/domain-map.md, ontologies/business-support/domain-models/context-map.md, ontologies/business-support/knowledge-graph/graph.yaml, ontologies/business-support/domain-models/journey-map.md, ontologies/management/domain-models/domain-map.md, mgmt:rag/organizational-operating-model, bss:catalog/policy/coaching-content-stays-behind-confidentiality-wall, bss:catalog/capability/consensus-facilitation, mgmt:catalog/contract/common-consensus-decision-making, ontologies/business-support/domain-models/decisions-steward-survey.md (Coaching & Advice 1), ontologies/business-support/domain-models/decisions-steward-survey.md (Coaching & Advice 2), ontologies/business-support/domain-models/decisions-steward-survey.md (Coaching & Advice 4), ontologies/product-team/domain-models/decisions-steward-survey.md (Management 11), ontologies/management/domain-models/reviews/survey-knock-on/conflicts/OUTCOME.md (conflict 4), ontologies/management/domain-models/reviews/open-register-2/CONFIRMATIONS.md (point 16), ontologies/management/domain-models/reviews/open-register-2/confirm-apply/ROUND-2-OUTCOME.md (Q-045), ontologies/management/domain-models/reviews/open-register-2/confirm-apply/BOARD-ANSWERS.md (C-11), ontologies/management/domain-models/reviews/open-register-3/REVISIT.md (E-0 to E-3), ontologies/management/domain-models/reviews/open-register-3/FINAL-SET.md (P-17), ontologies/business-support/domain-models/decisions-steward-survey.md (bss4-043), ontologies/business-support/domain-models/decisions-steward-survey.md (bss4-062)]
---

# Escalation readiness guidance

Helps a deadlocked team check which resolution steps remain before it escalates to the Management Team.

The graph marks this capability `basis: proposal`. It is kept: "escalation readiness guidance is kept and is never itself a condition" (steward survey, Coaching & Advice 1).

## Where it sits

Consensus facilitation & escalation support, in the Coaching & Advice domain of the Business Support Team. (A subdomain says where the responsibility lives; it does not act.)

## Roles

- Accountable: `bss:role/consensus-facilitator`.
- Contributing: `bss:role/mediator` (label "Conflict coach"): "Advice on whether conflict coaching remains an open step before escalation".

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate, from the graph: **AI-autonomous**, with a secondary mode **AI-assisted**; **in-house**. "Checking remaining steps against the published escalation path suits AI; a deadlocked team may still want a person to talk it through."

The route is decided for every matter of a team other than the Management Team: a matter a team cannot settle by consensus goes first to consensus facilitation (Consensus facilitation & escalation support; the step The Board's path calls mediation), then to the **Management Team for a decision**, sent by the team's own Consensus facilitator; the decision binds the team only on a decision that belongs to the team, and only after the team and facilitation have both failed to reach consensus (on a hiring decision it is input only, and the matter goes back to the team, which must still reach consensus itself; this includes opening a vacancy, which waits until the team agrees, The Board, round 5b, 15 December 2026); the board of directors weighs in only when the Management Team cannot reach consensus, and a team never sends a matter to the board of directors itself (steward survey, Coaching & Advice 1; The Board, E-0 to E-3, 10 December 2026, `ontologies/management/domain-models/reviews/open-register-3/REVISIT.md`, superseding "escalation to Governance"). For the Management Team's own deadlocks the route stays Business Support coaching, then the CEO or the CTO, then the board of directors (E-1). Other earlier steps are information only:

- direct discussion, renegotiation and conflict coaching (domain map, Consensus facilitation & escalation support; Decisions from review, "What is shared on escalation?"); information only. The guidance says: "The Management Team expects direct discussion; Business Support does not verify it." (OUTCOME.md, conflict 4; reworded in the fourth open register, bss4-043);
- consensus facilitation before escalation, for every matter; it is the only step Business Support requires or reports as required (steward survey, Coaching & Advice 1; OUTCOME.md, conflict 4).

Any member may escalate once facilitation has failed, and reserved matters are referred; no escalation is blocked for want of direct discussion (OUTCOME.md, conflict 4).

The operating model lists the escalation procedure and the "criteria for persistent deadlock" as "To define" (evidence only). No test applies: any member may escalate once facilitation was tried and brought no consensus, on the team's own statement, and Business Support checks only that facilitation took place (The Board, P-17, bss3-064; open question 1).

## Starts when

A team that cannot reach consensus on a matter asks which resolution steps remain before it escalates (graph description; `bss:journey/consensus-facilitation`, stage 6, "Check of remaining steps when deadlocked"). In that journey it follows a facilitated discussion that ended without consensus.

Any member may ask for the check alone, through the team's own request operation (Facilitation and mediation requests in a Product Team), and the Consensus facilitator may also offer it after a failed facilitation (Product Team steward survey, Management 11). An offer is not a start: the check is given when the team, or a member, takes it up.

The team's own statement that it cannot reach consensus is taken; no persistent-deadlock criterion applies (open question 1).

## Ends when

The team knows which of the named steps remain (journey outcome: "knows it is deadlocked and what steps remain"; a candidate). Whether to take a step, and whether to escalate, stay the team's decisions (graph, `relates_to` `pt:subdomain/consensus-decisions-escalation`: "the decision whether to escalate").

## Exceptions

- The team does not ask: no guidance is given, and nothing waits for it. Guidance is a service, never a condition of an escalation (context map, design principle 2).
- The guidance is asked to decide whether the team escalates, or to escalate for it: declined. Escalating is the team's own act (`pt:capability/deadlock-escalation` and its counterparts in the other teams).
- No facilitated discussion of the matter has taken place: consensus facilitation is named as the step that remains before escalation to the Management Team, for any matter, because that route is decided (steward survey, Coaching & Advice 1; The Board, E-0). Naming it is information; the guidance blocks nothing and is never itself a condition.
- Direct discussion, renegotiation or conflict coaching has not taken place: the guidance may name it, as information only; none is required (same decision).
- The team wants a person to talk it through: the Consensus facilitator takes it up (graph, secondary mode). What the person then does beyond the same check is not recorded (open question 5).
- Somebody asks what was said in conflict coaching or in a facilitated discussion: not permitted (`bss:catalog/policy/coaching-content-stays-behind-confidentiality-wall`). The guidance deals in which steps, never in what was said.
- Whether a step was taken is known only from an engagement of some of the team's members (for example conflict coaching between two of them): that fact is not told to the team. Facts about an engagement cross only on escalation, to the Management Team; the people coached may tell their team themselves (steward survey, Coaching & Advice 2). The guidance uses the team's own account.
- The team is the Business Support Team itself, the Technical Team or the Management Team: not covered here (open question 6).

## Rules it depends on

- [`../policies/coaching-content-stays-behind-confidentiality-wall.md`](../policies/coaching-content-stays-behind-confidentiality-wall.md) (`bss:catalog/policy/coaching-content-stays-behind-confidentiality-wall`).
- Steward survey, Coaching & Advice 1 (decided 7 December 2026): every matter a team cannot settle by consensus goes first to consensus facilitation; other earlier steps are information only; the guidance is never itself a condition. What follows facilitation is The Board's escalation path of 10 December 2026 (E-0 to E-3, `open-register-3/REVISIT.md`): the Management Team decides, binding only on a decision that belongs to the team, after the team and facilitation have both failed (not on a hiring decision). No policy or invariant in a catalog states it yet.
- Context-map design principle 2, "Enable, don't gate" (`ontologies/business-support/domain-models/context-map.md`). Not a catalog entry of its own.
- No criteria for persistent deadlock are needed (second confirmation cycle, Q-045; The Board, P-17, bss3-064: no test; Business Support checks only that facilitation took place; open question 1).

## Used by

- `bss:journey/consensus-facilitation`, stage 6, "Check of remaining steps when deadlocked"
- `bss:journey/tmlu-commitment-dispute`, stage 7. The escalating team's own Consensus facilitator sends the matter; `bss:role/consensus-facilitator` stays at the stage only because it owns this capability and the escalation process history, given at the team's request; it does not send, does not record the decision, carries no messages between the sides, and nothing it gives is a condition of sending (fourth open register, bss4-062; The Board, C-07, 11 December 2026; E-3, K-01).
- `bss:journey/unresolved-issue-escalation`, stage 1
- `tech:journey/tmlu-commitment-shortfall`, stage 5
- `tech:journey/unresolved-issue-escalation`, stage 1
- `mgmt:journey/escalated-deadlock-resolution`, stage 3
- `mgmt:journey/mgmt-own-deadlock`, stage 3

This entry, its specification and its contract were written for the first of these. The others are not covered where they differ (open question 6).

## Specification

[`../specifications/escalation-readiness-guidance.feature`](../specifications/escalation-readiness-guidance.feature)

## Contract

[`../contracts/escalation-readiness-guidance.md`](../contracts/escalation-readiness-guidance.md) (draft). No cross-domain contract was written: the Product Team row carries this guidance with consensus facilitation, and no row names it for the other teams (open question 3).

## Open questions

1. Closed (second confirmation cycle, Q-045, 10 December 2026). The operating model lists the escalation procedure and the criteria for persistent deadlock as "To define" ("Consensus, not voting"; evidence only). The route is decided for every matter (consensus facilitation, then the Management Team for a decision; steward survey, Coaching & Advice 1; The Board, E-0 to E-3), and nothing is required beyond it: consensus facilitation is the only step required or reported as required, and any member may escalate once it has failed (Conflict 4). No criteria for persistent deadlock are needed, so `pt.undecided.persistent-deadlock-criteria` is no longer raised here (open register 2, CONFIRMATIONS point 16; Q-045). The Board settled the policy question on 10 December 2026: no test (P-17, bss3-064).
2. Closed (steward survey, Coaching & Advice 2): the guidance learns the steps taken from the team's own account. Facts Coaching & Advice holds about an engagement are not shown to the team before an escalation.
3. A request reaches Consensus facilitation & escalation support through Service request intake as a catalog service, with a context-map row in both teams' maps (steward survey, Coaching & Advice 4). The Product Team row carries the guidance ("Consensus facilitation on every matter … with a check of the remaining steps"); no row names it for the Technical Team, the Management Team or Business Support's own Team Management, so `bss.undecided.escalation-readiness-guidance-for-team-without-link` stays, narrowed to those three (confirmed by The Board, C-11 item 7, 10 December 2026).
4. Whether guidance may reach a team before a person has seen it, and what is kept of a check. The mode is AI-autonomous with review afterwards; the matter the team names may hold personal data.
5. What the Consensus facilitator does when a team wants a person, beyond the same check, and how that differs from consensus facilitation or coaching.
6. Other uses: an unfulfilled TMLU commitment (Business Support's journey and the Technical Team's), the Business Support Team's and the Technical Team's own unresolved issues, and the Management Team's own deadlock, where the next step is the CEO or the CTO and not an escalation to the Management Team. None is covered here where it differs. Business Support's own case is settled: a Coaching & Advice member not party to the matter helps (domain map, Decisions from review, 7 December 2026; steward survey, Coaching & Advice 6).
7. Closed (steward survey, Coaching & Advice 1): the capability is kept, and is never itself a condition.
