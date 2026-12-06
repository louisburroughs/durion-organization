---
id: bss:catalog/capability/tmlu-commitment-mediation
status: draft
steward: TBD
version: 0.1.0
graph_nodes: [bss:capability/tmlu-commitment-mediation]
sources: [ontologies/business-support/domain-models/domain-map.md, ontologies/business-support/domain-models/context-map.md, ontologies/business-support/domain-models/journey-map.md, ontologies/business-support/knowledge-graph/graph.yaml, ontologies/product-team/domain-models/context-map.md, mgmt:rag/organizational-operating-model, bss:catalog/policy/coaching-content-stays-behind-confidentiality-wall, bss:catalog/policy/tmlu-facilitation-holds-no-tmlu-record, pt:catalog/policy/team-keeps-its-own-tmlu-records, bss:catalog/capability/disagreement-mediation, bss:catalog/contract/mediation-suitability-screening, bss:catalog/contract/tmlu-commitment-negotiation-support, bss:catalog/contract/escalation-process-history]
---

# TMLU commitment conflict coaching

Coaches and advises the people concerned when a TMLU commitment is not fulfilled, after direct discussion and renegotiation, so they settle it themselves. It is the conflict coaching step before escalation to the Management Team.

The id keeps the earlier name (`tmlu-commitment-mediation`); the label is "TMLU commitment conflict coaching". Business Support does not mediate (domain map, Decisions from review: "Does Business Support act as a neutral go-between (a mediator) inside a team?" and "What happens to the Mediation & conflict resolution subdomain?").

## Where it sits

Conflict coaching & advice (`bss:subdomain/mediation-conflict-resolution`), in the Coaching & Advice domain of the Business Support Team. The domain map names it in that subdomain's responsibility: "including when a TMLU commitment is not fulfilled". (A subdomain says where the responsibility lives; it does not act.)

## Roles

Candidates from the graph; none is agreed.

- Accountable: `bss:role/mediator` (label "Conflict coach").
- Contributing: `bss:role/tmlu-facilitator` (TMLU facilitator): "Hand-over of the unfulfilled commitment after direct discussion and renegotiation, without the TMLU record" (graph).
- Named beside it by the journey, and belonging to other capabilities: `pt:role/tmlu-steward` (the team's own review, negotiation and record) and `pt:role/consensus-facilitator` (the team's request and its escalation).

## How it is done

Candidate, from the graph: **human-only**, **in-house**. "A last step before escalation, it depends on trust, judgement and confidentiality that need a person."

## Starts when

A team has found that a member's TMLU commitment is not being fulfilled (`bss:journey/tmlu-commitment-dispute`, trigger), direct discussion within the team and renegotiation of the commitment have not settled it (stages 1 and 2; context map, section 1: "An unmet commitment goes to conflict coaching after direct discussion and renegotiation"), and the people concerned ask for conflict coaching (stage 3, "Request for conflict coaching"). For a Product Team the request crosses on the context-map row "Conflict coaching & advice | conflict coaching | Two-way", through `pt:capability/facilitation-and-mediation-requests`. Inside the domain, the row "TMLU facilitation | Conflict coaching & advice | unfulfilled commitments" carries the hand-over where TMLU facilitation supported the renegotiation.

Who "the people concerned" are (the member and the rest of the team, or only some of its members), and who must ask, is not recorded (open question 2).

## Ends when

The people concerned have settled the matter themselves, or have not (graph description: "so they settle it themselves"). What follows is not this capability's: the team records any outcome in its own TMLU record (stage 6, `pt:capability/tmlu-record-keeping`), and where the commitment stays unresolved the team may escalate (stage 7, `pt:capability/deadlock-escalation`). Who says that an engagement has ended, and what is kept of it, is Open (open question 5).

## Exceptions

- Nobody asks: there is no conflict coaching. Coaching & Advice is not involved unless asked (journey map, stage 1, gap).
- The Conflict coach is asked to carry messages or proposals between the member and the team, to stand between them as a neutral party, or to bring them a settlement: declined. Business Support is never a neutral go-between within a team (domain map, Decisions from review).
- The Conflict coach is asked to say whether the commitment was fulfilled, who is right, or what the commitment should now be: declined. The settlement is the people's own. A commitment is agreed only by the member and the team, in the team's own negotiation (`bss:catalog/policy/tmlu-facilitation-holds-no-tmlu-record`; `pt:capability/tmlu-negotiation`).
- The Conflict coach is offered, or asked to keep, the TMLU or a copy of it: not permitted. Business Support holds no TMLU record, and the hand-over from TMLU facilitation comes without it (graph; `bss:catalog/policy/tmlu-facilitation-holds-no-tmlu-record`; `pt:catalog/policy/team-keeps-its-own-tmlu-records`).
- The matter is a conduct or wage complaint rather than a disagreement over a commitment: it is not taken into conflict coaching and the person is told where such complaints are received (stage 4, `bss:capability/mediation-suitability-screening`; a proposal in the graph).
- The people want an outside mediator: Business Support does not arrange one. A team that wants one buys it itself, within its limits (domain map, Decisions from review).
- Somebody outside the engagement asks what was said: not permitted (`bss:catalog/policy/coaching-content-stays-behind-confidentiality-wall`). On escalation the Management Team learns that conflict coaching took place, never what was said (`bss:capability/escalation-process-history`).
- The team is asked for, or expects, Business Support's approval to escalate, or its view on membership or termination: none is given. The decision to escalate is the team's; termination authority is the Management Team's (operating model, "When a commitment is not fulfilled": "Management retains employment termination authority", evidence).
- Direct discussion or renegotiation has not taken place: the context map and the graph place this capability after them. Whether conflict coaching is refused until they have, and how the Conflict coach would know, is not recorded (open question 1).
- The request comes from the Technical Team, the Management Team or the Business Support Team itself: journeys of all three use this capability, and no context-map row carries conflict coaching to them (open question 6).

