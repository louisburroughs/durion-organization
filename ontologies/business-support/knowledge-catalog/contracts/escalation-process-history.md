---
id: bss:catalog/contract/escalation-process-history
status: accepted
steward: bss:role/consensus-facilitator
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: bss:capability/escalation-process-history
graph_nodes: [bss:capability/escalation-process-history]
sources: [bss:catalog/capability/escalation-process-history, bss:catalog/specification/escalation-process-history, bss:catalog/policy/coaching-content-stays-behind-confidentiality-wall, bss:catalog/contract/consensus-facilitation, bss:catalog/contract/disagreement-mediation, tech:catalog/contract/escalation-to-management, ontologies/business-support/domain-models/domain-map.md, ontologies/business-support/domain-models/context-map.md, ontologies/management/domain-models/domain-map.md, ontologies/management/domain-models/context-map.md, ontologies/management/domain-models/journey-map.md, ontologies/business-support/domain-models/decisions-steward-survey.md (Coaching & Advice 1), ontologies/business-support/domain-models/decisions-steward-survey.md (Coaching & Advice 2), ontologies/management/domain-models/reviews/survey-knock-on/conflicts/OUTCOME.md (conflict 3), ontologies/management/domain-models/reviews/survey-knock-on/conflicts/OUTCOME.md (conflict 4), ontologies/business-support/domain-models/decisions-steward-survey.md (bss4-042), ontologies/business-support/domain-models/decisions-steward-survey.md (bss4-043), ontologies/management/domain-models/reviews/open-register-5/FINAL-SET.md (bss5-020, bss5-021, bss5-057, mgmt5-038)]
---

# Escalation process history: capability contract

Promises the Management Team that, on an escalation, it learns from Business Support which earlier steps have been taken on the issue; and promises every team and every person coached that nothing said in a step is passed on, that nothing is told without an escalation, and that the history is a list of steps and not a judgement. It sits in Consensus facilitation & escalation support. Written for `mgmt:journey/escalated-deadlock-resolution`, stage 4. The grouping of inputs and outputs is *Proposed*.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| That an issue has been escalated | That a team has taken an issue it could not resolve by consensus to the Management Team, and which issue it is; never the positions taken on it | Governance, Management Team (the Management Team "talks with Business Support" on escalation; domain map). In `mgmt:journey/escalated-deadlock-resolution`, stage 4, the accepted stage names `mgmt:role/management-consensus-facilitator` (approval round 4b) | depends on the matter | always |
| The Management Team's question | That the Management Team asks which earlier steps have been taken. An input fact, not something Business Support approves | Governance, Management Team; for the Management Team's own deadlock, its Consensus facilitator (`mgmt:role/management-consensus-facilitator`, Consensus decisions & escalation), not Governance only, sent as `mgmt:event/own-deadlock-handling/steps-already-taken-requested`, which carries only the matter's reference (fifth open register, bss5-021, mgmt5-038; C1) | no | always |
| That conflict coaching took place | A fact about an engagement, never anything said and never an outcome (`bss:catalog/contract/disagreement-mediation`, Outputs) | Conflict coaching & advice, confirmed by `bss:role/mediator` (graph: "Confirmation of whether conflict coaching took place, never its content") | yes: it is about named people; held in Conflict coaching & advice | when held |
| That a facilitated discussion took place | A fact about an engagement, never anything said (`bss:catalog/contract/consensus-facilitation`, Outputs) | Consensus facilitation & escalation support | yes: it is about a named team's members | when held |
| That a conflict coaching suitability check was made | The team, the date and the result (including that conflict coaching was not the applicable step); no person, content or reasons (OUTCOME.md, conflict 3, answer A) | Conflict coaching & advice, kept there only (`bss:capability/mediation-suitability-screening`) | yes: it is about a named team | when held |
| *Proposed.* That direct discussion or renegotiation took place | A fact about the team's own steps | Open: no source says how Business Support comes to know it (open question 1). Business Support does not verify it (OUTCOME.md, conflict 4) | yes | Open |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The steps already taken | Which of the named steps (consensus facilitation, the only step Business Support requires or reports as required, and as information direct discussion, renegotiation and conflict coaching) took place on the escalated issue, and the fact of a suitability check where one was made; never what was said and never whether the people settled (steward survey, Coaching & Advice 1 and 2; OUTCOME.md, conflicts 3 and 4) | Governance, Management Team (context maps: "escalation: steps already taken") | yes: it is about a named team's members. Whether it names the people in a step is open (open question 7) |
| The steps already taken, on the Management Team's own deadlock | The same named steps (coaching through the deadlock took place; conflict coaching took place), on request at the referral to the CEO or the CTO; individual management coaching of a member is never a named step; never what was said and never whether consensus was reached (fourth open register, bss4-042) | Consensus decisions & escalation, Management Team (its Consensus facilitator, `mgmt:role/management-consensus-facilitator`) | yes: the fact that named steps took place, nothing more |
| That Business Support holds no fact about a step | That no fact about the step is held, stated as such and not as "not taken" | Governance, Management Team | no |

