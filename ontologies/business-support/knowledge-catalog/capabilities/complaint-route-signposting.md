---
id: bss:catalog/capability/complaint-route-signposting
status: accepted
steward: bss:role/self-management-coach
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [bss:capability/complaint-route-signposting]
sources: [ontologies/business-support/knowledge-graph/graph.yaml, ontologies/management/knowledge-graph/graph.yaml, ontologies/business-support/domain-models/domain-map.md, ontologies/business-support/domain-models/context-map.md, ontologies/management/domain-models/domain-map.md, ontologies/management/domain-models/context-map.md, ontologies/management/domain-models/journey-map.md, bss:catalog/policy/coaching-content-stays-behind-confidentiality-wall, bss:catalog/capability/mediation-suitability-screening, bss:catalog/contract/mediation-suitability-screening]
---

# Complaint route signposting

Tells a colleague or team who raises a conduct or wage concern in coaching where such complaints are received (Human Resources, or Governance when the concern is about a Management Team member), leaving the decision to report with the person (graph description, unchanged in meaning).

The graph marks this capability `basis: proposal`: no domain map names it. It stands only if the steward keeps it.

## Where it sits

Team & individual coaching (`bss:subdomain/team-individual-coaching`), in the Coaching & Advice domain of the Business Support Team. (A subdomain says where the responsibility lives; it does not act.)

The graph relates it to three Management Team subdomains, none of which it hands anything to: Employment & separation ("destination of the complaint if the person chooses to make it"), Organizational well-being ("protection and support of the person who reports") and Governance ("destination of the complaint when it is about a Management Team member").

## Roles

- Accountable: `bss:role/self-management-coach` (Self-management coach).
- Contributing: `bss:role/mediator` (label "Conflict coach"): "Consistent wording of the complaint routes with the conflict coaching suitability check".

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate, from the graph: **deterministic**, with **human-only** as a secondary mode, **in-house**. "The routes are fixed published rules needing no judgement; the coach states them in the confidential session where the concern arises."

*Proposed:* the deterministic part is looking up which route applies; telling the person is the coach's, in the session. Where the routes are published for the coach to state is not recorded (open question 3).

No source in the RAG says whether a coach, or Durion, has any duty once a coach has heard a conduct or wage concern (US: federal law and the states where people work, which are not listed; Canada: federal and provincial). None is stated here (open question 2).

## Starts when

A conduct or wage concern is raised in a Coaching & Advice engagement: team or individual coaching (`bss:journey/individual-coaching-engagement`, stage 4) or conflict coaching, where the Conflict coach has judged the matter to be a complaint (`bss:catalog/capability/mediation-suitability-screening`, "Ends when").

In `mgmt:journey/management-member-complaint` it is used at stage 1, "Intake of the complaint", beside Management member complaint intake: the concern is about a Management Team member and has come up in coaching.

## Ends when

The person has been told where such complaints are received, and the decision whether to report is theirs (graph description; `bss:journey/complaint-signposting`, outcome: "The colleague knows the complaint route and decides for themselves whether to use it; nothing said is passed on"). The routes, as the Management Team has decided (Management domain map, Decisions from review):

- a conduct or wage complaint: Human Resources, mainly Employment & separation, with protection and support in Organizational well-being;
- a complaint about a Management Team member: Governance;
- a report about Governance: Human Resources.
- a report about a C-level executive: the board of directors (Management steward survey, Human Resources 5).

## Exceptions

- The person does not report: the decision stays with the person (graph description). Whether Business Support or Durion must do anything more is Open (open question 2).
- The coach is asked to receive, investigate, decide or pass on the complaint: declined. Receiving and investigating sit in Human Resources, or in Governance for a Management Team member (Management domain map, Decisions from review). Whether the coach may pass a complaint on at the person's own wish is Open (open question 4).
- The concern is about a Management Team member who works in Governance: it is a report about Governance, received at complaint intake in Employment & separation (Management steward survey, Human Resources 5; Team Management 8, as amended).
- Somebody outside the engagement asks what was said, or whether a concern or complaint was raised: not permitted (`bss:catalog/policy/coaching-content-stays-behind-confidentiality-wall`; `bss:journey/complaint-signposting`, outcome).
- The concern is not raised in coaching: there is nothing to signpost here; the person goes to where complaints are received (the journey's trigger, "Someone raises a complaint about a Management Team member", does not need coaching).
- The concern is a disagreement, not a conduct or wage complaint: not this capability (conflict coaching, `bss:capability/disagreement-mediation`, after the suitability check).

## Rules it depends on

- [`../policies/coaching-content-stays-behind-confidentiality-wall.md`](../policies/coaching-content-stays-behind-confidentiality-wall.md) (`bss:catalog/policy/coaching-content-stays-behind-confidentiality-wall`).
- Management domain map, Decisions from review: "Who owns employee relations ...?", "Who handles a complaint about a Management Team member?" (where complaints are received). Not policies in a catalog this entry can link.
- Business Support domain map, Decisions from review: Business Support coaches and advises and is not a neutral go-between within a team.
- No rule states the signposting itself. It is a proposal (open question 6).

## Used by

- `mgmt:journey/management-member-complaint`, stage 1, "Intake of the complaint" (this entry was written for it)
- `mgmt:journey/conduct-complaint`, stage 1, "Signposting to the right route"
- `bss:journey/complaint-signposting`, stages 1, "Recognition that the matter is a complaint", and 3, "Signposting of the route"
- `bss:journey/individual-coaching-engagement`, stage 4, "Signposting of complaints raised in coaching"
- `pt:journey/member-disagreement-resolution`, stage 3, "Referral of conduct complaints to the formal route"

The last journey's stage name says "referral"; this capability refers nothing, it tells the person the route (open question 5).

## Specification

[`../specifications/complaint-route-signposting.feature`](../specifications/complaint-route-signposting.feature)

## Contract

[`../contracts/complaint-route-signposting.md`](../contracts/complaint-route-signposting.md) (draft). No cross-domain contract was written: nothing crosses to Human Resources or Governance from this capability (the person reports, or does not), and no context-map row links Team & individual coaching with Governance, Employment & separation or Organizational well-being (open question 3).

## Open questions

1. Closed (Management steward survey, Human Resources 5; Team Management 8, as amended): a complaint about someone working in Governance goes to complaint intake in Employment & separation.
2. What law bears on a conduct or wage concern heard in coaching: whether Durion is taken to know of it once a coach has heard it, and whether anything must be reported or acted on when the person chooses not to report (US: federal law and the states where people work; Canada: federal and provincial). No source is in the RAG.
3. Where the complaint routes are published for coaches to state. They are recorded only in the Management domain map; no context-map row carries them into Team & individual coaching.
4. Whether the coach may, at the person's own wish, pass a complaint on to where it is received, or go with the person. Nothing records it.
5. Whether "Referral of conduct complaints to the formal route" (`pt:journey/member-disagreement-resolution`, stage 3) means the person is told the route, as here, or something is passed on.
6. Whether this capability is kept, or folded into coaching and the conflict coaching suitability check, since it is the coach's own statement in the same session.
7. Whether anything is kept of a signposting (that it happened, the route stated). Nothing in the sources says it is recorded; it would show that a complaint may exist.
