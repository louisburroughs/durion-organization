---
id: bss:catalog/contract/escalation-readiness-guidance
status: draft
steward: TBD
version: 0.1.0
supersedes:
contract_kind: capability
capability: bss:capability/escalation-readiness-guidance
graph_nodes: [bss:capability/escalation-readiness-guidance]
sources: [bss:catalog/capability/escalation-readiness-guidance, bss:catalog/specification/escalation-readiness-guidance, bss:catalog/policy/coaching-content-stays-behind-confidentiality-wall, bss:catalog/contract/consensus-facilitation, mgmt:catalog/contract/common-consensus-decision-making, ontologies/business-support/domain-models/domain-map.md, ontologies/business-support/domain-models/context-map.md, ontologies/business-support/domain-models/journey-map.md, ontologies/management/domain-models/domain-map.md, mgmt:rag/organizational-operating-model, ontologies/business-support/domain-models/decisions-steward-survey.md (Coaching & Advice 1), ontologies/business-support/domain-models/decisions-steward-survey.md (Coaching & Advice 2), ontologies/business-support/domain-models/decisions-steward-survey.md (Coaching & Advice 4), ontologies/product-team/domain-models/decisions-steward-survey.md (Management 11), ontologies/management/domain-models/reviews/survey-knock-on/conflicts/OUTCOME.md (conflict 4), ontologies/management/domain-models/reviews/open-register-2/CONFIRMATIONS.md (point 16)]
---

# Escalation readiness guidance: capability contract

Promises a team that cannot reach consensus, and asks, a check of which resolution steps remain before it escalates to the Management Team; and promises every team that the guidance names only steps the recorded sources name, decides nothing, passes on nothing that was said, and is never a condition of an escalation. It sits in Consensus facilitation & escalation support. Written for `bss:journey/consensus-facilitation`, stage 6. The capability is kept (steward survey, Coaching & Advice 1); the grouping of inputs and outputs is *Proposed*.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| Request for a check of remaining steps | That a team that cannot reach consensus on a matter, or any one of its members, wants to know which resolution steps remain; also when the team takes up the Consensus facilitator's offer after a failed facilitation (Product Team steward survey, Management 11) | The team's Consensus decisions & escalation (in a Product Team, `pt:role/consensus-facilitator`, a candidate), through Service request intake as a catalog service (steward survey, Coaching & Advice 4); the context-map rows are not yet in the maps (open question 2) | no | always |
| The kind of matter | Whether the matter is a hiring decision, another collective decision, or an unfulfilled TMLU commitment; never the matter's content | The team's Consensus decisions & escalation | Open: depends on how the team words it (open question 4) | always |
| The steps the team says it has taken | Which of direct discussion, renegotiation, conflict coaching and consensus facilitation the team says have taken place; never what was said in them | The team's Consensus decisions & escalation. *Proposed* shape | yes: it is about a named team's members | always |
| The named steps | The resolution steps the recorded sources name: consensus facilitation before escalation to Governance for every matter, and direct discussion, renegotiation and conflict coaching as information only | Steward survey, Coaching & Advice 1; Business Support and Management domain maps and the context map | no | always |

A fact Coaching & Advice holds about one of its own engagements is **not** an input: it crosses only on escalation, to the Management Team (steward survey, Coaching & Advice 2).

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The steps that remain | Which of the named steps the team has not yet taken | The team that asked | yes: it is about a named team's members |
| That the sources name no step for the matter | That no recorded step applies, stated as such | The team that asked | no |
| A request to talk it through with a person | That the team wants the Consensus facilitator | `bss:role/consensus-facilitator` | yes |

Whether to take a step, and whether to escalate, are **not** outputs of this capability. They are the team's.

## Preconditions

1. A team that cannot reach consensus on a matter has asked which resolution steps remain (scenario "A team that asks learns which of the named steps remain"; entry, "Starts when"). Open: when a failed consensus is a persistent deadlock (open question 1); the team's own statement is taken.
2. The team has said which steps it has taken (same scenario). The team's own account is the source (steward survey, Coaching & Advice 2).

