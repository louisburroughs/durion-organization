---
id: bss:catalog/capability/escalation-process-history
status: accepted
steward: bss:role/consensus-facilitator
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [bss:capability/escalation-process-history]
sources: [ontologies/business-support/domain-models/domain-map.md, ontologies/business-support/domain-models/context-map.md, ontologies/business-support/knowledge-graph/graph.yaml, ontologies/management/domain-models/domain-map.md, ontologies/management/domain-models/context-map.md, ontologies/management/domain-models/journey-map.md, mgmt:rag/organizational-operating-model, bss:catalog/policy/coaching-content-stays-behind-confidentiality-wall, bss:catalog/contract/consensus-facilitation, bss:catalog/contract/disagreement-mediation, bss:catalog/capability/escalation-readiness-guidance, ontologies/business-support/domain-models/decisions-steward-survey.md (Coaching & Advice 1), ontologies/business-support/domain-models/decisions-steward-survey.md (Coaching & Advice 2), ontologies/management/domain-models/decisions-steward-survey.md (Strategy & Governance 7), ontologies/management/domain-models/decisions-steward-survey.md (Strategy & Governance other 17), ontologies/management/domain-models/reviews/survey-knock-on/conflicts/OUTCOME.md (conflict 3), ontologies/management/domain-models/reviews/survey-knock-on/conflicts/OUTCOME.md (conflict 4), ontologies/business-support/domain-models/decisions-steward-survey.md (bss4-042), ontologies/business-support/domain-models/decisions-steward-survey.md (bss4-043), ontologies/business-support/domain-models/decisions-steward-survey.md (bss4-062), ontologies/management/domain-models/reviews/open-register-5/FINAL-SET.md (bss5-057)]
---

# Escalation process history

Tells the Management Team which earlier steps (direct discussion, renegotiation, conflict coaching) have been taken on an escalated issue, never their content.

## Where it sits

Consensus facilitation & escalation support, in the Coaching & Advice domain of the Business Support Team. (A subdomain says where the responsibility lives; it does not act.)

## Roles

- Accountable: `bss:role/consensus-facilitator`.
- Contributing: `bss:role/mediator` (label "Conflict coach"): "Confirmation of whether conflict coaching took place, never its content".
- On the receiving side the graph names Governance (`mgmt:subdomain/governance`: "destination of the list of steps already taken"). `mgmt:journey/escalated-deadlock-resolution`, stage 4, names `mgmt:role/management-consensus-facilitator`. The accepted stage names `mgmt:role/management-consensus-facilitator` as the Management role (approval round 4b).

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate, from the graph: **deterministic**, **in-house**. "Which steps were taken is a factual log reportable by rule; a fixed format keeps coaching content out by construction."

No source defines the log or the fixed format (open question 1). The steps the sources name are:

- direct discussion, renegotiation and conflict coaching (domain map, Consensus facilitation & escalation support; graph description); information only, none required: The Management Team expects direct discussion; Business Support does not verify it (fourth open register, bss4-043) (steward survey, Coaching & Advice 1; OUTCOME.md, conflict 4);
- consensus facilitation, which comes before every escalation and is the only step Business Support requires or reports as required (steward survey, Coaching & Advice 1, extending the hiring route of 5 December 2026; OUTCOME.md, conflict 4; glossary, "Steps already taken");
- that a conflict coaching suitability check was made, on which team and date, and its result (including that conflict coaching was not the applicable step), kept by Coaching & Advice with no person, content or reasons and shown here only (OUTCOME.md, conflict 3, answer A).

The facts Coaching & Advice holds about its own engagements are "That conflict coaching took place" (`bss:catalog/contract/disagreement-mediation`, Outputs) and "That a facilitated discussion took place" (`bss:catalog/contract/consensus-facilitation`, Outputs). Direct discussion and renegotiation are a team's own steps; no source says how Business Support comes to know of them (open question 1).

## Starts when

An issue a team could not resolve by consensus has been escalated to the Management Team, and the Management Team talks with Business Support to learn which earlier steps have been taken (domain map, Consensus facilitation & escalation support, and Decisions from review, "What is shared on escalation?"). In `mgmt:journey/escalated-deadlock-resolution` that is stage 4, "Consultation on the steps already taken", after the team's escalation in stage 3: Escalated deadlock resolution asks Business Support for the steps already taken, and this capability answers (Management steward survey, Strategy & Governance 7). Steps Business Support never saw, such as the team's own direct discussion, are supplied by the team, not by this capability (Management steward survey, Strategy & Governance other 17).

