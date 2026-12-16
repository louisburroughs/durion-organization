---
id: tech:catalog/contract/responsibility-allocation
status: accepted
steward: tech:role/tmlu-steward
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: tech:capability/responsibility-allocation
graph_nodes: [tech:capability/responsibility-allocation]
sources:
  - tech:catalog/capability/responsibility-allocation
  - tech:catalog/specification/responsibility-allocation
  - mgmt:catalog/capability/common-consensus-decision-making
  - pt:catalog/policy/team-keeps-its-own-tmlu-records
  - ontologies/technical/domain-models/domain-map.md
  - ontologies/technical/domain-models/context-map.md
  - ontologies/technical/domain-models/journey-map.md
  - ontologies/technical/knowledge-graph/graph.yaml
  - ontologies/technical/domain-models/decisions-steward-survey.md (Team Management 1)
  - ontologies/technical/domain-models/decisions-steward-survey.md (Talent Development 7)
  - ontologies/technical/domain-models/decisions-steward-survey.md (Talent Development 9)
  - ontologies/technical/domain-models/decisions-steward-survey.md (Talent Development other 12)
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Coaching & Advice 5)
---

# Responsibility allocation: capability contract

Promises the Technical Team's members that each responsibility considered is held by a member who agreed to take it, that a disagreement goes to the team's consensus decision, and that the allocated commitments are available for planning the team's work. It sits in **Responsibilities & TMLUs** (Technical Team, Team Management domain). In `tech:journey/new-hire-onboarding-and-assessment` (stage 7) it is where a new member's first responsibilities are agreed. The grouping of inputs and outputs is *Proposed*; the facts come from the cited sources.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The team's responsibilities, set out | The responsibilities the team has to cover | Responsibilities & TMLUs (specification, Background). Which capability sets them out is Open (open question 4) | no | always |
| The members available to hold them | Who is a member of the team and what each already holds | Responsibilities & TMLUs. In the journey, the new member arrives from Onboarding & capability assessment; no context-map row carries it (open question 1) | yes; held in the team's own records, in Responsibilities & TMLUs | always |
| *Proposed.* The members' load and skills, and the gaps in the allocation | What an AI agent may show to help the members agree | Open: what may be read is not decided (open question 6) | yes | Open |
| The member's agreement to take a responsibility | Agreement given or not given, by the member and the affected colleagues (Team Management 1) | Responsibilities & TMLUs (the member concerned and the affected colleagues; no role in the graph stands for a member) | yes; held in the team's own records | always |
| The team's identified needs | What the team needs, identified with Business Support's TMLU facilitation before responsibilities are allocated (Coaching & Advice 5) | TMLU facilitation, Business Support Team (`bss:capability/tmlu-needs-identification`). No context-map row to the Technical Team names it yet | no | when the team's needs are identified with TMLU facilitation, before allocation |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The allocation of responsibilities | Which member holds which responsibility | Responsibilities & TMLUs (TMLU steward); it is the starting point of TMLU negotiation and of Responsibility cover planning | yes; the team's own record |
| The allocated commitments, for planning | Which member has taken which responsibility, to plan work against | Project management (Work coordinator; graph, "destination of commitments to plan work against") | yes; the team's own record |
| A disagreement over who takes a responsibility | That members do not agree on a responsibility | Consensus decisions & escalation (Consensus facilitator; graph, "Facilitation of the team's consensus on the allocation") | yes |

## Preconditions

1. The team's responsibilities have been set out (specification, Background). Which capability sets them out is Open.
2. The person to whom a responsibility is allocated is a member of the Technical Team (scenario "A new member's first responsibilities are allocated by agreement"; `tech:journey/first-tmlu-agreement`, trigger). A person the Management Team places is a member only once the Technical Team has admitted the person by consensus (Talent Development 7).

## Guarantees

1. Each responsibility allocated is held by a member who agreed to take it, with the affected colleagues' agreement; an agreed allocation needs no whole-team consensus ("A new member's first responsibilities are allocated by agreement"; "An agreed allocation needs no whole-team consensus"; Team Management 1).
2. The allocated commitments are available to the Work coordinator for planning the team's work (same scenario; graph relation to Project management).
3. No responsibility is allocated to a member who has not agreed to take it, and the responsibilities already allocated stand ("No responsibility is allocated to a member who has not agreed to take it").
4. A disagreement over who takes a responsibility is brought to the team's consensus decision, and the responsibility is not allocated until the team has decided ("A disagreement over who takes a responsibility goes to the team's consensus decision").
5. Nothing is allocated on what an AI agent has shown alone ("What an AI agent shows is not an allocation").
6. It never changes a member's TMLU: commitments are negotiated in TMLU negotiation (capability entry, Exceptions; "Allocation comes before the TMLU is negotiated"). Allocation comes first; a TMLU or commitment change is then negotiated with the member and affected colleagues and recorded in Responsibilities & TMLUs (Talent Development other 12). For a new member, the development plan and the mentor match are weighed in TMLU negotiation, where the first commitments are agreed, not here (Talent Development 9).

