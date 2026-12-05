---
id: tech:catalog/contract/team-work-planning
status: draft
steward: TBD
version: 0.1.0
supersedes:
contract_kind: capability
capability: tech:capability/team-work-planning
graph_nodes: [tech:capability/team-work-planning]
sources:
  - tech:catalog/capability/team-work-planning
  - tech:catalog/specification/team-work-planning
  - tech:catalog/capability/responsibility-allocation
  - tech:catalog/capability/staffing-needs-planning
  - tech:catalog/capability/commitment-matching
  - mgmt:catalog/capability/common-consensus-decision-making
  - ontologies/technical/domain-models/domain-map.md
  - ontologies/technical/domain-models/context-map.md
  - ontologies/technical/domain-models/journey-map.md
  - ontologies/technical/knowledge-graph/graph.yaml
  - ontologies/management/domain-models/context-map.md
---

# Team work planning: capability contract

Promises the Technical Team's members that the team's work plan covers the team's own work across its experiments, methods and tooling, that it is replanned when what it counts on changes, that the method and tooling work for a mandatory cross-team change is planned in time for its fixed date, and that the planned work is available for matching to members' commitments. It sits in **Project management** (Technical Team, Team Management domain). In `tech:journey/membership-adjustment-after-transfer` (stage 5) it is where the work is replanned after a member is selected by another team. The grouping of inputs and outputs is *Proposed*; the facts come from the cited sources.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The priorities of the team's domains | Technical priorities and the experiment, method and tooling work to plan | Technology research & experiments (graph, "source of technical priorities and experiment work"); the team's other domains (`tech:journey/team-work-planning-cycle`, "Gathering of priorities from the team's domains"). No context-map row (open question 4) | no | always |
| The declared mandatory change and its fixed date | That Shared services management has declared a cross-team change mandatory, and the date | Shared services management, Management Team (graph relation). No context-map row carries it into Project management (open question 4) | no | when a mandatory change starts it |
| The method and tooling work for the change | The work the team needs to do to supply the method and the tooling | Technology portability & migration methods; CI/CD practices & pipeline tooling (graph relations; Technical domain map, Decisions from review) | no | when a mandatory change starts it |
| Notice that a member is leaving the membership, with the reallocated responsibilities | That the plan can no longer count on a member, and which member has taken which responsibility | Membership & hiring (Membership coordinator); Responsibilities & TMLUs (`tech:catalog/contract/responsibility-allocation`, output "The allocated commitments, for planning") | yes; the team's own records, in Membership & hiring and Responsibilities & TMLUs | when a membership change starts it |
| The team's current work plan | The work already planned | Project management | Open: whether the plan names members (open question 5) | when replanning |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| A drafted work plan | A draft, by an AI agent or a member; not the plan | Project management (Work coordinator) | Open (open question 5) |
| The team's work plan | The team's own work across experiments, methods and tooling, chosen and ordered | Project management; the team's members | Open (open question 5) |
| The planned work, for matching | The work to set against members' commitments | Project management (`tech:capability/commitment-matching`) | no |
| The workload view from the planned work | What the planned work asks of the team | Membership & hiring (Membership coordinator; graph, the Work coordinator's contribution to Staffing needs planning, "Workload view from the team's planned work") | Open (open question 5) |

## Preconditions

1. There is something to plan from: priorities gathered from the team's domains, or a change in what the current plan counts on ("The team's own work is planned from its priorities"; "The work is replanned when a member leaves the team's membership").
2. To plan work for a mandatory cross-team change: Shared services management has declared the change mandatory and stated its fixed date ("Method and tooling work for a mandatory cross-team change is planned in time for its fixed date"; graph relation).
3. To change the team's work plan: a person holding the Work coordinator role takes the plan or the draft up ("What an AI agent drafts is not the team's work plan"). Whether the team's consensus is also needed is Open (open question 1).

## Guarantees

1. The team's work plan covers the team's own work across its experiments, methods and tooling ("The team's own work is planned from its priorities").
2. The planned work is available for matching to members' commitments (same scenario; Technical domain map, Project management).
3. When a member is leaving the team's membership and the member's responsibilities have been reallocated, the replanned work no longer counts on that member, and the workload view from the planned work is available to the Membership coordinator for staffing needs planning ("The work is replanned when a member leaves the team's membership").
4. The method work and the tooling work the team supplies for a declared mandatory change are in the plan, planned to be ready in time for the fixed date ("Method and tooling work for a mandatory cross-team change is planned in time for its fixed date"). What follows when that is not possible is Open (open question 2).
5. No work to run a mandatory cross-team change in a team, or to track it, is planned in the Technical Team ("The team plans no work to run or track a mandatory cross-team change"; Technical domain map, Decisions from review).
6. What an AI agent drafts or checks does not change the team's work plan until a person holding the Work coordinator role takes it up ("What an AI agent drafts is not the team's work plan").
7. It never matches work to a commitment, allocates a responsibility or changes a TMLU (capability entry, Exceptions; no scenario, see open question 7).

## Error behaviour

Codes with the prefix `tech` are defined in the Technical Team's [`errors.md`](errors.md); the seven below are new with this contract.

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| The work plan is asked for and the team has none yet | `tech.not-found.no-work-plan-yet` | Nothing is given as the plan, and no draft in its place | Plan the team's work first |
| Work is to be planned and no priorities have been gathered and nothing the plan counts on has changed | `tech.not-ready.nothing-to-plan-from` | The work plan is unchanged | Gather the priorities from the team's domains, then start again |
| Work for a mandatory cross-team change is to be planned and Shared services management has not declared the change mandatory or stated its date | `tech.not-ready.mandatory-change-not-declared` | No work is planned as work for a mandatory change | Wait for the declaration and the date from Shared services management |
| Work to run a mandatory cross-team change in a team, or to track it, is put forward for the plan | `tech.declined.running-or-tracking-a-mandatory-change` | That work is not planned (guarantee 5) | The change is tracked in Shared services management; each team makes its own change |
| A draft is to stand as the team's work plan and no person holding the Work coordinator role has taken it up | `tech.not-ready.work-plan-draft-not-taken-up` | The work plan is unchanged (guarantee 6) | Put the draft to the Work coordinator |
| A plan, or a change to it, is to stand and no rule says whether the team's consensus is needed first | `tech.undecided.work-plan-agreement-not-defined` | Open | Stop and raise the open question (open question 1) |
| The method or tooling work for a mandatory change cannot be planned to be ready in time for its fixed date | `tech.undecided.fixed-date-cannot-be-met` | Open; the work is not shown as ready in time | Stop and raise the open question (open question 2) |

## Rules enforced

No policy or invariant in the Technical Team's catalog governs this capability.

- The team plans its own work (Technical domain map, Project management); no catalog rule entry. Shows as the capability as a whole and guarantee 1.
- The Technical Team does not run a mandatory cross-team change; it supplies the method and tooling (Technical domain map, Decisions from review); no catalog rule entry. Shows as precondition 2, guarantees 4 and 5 and the error `tech.declined.running-or-tracking-a-mandatory-change`.
- `mgmt:catalog/capability/common-consensus-decision-making` (the slot's files govern consensus): not shown in a guarantee, because whether a plan needs the team's consensus is Open (open question 1).

Guarantee 6 rests on the graph's mode and mode reason, which are candidates.

## Related capabilities

Edges to capabilities of `tech:journey/membership-adjustment-after-transfer` only.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| `tech:capability/responsibility-allocation` | precedes | `tech:capability/team-work-planning` | Stage 3 ("Reallocation of the member's responsibilities") comes before stage 5; the allocation's guarantee 2 makes the allocated commitments available to the Work coordinator for planning. Order only: planning is used in many journeys that do not use the allocation |
| `tech:capability/team-work-planning` | parallel_with | `tech:capability/staffing-needs-planning` | Both are in stage 5; the Work coordinator contributes the "Workload view from the team's planned work" to Staffing needs planning (graph). No fixed order between them: `tech:journey/staffing-plan-review` puts Staffing needs planning (stage 1) before this capability (stage 2) |

Not reported: an edge from `tech:capability/tmlu-record-keeping` (stage 4) or `tech:capability/responsibility-cover-planning` (stage 3): no source relates either to the planning beyond the order of the stages. No edge from `tech:capability/membership-change-handling` (stage 2): its notice goes to the TMLU steward, not to planning.

## Links

- Capability entry: [`../capabilities/team-work-planning.md`](../capabilities/team-work-planning.md)
- Specification: [`../specifications/team-work-planning.feature`](../specifications/team-work-planning.feature)
- Rules: [Consensus decision-making (common)](../../../management/knowledge-catalog/capabilities/common-consensus-decision-making.md)
- Decisions: Technical domain map, Decisions from review: "How does the Technical Team run itself?"; "Does the Technical Team run a mandatory cross-team change, hold a shared vendor's contract, or operate a product whose team cannot?"; "Which Technical Team subdomain supplies the method and tooling for a mandatory change that every team must make by a fixed date?"; "Who decides a transfer?".
- Cross-domain contracts it relies on: none exists, and none was written. No context-map row carries the priorities, the declared change and its date, or the method and tooling work into Project management (open question 4); the hand-offs to Commitment matching and Staffing needs planning stay inside the Team Management domain.

## Open questions

1. How a plan, or a change to it, becomes the team's plan: whether every plan or replanning needs the team's consensus (entry, open question 1). Precondition 3 covers only the Work coordinator's part.
2. What follows when the method or tooling work cannot be ready in time for the fixed date (entry, open question 3).
3. Where mentor capacity is replanned in stage 5 of the membership-adjustment journey (entry, open question 4).
4. No context-map row carries the priorities, the declaration of a mandatory change and its date, or the method and tooling work into Project management (entry, open question 5).
5. Whether the plan and the workload view name members, and what an AI agent may read to draft a plan.
6. Where the plan is recorded, and for how long; what a planning period is.
7. Guarantee 7 has no scenario in the specification.
8. What happens to planned work that no remaining member can carry after a member leaves: the workload view goes to Staffing needs planning; nothing else is recorded.
