---
id: tech:catalog/contract/team-work-planning
status: accepted
steward: tech:role/work-coordinator
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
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
  - ontologies/technical/domain-models/decisions-steward-survey.md (Team Management 1)
  - ontologies/technical/domain-models/decisions-steward-survey.md (Team Management 5)
  - ontologies/technical/domain-models/decisions-steward-survey.md (Team Management 6)
  - ontologies/technical/domain-models/decisions-steward-survey.md (Team Management 14)
  - ontologies/technical/domain-models/decisions-steward-survey.md (Experimentation & Innovation 12)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (tech-065)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (tech-069)
  - ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (tech2-034)
  - ontologies/management/domain-models/reviews/open-register-2/CONFIRMATIONS.md (16)
  - ontologies/management/domain-models/reviews/open-register-3/FINAL-SET.md (mgmt3-040)
  - ontologies/management/domain-models/reviews/open-register-4/README.md (tech4-031)
  - ontologies/management/domain-models/reviews/open-register-4/BOARD-ANSWERS.md (P-25)
  - ontologies/management/domain-models/reviews/open-register-5/FINAL-SET.md (tech5-040, tech5-047, tech5-048)
  - tech:catalog/policy/scouted-work-share-of-planned-research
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
| The team's current work plan | The work already planned | Project management | *Proposed:* Open: whether the plan names members (open question 5) | when replanning |
| Priorities agreed in a clash | Priorities the affected members agreed when two domains' work clashed | Project management (`tech:capability/work-coordination`); fed in directly, with no further consensus (Team Management 1) | no | when a clash was settled |
| Unmatched work | Planned work that no member's commitment covers | Project management (`tech:capability/commitment-matching`, guarantee 4; Team Management 5) | no | when matching leaves work unmatched |
| The team's consensus on the cycle's plan | That the whole team has agreed the cycle's plan | Consensus decisions & escalation (`tech:capability/consensus-decision-making`; Team Management 1) | no | for the cycle's plan |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| A drafted work plan | A draft, by an AI agent or a member; not the plan | Project management (Work coordinator) | *Proposed:* Open (open question 5) |
| The team's work plan | The team's own work across experiments, methods and tooling, chosen and ordered | Project management; the team's members | *Proposed:* Open (open question 5) |
| The planned work, for matching | The work to set against members' commitments | Project management (`tech:capability/commitment-matching`) | no |
| The workload view from the planned work | What the planned work asks of the team | Membership & hiring (Membership coordinator; graph, the Work coordinator's contribution to Staffing needs planning, "Workload view from the team's planned work") | *Proposed:* Open (open question 5) |
| A gap that replanning does not close | Work the plan counts on that cannot be met in time even after replanning | Project management (`tech:capability/team-risk-reporting`; Team Management 14) | no |
| That the plan cannot show method or tooling for a mandatory change ready in time | That the team's method or tooling work for a declared mandatory change cannot be planned to be ready by the fixed date | The subdomain that sends the notice to Shared services management: CI/CD practices & pipeline tooling for tooling, Technology portability & migration methods for a method (open register 3, mgmt3-040 option B; open register 4, tech4-031). Project management does not send the notice itself | no |
| Unmatched work still uncovered after replanning | Work no commitment covers that replanning did not cover | The team; then Membership & hiring (`tech:capability/staffing-needs-planning`) (Team Management 5) | no |

## Preconditions

1. There is something to plan from: priorities gathered from the team's domains, or a change in what the current plan counts on ("The team's own work is planned from its priorities"; "The work is replanned when a member leaves the team's membership").
2. To plan work for a mandatory cross-team change: Shared services management has declared the change mandatory and stated its fixed date ("Method and tooling work for a mandatory cross-team change is planned in time for its fixed date"; graph relation).
3. To change the team's work plan: a person holding the Work coordinator role takes the plan or the draft up ("What an AI agent drafts is not the team's work plan"). The cycle's plan also needs the whole team's consensus (Team Management 1; "The cycle's plan needs the team's consensus"). A replanning within the cycle needs only the agreement of the members whose commitments change, given through Responsibility allocation; whole-team consensus is needed for it only for a dispute over the replanning (tech-065).
4. To replan after a member leaves or responsibilities change: the responsibilities have been reallocated (Responsibility allocation; "replanning requires reallocation", Team Management 6).

## Guarantees

1. The team's work plan covers the team's own work across its experiments, methods and tooling ("The team's own work is planned from its priorities").
2. The planned work is available for matching to members' commitments (same scenario; Technical domain map, Project management).
3. When a member is leaving the team's membership and the member's responsibilities have been reallocated, the replanned work no longer counts on that member, and the workload view from the planned work is available to the Membership coordinator for staffing needs planning ("The work is replanned when a member leaves the team's membership").
4. The method work and the tooling work the team supplies for a declared mandatory change are in the plan, planned to be ready in time for the fixed date ("Method and tooling work for a mandatory cross-team change is planned in time for its fixed date"). When that is not possible, guarantee 8 applies.
5. No work to run a mandatory cross-team change in a team, or to track it, is planned in the Technical Team ("The team plans no work to run or track a mandatory cross-team change"; Technical domain map, Decisions from review).
6. What an AI agent drafts or checks does not change the team's work plan until a person holding the Work coordinator role takes it up ("What an AI agent drafts is not the team's work plan").
7. It never matches work to a commitment, allocates a responsibility or changes a TMLU (capability entry, Exceptions; no scenario, see open question 7).
8. When something the plan counts on cannot be met in time, the team replans; a gap that remains is reported to Team risk reporting. When it is the team's method or tooling for a mandatory change, Shared services management is told at once and decides what gives way; the team does not decide it ("Something the plan counts on cannot be met in time"; "Method or tooling for a mandatory change cannot be ready in time"; Team Management 14). The notice starts in CI/CD practices & pipeline tooling for tooling, and in Technology portability & migration methods for a method, on their own rows with Shared services management, and what gives way comes back the same way; Team work planning tells that subdomain at once and does not send the notice itself (open register 3, mgmt3-040 option B, C-16; open register 4, tech4-031).
9. Unmatched work returned from Commitment matching is replanned; what replanning does not cover goes to the team, then to Staffing needs planning ("Unmatched work is replanned, then goes to the team and to Staffing needs planning"; Team Management 5).
10. Priorities the affected members agreed in a clash between domains are taken into the plan directly, without a further consensus decision (Team Management 1; "Priorities agreed in a clash feed the plan directly").
11. The plan keeps the share of capacity the agreed research agenda reserves for scouted work, which the researcher may use alone; when consensus on a new research agenda fails, the plan goes on from the previous agenda, which stands while the matter takes the escalation route (Experimentation & Innovation 12). *Draft (The Board, P-25, open register 4):* in each agenda cycle, scouted work may use up to 20% of the person-days the agreed research agenda plans for research, counted from this work plan; when that is used up, the "scouted work share used up" state applies. The rule is held in [`scouted-work-share-of-planned-research`](../policies/scouted-work-share-of-planned-research.md) (`tech:catalog/policy/scouted-work-share-of-planned-research`, tech5-040).

## Error behaviour

Codes with the prefix `tech` are defined in the Technical Team's [`errors.md`](errors.md); the first seven below were new with this contract. The three named in open register 2 (tech2-034) were already defined: `tech.not-ready.allocation-not-agreed` is reused from Responsibility allocation, and `tech.not-ready.work-plan-not-agreed-by-team` and `tech.not-ready.responsibilities-not-reallocated` were proposed in the survey knock-on for these rows.

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| *Proposed.* The work plan is asked for and the team has none yet | `tech.not-found.no-work-plan-yet` | Nothing is given as the plan, and no draft in its place | Plan the team's work first |
| Work is to be planned and no priorities have been gathered and nothing the plan counts on has changed | `tech.not-ready.nothing-to-plan-from` | The work plan is unchanged | Gather the priorities from the team's domains, then start again |
| Work for a mandatory cross-team change is to be planned and Shared services management has not declared the change mandatory or stated its date | `tech.not-ready.mandatory-change-not-declared` | No work is planned as work for a mandatory change | Wait for the declaration and the date from Shared services management |
| Work to run a mandatory cross-team change in a team, or to track it, is put forward for the plan | `tech.declined.running-or-tracking-a-mandatory-change` | That work is not planned (guarantee 5) | The change is tracked in Shared services management; each team makes its own change |
| A draft is to stand as the team's work plan and no person holding the Work coordinator role has taken it up | `tech.not-ready.work-plan-draft-not-taken-up` | The work plan is unchanged (guarantee 6) | Put the draft to the Work coordinator |
| The cycle's plan is to stand and the team has not agreed it by consensus | `tech.not-ready.work-plan-not-agreed-by-team` (open register 2, tech2-034) | The plan is unchanged | Put the plan to the team's consensus (Consensus decision-making) |
| A replanning within the cycle is to stand and a member whose commitment changes has not agreed | `tech.not-ready.allocation-not-agreed` (open register 2, tech2-034; open register tech-065; the former code `tech.undecided.work-plan-agreement-not-defined` is no longer used here) | The plan is unchanged | Reach the agreement of the members whose commitments change (Responsibility allocation); a dispute goes to the team's consensus |
| Replanning after a member leaves is asked for and the member's responsibilities have not been reallocated | `tech.not-ready.responsibilities-not-reallocated` (open register 2, tech2-034) | The plan is unchanged | Reallocate the responsibilities first (Responsibility allocation) |

Method or tooling work for a mandatory change that cannot be planned to be ready by its fixed date raises no code: the plan is recorded without showing it ready in time, and the output "That the plan cannot show method or tooling for a mandatory change ready in time" goes at once to the subdomain that sends the notice to Shared services management, which decides what gives way (guarantee 8; Team Management 14; tech4-031). `tech.undecided.fixed-date-cannot-be-met` is no longer used here (open register 2, confirmation 16).

## Rules enforced

- [`scouted-work-share-of-planned-research`](../policies/scouted-work-share-of-planned-research.md) (draft, held by Experimentation & Innovation; its `graph_nodes` list this capability, tech5-040): scouted work may use up to 20% of planned research person-days, counted from this plan (guarantee 11; P-25). This capability only counts; the "used up" state is raised by Research agenda setting.
- The team plans its own work (Technical domain map, Project management); no catalog rule entry. Shows as the capability as a whole and guarantee 1.
- The Technical Team does not run a mandatory cross-team change; it supplies the method and tooling (Technical domain map, Decisions from review); no catalog rule entry. Shows as precondition 2, guarantees 4 and 5 and the error `tech.declined.running-or-tracking-a-mandatory-change`.
- `mgmt:catalog/capability/common-consensus-decision-making` (the slot's files govern consensus): shows as precondition 3, for the cycle's plan (Team Management 1).

## Related capabilities

Edges to capabilities of `tech:journey/membership-adjustment-after-transfer` only.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| `tech:capability/team-work-planning` | requires | `tech:capability/responsibility-allocation` | Replanning requires reallocation (Team Management 6; precondition 4). Replaces the `precedes` edge from stage order. It binds replanning after a membership change only: planning is used in many journeys that do not use the allocation |
| `tech:capability/team-work-planning` | parallel_with | `tech:capability/staffing-needs-planning` | Both are in stage 5; the Work coordinator contributes the "Workload view from the team's planned work" to Staffing needs planning (graph). No fixed order between them: `tech:journey/staffing-plan-review` puts Staffing needs planning (stage 1) before this capability (stage 2) |
| `tech:capability/team-work-planning` | triggers | `tech:capability/commitment-matching` | The planned work is handed on to be matched to members' commitments (open register tech-069) |
| `tech:capability/team-work-planning` | triggers | `tech:capability/team-risk-reporting` | When something the plan counts on cannot be met in time, the team replans and reports a remaining gap to Team risk reporting (Technical steward survey, Team Management 14). Outside this journey |

Not reported: an edge from `tech:capability/tmlu-record-keeping` (stage 4) or `tech:capability/responsibility-cover-planning` (stage 3): no source relates either to the planning beyond the order of the stages. No edge from `tech:capability/membership-change-handling` (stage 2): its notice goes to the TMLU steward, not to planning.

## Links

- Capability entry: [`../capabilities/team-work-planning.md`](../capabilities/team-work-planning.md)
- Specification: [`../specifications/team-work-planning.feature`](../specifications/team-work-planning.feature)
- Rules: [Consensus decision-making (common)](../../../management/knowledge-catalog/capabilities/common-consensus-decision-making.md)
- Decisions: Technical domain map, Decisions from review: "How does the Technical Team run itself?"; "Does the Technical Team run a mandatory cross-team change, hold a shared vendor's contract, or operate a product whose team cannot?"; "Which Technical Team subdomain supplies the method and tooling for a mandatory change that every team must make by a fixed date?"; "Who decides a transfer?".
- Cross-domain contracts it relies on: none exists, and none was written. No context-map row carries the priorities, the declared change and its date, or the method and tooling work into Project management (open question 4); the hand-offs to Commitment matching and Staffing needs planning stay inside the Team Management domain.

## Open questions

1. *Closed (open register tech-065, 9 December 2026):* a replanning within the cycle needs the agreement of the members whose commitments change, not whole-team consensus; whole-team consensus stays for the cycle's plan and for a dispute over a replanning.
2. *Closed (Team Management 14, 7 December 2026):* replan; report a remaining gap to Team risk reporting; for a mandatory change tell Shared services management at once, which decides what gives way.
3. *Closed (Team Management 6):* stage 5 of the membership-adjustment journey adds Mentor capacity monitoring (graph change for pass 2).
4. No context-map row carries the priorities, the declaration of a mandatory change and its date, or the method and tooling work into Project management (entry, open question 5).
5. Whether the plan and the workload view name members, and what an AI agent may read to draft a plan.
6. Where the plan is recorded, and for how long; what a planning period is.
7. Guarantee 7 has no scenario in the specification.
8. What happens to planned work that no remaining member can carry after a member leaves: the workload view goes to Staffing needs planning; nothing else is recorded.
9. P-25 (The Board, open register 4) sets the scouted-work share at up to 20% of planned research person-days, counted from this plan. *Closed (tech5-040, fifth open register, 11 December 2026):* Experimentation & Innovation holds the policy entry `scouted-work-share-of-planned-research`, whose `graph_nodes` list this capability; the count stays in this plan. *Decided (tech5-048):* the row Project management to Technology research & experiments carries "the planned research person-days and the scouted person-days used, from the work plan (P-25)"; the row is drawn.
10. *Settled (open register 4, tech4-031):* the late notice for a mandatory change is sent by CI/CD practices & pipeline tooling (tooling) or Technology portability & migration methods (method), not by Project management. *Decided (tech5-047, fifth open register):* both rows inside the Technical Team are to be drawn, Project management to CI/CD practices & pipeline tooling and to Technology portability & migration methods, carrying that the plan cannot show the work ready in time; the rows are drawn.