## Ends when

The Management Team (Governance) knows which of the named steps have been taken on the escalated issue (Business Support context map, section 4, Management Team: "escalation: steps already taken"). The resolution of the issue is not part of this capability: it is the Management Team's decision (`mgmt:capability/escalated-deadlock-resolution`), which binds the team only on a decision that belongs to the team, and only after the team and facilitation have both failed to reach consensus (on a hiring decision it is input only, and the matter goes back to the team, which must still reach consensus itself; this includes opening a vacancy, which waits until the team agrees, The Board, round 5b, 15 December 2026) (The Board, E-0 to E-2, 10 December 2026, `ontologies/management/domain-models/reviews/open-register-3/REVISIT.md`). The process history is not a judgement on the issue and does not weigh on that decision.

## Exceptions

- No issue has been escalated: nothing is told, to anyone. The list of steps already taken crosses the confidentiality wall on escalation only and to the Management Team only; a removal that is not escalated passes nothing (`bss:catalog/policy/coaching-content-stays-behind-confidentiality-wall`; steward survey, Coaching & Advice 2).
- Somebody asks what was said in a step: not permitted (same policy). The journey stage carries the gap "The record must carry steps taken only, never coaching content."
- The Management Team asks for a judgement (whether the team did enough, who is right, what should be decided): declined. "Business Support supports the process only" (context map, section 2, "Coaching & Advice → Product Teams and Management Team"), and only the process history is shared (Decisions from review).
- The Management Team asks how a step ended (for example whether conflict coaching settled anything): not told. Only which steps took place is told, never whether the people settled (steward survey, Coaching & Advice 2).
- Business Support holds no fact about a step: it says so and reports no step it cannot support. Whether that means the step was not taken is for the team to say (open question 1).
- It cannot be told whether an engagement Business Support holds a fact about concerned the escalated issue: Open. The fact is kept without anything that was said (open question 1).
- Conflict coaching was not the applicable step, because the matter was a conduct or wage complaint: the fact that a check was made, with its team, date and result, is shown to the Management Team in the list of steps, with no person, content or reasons (OUTCOME.md, conflict 3, answer A; it replaces the reading of Coaching & Advice 2 that this notice is not shown).
- No direct discussion is on record, or it cannot be told whether it took place: nothing is reported as missing and no escalation is delayed or refused for it; the Management Team may ask the team (OUTCOME.md, conflict 4).
- The escalated issue is the Business Support Team's own: its own disagreements are helped to consensus by a Coaching & Advice member not party to the matter and, if that does not bring consensus, escalated as before (domain map, Decisions from review, 7 December 2026, which settles the point parked on 5 December 2026). The history is given as for any team.
- The deadlock is the Management Team's own, going to the CEO or the CTO (`mgmt:journey/mgmt-own-deadlock`, stage 3): the same steps are given, on request, to the Management Team's Consensus facilitator (`mgmt:role/management-consensus-facilitator`) for the referral, not to Governance. The content and the confidentiality wall are the same as for any team; individual management coaching of a member is never a named step. Business Support checks only that coaching took place and sends, refers and weighs nothing (P-28: no weight test). A CEO or CTO who was coached as a member gets the same history as anyone else, and the coach does not brief the decider on what was said. Business Support gives nothing to the board of directors; a referral to the board of directors carries the history the Management side already holds (K-07, E-3). Whether coaching resolved the deadlock is the Management Team's own statement (fourth open register, bss4-042 and C1).

## Rules it depends on