A judgement on the issue, a recommendation and the resolution are **not** outputs. The resolution sits in Governance (`mgmt:capability/escalated-deadlock-resolution`).

## Preconditions

1. An issue has been escalated: a team has escalated it to the Management Team, or the Management Team has referred its own deadlock to the CEO or the CTO (scenario "On escalation the Management Team learns which steps were taken"; policy: the list crosses the wall "on escalation"; fourth open register, bss4-042 and C1; fifth open register, bss5-020). Made true by the team's own escalation: `pt:capability/deadlock-escalation`, `bss:capability/escalation-to-management-team` or `tech:capability/escalation-to-management`; for the Management Team's own deadlock, by its referral in `mgmt:capability/own-deadlock-handling`.
2. The Management Team has asked which earlier steps have been taken (same scenario; domain map, Decisions from review, "What is shared on escalation?"). On the Management Team's own deadlock the request comes from its Consensus facilitator (`mgmt:role/management-consensus-facilitator`), as the event `mgmt:event/own-deadlock-handling/steps-already-taken-requested` (fifth open register, bss5-021 and mgmt5-038).

## Guarantees

1. The Management Team learns which of the named steps Business Support holds a fact about for the escalated issue (scenarios "On escalation the Management Team learns which steps were taken" and "For any escalated matter, consensus facilitation is among the steps").
2. Nothing that was said in any step, and not whether the people settled, is passed on; only steps that took place and the fact of a suitability check (team, date, result, with no person, content or reasons) are told (scenarios "The process history never carries what was said", "The process history never says whether the people settled" and "The fact of a suitability check is shown, with no person or content"; steward survey, Coaching & Advice 2; OUTCOME.md, conflict 3, answer A, which replaces Coaching & Advice 2 on the notice that conflict coaching was not the applicable step).
2a. Consensus facilitation is the only step reported as required; direct discussion is expected by the Management Team, is not verified by Business Support, and no escalation is blocked, refused or delayed for want of it (scenarios "Only consensus facilitation is reported as required" and "No escalation is blocked for want of direct discussion"; OUTCOME.md, conflict 4). No guarantee is renumbered; 2a is added beside 2.
3. Without an escalation nothing about an engagement is told to anyone outside it; a removal that is not escalated passes nothing (scenario "Without an escalation nothing is told"; steward survey, Coaching & Advice 2).
4. The history is a list of steps: it carries no judgement and no recommendation, and it resolves nothing (scenario "The process history is a list of steps and not a judgement"; context map, section 2: "Business Support supports the process only").
5. No step is reported that no held fact supports, and a step about which nothing is held is reported as such (entry, Exceptions). No scenario.
6. *Proposed.* The history is produced by rule in a fixed form that has no place for what was said (graph mode, a candidate). No scenario; the form is not defined (open question 1).

