---
id: bss:catalog/capability/disagreement-mediation
status: accepted
steward: bss:role/mediator
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [bss:capability/disagreement-mediation]
sources: [ontologies/business-support/domain-models/domain-map.md, ontologies/business-support/domain-models/context-map.md, ontologies/business-support/knowledge-graph/graph.yaml, ontologies/product-team/domain-models/context-map.md, ontologies/product-team/domain-models/journey-map.md, mgmt:rag/organizational-operating-model, bss:catalog/policy/coaching-content-stays-behind-confidentiality-wall, pt:catalog/contract/member-removal-from-team, pt:catalog/invariant/consensus-not-voting, bss:catalog/policy/tmlu-facilitation-holds-no-tmlu-record, pt:catalog/policy/team-keeps-its-own-tmlu-records, ontologies/business-support/domain-models/decisions-steward-survey.md (Coaching & Advice 1), ontologies/business-support/domain-models/decisions-steward-survey.md (Coaching & Advice 2), ontologies/business-support/domain-models/decisions-steward-survey.md (Coaching & Advice 3), ontologies/business-support/domain-models/decisions-steward-survey.md (Coaching & Advice 4), ontologies/business-support/domain-models/decisions-steward-survey.md (Coaching & Advice 8), ontologies/product-team/domain-models/decisions-steward-survey.md (Management 14)]
---

# Conflict coaching

Coaches the people in a disagreement and advises them on ways through it, so they reach their own resolution. Business Support is never a neutral go-between within a team.

The id keeps the earlier name (`disagreement-mediation`); the label is "Conflict coaching". Business Support does not mediate (domain map, Decisions from review: "Does Business Support act as a neutral go-between (a mediator) inside a team?" and "What happens to the Mediation & conflict resolution subdomain?").

## Where it sits

Conflict coaching & advice (`bss:subdomain/mediation-conflict-resolution`), in the Coaching & Advice domain of the Business Support Team. (A subdomain says where the responsibility lives; it does not act.)

## Roles

- Accountable: `bss:role/mediator` (label "Conflict coach").
- Contributing: `bss:role/tmlu-facilitator`: "Hand-over of the unfulfilled commitment after direct discussion and renegotiation, without the TMLU record". In `pt:journey/member-removal`, stage 1, the journey names `pt:role/tmlu-steward` and `bss:role/self-management-coach` beside it; they belong to the team's own TMLU review and to team coaching, not to this capability.

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate, from the graph: **human-only**, **in-house**. "People in conflict need a trusted person, and confidential coaching content should not pass through AI."

## Starts when

People in a disagreement ask for conflict coaching (graph, `bss:journey/disagreement-mediation`, trigger: "Colleagues or teams in a disagreement ask for conflict coaching"). The context map carries it to a Product Team as a service the team requests ("Conflict coaching & advice | conflict coaching | Two-way"). Any member may ask alone (steward survey, Coaching & Advice 3). The request is the team's own operation, made by a person, and reaches Business Support through Service request intake as a catalog service (steward survey, Coaching & Advice 4).

In `pt:journey/member-removal` that is stage 1, "Attempt to resolve the concern, with coaching and advice where asked": members have raised that a member should leave the team, and conflict coaching is given where asked. A member who asks is coached even if the others in the disagreement have not asked; a person who has not asked is not coached (steward survey, Coaching & Advice 3).

### An unfulfilled TMLU commitment

Conflict coaching when a TMLU commitment is not fulfilled is one case of this capability, not a capability of its own (steward survey, Coaching & Advice 8; domain map, Conflict coaching & advice: "including when a TMLU commitment is not fulfilled"). In that case:

- direct discussion and renegotiation come first in the usual order (context map, section 1: "An unmet commitment goes to conflict coaching after direct discussion and renegotiation"), as information only; none is a condition of conflict coaching (steward survey, Coaching & Advice 1);
- where TMLU facilitation supported the renegotiation, the TMLU facilitator hands the unfulfilled commitment over without the TMLU record (context map, section 1, "TMLU facilitation | Conflict coaching & advice | unfulfilled commitments");
- the Conflict coach holds no TMLU record and does not say whether the commitment was fulfilled or what it should now be; a commitment is agreed only by the member and the team, by consensus, and recorded by the team (`bss:catalog/policy/tmlu-facilitation-holds-no-tmlu-record`; `pt:catalog/policy/team-keeps-its-own-tmlu-records`);
- a commitment that stays unresolved is the team's to take to consensus facilitation and then to escalation (steward survey, Coaching & Advice 1).

