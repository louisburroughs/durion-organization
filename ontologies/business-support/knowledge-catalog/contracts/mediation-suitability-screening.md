---
id: bss:catalog/contract/mediation-suitability-screening
status: accepted
steward: bss:role/mediator
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: bss:capability/mediation-suitability-screening
graph_nodes: [bss:capability/mediation-suitability-screening]
sources: [bss:catalog/capability/mediation-suitability-screening, bss:catalog/specification/mediation-suitability-screening, bss:catalog/policy/coaching-content-stays-behind-confidentiality-wall, bss:catalog/contract/disagreement-mediation, ontologies/business-support/domain-models/domain-map.md, ontologies/business-support/domain-models/context-map.md, ontologies/business-support/knowledge-graph/graph.yaml, ontologies/management/domain-models/domain-map.md, ontologies/management/domain-models/journey-map.md, ontologies/business-support/domain-models/decisions-steward-survey.md (Coaching & Advice 2), ontologies/business-support/domain-models/decisions-steward-survey.md (Coaching & Advice 3), ontologies/management/domain-models/reviews/survey-knock-on/conflicts/OUTCOME.md (conflict 3), ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (bss-006)]
---

# Conflict coaching suitability check: capability contract

Promises people who ask for conflict coaching that the Conflict coach checks, before and during the coaching, whether their matter is a disagreement coaching and advice can help with or a conduct or wage complaint; that a complaint is not taken into conflict coaching and the person is told where such complaints are received; and that the decision to report stays with the person and nothing said is passed on. It sits in Conflict coaching & advice (`bss:subdomain/mediation-conflict-resolution`; the ids keep the earlier names). Written for `mgmt:journey/escalated-deadlock-resolution`, stage 2. The capability was accepted in approval round 3; whether it stays apart from conflict coaching is open (open question 6). The grouping of inputs and outputs is *Proposed*.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| Request for conflict coaching | That a person in a disagreement wants conflict coaching; any member may ask alone (`bss:catalog/contract/disagreement-mediation`, Inputs; steward survey, Coaching & Advice 3) | The person who asks, through Service request intake | yes: it shows that named people are in a disagreement | always |
| What the people say about the matter | What each person says, as far as the Conflict coach needs it to judge the kind of matter | The people; it stays in the engagement, in Conflict coaching & advice | yes | always |
| Where complaints are received | The routes the Management Team has decided: Human Resources; Governance for a complaint about a Management Team member; Human Resources (complaint intake in Employment & separation) for a report about Governance; the board of directors for a report about a C-level executive (Management steward survey, Human Resources 5) | Management domain map, Decisions from review. No context-map row carries it (open question 4) | no | always |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The kind of matter | Whether the matter is a disagreement coaching and advice can help with, or a conduct or wage complaint | `bss:role/mediator`, and the people who asked; it stays in the engagement | yes: about a named person, and sensitive where it is a complaint |
| That the person is to be told the complaint route | That complaint route signposting applies | Team & individual coaching (`bss:capability/complaint-route-signposting`; contract `bss:catalog/contract/complaint-route-signposting`) | yes |
| That a check was made | That a check was made, on which team and date, and its result (including that conflict coaching was not the applicable step; for a conduct or wage complaint the result reads only "not the applicable step: referred to the complaint route", with no mention of the complaint's kind); no person, content or reasons | `bss:role/mediator`; kept in Conflict coaching & advice only; shown on escalation only, in the list of steps (`bss:capability/escalation-process-history`) (OUTCOME.md, conflict 3, answer A) | yes: it is about a named team |

A complaint is **not** an output: nothing is reported to Human Resources or to Governance by this capability. The person reports, or does not.

## Preconditions

1. People have asked for conflict coaching (scenario "A disagreement goes on to conflict coaching"; `bss:catalog/contract/disagreement-mediation`, precondition 1).

## Guarantees

1. A matter the Conflict coach judges to be a disagreement that coaching and advice can help with goes on to conflict coaching (scenario "A disagreement goes on to conflict coaching"). This is what makes precondition 2 of `bss:catalog/contract/disagreement-mediation` true.
2. A matter the Conflict coach judges to be a conduct or wage complaint is not taken into conflict coaching: the Conflict coach does not receive, investigate or decide it (scenarios "A conduct or wage complaint is not taken into conflict coaching" and "A complaint that comes up during conflict coaching is checked in the same way").
3. The person is told where such complaints are received: Human Resources; Governance when the complaint is about a Management Team member who does not work in Governance and is not a C-level executive; complaint intake in Employment & separation when it is about someone working in Governance; the board of directors when it is about a C-level executive (scenarios "A conduct or wage complaint is not taken into conflict coaching", "A complaint about a Management Team member is pointed to Governance", "A complaint about someone working in Governance is pointed to Employment & separation" and "A complaint about a C-level executive is pointed to the board of directors"; Management domain map, Decisions from review).
4. The decision to report stays with the person (same scenarios; graph, complaint route signposting).
5. Nothing that was said, and not whether a complaint was raised, is passed on outside the engagement (scenario "Nobody outside the engagement learns what the check found").
6. The check is made before conflict coaching starts and again whenever something raised during it may be a complaint (scenario "A complaint that comes up during conflict coaching is checked in the same way"; graph description).
7. *Proposed.* The judgement is a person's: no AI agent takes part, and nothing said passes through AI (graph mode, a candidate). No scenario.
8. Coaching & Advice alone keeps, for the process history, that a check was made, on which team and date, and its result, with no person, content or reasons; the team and the Management Team keep nothing, and the fact is shown on escalation only (scenarios "Only the fact of the check is kept, with no person or content" and "The fact of a check is shown on escalation only"; OUTCOME.md, conflict 3, answer A).

## Error behaviour

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| Nobody has asked for conflict coaching | `bss.not-ready.conflict-coaching-not-requested` (exists) | Nothing is checked | The people ask; a concern raised in other coaching is complaint route signposting |
| *Proposed.* The Conflict coach is asked to receive, investigate or decide a conduct or wage complaint | `bss.declined.complaint-not-taken-in-conflict-coaching` | The complaint is not taken; the person is told the route | The person reports where such complaints are received (guarantee 3), if they choose to |
| Somebody outside the engagement asks what was said or whether a complaint was raised | `bss.not-permitted.coaching-content-behind-confidentiality-wall` (exists) | Nothing is passed on | Nothing; a complaint, if made, is followed where it was made |
| *Proposed.* The person told the route does not report, and it must be known whether Business Support must do anything more | `bss.undecided.complaint-heard-in-conflict-coaching` | Nothing said is passed on by this capability | Raises the open question (open question 2) |
| *Proposed.* The matter holds both a disagreement and a complaint | `bss.undecided.matter-both-disagreement-and-complaint` | Open: no source says conflict coaching stops; none says it goes on | Raises the open question (open question 3) |
| More than the fact of a check is to be kept: a person, content, reasons, or whether the people settled | `bss.not-permitted.coaching-content-behind-confidentiality-wall` (exists) | Only the team, date and result are kept (OUTCOME.md, conflict 3) | Nothing; the fact is shown on escalation only |

## Rules enforced

- `bss:catalog/policy/coaching-content-stays-behind-confidentiality-wall`: guarantee 5; error `bss.not-permitted.coaching-content-behind-confidentiality-wall`.
- Management domain map, Decisions from review (who owns employee relations; who handles a complaint about a Management Team member): guarantees 2 and 3; error `bss.declined.complaint-not-taken-in-conflict-coaching` (the name is *Proposed* shape). Not catalog entries this contract can cite by id.
- No rule states the check itself; guarantees 1, 4 and 6 rest on the accepted specification's scenarios.

## Related capabilities

Edges to capabilities of `mgmt:journey/escalated-deadlock-resolution` only.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| `bss:capability/disagreement-mediation` | requires | `bss:capability/mediation-suitability-screening` | Precondition 2 of the conflict coaching contract ("the matter is a disagreement between people"; it names this capability) holds because of guarantee 1 here. Both are in stage 2; the check also runs during the coaching. If the steward folds the check into conflict coaching (open question 6), the edge falls away |

No edge to `bss:capability/escalation-process-history` (stage 4) is written here, because this table lists edges to stage 2 only; the fact of a check is one of the steps that capability shows on escalation (OUTCOME.md, conflict 3), so a `precedes` edge from this capability to it is proposed in the apply notes. No edge to the capabilities of stage 1 or stage 3: only the order of the stages links them.

## Links

- Capability entry: [`../capabilities/mediation-suitability-screening.md`](../capabilities/mediation-suitability-screening.md)
- Specification: [`../specifications/mediation-suitability-screening.feature`](../specifications/mediation-suitability-screening.feature)
- Rules: [`../policies/coaching-content-stays-behind-confidentiality-wall.md`](../policies/coaching-content-stays-behind-confidentiality-wall.md)
- Decisions: Management domain map, Decisions from review, "Who owns employee relations: receiving conduct or wage complaints, investigating them, deciding outcomes short of termination and protecting people who report?" and "Who handles a complaint about a Management Team member?"; Business Support domain map, Decisions from review, "Does Business Support act as a neutral go-between (a mediator) inside a team?".
- Capability contracts it meets: [`disagreement-mediation.md`](disagreement-mediation.md).
- Cross-domain contracts it relies on: none exists, and none was written. No context-map row links Conflict coaching & advice with Human Resources or Governance (open question 4).

## Open questions

1. Closed (OUTCOME.md, conflict 3, answer A): "conflict coaching was not the applicable step" is a result kept with the team and date, no person or content, and shown on escalation only (entry, open question 1).
2. What law bears on a complaint heard in conflict coaching, and what Business Support must do when the person does not report (entry, open question 2). None is stated.
3. A matter that holds both a disagreement and a complaint (entry, open question 3).
4. No context-map row links Conflict coaching & advice with Employment & separation, Organizational well-being or Governance (entry, open question 4).
5. The other journeys that use this capability are not covered where they differ (entry, open question 5).
6. Whether the capability is kept or is part of conflict coaching (entry, open question 6).
7. Closed (OUTCOME.md, conflict 3; FINAL-SET.md, bss-006): what is kept of a check is the team, date and result. Where the matter was a conduct or wage complaint the result reads only "not the applicable step: referred to the complaint route", with no mention of the complaint's kind, person, content or reasons (entry, open question 7).
8. Guarantee 7 has no scenario.
