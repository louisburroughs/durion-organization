---
id: bss:catalog/contract/team-process-improvement
status: accepted
steward: bss:role/bss-work-coordinator
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: bss:capability/team-process-improvement
graph_nodes: [bss:capability/team-process-improvement]
sources:
  - bss:catalog/capability/team-process-improvement
  - bss:catalog/specification/team-process-improvement
  - bss:catalog/contract/consensus-decision-making
  - bss:catalog/contract/team-work-planning
  - pt:catalog/invariant/consensus-not-voting
  - bss:catalog/policy/usage-is-not-a-basis-for-charging
  - ontologies/business-support/domain-models/domain-map.md
  - ontologies/business-support/domain-models/context-map.md
  - ontologies/management/domain-models/journey-map.md
  - ontologies/business-support/knowledge-graph/graph.yaml
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Team Management 4)
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Team Management 14)
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Coaching & Advice 9)
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Coaching & Advice 10)
---

# Team process improvement: capability contract

Promises the Business Support Team that a change to how it works is made only when the team has adopted it by consensus, that measurements and proposals change nothing on their own, and that a process change alters no service agreement and no published service level. It sits in **Project management** (Business Support Team, Team Management). In `mgmt:journey/service-performance-review` it is used at stage 4. The grouping of inputs and outputs is *Proposed*; the facts come from the cited sources.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| Figures on the team's services | Usage, demand, service-level performance and satisfaction figures that show where a process needs improving | Service usage & demand reporting (graph edge; `bss:capability/team-usage-reporting`, `bss:capability/service-level-performance-reporting`, `bss:capability/service-satisfaction-measurement`). No context-map row (open question 1) | no | when a proposal starts from them |
| Delivery figures | How the team's own work progressed against its plan | Project management (`bss:capability/progress-tracking`; `bss:journey/team-process-improvement`, trigger) | Open (open question 4) | when a proposal starts from them |
| The result of a service performance review | Gaps between how a Business Support service performed and its agreement and published service levels, and the improvements the review points to | Shared services management, Management Team (`mgmt:capability/service-performance-review`; journey stage 3). No context-map row (open question 1) | no | in `mgmt:journey/service-performance-review`, stage 4 |
| An improvement brought back from a walk | A process improvement another team showed at a kaizen and gemba walk | Project management (`bss:capability/cross-team-improvement-sharing`) | no | when the proposal starts from a walk |
| The team's decision on the proposed change | That the team adopted the change by consensus, or reached no decision | Consensus decisions & escalation (`bss:capability/consensus-decision-making`, output "A decision of the team" or "No decision") | no | always, before a change is recorded as adopted |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| A proposed process change | A change to one of the team's own processes, with the figures it rests on, as a matter for the team to decide | Consensus decisions & escalation (Business Support consensus steward) | no |
| The adopted process change | A process change the team adopted, and the work needed to carry it out | Project management (Team work planning; Business Support work coordinator) | no |
| The team's process changes | The changes the team adopted and whether each has been carried out. For a walk, the process only: no coaching content, and nothing that identifies a member unless that member agrees (steward survey, Team Management 14) | Project management (Cross-team improvement sharing, to show at a walk); the team's members | no |
| *Proposed.* The state of improvement actions for the next review | Which improvements from a review the team took up, and whether they are carried out | Open: Shared services management, Management Team (journey stage 6); no context-map row (open question 1) | no |

## Preconditions

1. To propose a change: figures that show how the team's process performs, a review result or an improvement brought back from a walk are at hand ("A process change the team adopts by consensus is carried out", Given; `bss:journey/team-process-improvement`, trigger and stage 1; made true by the reporting capabilities of Service usage & demand reporting, by `mgmt:capability/service-performance-review` or by `bss:capability/cross-team-improvement-sharing`).
2. To record a change as the team's: the team has adopted it by consensus (same scenario, When; made true in `bss:capability/consensus-decision-making`, its guarantee 1).

## Guarantees

1. A process change is the team's, and is carried out, only when the team has adopted it by consensus; the work to carry it out is passed to Team work planning ("A process change the team adopts by consensus is carried out"; graph description; `bss:journey/team-process-improvement`, stages 2 and 3).
2. A measurement, a proposal or a draft made with AI help changes nothing; neither one member's say nor an AI agent's output adopts a change, and no vote or tie-breaker settles it ("A proposed change changes nothing until the team adopts it"; graph mode reason; `pt:catalog/invariant/consensus-not-voting`).
3. A process change alters no service agreement and no published service level; those stay with Service agreement management (Management Team) and Service level definition (Service catalog & service levels) ("A process change alters no service agreement and no published service level"; domain maps).
4. A carried-out process change is available for the team to show at a kaizen and gemba walk ("A carried-out process change is available to share at a kaizen and gemba walk"; domain map, Decisions from review; `bss:journey/kaizen-gemba-walk`, stage 1).
5. No central quality function decides or approves the team's process changes (domain map, Decisions from review, "There is no central quality function"; no scenario).
6. An improvement action agreed with the Management Team in a service performance review is put to the team as a proposal and is carried out only once the team has adopted it by consensus ("An improvement action agreed in a service performance review is a proposal to the team"; steward survey, Team Management 4).
7. What is made available to show at a walk is the process only: no coaching or conflict-coaching content, and nothing that identifies a member unless that member agrees ("A walk shows only the process"; steward survey, Team Management 14).
8. A change reaches a walk only when the team offers it through Cross-team improvement sharing, saying it is in use ("in use" is part of the offer, not a separate record); a walk is optional and nothing here waits on one ("Only a change the team offers as in use reaches a walk"; steward survey, Coaching & Advice 9 and 10).

## Error behaviour

