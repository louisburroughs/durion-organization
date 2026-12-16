---
id: mgmt:catalog/contract/progress-tracking
status: accepted
steward: mgmt:role/management-work-coordinator
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: mgmt:capability/progress-tracking
graph_nodes: [mgmt:capability/progress-tracking]
sources:
  - mgmt:catalog/capability/progress-tracking
  - mgmt:catalog/specification/progress-tracking
  - mgmt:catalog/contract/team-work-planning
  - ontologies/management/domain-models/domain-map.md
  - ontologies/management/domain-models/context-map.md
  - ontologies/management/domain-models/journey-map.md
  - ontologies/management/knowledge-graph/graph.yaml
---

# Progress tracking: capability contract

Promises the Management Team that the progress of its planned work against its approved work plan is gathered and made visible without anyone acting on each item, that the members review the result afterwards, and that tracking changes no plan and no decision. In `mgmt:journey/mgmt-own-deadlock` it shows whether the work that carries out the recorded outcome of a deadlock has been done. It sits in **Project management** (Management Team, Team Management). The grouping of inputs and outputs is *Proposed*; the facts come from the cited sources.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The team's current work plan | Which work the team plans, when, and which member is planned to do it | Project management (`mgmt:capability/team-work-planning`, its contract's output "The team's current work plan") | yes; held in Project management | always |
| *Proposed.* The status of planned work items | How each planned work item stands | Open: no source says where status is gathered from (open question 1) | yes where it shows which member did the work | always |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The progress of the team's work | How the planned work stands against the plan, including whether the work that carries an outcome out is done | The team's members; Management Team work coordinator, for replanning (`mgmt:journey/mgmt-work-planning-cycle`, stage 5), same subdomain | Open: whether it names members (open question 4) |
| *Proposed.* The record for the review afterwards | What was gathered and recorded, for the members' review of its accuracy | Management Team work coordinator (*Proposed*; open question 2) | yes where it shows which member did the work |

## Preconditions

1. The Management Team has a current, approved work plan (specification, Background; made true by `mgmt:capability/team-work-planning`, its contract's guarantee 1: "progress can be tracked against it").
2. *Proposed.* The status of planned work items can be gathered ("Progress of the work that carries an outcome out is visible without action per item", When; graph mode reason). Open: from where (open question 1).

## Guarantees

1. *Proposed.* The progress of the team's planned work against the plan is recorded from the status gathered and is visible to the members and the work coordinator without anyone acting on each item ("Progress of the work that carries an outcome out is visible without action per item"; graph description and mode reason).
2. For the work that carries out the recorded outcome of a deadlock, the progress shows whether the outcome has been carried out (same scenario; `mgmt:journey/mgmt-own-deadlock`, stage 6 and outcome).
3. *Proposed.* The members review the result after it is recorded; the progress does not wait for the review ("The tracked result is reviewed after it is recorded"; graph mode reason, "members review the result"). The reviewing role is *Proposed*.
4. Tracking changes no plan and no decision of the team; replanning is done in Team work planning ("Tracking replans nothing"; `mgmt:journey/mgmt-work-planning-cycle`, stage 5).

## Error behaviour

All codes below are new with this contract or with the Team work planning contract, which is written in the same run.

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| Progress is to be tracked and the team has no current work plan | `mgmt.not-found.team-work-plan-not-found` | Nothing is recorded as progress | Have a plan drafted and approved (Team work planning) |
| *Proposed.* The status of a planned work item cannot be read where it is gathered | `mgmt.provider-unavailable.team-work-status-not-readable` | No status is recorded for the item | Try again; the result is reviewed afterwards |
| *Proposed.* Status is to be gathered from a source, or about a member's work, and no source says where it may be gathered or what may be read | `mgmt.undecided.team-work-status-sources-not-defined` | Open; nothing is gathered from that source | Stop and raise the open question (open question 1) |
| *Proposed.* It matters how or how often the members review the tracked result | `mgmt.undecided.team-progress-review-not-defined` | Open; recorded progress stays visible | Stop and raise the open question (open question 2) |
| *Proposed.* Slipped work is to be identified or passed on to replanning, and no rule says what counts as slipping or whether tracking passes it on | `mgmt.undecided.team-work-slippage-not-defined` | Open; the progress is shown and nothing is passed on by tracking | Stop and raise the open question (open question 3) |
| *Proposed.* Progress is to be shown naming who carries or did which work, and no rule says who may see it | `mgmt.undecided.member-progress-visibility-not-defined` | Open; the progress is shown without naming members | Stop and raise the open question (open question 4) |
| Tracking is asked to change the plan or a decision of the team | `mgmt.declined.outside-team-progress-tracking` | Nothing changes (guarantee 4) | Team work planning for the plan; Consensus decision-making for a decision |

## Rules enforced

No policy or invariant in a catalog governs this capability. Guarantees 1 and 3 rest on the graph's mode and mode reason, which are candidates. Guarantee 2 rests on the journey's stage 6 and outcome; guarantee 4 on the planning cycle's stage 5.

## Related capabilities

Edges to capabilities of `mgmt:journey/mgmt-own-deadlock` only.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| Progress tracking | requires | Team work planning (`mgmt:capability/team-work-planning`) | Precondition 1: there is an approved plan to track against only because planning made it the current plan (its contract, guarantee 1). Both in stage 6 |

No edge from tracking to planning: the pair already has `requires` the other way, and no source says tracking triggers replanning (open question 3).

## Links

- Capability entry: [`../capabilities/progress-tracking.md`](../capabilities/progress-tracking.md)
- Specification: [`../specifications/progress-tracking.feature`](../specifications/progress-tracking.feature)
- Rules: none in a catalog.
- Decisions: Management domain map, Decisions from review, "How are the Management Team's own deadlocks resolved?" (the journey that uses it here).
- Capability contracts it follows or feeds: [`team-work-planning.md`](team-work-planning.md).
- The same capability in another team: [Progress tracking](../../../business-support/knowledge-catalog/contracts/progress-tracking.md) (Business Support Team).
- Cross-domain contracts it relies on: none; everything it takes and hands over stays inside the Team Management domain, which may share a model.

## Open questions

1. Where status is gathered from, and what an AI agent may read there about a member's work.
2. How and how often the members review the tracked result; whether by consensus or through the accountable role. The reviewing role is *Proposed*.
3. What counts as slipping, and whether tracking passes it to replanning or only shows it.
4. Whether the progress the members see names who carries or did which work, and who may see a member's progress.
5. Whether the CEO or the CTO who decided a deadlocked matter is told that the outcome has been carried out.
6. Whether any law on monitoring employees' work applies (United States: federal and the states involved, not listed; Canada: by province). The RAG holds no source.
7. Where the progress is recorded, and for how long.
