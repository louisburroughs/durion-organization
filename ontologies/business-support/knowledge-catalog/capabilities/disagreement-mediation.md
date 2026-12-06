---
id: bss:catalog/capability/disagreement-mediation
status: draft
steward: TBD
version: 0.1.0
graph_nodes: [bss:capability/disagreement-mediation]
sources: [ontologies/business-support/domain-models/domain-map.md, ontologies/business-support/domain-models/context-map.md, ontologies/business-support/knowledge-graph/graph.yaml, ontologies/product-team/domain-models/context-map.md, ontologies/product-team/domain-models/journey-map.md, mgmt:rag/organizational-operating-model, bss:catalog/policy/coaching-content-stays-behind-confidentiality-wall, pt:catalog/contract/member-removal-from-team, pt:catalog/invariant/consensus-not-voting]
---

# Conflict coaching

Coaches the people in a disagreement and advises them on ways through it, so they reach their own resolution. Business Support is never a neutral go-between within a team.

The id keeps the earlier name (`disagreement-mediation`); the label is "Conflict coaching". Business Support does not mediate (domain map, Decisions from review: "Does Business Support act as a neutral go-between (a mediator) inside a team?" and "What happens to the Mediation & conflict resolution subdomain?").

## Where it sits

Conflict coaching & advice (`bss:subdomain/mediation-conflict-resolution`), in the Coaching & Advice domain of the Business Support Team. (A subdomain says where the responsibility lives; it does not act.)

## Roles

Candidates from the graph; none is agreed.

- Accountable: `bss:role/mediator` (label "Conflict coach").
- Contributing: none recorded in the graph. In `pt:journey/member-removal`, stage 1, the journey names `pt:role/tmlu-steward` and `bss:role/self-management-coach` beside it; they belong to the team's own TMLU review and to team coaching, not to this capability.

## How it is done

Candidate, from the graph: **human-only**, **in-house**. "People in conflict need a trusted person, and confidential coaching content should not pass through AI."

## Starts when

People in a disagreement ask for conflict coaching (graph, `bss:journey/disagreement-mediation`, trigger: "Colleagues or teams in a disagreement ask for conflict coaching"). The context map carries it to a Product Team as a service the team requests ("Conflict coaching & advice | conflict coaching | Two-way").

In `pt:journey/member-removal` that is stage 1, "Attempt to resolve the concern, with coaching and advice where asked": members have raised that a member should leave the team, and conflict coaching is given where asked. Who must ask, and whether the member concerned must be among those coached, is not recorded (open question 2).

## Ends when

The people have reached their own resolution, or have not (graph description: "so they reach their own resolution"). Who says that an engagement has ended, and what is kept of it, is Open (open question 4).

## Exceptions

- Nobody asks: there is no conflict coaching. Business Support gives no approval of, and no opinion on, a removal: the removal is the team's own consensus decision (`pt:catalog/contract/member-removal-from-team`, guarantee 1; context map, design principle 2). Whether the team must attempt resolution before a removal is not defined (`pt:journey/member-removal`, stage 1, gap; `pt.undecided.resolution-before-removal`); this entry states nothing about it.
- The Conflict coach is asked to carry messages or proposals between the people, to stand between them as a neutral party, or to bring them a settlement: declined. Business Support is never a neutral go-between within a team (domain map, Decisions from review).
- The Conflict coach is asked to settle the disagreement, to say who is right, or to say whether a member should leave the team: declined. The resolution is the people's own; a removal is the team's by consensus (`pt:catalog/invariant/consensus-not-voting`).
- The people want an outside mediator: Business Support does not arrange one. A team that wants an outside mediator buys one itself, like any outside service within its limits (domain map, Decisions from review).
- Somebody outside the engagement asks what was said, including the rest of the team when it decides a removal: not permitted (`bss:catalog/policy/coaching-content-stays-behind-confidentiality-wall`). On escalation the Management Team learns that conflict coaching took place, never what was said (`bss:capability/escalation-process-history`).
- The matter is a conduct or wage complaint rather than a disagreement: the graph has separate candidate capabilities (`bss:capability/mediation-suitability-screening`, `bss:capability/complaint-route-signposting`); the complaint belongs to Human Resources. This entry states nothing about it.
- The disagreement is about an unfulfilled TMLU commitment: a separate candidate capability (`bss:capability/tmlu-commitment-mediation`), reached after direct discussion and renegotiation (context map, section 1).
- The matter is a collective issue the people cannot settle with conflict coaching: it passes to consensus facilitation without what was said (`bss:capability/unresolved-issue-handover`; context map, section 1).
- The matter is a collective decision of a whole team rather than a disagreement between people: that is consensus facilitation, another subdomain.

