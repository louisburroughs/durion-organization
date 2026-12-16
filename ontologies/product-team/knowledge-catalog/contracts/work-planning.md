---
id: pt:catalog/contract/work-planning
status: accepted
steward: pt:role/work-coordinator
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: pt:capability/work-planning
graph_nodes: [pt:capability/work-planning]
sources:
  - pt:catalog/capability/work-planning
  - pt:catalog/specification/work-planning
  - pt:catalog/invariant/consensus-not-voting
  - pt:catalog/policy/team-keeps-its-own-tmlu-records
  - pt:catalog/contract/commitment-and-capacity-matching
  - pt:catalog/contract/product-retirement-execution
  - pt:catalog/contract/roadmap-prioritization
  - pt:catalog/contract/project-management-to-product-engineering-planned-work
  - mgmt:catalog/policy/product-succession-and-retirement-reserved-to-the-management-team
  - ontologies/product-team/domain-models/domain-map.md
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/product-team/domain-models/journey-map.md
  - ontologies/product-team/knowledge-graph/graph.yaml
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Management 6)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Management 17)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Product Development 13)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Product Evolution 13)
  - ontologies/management/domain-models/reviews/open-register/register-product-team.md (pt-064)
---

# Work planning: capability contract

Promises a Product Team's members that work becomes the team's planned work only through a plan that has been approved, that a draft changes nothing, and that planning changes no roadmap, TMLU or allocation and matches no work to a member. It promises the Management Team that no retirement work is planned without its decision, and that planning carries out no step of a retirement. It sits in **Project management** (Product Team, Management domain). `pt:journey/product-retirement` uses it at stage 2. The grouping of inputs and outputs, and the name "work plan", are *Proposed*; the facts come from the cited sources.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The roadmap items to plan | Which agreed roadmap items are handed on for planning | Product roadmap & improvement (context map, "roadmap items"; Roadmap steward, graph: "Handoff of agreed roadmap items into planned work"; Roadmap item handoff, `pt:catalog/contract/roadmap-item-handoff`) | no | when the roadmap starts the planning |
| *Proposed.* The retirement plan | The steps of a decided retirement, the contracts to be ended and the data to be returned, kept or deleted | Product succession & continuity (Retirement coordinator; `pt:catalog/contract/product-retirement-execution`, output "The retirement plan"). No context-map row carries it (open question 2) | no | when a retirement starts the planning |
| The planned work the team already has | The work already planned | Project management | no | when replanning |
| A checked design-system change | A design-system change approved by the Product designer with the Product engineer, after accessibility review, usability testing and alignment with the agreed customer experience (or alignment recorded as not applicable) | Product design & UX (steward survey, Product Development 13). No context-map row carries it into Project management yet | no | when a design-system change is to be rolled out |
| Work landing from another journey | Effort another journey places on the team (for example a support service review's follow-up work), which enters through planning before it is matched to commitments | The journey's own capability (steward survey, Management 17); a declared mandatory change enters through Mandatory change planning instead | no | when another journey hands work to the team |
| *Proposed.* The approval | That the drafted plan is approved | Work coordinator, for the members (*Proposed*; open question 3) | no | always, before a plan takes effect |

Who does what, and the members' commitments, are not inputs here: they are inputs of Commitment and capacity matching, which sets the planned work against them.

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| *Proposed.* A drafted work plan | The work proposed to be planned, not yet approved | Work coordinator and the members, for approval | no |
| The planned work | The work the team has planned for itself | Project management (Commitment and capacity matching; the candidate capability Progress tracking); Product engineering (context map, "planned work"; [cross-domain contract](project-management-to-product-engineering-planned-work.md)) | no (*Proposed:* it names the work, not a member) |
| *Proposed.* The planned retirement work | The steps of the retirement as planned work | Retirement coordinator (`pt:journey/product-retirement`, stage 2). No context-map row carries it to Product succession & continuity or to the subdomains where the steps are done (open question 2) | no |

## Preconditions

1. There is something to plan from: agreed roadmap items handed on for planning, or the retirement plan of a retirement (scenarios "Roadmap items become planned work when the plan is approved" and "A decided retirement is planned into the team's work"; context map, "roadmap items"). Whether other work is planned the same way is Open (open question 1).
2. To plan retirement work: the Management Team has decided to retire the product and the Retirement coordinator has passed on the retirement plan (scenario "A decided retirement is planned into the team's work"; made true by `pt:capability/product-retirement-execution`, whose own precondition 1 is the decision).
3. *Proposed.* To approve: a work plan has been drafted (scenario "Roadmap items become planned work when the plan is approved", second Given).

## Guarantees

1. *Proposed.* Once a drafted plan is approved, the work in it is the team's planned work and is available for matching to members' commitments ("Roadmap items become planned work when the plan is approved"; `pt:catalog/contract/commitment-and-capacity-matching`, precondition 1).
2. *Proposed.* A draft changes nothing until it is approved; the planned work the team already has stands ("A drafted plan is not the team's planned work until it is approved"; graph mode, a candidate).
3. *Proposed.* Once a plan drafted from the retirement plan is approved, the steps of the retirement are part of the team's planned work ("A decided retirement is planned into the team's work"; `pt:journey/product-retirement`, stage 2).
4. No retirement work is planned unless precondition 2 holds; planning decides no retirement and carries out no step of one ("No retirement work is planned without the Management Team's decision"; "A decided retirement is planned into the team's work", last Then).
5. Planning changes no agreed roadmap, no TMLU and no allocation of responsibilities, and matches no work to a member ("Planning changes no roadmap, no TMLU and no allocation").
6. The plan holds nothing of the content of a TMLU (`pt:catalog/policy/team-keeps-its-own-tmlu-records`, point 4). No scenario (open question 8).
7. Work that lands on the team from another journey becomes planned work here before Commitment and capacity matching sets it against members' commitments; a declared mandatory change enters through Mandatory change planning instead (scenario "Work from another journey is planned before it is matched"; steward survey, Management 17).
8. A work plan, and a member's own planned work, need no consensus decision as a precondition: the team's consensus is a precondition only where an outcome binds the team (scenario "A work plan needs no consensus decision to take effect"; steward survey, Management 6). The plan does not settle a trade-off or change the roadmap (guarantee 5), which stay with the team's consensus.
9. A checked design-system change becomes planned work only through a work plan here; planning does not approve or re-check the change (steward survey, Product Development 13). No scenario.
10. For a retirement, planning schedules the steps only: Product retirement execution holds the retirement plan and orders the switch-off, and Production infrastructure operation in DevOps carries it out (steward survey, Product Evolution 13). No scenario.

It promises nothing about dates: no source gives a planning period, and the terms of a notice to customers are open in Product retirement execution.

## Error behaviour

Codes marked (exists) are in the team's [`errors.md`](errors.md); the others are new with this contract and are proposed in the run's notes.

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| Work is to be planned and neither roadmap items nor a retirement plan have been handed on | `pt.not-ready.nothing-to-plan-from` | No plan is drafted; the planned work is unchanged | Have the roadmap items handed on (Roadmap item handoff) or the retirement plan passed on, then start again |
| Retirement work is put forward and the Management Team has not decided to retire the product | `pt.not-ready.product-retirement-not-decided` (exists) | No retirement work is planned (guarantee 4) | Wait for the decision of Product portfolio management (Management Team) |
| *Proposed.* A plan is to be approved and no draft exists | `pt.not-found.work-plan-draft-not-found` | Nothing is approved | Have a plan drafted |
| *Proposed.* Work is to be treated as planned, and the plan that holds it has not been approved | `pt.not-ready.work-plan-not-approved` | The work is not planned work; the planned work the team already has stands (guarantee 2) | Put the draft forward for approval |
| *Proposed.* The drafted plan was not approved | `pt.declined.work-plan-not-accepted` | The draft does not stand; the planned work is unchanged | Change the draft and propose it again. What else follows is Open (open question 3) |
| Planned work is asked for and the team has none | `pt.not-found.planned-work-not-found` | Nothing is returned | Have a plan drafted and approved |
| The plan is used to change the agreed roadmap, a TMLU or an allocation, or to match work to a member | `pt.declined.planning-changes-no-roadmap-or-commitment` | None of them is changed (guarantee 5) | The roadmap and a trade-off: the team's consensus (Trade-off reporting, Consensus decision-making). Commitments: TMLU negotiation or TMLU review. Responsibilities: Responsibility allocation. Who does the work: Commitment and capacity matching |
| *Proposed.* It matters to the caller how the members approve a plan | `pt.undecided.work-plan-approval-by-members` | Open; nothing takes effect on the caller's assumption | Stop and raise the open question (open question 3) |
| *Proposed.* A retirement is planned and it must be said what happens to work already planned from the roadmap | `pt.undecided.retirement-work-against-roadmap` | Open; no planned work is dropped on an assumption | Stop and raise the open question (open question 4) |
| *Proposed.* Planned retirement work is to reach a subdomain other than Product engineering, and no agreed message carries it | `pt.undecided.planned-work-handover-not-agreed` | Nothing passes on an unrecorded link | Stop and raise the open question (open question 2) |
| *Proposed.* The retirement decision is changed or withdrawn after the retirement has been planned | `pt.undecided.retirement-decision-changed` (exists) | Open | Stop and raise the open question (open question 7) |

## Rules enforced

- `mgmt:catalog/policy/product-succession-and-retirement-reserved-to-the-management-team`: precondition 2 and guarantee 4.
- `pt:catalog/invariant/consensus-not-voting`: guarantee 5 (planning changes no roadmap and settles no trade-off).
- `pt:catalog/policy/team-keeps-its-own-tmlu-records`: guarantees 5 and 6.
- "The team manages its own projects; there is no project manager role above it" (domain map, Project management); no catalog rule entry. Shows as the capability as a whole.

Guarantees 1 and 2 rest on the graph's mode and mode reason, which are candidates.

## Related capabilities

Edges to capabilities of `pt:journey/product-retirement` only; all are in the graph.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| `pt:capability/work-planning` | requires | `pt:capability/product-retirement-execution` | Precondition 2: the retirement plan that is planned from is that capability's output (its contract, Outputs, "The retirement plan", to the Work coordinator; both in stage 2) |
| `mgmt:capability/product-succession-and-retirement` | precedes | `pt:capability/work-planning` | Stage 1 before stage 2. Mere order: the decision reaches planning through Product retirement execution, which `requires` it |
| `pt:capability/work-planning` | precedes | `bss:capability/contract-ending-and-transfer-support` | Stage 2 before stage 3. Mere order: no source shows the preparation of notices uses the planned work |
| `pt:capability/work-planning` | precedes | `pt:capability/customer-contract-register` | Stage 2 before stage 3. Mere order |

Not reported: edges to the capabilities of stages 4 to 9. No source relates them to the planned work, and no context-map row carries planned work to the subdomains where they sit (open question 2).

## Links

- Capability entry: [`../capabilities/work-planning.md`](../capabilities/work-planning.md)
- Specification: [`../specifications/work-planning.feature`](../specifications/work-planning.feature)
- Rules: [`consensus-not-voting`](../invariants/consensus-not-voting.md); [`team-keeps-its-own-tmlu-records`](../policies/team-keeps-its-own-tmlu-records.md); [`product-succession-and-retirement-reserved-to-the-management-team`](../../../management/knowledge-catalog/policies/product-succession-and-retirement-reserved-to-the-management-team.md)
- Decisions: Product Team domain map, Management domain row "Project management"; Decisions from review, "Who carries out a product retirement (customer notice, data return or deletion, ending contracts, switching off)?"
- Capability contracts it meets: [`product-retirement-execution.md`](product-retirement-execution.md); [`commitment-and-capacity-matching.md`](commitment-and-capacity-matching.md); [`roadmap-prioritization.md`](roadmap-prioritization.md); [`trade-off-reporting.md`](trade-off-reporting.md).
- Cross-domain contracts it relies on: [`project-management-to-product-engineering-planned-work.md`](project-management-to-product-engineering-planned-work.md) (written with this contract). The row "roadmap items": [`product-roadmap-improvement-to-project-management-roadmap-items.md`](product-roadmap-improvement-to-project-management-roadmap-items.md), written by Product roadmap & improvement.

## Open questions

1. Settled; no longer open: work that lands on the team from another journey is planned here before it is matched to commitments, and a declared mandatory change goes through Mandatory change planning (guarantee 7; steward survey, Management 17). The graph's description is widened to say so (open register, pt-064).
2. No context-map row links Project management with Product succession & continuity, and the only row that carries planned work out ends in Product engineering. How the retirement plan arrives, and how planned retirement work reaches the Retirement coordinator and the subdomains where the steps are done, has no agreed message.
3. How the members approve a plan (each for the work they would deliver, or through the accountable role), and what follows when a plan is not approved. The approving role here is *Proposed*. Settled in part: approval is not a consensus decision, since a work plan and a member's own planned work need none (guarantee 8; steward survey, Management 6).
4. What happens to work already planned from the roadmap when a retirement is planned, and whether a retirement closes or changes the roadmap.
5. What a piece of planned work is, what a plan must hold, and the length of a planning period.
6. Who checks that a planned retirement step fits a date a contract or a law sets. No legal point is stated; the notice terms are open in Product retirement execution.
7. A retirement decision changed or withdrawn after the retirement has been planned.
8. Guarantee 6 has no scenario.
