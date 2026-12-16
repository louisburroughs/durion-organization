---
id: pt:catalog/contract/mandatory-change-planning
status: accepted
steward: pt:role/work-coordinator
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: pt:capability/mandatory-change-planning
graph_nodes: [pt:capability/mandatory-change-planning]
sources:
  - pt:catalog/capability/mandatory-change-planning
  - pt:catalog/specification/mandatory-change-planning
  - mgmt:catalog/policy/mandatory-cross-team-change-declared-in-shared-services-management
  - pt:catalog/invariant/consensus-not-voting
  - mgmt:catalog/contract/mandatory-cross-team-change-coordination
  - mgmt:catalog/contract/shared-services-management-to-project-management-mandatory-cross-team-changes-and-their-dates
  - pt:catalog/contract/work-planning
  - pt:catalog/contract/trade-off-reporting
  - ontologies/product-team/knowledge-graph/graph.yaml
  - ontologies/product-team/domain-models/domain-map.md
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/product-team/domain-models/journey-map.md
  - ontologies/management/domain-models/domain-map.md
  - ontologies/management/domain-models/journey-map.md
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Product Evolution 3)
---

# Mandatory change planning: capability contract

Promises the team's members and the Management Team's Shared services management that a change declared mandatory is planned into the team's own work only on the members' approval, that other work it displaces is re-planned only on the team's consensus, that the plan is never put to the Management Team for approval, and that the team's progress toward the fixed date goes back to Shared services management. It sits in **Project management** (Product Team, Management domain). `mgmt:journey/obligation-adoption` uses it at stage 6. It states no law. The grouping of inputs and outputs is *Proposed*; the facts come from the cited sources.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The declared mandatory change | That a change is mandatory for every Product Team, and what the change is | Shared services management, Management Team (cross-domain contract, Exposed); received by the Team governance liaison (graph role) | no | always |
| Its fixed date | The date by which every Product Team must have made and shown the change | Shared services management (same contract, Exposed) | no | always |
| The work already planned and members' commitments | The team's planned work and the commitments it is matched to | Project management (`pt:capability/work-planning`; `pt:capability/commitment-and-capacity-matching`; same subdomain) | no | always |
| The team's decision on a trade-off | That the team has decided, by consensus, how other planned work gives way to the change | Consensus decisions & escalation (graph relation "decision on the trade-offs against other planned work"; context map, Project management to Consensus decisions & escalation, "progress & trade-offs") | no | when the plan displaces other planned work |
| *Proposed.* The members' approval of the plan | That the drafted plan is approved, or is not | The members, recorded by the Work coordinator (graph mode reason; *Proposed*, as in Work planning). How they approve is Open (open question 3) | no | always, before the plan takes effect |
| How far the change has come | The state of the change's work in the product | Product engineering (graph relation "carrying out of the change in the product"); *Proposed:* Open: what progress consists of (open question 1) | no | after the plan is approved |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| *Proposed.* A drafted plan for the change | The change fitted against other commitments, not yet approved | Work coordinator | no |
| The change as planned work | The change as part of the team's approved planned work, toward the fixed date | Project management; Product engineering (context map, "planned work") | no |
| A trade-off to decide | That the change would displace other planned work, for the team's consensus | Consensus decisions & escalation, through Trade-off reporting (`pt:capability/trade-off-reporting`) | no |
| The team's progress | How far the team has come toward making and showing the change by the fixed date. *Proposed:* Open: what it consists of (open question 1) | Shared services management, Management Team (cross-domain contract, Required); routed by the Team governance liaison (graph role) | no |

## Preconditions

1. A change has been declared mandatory and published with its fixed date to the team (scenarios "A declared mandatory change is planned into the team's work" and "A change that has not been declared is not planned as mandatory"; made true by `mgmt:capability/mandatory-cross-team-change-coordination`, guarantees 1 and 2).
2. *Proposed.* For the plan to take effect: the members have approved the drafted plan (scenario "A drafted plan is not the team's plan"; graph mode reason, a candidate).
3. For other planned work to be re-planned: the team has decided the trade-off by consensus (scenario "Other work displaced by the change is re-planned only on the team's decision"; `pt:catalog/invariant/consensus-not-voting`).
4. For progress to be reported: the change is part of the team's approved planned work (scenario "The team's plan is not put to the Management Team for approval", Given).

