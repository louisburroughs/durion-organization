---
id: tech:catalog/contract/mentor-matching
status: draft
steward: TBD
version: 0.1.0
supersedes:
contract_kind: capability
capability: tech:capability/mentor-matching
graph_nodes: [tech:capability/mentor-matching]
sources:
  - tech:catalog/capability/mentor-matching
  - tech:catalog/specification/mentor-matching
  - tech:catalog/contract/development-planning
  - tech:catalog/contract/mentor-capacity-monitoring
  - mgmt:catalog/invariant/only-management-ends-employment
  - ontologies/technical/domain-models/domain-map.md
  - ontologies/technical/domain-models/context-map.md
  - ontologies/technical/domain-models/journey-map.md
  - ontologies/product-team/domain-models/journey-map.md
---

# Mentor matching: capability contract

Promises a person in development, and the Mentor paired with the person, that a pairing is proposed from the person's agreed development plan and the mentors' availability, stands only once both have accepted it and it is approved, and changes nothing about either member's employment. It also promises Mentor capacity monitoring that whether each person in development has a mentor is known. The capability is a proposal in the graph.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The development plan | The person's agreed development plan | Onboarding & capability assessment (Development planning; the Capability assessor role), by the context-map row "development plans" | yes | always |
| Mentors' skills and availability | Which experienced mentors could take the person on, and whether each has availability | Mentor (role); Mentoring & skill growth (mentor capacity, from the Mentors' notices of load and availability) | yes | always |
| The Mentor's acceptance of the pairing | That the Mentor accepts the proposed pairing | Mentor (role) | yes | to approve |
| The person's acceptance of the pairing | That the person in development accepts the proposed pairing | The person in development (no role in a graph; entry, open question 8) | yes | to approve |
| Who is asked about | Which person in development, or which Mentor, a pairing is read for | Whoever reads; held in Mentoring & skill growth | yes | when a pairing is read |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| A proposed pairing, awaiting acceptance | A proposed pairing of a person in development with a Mentor | Talent pathway steward (role); the Mentor and the person concerned; held in Mentoring & skill growth | yes |
| The pairing | That the person in development has a mentor, and which Mentor | Mentoring & skill growth (the Mentor role; mentoring works from the plan); held there | yes |
| Whether each person in development has a mentor | That a person has, or has not, a mentor | Mentoring & skill growth (Mentor capacity monitoring; the Talent pathway steward role) | yes |

## Preconditions

1. The person has an agreed development plan, passed to Mentoring & skill growth (`tech:capability/development-planning`, its contract's guarantee 3; specification, "No pairing is proposed without an agreed development plan").
2. The experienced mentors' availability is noted (`tech:catalog/contract/mentor-capacity-monitoring`, precondition 1: the Mentors' notices of load and availability; specification, first scenario). Open: what makes a mentor experienced or suited (entry, open question 1).
3. To approve: a pairing has been proposed, and the Mentor and the person have accepted it ("A proposed pairing does not stand until the Mentor and the person have accepted it"). Rests on the candidate mode reason.

## Guarantees

1. A pairing is proposed from the person's agreed development plan and the mentors' skills and availability ("A person in development is paired with an experienced mentor suited to the development plan"; graph mode reason).
2. A proposed pairing stands only once the Mentor and the person have accepted it and it is approved; until then the person is not shown as having a mentor ("A proposed pairing does not stand until the Mentor and the person have accepted it"). Rests on the capability's candidate mode.
3. Once the pairing stands, the person in development has a mentor, and mentoring works from the person's development plan (first scenario; graph description; context-map row "development plans").
4. No pairing is proposed for a person who has no agreed development plan ("No pairing is proposed without an agreed development plan").
5. Whether each person in development has a mentor is known to Mentor capacity monitoring ("Whether each person in development has a mentor is known"; `tech:catalog/contract/mentor-capacity-monitoring`, precondition 2).
6. A pairing never makes, changes or ends the employment or placement of the person or of the Mentor ("A pairing leaves employment as the Management Team set it").