## Rules it depends on

- [`../policies/coaching-content-stays-behind-confidentiality-wall.md`](../policies/coaching-content-stays-behind-confidentiality-wall.md) (`bss:catalog/policy/coaching-content-stays-behind-confidentiality-wall`).
- Business Support domain map, Decisions from review: Business Support coaches and advises and is not a neutral go-between within a team; it does not arrange outside mediators. No policy or invariant in a catalog states it yet (open question 7).
- [`../../../product-team/knowledge-catalog/invariants/consensus-not-voting.md`](../../../product-team/knowledge-catalog/invariants/consensus-not-voting.md) (`pt:catalog/invariant/consensus-not-voting`), for the team's removal decision that may follow.
- Context-map design principle 2, "Enable, don't gate" (`ontologies/business-support/domain-models/context-map.md`). Not a catalog entry of its own.

## Used by

- `pt:journey/member-removal`, stage 1, "Attempt to resolve the concern, with coaching and advice where asked"
- `pt:journey/member-disagreement-resolution`, stage 2
- `bss:journey/disagreement-mediation`, stages 3 and 4
- `bss:journey/escalation-support`, stage 4
- `mgmt:journey/escalated-deadlock-resolution`, stage 2

This entry, its specification and its contract were written for the first of these. The others are not covered where they differ (open question 6).

## Specification

[`../specifications/disagreement-mediation.feature`](../specifications/disagreement-mediation.feature)

## Contract

[`../contracts/disagreement-mediation.md`](../contracts/disagreement-mediation.md) (draft). Cross-domain contract for the context-map row to a Product Team: [`../contracts/mediation-conflict-resolution-to-consensus-decisions-escalation-conflict-coaching.md`](../contracts/mediation-conflict-resolution-to-consensus-decisions-escalation-conflict-coaching.md) (draft).

## Open questions

1. How a request reaches the subdomain. The context map routes "coaching and conflict coaching services" from Service catalog & service levels to Team & individual coaching; no row reaches Conflict coaching & advice from the service catalog. Whether a person may ask the Conflict coach directly, without a recorded service request, is not recorded.
2. Who must ask, and who is coached. Whether one person in a disagreement may be coached without the other, whether the members who raise a removal may be coached without the member concerned, and whether a team may ask on behalf of its members, are not recorded. The scenarios cover only people who asked.
3. Whether resolution must be attempted before a removal (`pt:journey/member-removal`, stage 1, gap). The operating model's proposed progression (direct discussion, renegotiation, Business Support mediation, corrective commitments, then a consensus-based membership decision) is evidence, not policy, and its "mediation" was later replaced by conflict coaching.
4. When an engagement ends, who says so, and what is kept of it. The context map keeps engagement and case notes inside the subdomain; it does not say what they hold or for how long.
5. What law bears on the confidentiality of what is said, and on what must be acted on or reported when something said in conflict coaching amounts to a complaint (US: federal law and the states where people work, which are not listed; Canada: federal and provincial). No source is in the RAG; none is stated here.
6. Other uses: a disagreement between members with no removal in view, the step named on an escalation, and the Technical, Management and Business Support Teams, to which no context-map row carries conflict coaching. None is covered here where it differs.
7. Whether "Business Support is never a neutral go-between within a team" should be a policy entry of its own. Two Decisions from review rows state it; this entry cites them directly.
8. "Within a team": whether the same holds for a disagreement between people of different teams, or between teams, is not stated. The journey's trigger names "colleagues or teams".
