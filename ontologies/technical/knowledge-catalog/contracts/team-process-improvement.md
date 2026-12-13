---
id: tech:catalog/contract/team-process-improvement
status: draft
steward: TBD
version: 0.1.0
supersedes:
contract_kind: capability
capability: tech:capability/team-process-improvement
graph_nodes: [tech:capability/team-process-improvement]
sources:
  - tech:catalog/capability/team-process-improvement
  - tech:catalog/specification/team-process-improvement
  - tech:catalog/capability/consensus-decision-making
  - tech:catalog/contract/team-decision-record-keeping
  - tech:catalog/contract/team-work-planning
  - tech:catalog/contract/progress-tracking
  - mgmt:catalog/capability/common-consensus-decision-making
  - pt:catalog/invariant/consensus-not-voting
  - bss:catalog/policy/retention-schedule-and-legal-holds-reach-everything
  - ontologies/technical/domain-models/domain-map.md
  - ontologies/technical/domain-models/context-map.md
  - ontologies/technical/domain-models/journey-map.md
  - ontologies/technical/knowledge-graph/graph.yaml
  - ontologies/management/domain-models/journey-map.md
  - ontologies/management/domain-models/context-map.md
  - ontologies/technical/domain-models/decisions-steward-survey.md (Team Management 6)
  - ontologies/technical/domain-models/decisions-steward-survey.md (Team Management 13)
---

# Team process improvement: capability contract

Promises the Technical Team's members that what shows how the team could work better (a measurement, a recurring problem, a lesson from another team's walk, or a finding of a shared-service performance review) is turned into a proposed change, that a change to how the team works stands only when the team has agreed it by consensus, and that an agreed change is passed on to be recorded, put into practice and shared. It sits in **Project management** (Technical Team, Team Management domain). Written for `mgmt:journey/service-performance-review`, stage 4; the uses in `tech:journey/team-process-improvement` (stages 1 and 2) and the other journeys listed in the entry are covered because the same capability carries them. The grouping of inputs and outputs is *Proposed*; the facts come from the cited sources.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| Measurements of how the team works | How the team's own processes perform; what is measured is Open (open question 3) | Project management (*Proposed:* from Progress tracking's output, `tech:journey/team-process-improvement` stage 1) | Open: whether a measure concerns a member (open question 4) | when the change starts from measurement |
| A recurring problem or a lesson from another team's walk | What prompted a look at how the team works (home journey trigger) | The team's members; Cross-team improvement sharing for a lesson | no | when the change starts from it |
| A finding of a shared-service performance review that concerns a Technical Team service | What the review against the agreement found (`mgmt:journey/service-performance-review`, stage 3) | Shared services management (`mgmt:capability/service-performance-review`); no context-map row (open question 2) | no | in `mgmt:journey/service-performance-review`, stage 4 |
| The team's consensus on a proposed change | That the team agreed the change, or did not | Consensus decisions & escalation (`tech:capability/consensus-decision-making`) | no | to record a change as agreed |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| A proposed process change | A change to how the team works, with what prompted it; may be drafted by an AI agent; changes nothing | The members; Work coordinator; Consensus facilitator for the team's agreement | no |
| The agreed process change | The change the team agreed by consensus | Consensus decisions & escalation (Team decision record keeping, to record it); Project management (Team work planning, to put it into practice; Cross-team improvement sharing, to share it) | no |
| The improvements the team agreed after a review | What the team agreed in response to a review finding, for "Follow-up at the next review" (stage 6) | Open: no context-map row to Shared services management (open question 2) | no |

## Preconditions

1. Something prompts the change: a measurement, a recurring problem, a lesson from another team's walk, or a finding of a shared-service performance review concerning a Technical Team service (home journey trigger; `mgmt:journey/service-performance-review` stage 3 before stage 4; specification, scenario 1 "Given").
2. To record a change as agreed: the team has agreed it by consensus; an AI draft, a measurement or one person's view is not that agreement (`tech:catalog/capability/consensus-decision-making`; `pt:catalog/invariant/consensus-not-voting`; scenarios "A change to how the team works stands only when the team has agreed it" and "A measurement or an AI draft is not an agreed change").
3. The change concerns the Technical Team's own working processes ("Each team improves its own processes", Technical domain map; scenario "Only the Technical Team's own processes are improved here").
4. To measure: measures for the team's own processes are defined. Open: none is (home journey gap; open question 3).

## Guarantees

1. A measurement, or a change an AI agent drafted, is put to the members only as a proposal and changes nothing in how the team works ("A measurement or an AI draft is not an agreed change"; graph mode reason).
2. A change to how the team works stands only once the team has agreed it by consensus, with the Consensus facilitator facilitating; until then how the team works is unchanged ("A change to how the team works stands only when the team has agreed it"; graph relation to Consensus decisions & escalation and contributing role).
3. An agreed change is passed to Team decision record keeping to be recorded and to Team work planning to be put into practice; this capability changes no work plan itself ("An agreed change is recorded and put into practice through the team's own planning"; home journey stage 3).
4. An agreed change is made available to Cross-team improvement sharing; this capability runs no kaizen or gemba walk ("An agreed change is made available for sharing with the other teams"; Technical domain map, Decisions from review on the walks).
5. It never changes another team's processes, a service agreement or a published service level ("Only the Technical Team's own processes are improved here"; Technical and Management domain maps, "Each team improves its own processes"; Management domain map, Shared services management).
6. A lesson brought back from a kaizen or gemba walk comes here first; this capability puts any change it leads to to the team's consensus ("A lesson from another team's walk comes here first"; Team Management 13).
7. In `mgmt:journey/service-performance-review`, stage 4, this capability is kept alongside Team work planning, and it stops on the undecided measure (`tech.undecided.process-measures-not-defined`) until measures for the team's processes are defined (Team Management 6; precondition 4).