## Error behaviour

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| The steps are asked for and no issue has been escalated | `bss.not-ready.issue-not-escalated` | Nothing about any engagement is told | Asks again when a team has escalated an issue |
| Somebody asks what was said in a step | `bss.not-permitted.coaching-content-behind-confidentiality-wall` (exists) | Nothing said is passed on | Uses the steps already taken |
| The Management Team asks for a judgement on the issue, on the team or on what to decide | `bss.declined.process-history-gives-no-judgement` | No judgement is given; the steps already taken stand | Resolves the issue itself (`mgmt:capability/escalated-deadlock-resolution`) |
| *Proposed.* A step the team took itself must be reported, or an engagement must be tied to the escalated issue, and no source says how Business Support knows | `bss.undecided.process-history-source-and-matching` | Only facts Business Support holds are reported, each as held | Asks the team that escalated; raises the open question (open question 1) |
| The history is to say how a step ended, or to name a person, give content or give reasons for a suitability check | `bss.not-permitted.coaching-content-behind-confidentiality-wall` (exists) | No outcome, person, content or reason is told; the fact of a check (team, date, result) may be (OUTCOME.md, conflict 3) | Uses the steps already taken |

## Rules enforced

- `bss:catalog/policy/coaching-content-stays-behind-confidentiality-wall`: precondition 1, guarantees 2 and 3; errors `bss.not-permitted.coaching-content-behind-confidentiality-wall` and `bss.not-ready.issue-not-escalated`.
- Business Support domain map, Decisions from review, "What is shared on escalation?": guarantees 1 and 2.
- Context map, section 2, "Coaching & Advice → Product Teams and Management Team" ("supports the process only"): guarantee 4; error `bss.declined.process-history-gives-no-judgement` (the name is *Proposed* shape). Not a catalog entry of its own.
- Steward survey, Coaching & Advice 1 (extending the decisions of 5 December 2026 to every matter): consensus facilitation is among the steps (guarantee 1). Coaching & Advice 2: guarantees 2 and 3. No policy or invariant in a catalog states them yet.

## Related capabilities

Edges to capabilities of `mgmt:journey/escalated-deadlock-resolution` only.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| `bss:capability/escalation-process-history` | requires | `pt:capability/deadlock-escalation` | Precondition 1 holds only because a team has escalated; for a Product Team's issue this capability produces it (stage 3 before stage 4) |
| `bss:capability/escalation-process-history` | requires | `bss:capability/escalation-to-management-team` | The same, for the Business Support Team's own issue |
| `bss:capability/escalation-process-history` | requires | `tech:capability/escalation-to-management` | The same, for the Technical Team's issue |
| `bss:capability/disagreement-mediation` | precedes | `bss:capability/escalation-process-history` | Stage 2 before stage 4; it is the source of "That conflict coaching took place". Mere order: the history is given whether or not conflict coaching took place |
| `bss:capability/consensus-facilitation` | precedes | `bss:capability/escalation-process-history` | Stage 1 before stage 4; it is the source of "That a facilitated discussion took place". Mere order, for the same reason |
| `bss:capability/mediation-suitability-screening` | precedes | `bss:capability/escalation-process-history` | Stage 2 before stage 4; it is the source of "That a conflict coaching suitability check was made" (OUTCOME.md, conflict 3). Mere order: the history is given whether or not a check was made. Now in the graph |
| `bss:capability/escalation-process-history` | precedes | `mgmt:capability/escalated-deadlock-resolution` | Stage 4 before stage 6; the Management Team "talks with Business Support first" (domain map). Whether the resolution rests on the history is for the Management Team's contract to state |

No edge to `bss:capability/unresolved-issue-handover` (same stage): the context map places that hand-over before consensus facilitation and escalation, not at the consultation (its contract, open question 1). No edge to `bss:capability/escalation-readiness-guidance` (stage 3): it tells the team which steps remain, from the team's own account, and produces nothing this capability rests on. No edge to stages 5 and 7: only the order of the stages links them.