- [`../policies/coaching-content-stays-behind-confidentiality-wall.md`](../policies/coaching-content-stays-behind-confidentiality-wall.md) (`bss:catalog/policy/coaching-content-stays-behind-confidentiality-wall`).
- Business Support domain map, Decisions from review, "What is shared on escalation?": only the process history is shared, not the content of coaching. The policy above cites it.
- Steward survey, Coaching & Advice 1 (extending the Business Support and Management domain maps' decisions of 5 December 2026): consensus facilitation comes before every escalation, so it is one of the steps; other steps are information only. No policy or invariant in a catalog states it yet.
- Steward survey, Coaching & Advice 2: on escalation only, to the Management Team only, which steps took place; never content, never whether the people settled.
- No rule states the escalation procedure, or what the Management Team does with the history. The operating model lists the "escalation procedure" and the "criteria for persistent deadlock" under "To define" (open question 4).

## Used by

- `mgmt:journey/escalated-deadlock-resolution`, stage 4, "Consultation on the steps already taken"
- `mgmt:journey/mgmt-own-deadlock`, stage 3
- `bss:journey/escalation-support`, stages 2 and 3
- `bss:journey/unresolved-issue-escalation`, stage 2
- `bss:journey/disagreement-mediation`, stage 5
- `bss:journey/tmlu-commitment-dispute`, stage 7. The escalating team's own Consensus facilitator sends the matter; `bss:role/consensus-facilitator` stays at the stage only because it owns this capability and escalation readiness guidance, given at the team's request; it does not send, does not record the decision, carries no messages between the sides, and nothing it gives is a condition of sending (fourth open register, bss4-062; The Board, C-07, 11 December 2026; E-3, K-01).
- `bss:journey/unfulfilled-commitment-resolution`, stage 4
- `tech:journey/unresolved-issue-escalation`, stage 2

This entry, its specification and its contract were written for the first of these. The others are not covered where they differ (open question 5).

## Specification

[`../specifications/escalation-process-history.feature`](../specifications/escalation-process-history.feature)

## Contract

[`../contracts/escalation-process-history.md`](../contracts/escalation-process-history.md) (draft). Cross-domain contract for the context-map row to the Management Team: [`../contracts/consensus-facilitation-escalation-support-to-governance-escalation-steps-already-taken.md`](../contracts/consensus-facilitation-escalation-support-to-governance-escalation-steps-already-taken.md) (draft).

## Open questions

1. Where the history comes from. The mode rests on "a factual log" in "a fixed format"; neither is defined. Business Support holds facts about its own engagements only; direct discussion and renegotiation are the team's own steps. An engagement fact is kept without anything that was said, so nothing recorded ties it to a particular issue. The context map also says that inside Coaching & Advice "engagement and case notes stay inside each subdomain; only anonymised patterns are shared", while this capability needs Conflict coaching & advice to confirm, about named people, that conflict coaching took place.
2. Closed (steward survey, Coaching & Advice 2): the history never says how a step ended.
3. Closed (OUTCOME.md, conflict 3, answer A): the history shows the fact of a suitability check (team, date, result, including "not the applicable step"), never a person, content or reasons. This replaces Coaching & Advice 2 on this point.
4. What the Management Team does with the history: consensus facilitation comes before every escalation and other steps are information only (steward survey, Coaching & Advice 1); whether an issue may be returned to the team because facilitation was not tried is the Management Team's side.
5. Other uses: closed (fifth open register, bss5-057, for the unfulfilled TMLU commitment). The Management Team's own deadlock is covered (Exceptions; fourth open register, bss4-042), and `bss.undecided.process-history-outside-team-escalation` is no longer cited. **An unfulfilled TMLU commitment: closed (fifth open register, bss5-057, option A).** No separate route; four points differ. (1) Facilitation: the same as any matter (P-17: no test, any member may ask). It helps the team and the member reach consensus on what the team does about the unfulfilled commitment (for example renegotiation or moving the work); the member's commitment changes only by the member's own agreement in a revised TMLU (K-05), which TMLU facilitation may support. The facilitator holds no TMLU and carries no messages (K-01). (2) Steps already taken (`bss:capability/escalation-process-history`): the same output, no new step kind. Renegotiation and conflict coaching are already named information-only steps; consensus facilitation stays the only required one. Nothing of the TMLU itself or its record is given (teams keep their own TMLU records). (3) The Management Team's decision: it binds on the team's matter after the team and facilitation have both failed, but it cannot set or change the member's commitments (K-05); where a way through needs a changed commitment, it goes back to the team and the member as a TMLU revision. (4) Boundary, information only: a case that may lead to termination leaves this route; that is Employment & separation, with Governance's original TMLUs for termination cases (Management domain map, Governance), not Coaching & Advice. The Business Support Team's own escalated issue is handled as any team's (domain map, Decisions from review, 7 December 2026).
6. Whether the team that escalated is told what was shared about it.
7. Whether the history names the people who took part in a step or only the step. Either way it is personal data about a named team's members.
8. What law bears on what may be disclosed or must be kept (US: federal law and the states where people work, which are not listed; Canada: federal and provincial). No source is in the RAG; none is stated here.
