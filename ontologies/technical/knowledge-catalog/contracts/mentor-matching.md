---
id: tech:catalog/contract/mentor-matching
status: accepted
steward: tech:role/talent-pathway-steward
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: tech:capability/mentor-matching
graph_nodes: [tech:capability/mentor-matching]
sources:
  - tech:catalog/capability/mentor-matching
  - tech:catalog/specification/mentor-matching
  - tech:catalog/contract/capability-assessment
  - tech:catalog/contract/development-planning
  - tech:catalog/contract/mentor-capacity-monitoring
  - mgmt:catalog/invariant/only-management-ends-employment
  - ontologies/technical/domain-models/domain-map.md
  - ontologies/technical/domain-models/context-map.md
  - ontologies/technical/domain-models/journey-map.md
  - ontologies/product-team/domain-models/journey-map.md
  - ontologies/technical/domain-models/decisions-steward-survey.md (Talent Development 8)
  - ontologies/technical/domain-models/decisions-steward-survey.md (Talent Development 9)
  - ontologies/technical/domain-models/decisions-steward-survey.md (Talent Development 10)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (tech-060)
---

# Mentor matching: capability contract

Promises a person in development, and the Mentor paired with the person, that a pairing is proposed from the person's recorded assessment and the mentors' availability, before any development plan, stands only once both have accepted it (no other approval), and changes nothing about either member's employment. Promises a Product Team that a member it hired directly is matched only on its request. It also promises Mentor capacity monitoring that whether each person in development has a mentor is known.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The recorded assessment | The person's recorded capability assessment, which the match is made from (Talent Development 8) | Onboarding & capability assessment (Capability assessment; the Capability assessor role; `tech:catalog/contract/capability-assessment`, guarantee 4) | yes | always, for a person placed in the Technical Team |
| A Product Team's request for a mentor | That a Product Team asks for a Technical Team mentor for a member it hired directly (Talent Development 10). The request carries the member's role and the responsibilities held in the team, what the team asks mentoring for, the team's availability and the member's own agreement; no TMLU content and no Technical Team assessment (tech-060). The member's own stated goals may be added, if the member agrees. On the two-way Product Team row "A request for a mentor for a directly hired member; the mentoring service" | Membership & hiring (Product Team) | yes | for a member a Product Team hired directly |
| Mentors' skills and availability | Which experienced mentors could take the person on, and whether each has availability | Mentor (role); Mentoring & skill growth (mentor capacity, from the Mentors' notices of load and availability) | yes | always |
| The Mentor's acceptance of the pairing | That the Mentor accepts the proposed pairing | Mentor (role) | yes | to approve |
| The person's acceptance of the pairing | That the person in development accepts the proposed pairing | The person in development (no role in a graph; entry, open question 8) | yes | to approve |
| Who is asked about | Which person in development, or which Mentor, a pairing is read for | Whoever reads; held in Mentoring & skill growth | yes | when a pairing is read |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| A proposed pairing, awaiting acceptance | A proposed pairing of a person in development with a Mentor | The Mentor and the person concerned; held in Mentoring & skill growth | yes |
| The pairing | That the person in development has a mentor, and which Mentor | Mentoring & skill growth (the Mentor role); Development planning, where the person and the Mentor agree the plan (Talent Development 8); Responsibilities & TMLUs, for the first TMLU (Talent Development 9) | yes |
| Whether each person in development has a mentor | That a person has, or has not, a mentor | Mentoring & skill growth (Mentor capacity monitoring; the Talent pathway steward role) | yes |

## Preconditions

1. For a person placed in the Technical Team, the person's assessment is recorded and passed on (`tech:catalog/contract/capability-assessment`, guarantee 4; specification, "No pairing is proposed without an assessment"; Talent Development 8). For a member a Product Team hired directly, the Product Team has asked for a mentor (specification, "A member a Product Team hired directly is matched only on that team's request"; Talent Development 10).
2. The experienced mentors' availability is noted (`tech:catalog/contract/mentor-capacity-monitoring`, precondition 1: the Mentors' notices of load and availability; specification, first scenario). An experienced mentor holds the Mentor role by the team's consensus and is not in development (P-31); *Proposed:* what makes a mentor suited is open (entry, open question 1).
3. To approve: a pairing has been proposed, and the Mentor and the person have accepted it ("A proposed pairing does not stand until the Mentor and the person have accepted it"; Talent Development 8).

## Guarantees

1. A pairing is proposed from the person's recorded assessment and the mentors' skills and availability, before any development plan is drafted ("A person in development is paired with an experienced mentor before the plan is drafted"; Talent Development 8).
2. A proposed pairing stands only once the Mentor and the person have accepted it; no other role approves it; until then the person is not shown as having a mentor ("A proposed pairing does not stand until the Mentor and the person have accepted it"; Talent Development 8).
3. Once the pairing stands, the person in development has a mentor, and the person and the Mentor go on to agree the development plan in Development planning (first scenario; Talent Development 8).
4. No pairing is proposed for a person placed in the Technical Team who has no recorded assessment ("No pairing is proposed without an assessment").
5. Whether each person in development has a mentor is known to Mentor capacity monitoring ("Whether each person in development has a mentor is known"; `tech:catalog/contract/mentor-capacity-monitoring`, precondition 2).
6. A pairing never makes, changes or ends the employment or placement of the person or of the Mentor ("A pairing leaves employment as the Management Team set it").
7. A member a Product Team hired directly is matched only on that Product Team's request, as a service; the member stays a member of the Product Team, and matching is not a stage of the Product Team's journey ("A member a Product Team hired directly is matched only on that team's request"; "A Product Team's request for a mentor is served"; Talent Development 10).
8. A match for a member a Product Team hired directly is made from that team's request only; it uses no TMLU content and no Technical Team assessment, and a Capability assessment is run only with the member's agreement ("A match for a member a Product Team hired directly is made from the request only"; tech-060).

