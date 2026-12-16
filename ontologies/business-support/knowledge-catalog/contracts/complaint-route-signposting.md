---
id: bss:catalog/contract/complaint-route-signposting
status: accepted
steward: bss:role/self-management-coach
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: bss:capability/complaint-route-signposting
graph_nodes: [bss:capability/complaint-route-signposting]
sources: [bss:catalog/capability/complaint-route-signposting, bss:catalog/specification/complaint-route-signposting, bss:catalog/policy/coaching-content-stays-behind-confidentiality-wall, bss:catalog/contract/mediation-suitability-screening, ontologies/business-support/domain-models/domain-map.md, ontologies/business-support/domain-models/context-map.md, ontologies/business-support/knowledge-graph/graph.yaml, ontologies/management/domain-models/domain-map.md, ontologies/management/knowledge-graph/graph.yaml, ontologies/management/domain-models/decisions-steward-survey.md (Human Resources 5), ontologies/management/domain-models/decisions-steward-survey.md (Team Management 8)]
---

# Complaint route signposting: capability contract

Promises a colleague or team who raises a conduct or wage concern in coaching that they are told where such complaints are received, that the decision to report stays with them, and that nothing said is passed on. It sits in Team & individual coaching (`bss:subdomain/team-individual-coaching`). Written for `mgmt:journey/management-member-complaint`, stage 1. The capability is a proposal in the graph, and the grouping of inputs and outputs is *Proposed*.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The concern raised in coaching | That a conduct or wage concern was raised in a Coaching & Advice engagement, and whether it is about a Management Team member | The colleague or team, in the engagement; it stays there, in Team & individual coaching (or Conflict coaching & advice when it came up in conflict coaching) | yes: about named people, and sensitive | always |
| That the person is to be told the complaint route | From the conflict coaching suitability check, when the concern came up in conflict coaching | `bss:role/mediator` (`bss:catalog/contract/mediation-suitability-screening`, Outputs) | yes | when the concern came up in conflict coaching |
| Where complaints are received | The complaint routes the Management Team has decided | Management domain map, Decisions from review. No context-map row carries them (open question 3) | no | always |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The complaint route that applies | Human Resources; Governance for a complaint about a Management Team member who does not work in Governance and is not a C-level executive; complaint intake in Employment & separation for a report about someone working in Governance; the board of directors for a report about a C-level executive | The colleague or team who raised the concern, told by `bss:role/self-management-coach` (or `bss:role/mediator`) in the session | no: the route itself is a published fact; that it was told to a person is not recorded (open question 7) |

A complaint is **not** an output: nothing is reported to Human Resources or to Governance by this capability. The person reports, or does not.

## Preconditions

1. A conduct or wage concern has been raised in a Coaching & Advice engagement: team or individual coaching, or conflict coaching after the suitability check (entry, "Starts when"; all scenarios).
2. The complaint routes are known to the coach (Management domain map, Decisions from review). Where they are published is Open (open question 3).

## Guarantees

1. A concern about a Management Team member who does not work in Governance and is not a C-level executive: the person is told that such complaints are received in Governance (scenario "A concern about a Management Team member is pointed to Governance"). A concern about someone working in Governance: the person is told it is a report about Governance, received at complaint intake in Employment & separation (scenario "A concern about someone working in Governance is pointed to Employment & separation"; Management steward survey, Human Resources 5; Team Management 8, as amended). A concern about a C-level executive: the person is told that such reports are received by the board of directors (scenario "A concern about a C-level executive is pointed to the board of directors"; Human Resources 5).
2. Any other conduct or wage concern: the person is told that such complaints are received in Human Resources (scenario "Any other conduct or wage concern is pointed to Human Resources").
3. The decision to report stays with the person (same scenarios; graph description).
4. The coach does not receive, investigate or decide the complaint (scenario "The coach does not take the complaint"; Management domain map, Decisions from review).
5. Nothing that was said, and not whether a concern was raised, is passed on outside the engagement (scenario "Nobody outside the engagement learns of the concern"; `bss:catalog/policy/coaching-content-stays-behind-confidentiality-wall`).
6. *Proposed.* Which route applies follows only the published routes; the coach adds no judgement of the concern's merits (graph mode reason, a candidate). No scenario.