All codes below are new with this contract, except where marked (exists).

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| A change is to be proposed and no figures, review result or improvement from a walk are at hand | `bss.not-ready.own-process-measures-not-available` | No change is proposed | Have the figures reported, then start again |
| A change is to be recorded as the team's and the team has not yet decided on it | `bss.not-ready.own-process-change-not-adopted` | Nothing is recorded; the way of working stays as it is (guarantee 2) | Put the proposal to the team's consensus decision |
| The team has not reached consensus on the change | `bss.declined.own-consensus-not-reached` (exists) | The change is not the team's and is not carried out (guarantee 1) | Keep working on it, or take an unresolved issue to the Management Team, as that code says |
| A change is to be put into effect on one member's say or an AI agent's output | `bss.declined.own-process-change-not-adopted-by-team` | Nothing changes (guarantee 2) | Put the proposal to the team's consensus decision |
| A vote or tie-breaker is proposed to settle the change | `bss.declined.own-vote-or-tie-breaker` (exists) | The change is not decided | Return to seeking consensus |
| A process change is asked to change a service agreement or a published service level | `bss.declined.own-process-change-alters-no-service-level` | The agreement and the service level stand (guarantee 3) | Take the service level to Service level definition and the agreement to Service agreement management |
| *Proposed.* The team's process changes are asked for and none is recorded | `bss.not-found.own-process-change-not-found` | Nothing changes | Propose a change, or ask again after the team has adopted one |
| An improvement action agreed with the Management Team in a service performance review is to be carried out without the team's own consensus | `bss.declined.own-process-change-not-adopted-by-team` (exists) | Nothing is carried out (guarantee 6) | Put the action to the team's consensus decision as a proposed change |
| *Proposed.* A review result is to come in from Shared services management, or the state of improvement actions is to go back to it | `bss.undecided.own-service-review-handover` | Open; nothing crosses on an assumed message | Stop and raise the open question (open question 1) |
| *Proposed.* A process measure would show which member did which work | `bss.undecided.own-process-measure-names-member` | Open; no measure naming a member is read | Stop and raise the open question (open question 4) |

## Rules enforced

- `pt:catalog/invariant/consensus-not-voting`: a change is adopted by consensus only (precondition 2, guarantees 1, 2 and 6, the vote code).

Guarantee 6 rests on the steward survey, Team Management 4, and guarantee 7 on Team Management 14; no catalog entry states either.
- `bss:catalog/policy/usage-is-not-a-basis-for-charging`: the usage figures read here are never used to charge a team (input "Figures on the team's services").

Guarantee 5 rests on the domain maps' Decisions from review, not on a catalog entry (entry, open question 6).

## Related capabilities

Edges to capabilities of `mgmt:journey/service-performance-review` only.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| `mgmt:capability/service-performance-review` | precedes | `bss:capability/team-process-improvement` | Stage 3 before stage 4: the review's result is one starting point for a proposal. Not `requires`: a proposal may start from figures or a walk instead (precondition 1) |
| `bss:capability/service-level-performance-reporting` | precedes | `bss:capability/team-process-improvement` | Stage 1 before stage 4; one source of figures (precondition 1) |
| `bss:capability/service-satisfaction-measurement` | precedes | `bss:capability/team-process-improvement` | Stage 2 before stage 4; one source of figures (precondition 1) |
| `bss:capability/team-process-improvement` | triggers | `bss:capability/team-work-planning` | An adopted change passes its work to Team work planning (guarantee 1); the work-planning entry names a process change and this journey's stage 4 among its starts |
| `bss:capability/team-process-improvement` | parallel_with | `tech:capability/team-process-improvement` | Same stage; each team improves its own processes (domain maps, Decisions from review) |
| `bss:capability/team-process-improvement` | parallel_with | `mgmt:capability/service-agreement-management` | Same stage; a change to the agreement is made there, not here (guarantee 3) |

Outside this journey: `bss:capability/team-process-improvement` requires `bss:capability/consensus-decision-making` (precondition 2); not reported as an edge here, because the consensus capability is not used in this journey (entry, open question 3). The graph holds no such edge (only a `relates_to` edge to the subdomain Consensus decisions & escalation); whether to add a `requires` edge is open.

## Links

- Capability entry: [`../capabilities/team-process-improvement.md`](../capabilities/team-process-improvement.md)
- Specification: [`../specifications/team-process-improvement.feature`](../specifications/team-process-improvement.feature)
- Rules: [`consensus-not-voting`](../../../product-team/knowledge-catalog/invariants/consensus-not-voting.md), [`usage-is-not-a-basis-for-charging`](../policies/usage-is-not-a-basis-for-charging.md)
- Decisions: Business Support domain map, Decisions from review, "Who measures and improves the company's own processes, and is there a company-wide quality system?" and "Who organizes the kaizen and gemba walks"; "How does Business Support run itself?".
- Capability contracts it follows or feeds: [`consensus-decision-making.md`](consensus-decision-making.md), [`team-work-planning.md`](team-work-planning.md).
- Cross-domain contracts it relies on: none exists, and none was written. No context-map row links Project management with Service usage & demand reporting or with the Management Team's Shared services management.

## Open questions

1. No context-map row carries figures from Service usage & demand reporting to Project management, a review result from Shared services management to Project management, or the state of improvement actions back.
2. Settled; no longer open: an improvement action agreed at stage 4 of the service performance review does not bind the team without its own consensus (guarantee 6; steward survey, Team Management 4).
3. Stage 4 of the journey uses no consensus capability, though adoption is the team's consensus (steward survey, Team Management 4); listed for the graph.
4. Whether process measures, including delivery figures, may show an individual member's work.
5. How often the team measures its processes.
6. Guarantee 5 has no scenario and rests on no catalog entry.