## Ends when

The people have reached their own resolution, or have not (graph description: "so they reach their own resolution"). Business Support reports when its help ends, so that the record of the request closes (steward survey, Coaching & Advice 4); whether the people settled is told to nobody (steward survey, Coaching & Advice 2). What else is kept of an engagement is Open (open question 4).

## Exceptions

- Nobody asks: there is no conflict coaching. Business Support gives no approval of, and no opinion on, a removal: the removal is the team's own consensus decision (`pt:catalog/contract/member-removal-from-team`, guarantee 1; context map, design principle 2). Whether the team must attempt resolution before a removal is not defined (`pt:journey/member-removal`, stage 1, gap); this entry states nothing about it.
- The Conflict coach is asked to carry messages or proposals between the people, to stand between them as a neutral party, or to bring them a settlement: declined. Business Support is never a neutral go-between within a team (domain map, Decisions from review).
- The Conflict coach is asked to settle the disagreement, to say who is right, or to say whether a member should leave the team: declined. The resolution is the people's own; a removal is the team's by consensus (`pt:catalog/invariant/consensus-not-voting`).
- The people want an outside mediator: Business Support does not arrange one. A team that wants an outside mediator buys one itself, like any outside service within its limits (domain map, Decisions from review).
- Somebody outside the engagement asks what was said, whether the people settled, or whether a member was coached, including the rest of the team when it decides a removal: not permitted (`bss:catalog/policy/coaching-content-stays-behind-confidentiality-wall`). On escalation only, the Management Team learns that conflict coaching took place, never what was said or whether the people settled; a removal that is not escalated passes nothing; the people coached may tell their team themselves (`bss:capability/escalation-process-history`; steward survey, Coaching & Advice 2).
- The matter is a conduct or wage complaint rather than a disagreement: the graph has separate candidate capabilities (`bss:capability/mediation-suitability-screening`, `bss:capability/complaint-route-signposting`); the complaint belongs to Human Resources. A complaint raised in conflict coaching is pointed to Human Resources, and the person takes it there, except where law puts the employer on notice (Product Team steward survey, Management 14). Which laws do so, and what follows in that case, is not recorded (open question 5).
- The disagreement is between teams, or between people of different teams: the Conflict coach is never a neutral go-between, within or between teams (Product Team steward survey, Management 14).
- The disagreement is about an unfulfilled TMLU commitment: one case of this capability (section "An unfulfilled TMLU commitment" above; steward survey, Coaching & Advice 8).
- The matter is a collective issue the people cannot settle with conflict coaching: it passes to consensus facilitation without what was said (`bss:capability/unresolved-issue-handover`; context map, section 1).
- The matter is a collective decision of a whole team rather than a disagreement between people: that is consensus facilitation, another subdomain.

## Rules it depends on

- [`../policies/coaching-content-stays-behind-confidentiality-wall.md`](../policies/coaching-content-stays-behind-confidentiality-wall.md) (`bss:catalog/policy/coaching-content-stays-behind-confidentiality-wall`).
- Business Support domain map, Decisions from review: Business Support coaches and advises and is not a neutral go-between within a team; it does not arrange outside mediators. No policy or invariant in a catalog states it yet (open question 7).
- [`../../../product-team/knowledge-catalog/invariants/consensus-not-voting.md`](../../../product-team/knowledge-catalog/invariants/consensus-not-voting.md) (`pt:catalog/invariant/consensus-not-voting`), for the team's removal decision that may follow.
- [`../policies/tmlu-facilitation-holds-no-tmlu-record.md`](../policies/tmlu-facilitation-holds-no-tmlu-record.md) (`bss:catalog/policy/tmlu-facilitation-holds-no-tmlu-record`) and [`../../../product-team/knowledge-catalog/policies/team-keeps-its-own-tmlu-records.md`](../../../product-team/knowledge-catalog/policies/team-keeps-its-own-tmlu-records.md) (`pt:catalog/policy/team-keeps-its-own-tmlu-records`), for an unfulfilled TMLU commitment.
- Context-map design principle 2, "Enable, don't gate" (`ontologies/business-support/domain-models/context-map.md`). Not a catalog entry of its own.