## Error behaviour

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| The concern was not raised in a Coaching & Advice engagement | `bss.not-ready.concern-not-raised-in-coaching` | Nothing is signposted here | The person goes to where complaints are received |
| The coach is asked to receive, investigate or decide the complaint | `bss.declined.complaint-not-received-in-coaching` | The complaint is not taken; the person is told the route | The person reports to Human Resources, or to Governance for a Management Team member, if they choose to |
| Somebody outside the engagement asks what was said or whether a concern was raised | `bss.not-permitted.coaching-content-behind-confidentiality-wall` (exists) | Nothing is passed on | Nothing; a complaint, if made, is followed where it was made |
| *Proposed.* The person does not report, and it must be known whether Business Support must do anything more | `bss.undecided.complaint-heard-in-coaching-not-reported` | Nothing said is passed on by this capability | Raises the open question (open question 2) |
| *Proposed.* The person asks the coach to pass the complaint on for them | `bss.undecided.complaint-passed-on-at-persons-wish` | Nothing is passed on | Raises the open question (open question 4); meanwhile the person reports themselves |
| *Proposed.* Something about a signposting is to be kept | `bss.undecided.signposting-record` | Nothing said, and no record of the signposting, is kept | Raises the open question (open question 7) |

## Rules enforced

- `bss:catalog/policy/coaching-content-stays-behind-confidentiality-wall`: guarantee 5; error `bss.not-permitted.coaching-content-behind-confidentiality-wall`.
- Management domain map, Decisions from review ("Who owns employee relations ...?"; "Who handles a complaint about a Management Team member?"): guarantees 1, 2 and 4; error `bss.declined.complaint-not-received-in-coaching` (the name is *Proposed* shape). Not catalog entries this contract can cite by id.
- No rule states the signposting itself; guarantees 3 and 6 rest on the graph's description and mode reason, which are proposals.

## Related capabilities

Edges to capabilities of `mgmt:journey/management-member-complaint` only.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| `bss:capability/complaint-route-signposting` | precedes | `mgmt:capability/management-member-complaint-intake` | Both are at stage 1. When the concern came up in coaching, the person is told the route before they may report to Governance; nothing is handed over, so the edge is order only (`bss:journey/complaint-signposting`, stages 3 and 4). Intake does not require it: most complaints reach intake without coaching |

No edge to the capabilities of stages 2 to 6: only the person's own choice to report links them.

## Links

- Capability entry: [`../capabilities/complaint-route-signposting.md`](../capabilities/complaint-route-signposting.md)
- Specification: [`../specifications/complaint-route-signposting.feature`](../specifications/complaint-route-signposting.feature)
- Rules: [`../policies/coaching-content-stays-behind-confidentiality-wall.md`](../policies/coaching-content-stays-behind-confidentiality-wall.md)
- Decisions: Management domain map, Decisions from review, "Who owns employee relations: receiving conduct or wage complaints, investigating them, deciding outcomes short of termination and protecting people who report?" and "Who handles a complaint about a Management Team member?"; Business Support domain map, Decisions from review, "Does Business Support act as a neutral go-between (a mediator) inside a team?".
- Capability contracts it meets: [`mediation-suitability-screening.md`](mediation-suitability-screening.md) (its output "That the person is to be told the complaint route").
- Cross-domain contracts it relies on: none exists, and none was written. No context-map row links Team & individual coaching with Governance, Employment & separation or Organizational well-being (open question 3).

## Open questions

1. Closed (Management steward survey, Human Resources 5; Team Management 8, as amended): a complaint about someone working in Governance goes to complaint intake in Employment & separation.
2. What law bears on a concern heard in coaching, and what must happen when the person does not report (entry, open question 2). None is stated.
3. Where the complaint routes are published for coaches; no context-map row carries them (entry, open question 3).
4. Whether the coach may pass a complaint on at the person's wish (entry, open question 4).
5. The other journeys that use this capability are not covered where they differ, in particular `pt:journey/member-disagreement-resolution`, stage 3, "Referral" (entry, open question 5).
6. Whether the capability is kept (entry, open question 6).
7. What is kept of a signposting (entry, open question 7).
8. Guarantee 6 has no scenario.