## Error behaviour

Codes with the prefix `tech` are in the Technical Team's [`errors.md`](errors.md). `tech.not-ready.no-consensus-decision-to-record` exists; the other six are new with this contract.

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| A change is to be proposed and nothing prompts it (no measurement, problem, lesson or review finding is given) | `tech.not-ready.nothing-to-improve-from` | Nothing is proposed | Give what prompted the look at how the team works, then start again |
| A change is to be recorded as agreed and the team has not reached consensus on it | `tech.not-ready.no-consensus-decision-to-record` | Nothing is recorded as agreed; how the team works is unchanged (guarantee 2) | Take the proposed change to the team's consensus decision (Consensus decision-making) |
| The team's processes are to be measured and no measures for them are defined | `tech.undecided.process-measures-not-defined` | Nothing is measured on an assumed measure | Stop and raise the open question (open question 3) |
| A review finding is to be taken in, or the improvements agreed are to go back for follow-up, and no context-map row carries them between Shared services management and Project management | `tech.undecided.service-review-handover-not-defined` | Nothing is sent or taken in on an assumed route | Stop and raise the open question (open question 2) |
| An improvement action agreed with the Management Team in a service performance review is to bind the team without its own consensus | `tech.undecided.service-review-improvement-binding-not-defined` | Nothing is recorded as an agreed change on the review's say alone | Stop and raise the open question (open question 1) |
| An agreed change is to be passed on or read and none is recorded | `tech.not-found.process-change-not-found` | Nothing is passed on | Check which change is meant, or take it to the team's agreement first |
| The capability is asked to change another team's processes, a service agreement, a published service level or the work plan, to record a decision itself, or to run a walk | `tech.declined.outside-team-process-improvement` | Nothing of these changes (guarantees 3, 4 and 5) | The team that owns the process; Shared services management for the agreement; where the service level is defined; Team work planning; Team decision record keeping; Cross-team improvement sharing |

## Rules enforced

No policy or invariant in the Technical Team's catalog governs this capability.

- "Each team improves its own processes" (Technical and Management domain maps, Decisions from review); no catalog rule entry. Shows as precondition 3 and guarantee 5.
- `mgmt:catalog/capability/common-consensus-decision-making` and `pt:catalog/invariant/consensus-not-voting`: precondition 2 and guarantee 2.
- `bss:catalog/policy/retention-schedule-and-legal-holds-reach-everything`: reaches the measurements and agreed changes the team keeps; no period is set (entry, open question 8).

Guarantees 1 and 2 rest on the graph's mode, mode reason and relations, which are candidates.

## Related capabilities

Edges to capabilities of `mgmt:journey/service-performance-review` only.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| `mgmt:capability/service-performance-review` | precedes | `tech:capability/team-process-improvement` | Stage 3 before stage 4. Order only: no context-map row carries the review's finding to the team, and whether it binds is undecided |
| `tech:capability/team-process-improvement` | parallel_with | `bss:capability/team-process-improvement` | Both at stage 4; each team improves its own processes (Technical and Management domain maps) |
| `tech:capability/team-process-improvement` | precedes (proposal, not decided) | `mgmt:capability/service-performance-review` | Stage 4 before stage 6, "Follow-up at the next review". Order only: how the improvements reach the follow-up is open |

Not reported: an edge to `mgmt:capability/service-agreement-management` (stage 4): no source says the team's improvement rests on or changes the agreement. Edges to Consensus decision-making, Team decision record keeping, Team work planning and Cross-team improvement sharing belong to `tech:journey/team-process-improvement`, which was not taken through this run.

## Links

- Capability entry: [`../capabilities/team-process-improvement.md`](../capabilities/team-process-improvement.md)
- Specification: [`../specifications/team-process-improvement.feature`](../specifications/team-process-improvement.feature)
- Rules: [Consensus decision-making (common)](../../../management/knowledge-catalog/capabilities/common-consensus-decision-making.md); [Consensus, never voting](../../../product-team/knowledge-catalog/invariants/consensus-not-voting.md); [Retention schedule and legal holds](../../../business-support/knowledge-catalog/policies/retention-schedule-and-legal-holds-reach-everything.md)
- Decisions: Technical domain map, Decisions from review: "Who measures and improves the company's own processes, and is there a company-wide quality system?"; "Who organizes the kaizen and gemba walks through which teams share process improvements?"; "How does the Technical Team run itself?".
- Capability contracts it hands to: [`team-decision-record-keeping.md`](team-decision-record-keeping.md), [`team-work-planning.md`](team-work-planning.md).
- Cross-domain contracts it relies on: none exists, and none was written. No context-map row links Shared services management with the Technical Team's Project management (open question 2).

## Open questions

1. Whether an improvement action agreed with the Management Team in a service performance review binds the Technical Team, or is input to the team's own consensus.
2. No context-map row carries a review's finding to Project management, or the agreed improvements back for follow-up.
3. What the team's processes are measured by (no measures defined), and whether Technical Team services are measured for the review at all (journey stage 2 gap).
4. Whether a measure may concern an individual member, and what an AI agent may read to measure.
5. Whether "no change needed" is a recorded outcome.
6. Where the measurements and agreed changes are kept, and for how long.