## Error behaviour

Codes with the prefix `tech` are defined in the Technical Team's [`errors.md`](errors.md). The four below are new with this contract. After the steward survey (Talent Development 7 and 9), `tech.undecided.development-plan-and-first-tmlu-relation` is no longer used here.

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| The responsibilities to allocate have not been set out | `tech.not-ready.responsibilities-not-set-out` | Nothing is allocated | Set the responsibilities out, then start again |
| The person is not a member of the Technical Team, including a person the Management Team has placed and the team has not yet admitted by consensus | `tech.not-ready.person-not-a-team-member` | Nothing is allocated to the person | Wait until the person has joined the team as a member (Talent Development 7) |
| The member concerned has not agreed to take the responsibility, or members do not agree who takes it | `tech.not-ready.allocation-not-agreed` | That responsibility is not newly held by anyone; the others stand | Ask the member; where members disagree, take it to the team's consensus decision |
| The allocation is used to change a member's TMLU | `tech.declined.tmlu-not-changed-by-allocation` | The TMLU is unchanged | Negotiate the commitments in TMLU negotiation |

## Rules enforced

No policy or invariant in the Technical Team's catalog governs this capability.

- The team allocates its own responsibilities (Technical domain map, Responsibilities & TMLUs); no catalog rule entry. Shows as the capability as a whole.
- `mgmt:catalog/capability/common-consensus-decision-making` (the slot's files govern consensus): shows as guarantee 4.
- `pt:catalog/policy/team-keeps-its-own-tmlu-records` (the Technical domain map states the same for this team): shows as guarantee 6 and in the Personal data column.

## Related capabilities

Edges to capabilities of `tech:journey/new-hire-onboarding-and-assessment`, and the edge Coaching & Advice 5 implies.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| `tech:capability/responsibility-allocation` | precedes | `tech:capability/tmlu-negotiation` | Both are in stage 7; `tech:journey/first-tmlu-agreement` puts "Identification of the responsibilities to offer" (stage 1) before "Negotiation of the TMLU" (stage 2). Order only: TMLU negotiation is also used in journeys that do not use this capability |
| `tech:capability/mentor-matching` | precedes | `tech:capability/responsibility-allocation` | Stage 6 comes before stage 7; no output of it is named as a precondition |
| `tech:capability/new-hire-onboarding` | precedes | `tech:capability/responsibility-allocation` | Stage 3 comes before stage 7; the onboarding contract's output "The onboarded person, for first responsibilities and TMLU" is Open there |
| `bss:capability/tmlu-needs-identification` | precedes | `tech:capability/responsibility-allocation` | A team's needs are identified with TMLU facilitation before responsibilities are allocated (Coaching & Advice 5; replaces `parallel_with`, listed in Coaching & Advice's pass 1 notes for the graph). Order only: allocation also runs where no needs identification is asked for |

No edge to `tech:capability/development-planning`: the plan is weighed in TMLU negotiation, not in allocation (Talent Development 9). No edge to `bss:capability/tmlu-commitment-negotiation-support`: it supports the negotiation, not the allocation.

## Links

- Capability entry: [`../capabilities/responsibility-allocation.md`](../capabilities/responsibility-allocation.md)
- Specification: [`../specifications/responsibility-allocation.feature`](../specifications/responsibility-allocation.feature)
- Rules: [Consensus decision-making (common)](../../../management/knowledge-catalog/capabilities/common-consensus-decision-making.md); [The team keeps its own TMLU records](../../../product-team/knowledge-catalog/policies/team-keeps-its-own-tmlu-records.md)
- Decisions: Technical domain map, Decisions from review: "How does the Technical Team run itself?"; "Is placement in the team part of hiring a Technical Team member?" (5 December 2026); rows on resignation and long absence (other journeys).
- Cross-domain contracts it relies on: none exists, and none was written. The hand-off to Project management and the disagreement passed to Consensus decisions & escalation stay inside the Team Management domain. No context-map row carries the new member from Onboarding & capability assessment (Talent Development) into Responsibilities & TMLUs.

## Open questions

1. *Closed (Talent Development 7):* a placed new hire is a member only once the team admits the person by consensus. The admission is recorded in Placed person admission (`tech:capability/placed-person-admission`, leftover L1).
2. *Closed (Talent Development 9 and other 12):* allocation comes first; the development plan bears on the first commitments in TMLU negotiation.
3. *Closed (Team Management 1):* only a disputed allocation goes to the team's consensus; an agreed one needs the agreement of those affected only.
4. Which capability sets the team's responsibilities out (precondition 1).
5. Where the allocation is recorded, and for how long.
6. What an AI agent may read to show load, skills and gaps; TMLUs are confidential to the team.
7. *Closed:* guarantee 6 rests on the decided scenario "Allocation comes before the TMLU is negotiated".
8. What happens when no responsibility fits the new member, or the member takes none: not recorded.