## Guarantees

1. The team learns which of the steps the recorded sources name remain open, and nothing else is presented as a step (scenario "A team that asks learns which of the named steps remain").
2. For any matter on which no facilitated discussion has taken place, consensus facilitation is named as the step that remains before escalation to Governance (scenario "For any matter, consensus facilitation is named before escalation"; steward survey, Coaching & Advice 1).
3. The guidance decides nothing: whether to take a step and whether to escalate stay the team's, and the guidance escalates nothing (scenario "A team that asks learns which of the named steps remain"; graph, `relates_to` `pt:subdomain/consensus-decisions-escalation`).
4. Guidance is never a condition: a team that has not asked may escalate, nothing waits for guidance, and no approval from Consensus facilitation & escalation support is needed (scenario "Guidance is never a condition of an escalation"; context map, design principle 2; steward survey, Coaching & Advice 1). Guarantee 2 states a decided route; it is not an approval.
5. Nothing that was said in conflict coaching or in a facilitated discussion is used in, or passed on with, the guidance; it names only steps (scenario "The guidance names steps and never what was said").
6. A team that asks to talk it through with a person is taken up by the Consensus facilitator, who decides nothing for the team (scenario "A team that wants a person is taken up by the Consensus facilitator"; graph, secondary mode).
7. Direct discussion, renegotiation and conflict coaching are named as information only; none is presented as required (scenario "Other earlier steps are information only"; steward survey, Coaching & Advice 1). The guidance says "Governance expects direct discussion; Business Support does not verify it", consensus facilitation is the only step named as required, and no escalation is blocked for want of direct discussion (scenario "Governance expects direct discussion and Business Support does not verify it"; OUTCOME.md, conflict 4).
8. Nothing Coaching & Advice holds about an engagement is told to the team before an escalation; the guidance uses the team's own account (scenario "A fact about an engagement of some members is not told to the team"; steward survey, Coaching & Advice 2).
9. Any one member may ask for the check without the team's agreement, and the Consensus facilitator may offer it after a failed facilitation; an offer starts nothing until it is taken up (scenario "Any member may ask for the check, and the facilitator may offer it after a failed facilitation"; Product Team steward survey, Management 11).

## Error behaviour

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| No team has asked for a check of remaining steps | `bss.not-ready.escalation-readiness-check-not-requested` | No guidance is given; the team's own course goes on | The team asks, or goes on without guidance |
| The guidance is asked to decide whether the team escalates, or to escalate for it | `bss.declined.escalation-decision-stays-with-team` | Nothing is decided and nothing is escalated | The team decides, and escalates itself if it chooses to |
| Somebody asks what was said in conflict coaching or a facilitated discussion | `bss.not-permitted.coaching-content-behind-confidentiality-wall` (exists) | Nothing said is passed on | On escalation, the Management Team asks for the steps already taken (`bss:capability/escalation-process-history`) |
| It must be known whether a failed consensus has become a persistent deadlock | `pt.undecided.persistent-deadlock-criteria` (exists) | The matter stays undecided | Raises the open question (open question 1) |
| A fact about an engagement of only some of the team's members is to be told to the team before an escalation | `bss.not-permitted.coaching-content-behind-confidentiality-wall` (exists) | The fact is not told; the team's own account is used (steward survey, Coaching & Advice 2) | The people coached may tell their team themselves |
| The request comes from a team to which no context-map row yet carries this guidance, or from the Business Support Team itself | `bss.undecided.escalation-readiness-guidance-for-team-without-link` | Open: the service is a catalog service reached through Service request intake (steward survey, Coaching & Advice 4), but the context-map rows are not yet recorded | Raises the open question (open question 2) |
| Something about a check is to be kept, or guidance is to reach a team before a person has seen it | `bss.undecided.escalation-readiness-guidance-record-and-review` | Nothing said, and no content of the matter, is recorded | Raises the open question (open question 4) |

