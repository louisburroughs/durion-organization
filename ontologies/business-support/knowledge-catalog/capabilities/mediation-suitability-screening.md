---
id: bss:catalog/capability/mediation-suitability-screening
status: accepted
steward: bss:role/mediator
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [bss:capability/mediation-suitability-screening]
sources: [ontologies/business-support/domain-models/domain-map.md, ontologies/business-support/domain-models/context-map.md, ontologies/business-support/knowledge-graph/graph.yaml, ontologies/management/domain-models/domain-map.md, ontologies/management/domain-models/context-map.md, ontologies/management/domain-models/journey-map.md, bss:catalog/policy/coaching-content-stays-behind-confidentiality-wall, bss:catalog/capability/disagreement-mediation, bss:catalog/contract/disagreement-mediation, ontologies/business-support/domain-models/decisions-steward-survey.md (Coaching & Advice 2), ontologies/business-support/domain-models/decisions-steward-survey.md (Coaching & Advice 3), ontologies/management/domain-models/reviews/survey-knock-on/conflicts/OUTCOME.md (conflict 3), ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (bss-006)]
---

# Conflict coaching suitability check

Checks, before and during conflict coaching, whether the matter is a disagreement that coaching and advice can help with, or a conduct or wage complaint that belongs to Human Resources (or to Governance when it is about a Management Team member). Where it is a complaint, complaint route signposting tells the person the route; nothing said is passed on.

The id keeps the earlier name (`mediation-suitability-screening`); the label is "Conflict coaching suitability check". Business Support does not mediate (domain map, Decisions from review). The graph marks this capability `basis: proposal`: no domain map names it. It stands only if the steward keeps it.

## Where it sits

Conflict coaching & advice (`bss:subdomain/mediation-conflict-resolution`), in the Coaching & Advice domain of the Business Support Team. (A subdomain says where the responsibility lives; it does not act.)

## Roles

- Accountable: `bss:role/mediator` (label "Conflict coach").
- Contributing: none recorded in the graph.

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate, from the graph: **human-only**, **in-house**. "Telling a disagreement from a conduct or wage complaint is accountable judgement inside a confidential conversation; may be required by law (jurisdiction to check)."

No source in the RAG says whether any law requires such a check, or what an employer must do with a complaint it hears of this way (US: federal law and the states where people work, which are not listed; Canada: federal and provincial). None is stated here (open question 2).

## Starts when

People in a disagreement ask for conflict coaching (`bss:catalog/capability/disagreement-mediation`, "Starts when"), and it goes on while they are coached (graph description: "before and during"). In `mgmt:journey/escalated-deadlock-resolution` that is stage 2, "Conflict coaching", beside conflict coaching itself.

## Ends when

The Conflict coach has judged the matter to be one of two things:

- a disagreement that coaching and advice can help with: conflict coaching goes on (`bss:capability/disagreement-mediation`);
- a conduct or wage complaint: conflict coaching does not take it (graph: "the complaints conflict coaching does not take"), and the person is told where such complaints are received (`bss:capability/complaint-route-signposting`, in Team & individual coaching).

Where complaints are received is the Management Team's decision: Human Resources, mainly Employment & separation, with protection and support in Organizational well-being; Governance for a complaint about a Management Team member; Human Resources for a report about Governance; the board of directors for a report about a C-level executive (Management steward survey, Human Resources 5) (Management domain map, Decisions from review).

## Exceptions

- The person told the route does not report: the decision to report stays with the person (graph, complaint route signposting: "leaving the decision to report with the person"). Whether Business Support must do anything more is Open (open question 2).
- The Conflict coach is asked to receive, investigate or decide a complaint: declined. Those sit in Human Resources, or in Governance for a Management Team member (Management domain map, Decisions from review).
- The matter holds both a disagreement and a complaint: Open whether conflict coaching goes on for the disagreement (open question 3).
- The matter is a collective decision of a whole team: neither of the two; that is consensus facilitation, another subdomain (`bss:catalog/capability/disagreement-mediation`, Exceptions).
- Somebody outside the engagement asks what was said, or whether a complaint was raised: not permitted (`bss:catalog/policy/coaching-content-stays-behind-confidentiality-wall`; graph description: "nothing said is passed on").
- A check has been made: Coaching & Advice alone keeps, as process history, the fact that a check was made, on which team and date, and its result, including that conflict coaching was not the applicable step. No person, content or reasons are kept. The fact is shown on escalation only, in the list of steps, and never to the team's members or to anyone else (OUTCOME.md, conflict 3, answer A; it replaces the earlier reading of Coaching & Advice 2 that nothing was recorded when conflict coaching was not the applicable step). A request to keep more is not permitted (`bss:catalog/policy/coaching-content-stays-behind-confidentiality-wall`).
- Nobody has asked for conflict coaching: there is nothing to check. A concern raised in team or individual coaching is complaint route signposting, not this capability.