## Error behaviour

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| A mentor is to be matched to a person placed in the Technical Team who has no recorded assessment | `tech.not-ready.assessment-not-recorded` | No pairing is proposed (guarantee 4) | Has the person assessed (`tech:capability/capability-assessment`) |
| The Mentors' load and availability are not noted | `tech.not-ready.mentor-capacity-facts-not-noted` | No pairing is proposed | Has the Mentors note their load and availability |
| *Proposed.* No experienced mentor with availability suits the person | `tech.not-found.no-mentor-available` | No pairing is proposed; the person is not shown as having a mentor. Open: what the person does meanwhile (entry, open question 2) | Leaves the shortfall to Mentor capacity monitoring (`tech:capability/mentor-capacity-monitoring`), which raises it; asks again later |
| A pairing is to be approved and none has been proposed | `tech.not-ready.pairing-not-proposed` | Nothing is approved | Proposes a pairing first |
| A proposed pairing is to stand and the Mentor or the person has not accepted it | `tech.not-ready.pairing-not-accepted` | The pairing does not stand (guarantee 2) | Puts the pairing to the Mentor and the person |
| The Mentor or the person declines the pairing | `tech.declined.pairing-declined` | The pairing does not stand; the person is not shown as having a mentor | Proposes another pairing |
| A mentor is to be matched to a member a Product Team hired directly and that Product Team has not asked for one | `tech.declined.mentoring-not-requested-by-product-team` | No pairing is proposed (guarantee 7) | Leaves it to the Product Team to ask |
| *Proposed.* The person or the Mentor leaves, or a placement ends, before the pairing stands | `tech.withdrawn.person-left-during-development` | Open; guarantee 6 still holds | Open (entry, Exceptions; `tech:journey/departure-during-development`) |

## Rules enforced

- `mgmt:catalog/invariant/only-management-ends-employment`: guarantee 6.
- Technical steward survey decisions of 7 December 2026: Talent Development 8 (precondition 1, guarantees 1 to 4), Talent Development 10 (guarantee 7). No policy or invariant was written. The safeguard "enough experienced mentors" has no catalog entry.

## Related capabilities

Edges to other capabilities of `tech:journey/new-hire-onboarding-and-assessment` only. The three `requires` edges are in the graph.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| Mentor matching | requires | Capability assessment (`tech:capability/capability-assessment`) | Precondition 1 holds only because the assessment is recorded and passed on (its guarantee 4; Talent Development 8). Replaces the edge "Mentor matching requires Development planning" |
| Development planning (`tech:capability/development-planning`) | requires | Mentor matching | The plan is agreed by the person and the matched mentor (guarantee 3; Talent Development 8); the journey's stages 5 and 6 change places |
| TMLU negotiation (`tech:capability/tmlu-negotiation`) | requires | Mentor matching | The first TMLU stage requires the plan and the mentor match (Talent Development 9). Replaces "Mentor matching precedes TMLU negotiation" |
| Mentor matching | precedes | Responsibility allocation (`tech:capability/responsibility-allocation`) | Order only. Nothing in a source makes the first responsibilities depend on the pairing |
| Mentor matching | precedes | TMLU commitment negotiation support (`bss:capability/tmlu-commitment-negotiation-support`) | Order only |

Outside this journey, and so not reported as an edge: Mentor capacity monitoring (`tech:capability/mentor-capacity-monitoring`) reads whether each person has a mentor (guarantee 5) and supplies the mentors' availability (precondition 2).

## Links

- Capability entry: [`../capabilities/mentor-matching.md`](../capabilities/mentor-matching.md)
- Specification: [`../specifications/mentor-matching.feature`](../specifications/mentor-matching.feature)
- Rules: [`only-management-ends-employment`](../../../management/knowledge-catalog/invariants/only-management-ends-employment.md)
- Decisions: Technical steward survey, 7 December 2026, Talent Development 8, 9 and 10 (`ontologies/technical/domain-models/decisions-steward-survey.md`). The Technical domain map states the safeguard "enough experienced mentors".
- Cross-domain contracts it relies on: none within Talent Development, whose subdomains may share a model. The Product Team's request crosses teams and has a context-map row and no cross-domain contract yet (open question 4).

## Open questions

1. An experienced mentor holds the Mentor role by the team's consensus and is not in development (P-31); what makes a mentor suited is open (entry, open question 1). Guarantee 1 names the inputs and no measure.
2. What happens when no experienced mentor is available (entry, open question 2). `tech.not-found.no-mentor-available` leaves the person without a mentor and promises nothing more.
3. *Closed (Talent Development 8):* no role other than the Mentor and the person approves a pairing.
4. *Closed (Talent Development 10):* a member a Product Team hired directly is matched only on that team's request, as a service. *Closed (tech-060):* the match is made from the request only (guarantee 8). The request has a context-map row (the two-way Product Team row "A request for a mentor for a directly hired member; the mentoring service"). Still open: the cross-domain contract for the request. Needs agreement from `pt-management`.
5. Whether a pairing is recorded in the Mentor's TMLU (entry, open question 5).
6. When a pairing ends or changes (entry, open question 6). The contract covers the first match; release and rematching have no operation.
7. Whether any law bears on mentoring pairings or their records (entry, open question 10). No source is in the RAG, so no check is in this contract.