## Rules it depends on

- [`../policies/coaching-content-stays-behind-confidentiality-wall.md`](../policies/coaching-content-stays-behind-confidentiality-wall.md) (`bss:catalog/policy/coaching-content-stays-behind-confidentiality-wall`).
- [`../policies/tmlu-facilitation-holds-no-tmlu-record.md`](../policies/tmlu-facilitation-holds-no-tmlu-record.md) (`bss:catalog/policy/tmlu-facilitation-holds-no-tmlu-record`). Written for TMLU facilitation; the domain map's statement behind it ("Teams keep their own TMLU records; Business Support does not hold them") covers Business Support as a whole.
- [`../../../product-team/knowledge-catalog/policies/team-keeps-its-own-tmlu-records.md`](../../../product-team/knowledge-catalog/policies/team-keeps-its-own-tmlu-records.md) (`pt:catalog/policy/team-keeps-its-own-tmlu-records`).
- Business Support domain map, Decisions from review: Business Support coaches and advises and is not a neutral go-between within a team; it does not arrange outside mediators. No policy or invariant in a catalog states it yet (`bss:catalog/capability/disagreement-mediation`, open question 7).
- Context-map design principle 2, "Enable, don't gate" (`ontologies/business-support/domain-models/context-map.md`). Not a catalog entry of its own.
- The TMLU procedures (Governance, Management Team). Their content is not recorded; whether they say anything about an unfulfilled commitment is not known (open question 3).

## Used by

- `bss:journey/tmlu-commitment-dispute`, stage 3, "Request for conflict coaching", and stage 5, "Conflict coaching on the commitment"
- `bss:journey/unfulfilled-commitment-resolution`, stage 3 (the Business Support Team's own member)
- `bss:journey/escalation-support`, stage 4
- `pt:journey/tmlu-review`, stage 3
- `tech:journey/tmlu-commitment-shortfall`, stage 3
- `mgmt:journey/mgmt-member-tmlu`, stage 5

This entry, its specification and its contract were written for the first of these, where the team is a Product Team. The others are not covered where they differ (open question 6).

## Specification

[`../specifications/tmlu-commitment-mediation.feature`](../specifications/tmlu-commitment-mediation.feature)

## Contract

[`../contracts/tmlu-commitment-mediation.md`](../contracts/tmlu-commitment-mediation.md) (draft). It relies on the existing cross-domain contract for the context-map row to a Product Team: [`../contracts/mediation-conflict-resolution-to-consensus-decisions-escalation-conflict-coaching.md`](../contracts/mediation-conflict-resolution-to-consensus-decisions-escalation-conflict-coaching.md) (draft; its open question 5 names this use).

## Open questions

1. Whether direct discussion and renegotiation must have taken place before conflict coaching over a commitment is given, and how the Conflict coach comes to know that they have. The context map and the graph state the order; no decision makes it a condition, and nothing said in a renegotiation may be passed on. The operating model's progression (direct discussion, renegotiation where justified, Business Support mediation, corrective commitments, then a consensus-based membership decision) is evidence, not policy, and its "mediation" was later replaced by conflict coaching.
2. Who "the people concerned" are and who must ask: the member whose commitment it is and the whole team, or particular members; whether one side may be coached without the other; whether the team may ask on behalf of the member.
3. What the TMLU procedures say about an unfulfilled commitment. They are Governance's and their content is not in the repository.
4. What the hand-over of an unfulfilled commitment from TMLU facilitation may carry. The graph says "without the TMLU record"; the context map says that inside Coaching & Advice "engagement and case notes stay inside each subdomain; only anonymised patterns are shared", while the row "unfulfilled commitments" passes a matter about a named member. No source says how the two fit.
5. When an engagement ends, who says so, what is kept of it, and whether the fact that the people settled the matter (or did not) may be told to anybody: to the team for its TMLU record, to TMLU facilitation, or in the process history. The context map lets "agreed outcomes" cross the wall and does not say what one is.
6. Other teams. The Technical Team's, the Management Team's and the Business Support Team's own journeys use this capability; no context-map row carries conflict coaching to them, the Management Team's TMLU is not ratified, and whether a Conflict coach may coach a disagreement inside the Business Support Team itself is not decided (journey map, `bss:journey/unfulfilled-commitment-resolution`, stage 3, gap).
7. Whether conflict coaching must have been tried before a team escalates an unfulfilled commitment, and whether the Management Team may send an issue back for it (journey map, `bss:journey/escalation-support`, stage 4, gap). Nothing here makes it a condition.
8. Where a settlement changes the commitment: the entry assumes nothing beyond the recorded rule that a commitment is agreed by the member and the team and recorded by the team. Whether the people return to TMLU negotiation, with or without facilitation, is not recorded; stage 6 of the journey names only the recording.
9. "Corrective commitments" (operating model): no domain map, decision or capability records them. Not stated here.
10. What law bears on the confidentiality of what is said, and on a matter in which an unfulfilled commitment is connected with a protected ground, an accommodation, leave or a wage question (US: federal law and the states where people work, which are not listed; Canada: federal and provincial). No source is in the RAG; none is stated here.
11. Whether this capability is kept apart from conflict coaching (`bss:capability/disagreement-mediation`) or is one use of it. The two share the role, the mode and every rule; what differs is what comes before (the TMLU steps) and that no TMLU record is held.