## Links

- Capability entry: [`../capabilities/escalation-process-history.md`](../capabilities/escalation-process-history.md)
- Specification: [`../specifications/escalation-process-history.feature`](../specifications/escalation-process-history.feature)
- Rules: [`../policies/coaching-content-stays-behind-confidentiality-wall.md`](../policies/coaching-content-stays-behind-confidentiality-wall.md)
- Decisions: Business Support domain map, Decisions from review, "What is shared on escalation?" and "Where does one of the team's own hiring decisions go when the team cannot reach consensus on it?" (5 December 2026); Management domain map, Decisions from review, 5 December 2026.
- Capability contracts it meets: [`consensus-facilitation.md`](consensus-facilitation.md), [`disagreement-mediation.md`](disagreement-mediation.md); Technical Team, [`escalation-to-management.md`](../../../technical/knowledge-catalog/contracts/escalation-to-management.md).
- Cross-domain contracts it relies on: [`consensus-facilitation-escalation-support-to-governance-escalation-steps-already-taken.md`](consensus-facilitation-escalation-support-to-governance-escalation-steps-already-taken.md) (written with this contract).

## Open questions

1. Where the history comes from, how an engagement is tied to an issue, and what the "factual log" and "fixed format" are; and how a fact about named people passes between subdomains that share "only anonymised patterns" (entry, open question 1).
2. Closed (steward survey, Coaching & Advice 2): the history never says how a step ended.
3. Closed (OUTCOME.md, conflict 3, answer A): the fact of a suitability check, with its result, is shown; no person, content or reasons.
4. What the Management Team does with the history (entry, open question 4). Consensus facilitation comes before every escalation (steward survey, Coaching & Advice 1).
5. Closed (fourth open register, bss4-042; fifth open register, bss5-057): on the Management Team's own deadlock the same steps are given, on request, to the Management Team's Consensus facilitator for the referral to the CEO or the CTO (input "The Management Team's question", from its Consensus facilitator; output "The steps already taken, on the Management Team's own deadlock"); Business Support gives nothing to the board of directors, and `bss.undecided.process-history-outside-team-escalation` is cited no more (the codes above cover the case). **An unfulfilled TMLU commitment: closed (fifth open register, bss5-057, option A).** No separate route; four points differ. (1) Facilitation: the same as any matter (P-17: no test, any member may ask). It helps the team and the member reach consensus on what the team does about the unfulfilled commitment (for example renegotiation or moving the work); the member's commitment changes only by the member's own agreement in a revised TMLU (K-05), which TMLU facilitation may support. The facilitator holds no TMLU and carries no messages (K-01). (2) Steps already taken (`bss:capability/escalation-process-history`): the same output, no new step kind. Renegotiation and conflict coaching are already named information-only steps; consensus facilitation stays the only required one. Nothing of the TMLU itself or its record is given (teams keep their own TMLU records). (3) The Management Team's decision: it binds on the team's matter after the team and facilitation have both failed, but it cannot set or change the member's commitments (K-05); where a way through needs a changed commitment, it goes back to the team and the member as a TMLU revision. (4) Boundary, information only: a case that may lead to termination leaves this route; that is Employment & separation, with Governance's original TMLUs for termination cases (Management domain map, Governance), not Coaching & Advice. The Business Support Team's own escalated issue is handled as any team's (entry, open question 5).
6. Which Management role asks is settled for `mgmt:journey/escalated-deadlock-resolution`, stage 4: `mgmt:role/management-consensus-facilitator` (approval round 4b). Whether the team that escalated is told what was shared is open (entry, open question 6).
7. Whether the history names the people in a step (entry, open question 7).
8. What law bears on disclosure and keeping (entry, open question 8). None is stated.
9. Guarantees 5 and 6 have no scenario.