## Rules it depends on

- [`../policies/coaching-content-stays-behind-confidentiality-wall.md`](../policies/coaching-content-stays-behind-confidentiality-wall.md) (`bss:catalog/policy/coaching-content-stays-behind-confidentiality-wall`).
- Management domain map, Decisions from review, "Who owns employee relations ...?", "Who handles a complaint about a Management Team member?": where complaints are received. Not policies in a catalog this entry can link.
- Business Support domain map, Decisions from review: Business Support coaches and advises and is not a neutral go-between.
- No rule states the check itself. It is a proposal (open question 6).

## Used by

- `mgmt:journey/escalated-deadlock-resolution`, stage 2, "Conflict coaching"
- `mgmt:journey/conduct-complaint`, stage 1
- `mgmt:journey/mgmt-member-tmlu`, stage 5
- `bss:journey/disagreement-mediation`, stage 2
- `bss:journey/complaint-signposting`, stages 1 and 2
- `bss:journey/tmlu-commitment-dispute`, stage 4
- `bss:journey/unfulfilled-commitment-resolution`, stage 3
- `pt:journey/member-disagreement-resolution`, stage 2
- `tech:journey/tmlu-commitment-shortfall`, stage 3

This entry, its specification and its contract were written for the first of these. The others are not covered where they differ (open question 5).

## Specification

[`../specifications/mediation-suitability-screening.feature`](../specifications/mediation-suitability-screening.feature)

## Contract

[`../contracts/mediation-suitability-screening.md`](../contracts/mediation-suitability-screening.md) (draft). No cross-domain contract was written: nothing crosses to Human Resources or to Governance from this capability (the person reports, or does not), and no context-map row links Conflict coaching & advice with either (open question 4).

## Open questions

1. Closed (OUTCOME.md, conflict 3, answer A): "conflict coaching was not the applicable step" is a possible result of a check and is kept with the team and date, with no person or content, for the process history on escalation. This replaces the reading of Coaching & Advice 2 that it is not recorded. Strategy & Governance preferred answer B (leaving that result out) and can live with A.
2. What law bears on a complaint heard in conflict coaching: whether the check is required, whether Durion is taken to know of a complaint once a Conflict coach has heard it, and whether anything must be reported or acted on when the person chooses not to report (US: federal law and the states where people work; Canada: federal and provincial). No source is in the RAG.
3. What happens when a matter holds both a disagreement and a complaint, and whether conflict coaching may go on while a complaint is with Human Resources.
4. No context-map row links Conflict coaching & advice with Employment & separation, Organizational well-being or Governance; the graph's `relates_to` edges are the only source. Whether the Conflict coach may, at the person's wish, pass a complaint on is not recorded.
5. Other uses: an unfulfilled TMLU commitment, a Management Team member's TMLU, and the conduct-complaint journey, which starts with this check. None is covered here where it differs.
6. Whether this capability is kept, or is part of conflict coaching itself: the check is the Conflict coach's own judgement, made in the same conversation.
7. Closed (OUTCOME.md, conflict 3; FINAL-SET.md, bss-006): what is kept of a check is the fact that it was made, the team, the date and the result, with no person, content or reasons, kept by Coaching & Advice alone and shown on escalation only. Where the matter was a conduct or wage complaint, the result reads only "not the applicable step: referred to the complaint route" (team, date, result), with no mention of the complaint's kind, person, content or reasons.
8. Whether the same check applies in consensus facilitation and in TMLU facilitation, where a complaint may also come up.