## Error behaviour

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| A mentor is to be matched to a person with no agreed development plan | `tech.not-ready.development-plan-not-agreed` | No pairing is proposed (guarantee 4) | Has the plan drafted and agreed (`tech:capability/development-planning`) |
| The Mentors' load and availability are not noted | `tech.not-ready.mentor-capacity-facts-not-noted` | No pairing is proposed | Has the Mentors note their load and availability |
| No experienced mentor with availability suits the plan | `tech.not-found.no-mentor-available` | No pairing is proposed; the person is not shown as having a mentor. Open: what the person does meanwhile (entry, open question 2) | Leaves the shortfall to Mentor capacity monitoring (`tech:capability/mentor-capacity-monitoring`), which raises it; asks again later |
| A pairing is to be approved and none has been proposed | `tech.not-ready.pairing-not-proposed` | Nothing is approved | Proposes a pairing first |
| A proposed pairing is to stand, or be approved, and the Mentor or the person has not accepted it | `tech.not-ready.pairing-not-accepted` | The pairing does not stand (guarantee 2) | Puts the pairing to the Mentor and the person |
| The Mentor or the person declines the pairing, or it is declined at approval | `tech.declined.pairing-declined` | The pairing does not stand; the person is not shown as having a mentor | Proposes another pairing |
| A mentor is asked for a member a Product Team hired directly | `tech.undecided.mentoring-for-directly-hired-members` | Open | Stops and raises the open question (entry, open question 4) |
| The person or the Mentor leaves, or a placement ends, before the pairing stands | `tech.withdrawn.person-left-during-development` | Open; guarantee 6 still holds | Open (entry, Exceptions; `tech:journey/departure-during-development`) |

## Rules enforced

- `mgmt:catalog/invariant/only-management-ends-employment`: guarantee 6.
- No policy or invariant on mentor matching exists (entry, Rules it depends on). Guarantee 2 and precondition 3 rest on the candidate mode only. The safeguard "enough experienced mentors" has no catalog entry.

## Related capabilities

Edges to other capabilities of `tech:journey/new-hire-onboarding-and-assessment` only.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| Mentor matching | requires | Development planning (`tech:capability/development-planning`) | Precondition 1 holds only because an agreed plan passed to Mentoring & skill growth (its guarantee 3; stages 5 and 6; context-map row "development plans") |
| Mentor matching | precedes | Responsibility allocation (`tech:capability/responsibility-allocation`) | Order only: stage 6 before stage 7. Nothing in a source makes the first responsibilities depend on the pairing |
| Mentor matching | precedes | TMLU negotiation (`tech:capability/tmlu-negotiation`) | As above |
| Mentor matching | precedes | TMLU commitment negotiation support (`bss:capability/tmlu-commitment-negotiation-support`) | As above |

Outside this journey, and so not reported as an edge: Mentor capacity monitoring (`tech:capability/mentor-capacity-monitoring`) reads whether each person has a mentor (guarantee 5) and supplies the mentors' availability (precondition 2).

## Links

- Capability entry: [`../capabilities/mentor-matching.md`](../capabilities/mentor-matching.md)
- Specification: [`../specifications/mentor-matching.feature`](../specifications/mentor-matching.feature)
- Rules: [`only-management-ends-employment`](../../../management/knowledge-catalog/invariants/only-management-ends-employment.md)
- Decisions: none names mentor matching. The Technical domain map states the safeguard "enough experienced mentors".
- Cross-domain contracts it relies on: none, and none is needed for the context-map row "development plans": both subdomains are in Talent Development, whose subdomains may share a model. The capability contract on the other side is [`development-planning`](development-planning.md).

## Open questions

1. What makes a mentor experienced or suited (entry, open question 1). Guarantee 1 names the inputs and no measure.
2. What happens when no experienced mentor is available (entry, open question 2). `tech.not-found.no-mentor-available` leaves the person without a mentor and promises nothing more.
3. Whether the Talent pathway steward approves each pairing (entry, open question 3).
4. Mentoring for a member a Product Team hired directly (entry, open question 4). No context-map row carries it; `tech.undecided.mentoring-for-directly-hired-members` stands in for the answer.
5. Whether a pairing is recorded in the Mentor's TMLU (entry, open question 5). No output to Responsibilities & TMLUs is promised.
6. When a pairing ends or changes (entry, open question 6). The contract covers the first match; release and rematching have no operation.
7. Whether any law bears on mentoring pairings or their records (entry, open question 10). No source is in the RAG, so no check is in this contract.