## Guarantees

1. *Proposed.* A declared change, once the members approve its plan, is part of the team's planned work toward the fixed date (scenario "A declared mandatory change is planned into the team's work").
2. *Proposed.* Nothing in a draft is the team's planned work until the members approve it; an AI agent may fit the change against other commitments and draft the plan and the progress report (scenario "A drafted plan is not the team's plan"; graph mode reason).
3. Other planned work is re-planned only once the team has decided the trade-off by consensus, and the mandatory change itself is not set aside by that decision (scenario "Other work displaced by the change is re-planned only on the team's decision"; Management domain map, Decisions from review, "Who runs a change that every Product Team must make by a fixed date?"; graph relation to Consensus decisions & escalation).
4. The team's plan is never submitted to the Management Team for approval, and the team's progress goes back to Shared services management (scenario "The team's plan is not put to the Management Team for approval"; `mgmt:catalog/contract/mandatory-cross-team-change-coordination`, guarantee 4; cross-domain contract).
5. A change that has not been declared mandatory is not planned as one (scenario "A change that has not been declared is not planned as mandatory"; same Management contract, guarantee 1). Only declared mandatory changes are taken here; any other imposed change (a retired standard, an ending AI model) reaches planning through Roadmap prioritization and Roadmap item handoff, which carries any binding date with it (steward survey, Product Evolution 3).
6. Planning does no work of the change in the product, makes no method or tooling, and changes no TMLU or allocation (`mgmt:catalog/policy/mandatory-cross-team-change-declared-in-shared-services-management`, points 2 and 3; `pt:catalog/contract/work-planning`, guarantee on roadmap and commitments). No scenario.

## Error behaviour

Codes with the prefix `pt` are new with this contract unless marked (exists); the others exist in the named team's `errors.md`.

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| A change is to be planned as mandatory and it has not been declared | `mgmt.not-ready.mandatory-change-not-declared` (exists) | Nothing is planned as mandatory (guarantee 5) | Do not treat it as mandatory; it can still enter the roadmap as ordinary work |
| *Proposed.* Progress is to be reported, or a plan drafted, for a change that is not recorded | `mgmt.not-found.mandatory-change-not-found` (exists) | Nothing is reported or planned | Check which change is meant |
| *Proposed.* The change is to be treated as planned work and its plan has not been approved | `pt.not-ready.work-plan-not-approved` (exists) | The planned work the team already has stands (guarantee 2) | Put the draft forward for the members' approval |
| *Proposed.* The drafted plan is not approved | `pt.declined.work-plan-not-accepted` (exists) | The draft does not stand; planned work is unchanged | Change the draft and propose it again; the fixed date still stands |
| *Proposed.* It matters how the members approve the plan | `pt.undecided.work-plan-approval-by-members` (exists) | Nothing takes effect on an assumption | Stop and raise the open question (open question 3) |
| The plan would displace other planned work and the team has not decided the trade-off | `pt.not-ready.mandatory-change-trade-off-not-decided` | Other planned work is not re-planned (guarantee 3) | Take the trade-off to the team (Trade-off reporting, then Consensus decision-making) |
| The team's consensus is to be used to set aside or not make the declared change | `pt.not-permitted.mandatory-change-not-set-aside-in-team` | The change stays mandatory; only the trade-offs against other work are the team's | Decide the trade-offs; for a later date or an exception, see the next rows |
| The plan is to be submitted to Shared services management for approval | `mgmt.not-permitted.team-plan-approval-for-mandatory-change` (exists) | The plan is neither approved nor declined there (guarantee 4) | Keep the plan in Project management and report progress |
| *Proposed.* Progress is to be reported and what it must hold, how often, or what shows the change done is not set | `pt.undecided.mandatory-change-progress-content` | What is known is reported; nothing is added on an assumption | Stop and raise the open question (open question 1) |
| *Proposed.* The team needs a later date, or the date is to be moved | `mgmt.undecided.fixed-date-choice-and-change` (exists) | The published date stands as published | Stop and raise the open question (open question 2) |
| *Proposed.* The team will miss, or has missed, the fixed date | `mgmt.undecided.missed-fixed-date-handling` (exists) | The team's progress is reported as it is; nothing else is assumed | Report progress; stop and raise the open question (open question 4) |
| *Proposed.* The method or the tooling is needed and no agreed link carries it to the team | `mgmt.undecided.mandatory-change-method-and-tooling-route` (exists) | Nothing is taken over an assumed link | Stop and raise the open question (open question 5) |
| The plan is used to change a TMLU or an allocation, or to match work to a member | `pt.declined.planning-changes-no-roadmap-or-commitment` (exists) | Nothing is changed (guarantee 6) | Take it where it sits (TMLU negotiation or review, Responsibility allocation, Commitment and capacity matching) |

