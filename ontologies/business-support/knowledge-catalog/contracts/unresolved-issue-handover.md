---
id: bss:catalog/contract/unresolved-issue-handover
status: accepted
steward: bss:role/mediator
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: bss:capability/unresolved-issue-handover
graph_nodes: [bss:capability/unresolved-issue-handover]
sources: [bss:catalog/capability/unresolved-issue-handover, bss:catalog/specification/unresolved-issue-handover, bss:catalog/policy/coaching-content-stays-behind-confidentiality-wall, bss:catalog/contract/disagreement-mediation, bss:catalog/contract/consensus-facilitation, bss:catalog/contract/escalation-readiness-guidance, ontologies/business-support/domain-models/domain-map.md, ontologies/business-support/domain-models/context-map.md, ontologies/business-support/knowledge-graph/graph.yaml, ontologies/management/domain-models/journey-map.md, ontologies/business-support/domain-models/decisions-steward-survey.md (Coaching & Advice 6)]
---

# Unresolved issue handover: capability contract

Promises a team whose collective issue conflict coaching could not settle that Consensus facilitation & escalation support learns the issue exists; and promises the people coached that nothing they said is passed on with it, and the team that the hand-over starts no facilitated discussion and no escalation. It sits in Conflict coaching & advice (`bss:subdomain/mediation-conflict-resolution`). Written for `mgmt:journey/escalated-deadlock-resolution`, stage 4. The capability was accepted in approval round 3; whether it stays apart from conflict coaching is open (open question 6). The grouping of inputs and outputs is *Proposed*.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| That conflict coaching took place | A fact about the engagement, never anything said (`bss:catalog/contract/disagreement-mediation`, Outputs) | Conflict coaching & advice | yes: it is about named people | always |
| The Conflict coach's judgement | That the matter is a collective issue and that conflict coaching has not settled it | `bss:role/mediator` (graph mode reason). *Proposed:* Open: whether the people coached share in it (open question 5) | yes | always |
| *Proposed.* The agreement of the people coached | That the people coached agree to the issue being passed on | The people coached | yes | Open (open question 1) |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| That an unresolved collective issue exists | *Proposed:* A fixed message without anything that was said (graph mode reason). What it names of the issue and of the team is open (open question 2) | Consensus facilitation & escalation support, `bss:role/consensus-facilitator` (context map, section 1, "unresolved collective issues") | yes: it shows that members of a named team were in conflict coaching |

A facilitated discussion, a request for one and an escalation are **not** outputs of this capability. They are the team's.

## Preconditions

1. Conflict coaching has taken place on the matter (scenario "An unresolved collective issue is passed on without what was said"; made true by `bss:capability/disagreement-mediation`).
2. The Conflict coach judges that the matter is a collective issue that conflict coaching has not settled (same scenario; graph mode reason). Open: when conflict coaching counts as not having settled a matter (`bss.undecided.conflict-coaching-engagement-end`).

## Guarantees

1. The Consensus facilitator learns that an unresolved collective issue exists (scenario "An unresolved collective issue is passed on without what was said"; context map, section 1).
2. Nothing that was said in conflict coaching is passed on with the hand-over or after it, to the Consensus facilitator or to anybody else (scenarios "An unresolved collective issue is passed on without what was said" and "What was said stays behind the confidentiality wall after the hand-over").
3. The hand-over starts no facilitated discussion and escalates nothing: asking for consensus facilitation and escalating stay the team's own (scenario "The hand-over starts no facilitated discussion and no escalation"; `bss:catalog/contract/consensus-facilitation`; context map, design principle 2).
4. A matter that is a disagreement between people and not a collective issue is not passed on (scenario "A disagreement that is not a collective issue is not passed on").
5. *Proposed.* The judgement and the hand-over are a person's: no AI agent takes part (graph mode, a candidate). No scenario.
6. Where the team concerned is the Business Support Team itself, the hand-over goes ahead as for any team; the consensus facilitation it may lead to is given by a Coaching & Advice member who is not party to the matter, or by an outside coach the team buys within its limits (steward survey, Coaching & Advice 6). No scenario.

