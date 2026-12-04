---
id: pt:catalog/contract/responsibility-allocation
status: draft
steward: TBD
version: 0.1.0
supersedes:
contract_kind: capability
capability: pt:capability/responsibility-allocation
graph_nodes: [pt:capability/responsibility-allocation]
sources:
  - pt:catalog/capability/responsibility-allocation
  - pt:catalog/specification/responsibility-allocation
  - pt:catalog/invariant/consensus-not-voting
  - ontologies/product-team/domain-models/domain-map.md
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/product-team/domain-models/journey-map.md
---

# Responsibility allocation: capability contract

Promises the team's members that each responsibility considered is held by a member who agreed to take it, and that every gap, overlap and responsibility held by one member only is surfaced to where it is dealt with. It sits in **Responsibilities & TMLUs** (Product Team, Management domain). In `pt:journey/member-hiring` (stage 1) it is where a gap in membership first becomes visible. The grouping of inputs and outputs below is *Proposed*; the facts come from the cited sources.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The team's responsibilities, set out | The responsibilities the team has to cover | The team's members (specification, scenario 1) | no | always |
| The members available to hold them | Who is in the team and what each already holds | Responsibilities & TMLUs; new members arrive from Membership & hiring (context map, "new members") | yes; held in the team's own records, in Responsibilities & TMLUs | always |
| Each member's agreement to take a responsibility | Agreement given or not given | The member concerned | yes; held in the team's own records | always |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| Who does what | Which member holds which responsibility | Project management (context map, "who does what") | yes; the team's own record |
| A gap or an overlap | A responsibility no present member takes, or one held twice | Consensus decisions & escalation (context map, "commitments & gaps") | no for a gap; yes for an overlap |
| A responsibility held by one member only | A single-holder responsibility | Product succession & continuity, key dependency tracking (capability entry) | yes; the team's own record |

## Preconditions

1. The team allocates its own responsibilities: domain map, "What the team decides, and what is reserved" ("Allocate responsibilities"); specification, Background.
2. The team's responsibilities have been set out (specification, "Every responsibility is held by a member who agreed to take it"). Which capability sets them out is Open.

## Guarantees

1. Each responsibility considered is held by a member who agreed to take it, and who does what is available for planning the team's work (scenario "Every responsibility is held by a member who agreed to take it").
2. A responsibility that no present member takes is brought to the team for a collective decision (scenario "A gap in membership is brought to the team's decision").
3. It never decides that the team needs a new member: that is decided by consensus, not by the allocation (same scenario).
4. A responsibility held by one member only is surfaced for key dependency tracking (scenario "A responsibility held by one member only is surfaced").
5. An overlap is surfaced to the team (scenario "An overlap is surfaced to the team").
6. It never changes a member's TMLU (capability entry, Exceptions; no scenario, see Open questions).

## Error behaviour

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| The responsibilities to allocate have not been set out | `pt.not-ready.responsibilities-not-set-out` | Nothing is allocated | Set the responsibilities out, then start again |
| Members do not agree who takes a responsibility | `pt.not-ready.allocation-not-agreed` | That responsibility is held by nobody new; the others stand | Take it to Consensus decision-making as a collective matter (capability entry, Exceptions) |

A gap that no present member takes is not an error: it is an output (guarantee 2).

## Rules enforced

- `pt:catalog/invariant/consensus-not-voting`: shows as guarantee 3 and as the caller's next step when members do not agree.
- "Allocate responsibilities" is delegated to the team (domain map); it has no catalog rule entry (capability entry, open question 4). Shows as precondition 1.

## Related capabilities

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| `pt:capability/responsibility-allocation` | triggers | `pt:capability/consensus-decision-making` | A surfaced gap is brought to the team's decision with no separate request (specification, scenario 2; journey stage 1) |

`pt:capability/consensus-decision-making` requires this capability at stage 1; that edge is reported in its own contract.

## Links

- Capability entry: [`../capabilities/responsibility-allocation.md`](../capabilities/responsibility-allocation.md)
- Specification: [`../specifications/responsibility-allocation.feature`](../specifications/responsibility-allocation.feature)
- Rules: [`../invariants/consensus-not-voting.md`](../invariants/consensus-not-voting.md)
- Decisions: Product Team domain map, "What the team decides, and what is reserved" ("Allocate responsibilities"); Decisions from review, rows on resignation and long absence (other journeys).
- Cross-domain contracts it relies on: none in this journey; all its links are inside the Product Team.

## Open questions

1. How an allocation is agreed (the member and the team by consensus, or the member alone) is not recorded (capability entry, open question 1). The second error row depends on it.
2. What makes a gap a membership need: no criterion is recorded; the contract leaves it to the consensus decision.
3. Where the allocation is recorded, and for how long, is not stated.
4. Which capability sets the team's responsibilities out (precondition 2) is not named in any source.
5. Guarantee 6 has no scenario in the specification.
6. What AI may read to surface gaps unprompted (the candidate secondary mode) is undecided; TMLUs are confidential to the team.
