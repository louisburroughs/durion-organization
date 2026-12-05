---
id: bss:catalog/contract/disagreement-mediation
status: draft
steward: TBD
version: 0.1.0
supersedes:
contract_kind: capability
capability: bss:capability/disagreement-mediation
graph_nodes: [bss:capability/disagreement-mediation]
sources: [bss:catalog/capability/disagreement-mediation, bss:catalog/specification/disagreement-mediation, bss:catalog/policy/coaching-content-stays-behind-confidentiality-wall, pt:catalog/invariant/consensus-not-voting, pt:catalog/contract/member-removal-from-team, bss:catalog/contract/team-coaching, bss:catalog/contract/service-request-intake, ontologies/business-support/domain-models/domain-map.md, ontologies/business-support/domain-models/context-map.md, ontologies/product-team/domain-models/context-map.md, ontologies/product-team/domain-models/journey-map.md]
---

# Conflict coaching: capability contract

Promises people in a disagreement who ask for it coaching and advice, by a person, on ways through it; and promises every team that the Conflict coach is never a neutral go-between within a team, settles nothing, gives no approval of or opinion on a removal, and keeps what is said behind the confidentiality wall. It sits in Conflict coaching & advice (`bss:subdomain/mediation-conflict-resolution`; the capability's id keeps the earlier name). Written for `pt:journey/member-removal`, stage 1, where the team is a Product Team. The grouping of inputs and outputs is *Proposed*.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| Request for conflict coaching | That people in a disagreement want conflict coaching | The team's Consensus decisions & escalation (Product Team; context-map row "conflict coaching"), through `pt:capability/facilitation-and-mediation-requests`. Open: whether it is routed through Service catalog & service levels, and who must ask (open questions 1 and 2) | yes: it shows that named people are in a disagreement. What intake may record of it is open (open question 5) | always |
| What the people say in conflict coaching | What each person says about the disagreement | The people coached; it stays in the engagement, in Conflict coaching & advice | yes | always |
| That a removal has been raised | That the disagreement is one in which members have raised that a member should leave the team; never the reasons | The people coached. Open: whether the Conflict coach is told at all (open question 2) | yes | Open |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The conflict coaching | The coaching and the advice on ways through the disagreement | The people who asked | no |
| That conflict coaching took place | A fact about the engagement, never anything said and never an outcome | The people coached; held in Conflict coaching & advice; on escalation it is one of the steps already taken (`bss:capability/escalation-process-history`; graph: "source of whether conflict coaching took place"). Open: when an engagement has ended (open question 4) | yes: it is about named people |

A resolution is **not** an output of this capability. It is the people's own. A removal is not an output either: it is the team's consensus decision (`pt:capability/member-removal-from-team`).

## Preconditions

1. People in a disagreement have asked for conflict coaching (scenario "People in a disagreement who ask are coached and reach their own resolution"; entry, "Starts when"). Open: whether every person in the disagreement must have asked (open question 2).
2. The matter is a disagreement between people. A collective decision of a whole team is handled in Consensus facilitation & escalation support; a conduct or wage complaint belongs to Human Resources (entry, Exceptions; `bss:capability/mediation-suitability-screening`, a candidate with no contract yet).

## Guarantees

1. The people are coached and advised on ways through the disagreement by a person, and any resolution is their own (scenario "People in a disagreement who ask are coached and reach their own resolution").
2. The Conflict coach is never a neutral go-between within a team: the coach carries nothing between the people, does not stand between them as a neutral party and brings them no settlement (scenario "The Conflict coach is never a neutral go-between"; domain map, Decisions from review).
3. The Conflict coach settles nothing and decides nothing for the people or for the team: not who is right, and not whether a member leaves the team (scenarios "People in a disagreement who ask are coached and reach their own resolution" and "Conflict coaching gives no approval of a removal and no opinion on it").
4. Conflict coaching gives no approval of a removal and no recommendation on one, and the Conflict coach takes no part in the team's consensus decision (scenario "Conflict coaching gives no approval of a removal and no opinion on it"; context map, design principle 2). It promises nothing about whether resolution must be attempted before a removal: that is not defined (open question 3).
5. Nothing that was said is passed on outside the engagement, including to the rest of the team; on escalation the Management Team learns only that conflict coaching took place (scenario "What is said in conflict coaching stays behind the confidentiality wall").
6. No AI agent takes part in the coaching, and nothing said passes through AI (graph mode, a candidate: "confidential coaching content should not pass through AI"). No scenario.
7. Business Support arranges no outside mediator; a team that wants one buys it itself within its limits (domain map, Decisions from review). No scenario.

## Error behaviour

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| Nobody in the disagreement has asked for conflict coaching | `bss.not-ready.conflict-coaching-not-requested` | Nobody is coached; whatever the people and the team are doing goes on | The people ask, or go on without conflict coaching |
| The Conflict coach is asked to carry proposals between the people, to stand between them as a neutral party, or to bring a settlement | `bss.declined.conflict-coach-not-a-go-between` | Nothing is carried between the people; the coaching goes on if they want it | The people work it through themselves, with coaching; a team that wants an outside mediator buys one itself |
| The Conflict coach is asked to settle the disagreement, or to say whether a member should leave the team | `bss.declined.resolution-stays-with-the-people` | Nothing is settled or recommended | The people resolve it themselves; a removal goes to the team's own consensus decision |
| Business Support is asked to arrange an outside mediator | `bss.declined.outside-mediator-not-arranged` | No outside party is engaged by Business Support | The team buys the service itself within its limits |
| Somebody outside the engagement asks what was said | `bss.not-permitted.coaching-content-behind-confidentiality-wall` (exists) | Nothing said is passed on | On escalation, asks for the steps already taken (`bss:capability/escalation-process-history`) |
| Only some of the people in the disagreement have asked, or a team asks about a member who has not asked | `bss.undecided.conflict-coaching-without-every-person` | Open: no source says those who asked are refused; none says they are coached | Raises the open question (open question 2) |
| It matters whether resolution must be attempted before a removal | `pt.undecided.resolution-before-removal` (exists) | Open | Raises the open question (open question 3) |
| It must be known whether an engagement has ended, or what may be kept of it | `bss.undecided.conflict-coaching-engagement-end` | Nothing said, and no outcome, is recorded | Raises the open question (open question 4) |
| The request is to be recorded at intake as a request for a confidential service | `bss.undecided.confidential-request-record` (exists) | As that code states | Raises the open question (open question 5) |
| The people withdraw or change their request | `bss.undecided.service-request-withdrawn-or-changed` (exists) | As that code states | Raises the open question |

## Rules enforced

- `bss:catalog/policy/coaching-content-stays-behind-confidentiality-wall`: guarantee 5; error `bss.not-permitted.coaching-content-behind-confidentiality-wall`.
- Business Support domain map, Decisions from review, "Does Business Support act as a neutral go-between (a mediator) inside a team?", "What happens to the Mediation & conflict resolution subdomain?" and "Does Business Support arrange outside professional mediators?": guarantees 2 and 7; errors `bss.declined.conflict-coach-not-a-go-between` and `bss.declined.outside-mediator-not-arranged`. Not catalog entries of their own (open question 7).
- `pt:catalog/invariant/consensus-not-voting`: guarantees 3 and 4, for the removal decision; error `bss.declined.resolution-stays-with-the-people` (the name is *Proposed* shape).
- Context-map design principle 2, "Enable, don't gate": guarantee 4. Not a catalog entry of its own.

## Related capabilities

Edges to capabilities of `pt:journey/member-removal` only.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| `bss:capability/disagreement-mediation` | parallel_with | `bss:capability/team-coaching` | Both are in stage 1, "Attempt to resolve the concern, with coaching and advice where asked" (journey map); neither produces a precondition of the other. The context map links the two subdomains both ways ("anonymised patterns") |
| `bss:capability/disagreement-mediation` | parallel_with | `pt:capability/tmlu-review` | Both are in stage 1; the team's TMLU review is its own and rests on nothing from conflict coaching (guarantee 5: nothing said is passed on) |
| `bss:capability/disagreement-mediation` | precedes | `pt:capability/member-removal-from-team` | Stage 1 before stage 2. Mere order: the removal contract's input "That resolution was attempted" is Open, and whether resolution must be attempted is not defined (`pt.undecided.resolution-before-removal`), so no precondition of the removal rests on conflict coaching (guarantee 4) |

No edge to `pt:capability/consensus-decision-making`, `pt:capability/conflict-of-interest-handling` or `mgmt:capability/conflict-of-interest-rule-setting` (stage 2), or to the capabilities of stages 3 to 5: only the order of the stages links them.

## Links

- Capability entry: [`../capabilities/disagreement-mediation.md`](../capabilities/disagreement-mediation.md)
- Specification: [`../specifications/disagreement-mediation.feature`](../specifications/disagreement-mediation.feature)
- Rules: [`../policies/coaching-content-stays-behind-confidentiality-wall.md`](../policies/coaching-content-stays-behind-confidentiality-wall.md), [`consensus-not-voting`](../../../product-team/knowledge-catalog/invariants/consensus-not-voting.md)
- Decisions: Business Support domain map, Decisions from review, "What is shared on escalation?", "Does Business Support act as a neutral go-between (a mediator) inside a team?", "What happens to the Mediation & conflict resolution subdomain?" and "Does Business Support arrange outside professional mediators?".
- Capability contracts it meets: [`team-coaching.md`](team-coaching.md); Product Team, [`member-removal-from-team.md`](../../../product-team/knowledge-catalog/contracts/member-removal-from-team.md).
- Cross-domain contracts it relies on: [`mediation-conflict-resolution-to-consensus-decisions-escalation-conflict-coaching.md`](mediation-conflict-resolution-to-consensus-decisions-escalation-conflict-coaching.md) (written with this contract).

## Open questions

1. How a request reaches Conflict coaching & advice: the service-catalog row names Team & individual coaching as the destination of "coaching and conflict coaching services" (entry, open question 1).
2. Who must ask and who is coached, and whether the Conflict coach is told that a removal has been raised (entry, open question 2).
3. Whether resolution must be attempted before a removal (entry, open question 3).
4. When an engagement ends, who says so and what is kept of it (entry, open question 4).
5. What intake, service usage and usage reports may record of a request for a confidential service; a request for conflict coaching by itself shows that named people are in a disagreement (existing undecided codes of Service Management).
6. What law bears on the confidentiality of what is said and on a complaint raised in conflict coaching (entry, open question 5). None is stated.
7. Whether the go-between decision should be a policy entry (entry, open question 7), and whether it holds between teams (entry, open question 8).
8. The other journeys that use this capability are not covered where they differ (entry, open question 6).
9. Guarantees 6 and 7 have no scenario.