## Error behaviour

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| An issue is to be passed on and no conflict coaching has taken place on it | `bss.not-ready.no-conflict-coaching-on-matter` | Nothing is passed on | The team asks for consensus facilitation itself if it wants it |
| The matter is a disagreement between people and not a collective issue | `bss.declined.not-a-collective-issue` | Nothing is passed on; the matter stays the people's own | The people go on with conflict coaching or without it |
| Somebody asks, with the hand-over or after it, what was said in conflict coaching | `bss.not-permitted.coaching-content-behind-confidentiality-wall` (exists) | Nothing said is passed on | On escalation, the Management Team asks for the steps already taken |
| The hand-over is taken as the team's request for consensus facilitation | `bss.not-ready.consensus-facilitation-not-requested` (exists) | No facilitated discussion is started | The team asks for consensus facilitation |
| The hand-over is taken as an escalation, or the Conflict coach is asked to escalate | `bss.declined.escalation-decision-stays-with-team` (exists) | Nothing is escalated | The team decides, and escalates itself if it chooses to |
| *Proposed.* It must be known whether the people coached must agree, or what the hand-over may name of the issue | `bss.undecided.unresolved-issue-handover-agreement-and-content` | Nothing is passed on | Raises the open question (open questions 1 and 2) |
| *Proposed.* It must be known whether conflict coaching has failed to settle the matter | `bss.undecided.conflict-coaching-engagement-end` (exists) | As that code states | Raises the open question |
| *Proposed.* It must be known what the Consensus facilitator does on receipt | `bss.undecided.unresolved-issue-handover-receipt` | The issue is known to exist; nothing more is done | Raises the open question (open question 4) |

## Rules enforced

- `bss:catalog/policy/coaching-content-stays-behind-confidentiality-wall`: guarantee 2; error `bss.not-permitted.coaching-content-behind-confidentiality-wall`.
- Context map, section 1, "Conflict coaching & advice | Consensus facilitation & escalation support | unresolved collective issues": guarantees 1 and 4. Not a catalog entry of its own.
- Context-map design principle 2, "Enable, don't gate": guarantee 3. Not a catalog entry of its own.

## Related capabilities

Edges to capabilities of `mgmt:journey/escalated-deadlock-resolution` only.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| `bss:capability/unresolved-issue-handover` | requires | `bss:capability/disagreement-mediation` | Precondition 1 holds only because conflict coaching took place (stage 2 before stage 4) |
| `bss:capability/unresolved-issue-handover` | precedes | `bss:capability/consensus-facilitation` | Context map, section 1: unresolved collective issues "need consensus facilitation, then escalation". Mere order, and not `triggers`: facilitation waits for the team's request (guarantee 3). The journey's stage numbers run the other way (stage 4 and stage 1); see open question 3 |

No edge to `bss:capability/escalation-process-history`, though both are in stage 4: the hand-over produces nothing the process history rests on, and its place in that stage is open (open question 3). No edge to `bss:capability/mediation-suitability-screening`: a complaint is not handed over here. No edge to stages 3 and 5 to 7: only the order of the stages links them.

## Links

- Capability entry: [`../capabilities/unresolved-issue-handover.md`](../capabilities/unresolved-issue-handover.md)
- Specification: [`../specifications/unresolved-issue-handover.feature`](../specifications/unresolved-issue-handover.feature)
- Rules: [`../policies/coaching-content-stays-behind-confidentiality-wall.md`](../policies/coaching-content-stays-behind-confidentiality-wall.md)
- Decisions: Business Support domain map, Decisions from review, "What is shared on escalation?" and "Where does one of the team's own hiring decisions go when the team cannot reach consensus on it?" (5 December 2026, the parked point).
- Capability contracts it meets: [`disagreement-mediation.md`](disagreement-mediation.md), [`consensus-facilitation.md`](consensus-facilitation.md).
- Cross-domain contracts it relies on: none. The context-map row links two subdomains of one domain.

## Open questions

1. Whether the people coached must agree before the issue is passed on, and how the hand-over fits "only anonymised patterns are shared" inside Coaching & Advice and "never an outcome" in the conflict coaching contract (entry, open question 1).
2. What the hand-over holds (entry, open question 2).
3. Where the hand-over belongs in the journey: before consensus facilitation and escalation (context map) or at the Management Team's consultation (journey, stage 4) (entry, open question 3).
4. What the Consensus facilitator does on receipt (entry, open question 4).
5. Who judges that an issue is collective (entry, open question 5).
6. Whether the capability is kept (entry, open question 6).
7. Guarantees 5 and 6 have no scenario.
8. How the hand-over, which tells the Consensus facilitator that conflict coaching has not settled a matter, fits the decision that whether the people settled is never told (steward survey, Coaching & Advice 2). The decision speaks of escalation to the Management Team; the hand-over stays inside Coaching & Advice. Not decided.