## Used by

- `pt:journey/member-removal`, stage 1, "Attempt to resolve the concern, with coaching and advice where asked"
- `pt:journey/member-disagreement-resolution`, stage 2
- `bss:journey/disagreement-mediation`, stages 3 and 4
- `bss:journey/escalation-support`, stage 4
- `mgmt:journey/escalated-deadlock-resolution`, stage 2
- Since `bss:capability/tmlu-commitment-mediation` was folded into this capability and removed (steward survey, Coaching & Advice 8; FINAL-SET.md, bss-085): `bss:journey/tmlu-commitment-dispute`, stages 3 and 5; `bss:journey/unfulfilled-commitment-resolution`, stage 3; `bss:journey/escalation-support`, stage 4; `pt:journey/tmlu-review`, stage 3; `tech:journey/tmlu-commitment-shortfall`, stage 3; `mgmt:journey/mgmt-member-tmlu`, stage 5.

This entry, its specification and its contract were written for the first of these, with the TMLU commitment case added from the entry for TMLU commitment conflict coaching. The others are not covered where they differ (open question 6).

## Specification

[`../specifications/disagreement-mediation.feature`](../specifications/disagreement-mediation.feature)

## Contract

[`../contracts/disagreement-mediation.md`](../contracts/disagreement-mediation.md) (draft). Cross-domain contract for the context-map row to a Product Team: [`../contracts/mediation-conflict-resolution-to-consensus-decisions-escalation-conflict-coaching.md`](../contracts/mediation-conflict-resolution-to-consensus-decisions-escalation-conflict-coaching.md) (draft).

## Open questions

1. Closed (steward survey, Coaching & Advice 4): a request reaches Conflict coaching & advice through Service request intake as a catalog service. The context-map row "Service catalog & service levels | Team & individual coaching | coaching and conflict coaching services" still names Team & individual coaching as the destination.
2. Closed (steward survey, Coaching & Advice 3): any member may ask alone and is coached without the others; a person who has not asked is not coached. Whether the Conflict coach is told that a removal has been raised is still open.
3. Whether resolution must be attempted before a removal (`pt:journey/member-removal`, stage 1, gap). The operating model's proposed progression (direct discussion, renegotiation, Business Support mediation, corrective commitments, then a consensus-based membership decision) is evidence, not policy, and its "mediation" was later replaced by conflict coaching. Other earlier steps are information only before an escalation (steward survey, Coaching & Advice 1); a removal is not an escalation.
4. Partly closed (steward survey, Coaching & Advice 2 and 4): Business Support reports when its help ends, and no outcome is told. What else is kept of an engagement, and for how long, is not recorded.
5. What law bears on the confidentiality of what is said, and which laws put the employer on notice when something said in conflict coaching amounts to a complaint, so that it is not left to the person to take to Human Resources (Product Team steward survey, Management 14, names the exception but not the laws) (US: federal law and the states where people work, which are not listed; Canada: federal and provincial). No source is in the RAG; none is stated here.
6. Other uses: a disagreement between members with no removal in view, the step named on an escalation, and the Technical, Management and Business Support Teams, to which no context-map row carries conflict coaching. None is covered here where it differs.
7. Whether "Business Support is never a neutral go-between within a team" should be a policy entry of its own. Two Decisions from review rows state it; this entry cites them directly.
8. Closed (Product Team steward survey, Management 14): conflict coaching is never a neutral go-between, within or between teams.
9. Carried from the folded capability `tmlu-commitment-mediation`, now removed (its open question 1; FINAL-SET.md, bss-085): whether direct discussion and renegotiation must have taken place before conflict coaching over an unfulfilled commitment is given, and how the Conflict coach would know. The context map and the graph state the order (`tmlu-review` precedes this capability, not `requires`); no decision makes it a condition. Other earlier steps are information only before an escalation (steward survey, Coaching & Advice 1).