## Rules enforced

- `mgmt:catalog/policy/mandatory-cross-team-change-declared-in-shared-services-management`: guarantees 4, 5 and 6 (points 1 to 4).
- `pt:catalog/invariant/consensus-not-voting`: precondition 3 and guarantee 3.
- Product Team context map, design principle 3 (legal obligations accepted as given) and the context-map design rule against routine approval gates: guarantees 3 and 4. No catalog entry states them.
- Precondition 2 and guarantee 2 rest on the graph's mode and mode reason, which are candidates.

## Related capabilities

Edges to capabilities of `mgmt:journey/obligation-adoption` only. In the graph.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| `pt:capability/mandatory-change-planning` | requires | `mgmt:capability/mandatory-cross-team-change-coordination` | Precondition 1 holds only because that capability declared and published the change with its fixed date (its guarantees 1 and 2; same stage 6) |

No edge to the stage 4 capabilities (Regulatory requirements translation, Standards publication and versioning) or the stage 7 advice (Compliant-path design, Legal constraint explanation): no source ties them to this capability beyond the order of the stages; whether the team's plan waits for Business Support's advice is not recorded.

## Links

- Capability entry: [`../capabilities/mandatory-change-planning.md`](../capabilities/mandatory-change-planning.md)
- Specification: [`../specifications/mandatory-change-planning.feature`](../specifications/mandatory-change-planning.feature)
- Rules: [`mandatory-cross-team-change-declared-in-shared-services-management`](../../../management/knowledge-catalog/policies/mandatory-cross-team-change-declared-in-shared-services-management.md), [`../invariants/consensus-not-voting.md`](../invariants/consensus-not-voting.md)
- Decisions: Management domain map, Decisions from review, "Who runs a change that every Product Team must make by a fixed date?" and "Which Technical Team subdomain supplies the method and tooling for a mandatory change that every team must make by a fixed date?".
- Capability contracts it relies on: [`work-planning.md`](work-planning.md), [`trade-off-reporting.md`](trade-off-reporting.md); Management: [`mandatory-cross-team-change-coordination`](../../../management/knowledge-catalog/contracts/mandatory-cross-team-change-coordination.md).
- Cross-domain contracts it relies on: [`shared-services-management-to-project-management-mandatory-cross-team-changes-and-their-dates`](../../../management/knowledge-catalog/contracts/shared-services-management-to-project-management-mandatory-cross-team-changes-and-their-dates.md) (draft, owned by Shared services management), for the change and its date coming in and the progress going back.

## Open questions

1. What the team's progress consists of, how often it is reported and what shows the change done. The cross-domain contract asks this side to agree it; nothing is recorded to agree it from.
2. Whether the team may ask for a later date or an exception, and where.
3. How the members approve the plan, and what follows when it is not approved (shared with Work planning).
4. What follows when the team will miss the fixed date.
5. How the Technical Team's method and tooling reach the team.
6. Settled: a declared mandatory change is planned directly here; every other imposed change enters through the roadmap, with its binding date carried by Roadmap item handoff (guarantee 5; steward survey, Product Evolution 3).
7. Guarantee 6 has no scenario. No legal point is stated; none has a source in the RAG for this capability.