## Rules enforced

- `bss:catalog/policy/coaching-content-stays-behind-confidentiality-wall`: guarantees 5 and 8; error `bss.not-permitted.coaching-content-behind-confidentiality-wall`.
- Steward survey, Coaching & Advice 1 (extending the decisions of 5 December 2026 to every matter): guarantees 2, 4 and 7. No policy or invariant in a catalog states it yet.
- Context-map design principle 2, "Enable, don't gate": guarantees 3 and 4; error `bss.declined.escalation-decision-stays-with-team` (the name is *Proposed* shape). Not a catalog entry of its own.
- No catalog rule states the escalation path; the recorded decisions do (steward survey, Coaching & Advice 1; Conflict 4): guarantees 1 and 7 keep the guidance to what is recorded.

## Related capabilities

Edges to capabilities of `bss:journey/consensus-facilitation` only.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| `bss:capability/consensus-facilitation` | precedes | `bss:capability/escalation-readiness-guidance` | Stage 3 before stage 6 (journey map); the journey's outcome is that the team "knows it is deadlocked and what steps remain". Mere order: a team may ask for the check without having been facilitated (precondition 1), and guarantee 2 exists for exactly that case |

No edge to the teams' own `consensus-decision-making` capabilities (stage 3) is reported: that a consensus failed is the team's own statement, and no source makes it a recorded fact this capability rests on. No edge to `bss:capability/team-decision-log` (stage 5): a recorded decision and a deadlock are alternative ends of the journey. No edge to stages 1 and 4: only the order of the stages links them. Not of this journey: escalation itself (`pt:capability/deadlock-escalation`, `bss:capability/escalation-to-management-team`) and `bss:capability/escalation-process-history`.

## Links

- Capability entry: [`../capabilities/escalation-readiness-guidance.md`](../capabilities/escalation-readiness-guidance.md)
- Specification: [`../specifications/escalation-readiness-guidance.feature`](../specifications/escalation-readiness-guidance.feature)
- Rules: [`../policies/coaching-content-stays-behind-confidentiality-wall.md`](../policies/coaching-content-stays-behind-confidentiality-wall.md)
- Decisions: Business Support domain map, Decisions from review, "What is shared on escalation?" and "Where does one of the team's own hiring decisions go when the team cannot reach consensus on it?" (5 December 2026); Management domain map, Decisions from review, 5 December 2026.
- Capability contracts it meets: [`consensus-facilitation.md`](consensus-facilitation.md).
- Cross-domain contracts it relies on: none exists, and none was written. No context-map row carries this guidance to any team (open question 2).

## Open questions

1. The criteria for persistent deadlock are "To define" (operating model; `pt.undecided.persistent-deadlock-criteria`). The route for every matter is decided, and nothing beyond it is required: consensus facilitation is the only required step, other earlier steps are information only, and any member may escalate once facilitation has failed (steward survey, Coaching & Advice 1; Conflict 4). `bss.undecided.escalation-path-not-published` is therefore no longer raised (open register 2, CONFIRMATIONS point 16) (entry, open question 1).
2. The context-map rows that carry the service through Service request intake to a Product Team, the Technical Team, the Management Team and Business Support's own Team Management are decided (steward survey, Coaching & Advice 4) but not yet in the maps (entry, open question 3).
3. Closed (steward survey, Coaching & Advice 2): the team's own account is the source; no engagement fact is shown to the team before an escalation.
4. Whether guidance may reach a team before a person has seen it, and what is kept of a check (entry, open question 4).
5. What the Consensus facilitator does when a team wants a person (entry, open question 5).
6. The other journeys that use this capability are not covered where they differ (entry, open question 6).
7. Closed (steward survey, Coaching & Advice 1): the capability is kept.
