---
id: pt:catalog/contract/progress-tracking
status: accepted
steward: pt:role/work-coordinator
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: pt:capability/progress-tracking
graph_nodes: [pt:capability/progress-tracking]
sources:
  - pt:catalog/capability/progress-tracking
  - pt:catalog/specification/progress-tracking
  - pt:catalog/contract/work-planning
  - pt:catalog/contract/commitment-and-capacity-matching
  - pt:catalog/contract/trade-off-reporting
  - pt:catalog/contract/project-management-to-product-engineering-planned-work
  - pt:catalog/invariant/consensus-not-voting
  - pt:catalog/policy/team-keeps-its-own-tmlu-records
  - ontologies/product-team/domain-models/domain-map.md
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/product-team/domain-models/journey-map.md
  - ontologies/product-team/knowledge-graph/graph.yaml
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Management 7)
---

# Progress tracking: capability contract

Promises a Product Team's members that the progress of the team's planned work is gathered and made visible to them without anyone acting on each item, that nothing is recorded on a guess, and that the picture is reviewed afterwards. Promises the team that the progress is available to Trade-off reporting for its consensus decisions, and that tracking itself decides nothing, changes no planned work, match, allocation or TMLU, and carries no content of a TMLU. It sits in **Project management** (Product Team, Management domain). `pt:journey/work-planning-cycle` uses it at stage 4. The grouping of inputs and outputs, and "shown as not known", are *Proposed*; the facts come from the cited sources.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The planned work | The work the team has planned for itself, from an approved work plan | Project management (`pt:capability/work-planning`; its contract, output "The planned work", names Progress tracking) | no (*Proposed* there: it names the work, not a member) | always |
| *Proposed.* The status of planned work | How each piece of planned work stands, gathered from work systems (graph mode reason) | Open: which work systems is not recorded; no context-map row carries status back from Product engineering (open question 1) | yes where it shows which member did the work | always |
| *Proposed.* The matches | Which planned work is matched to which member's commitment (`pt:catalog/contract/commitment-and-capacity-matching`, guarantee 2: "available for planning and tracking the team's work") | Project management (`pt:capability/commitment-and-capacity-matching`), shared model | yes; the team's own record | Open: only where progress is shown by member (open question 3) |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The progress of the planned work | How the team's planned work stands, *Proposed:* with work whose status could not be gathered shown as not known | The team's members; Work coordinator (`pt:role/work-coordinator`); Trade-off reporting, as its input "Progress of the planned work" (`pt:catalog/contract/trade-off-reporting`, Inputs), and through it Consensus decisions & escalation (context map, "progress & trade-offs") | no where it names no member; *Proposed:* whether it names members is Open (open question 3) |
| *Proposed.* The record for the review afterwards | What was gathered and recorded, for the review of its accuracy | Work coordinator (*Proposed*; open question 5) | yes where it shows which member did the work |

## Preconditions

1. The Product Team has planned work from an approved work plan (made true by `pt:capability/work-planning`, guarantee 1; specification, Background).
2. *Proposed.* The status of planned work can be gathered from work systems (graph mode reason; scenario "The progress of the planned work is visible to the team's members"). Open: which work systems, what may be read, and how status reaches Project management from Product engineering (open question 1).

## Guarantees

1. *Proposed.* The progress of the planned work is recorded from the status gathered and is visible to the team's members without anyone acting on each item ("The progress of the planned work is visible to the team's members"; graph description and mode reason).
2. *Proposed.* No status is recorded on a guess: work whose status cannot be gathered is shown as not known ("Status that cannot be gathered is not guessed"; *Proposed* shape).
3. *Proposed.* The picture is reviewed afterwards for accuracy; the progress does not wait for that review ("The members review the picture afterwards"; graph mode reason, "members review the picture afterwards").
4. The progress of the planned work is available to Trade-off reporting when a trade-off touches work under way, and tracking chooses no option ("Progress informs the team's trade-off decision and decides nothing"; context map, "Progress and trade-offs inform collective decisions"; `pt:catalog/invariant/consensus-not-voting`).
5. Tracking changes no planned work, no match, no allocation of responsibilities and no TMLU, and the progress holds nothing of the content of a TMLU ("Tracking changes nothing it tracks"; `pt:catalog/policy/team-keeps-its-own-tmlu-records`, point 4).
6. Status the review afterwards finds wrong is corrected on record, the earlier status stays visible as corrected, and the members are told; a team decision that used it is reopened only by the team's consensus, never by the correction itself ("Status found wrong at the review is corrected on record"; steward survey, Management 7).

## Error behaviour

Codes with the prefix `pt` are defined in the Product Team's [`errors.md`](errors.md). `pt.not-found.planned-work-not-found` and `pt.not-permitted.tmlu-content-stays-in-team` exist there; the other five are new with this contract and are proposed in the run's notes.

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| Progress is to be tracked and the team has no planned work | `pt.not-found.planned-work-not-found` (exists) | Nothing is recorded as progress | Have a plan drafted and approved (Work planning) |
| *Proposed.* The status of planned work cannot be read from the work systems | `pt.provider-unavailable.work-status-not-readable` | No status is recorded on a guess; the work is shown as not known (guarantee 2) | Try again; the gap is seen at the review afterwards |
| *Proposed.* Status is to be gathered from a work system, or from Product engineering, or about a member's work, and no source says which work systems, what may be read or which link carries it | `pt.undecided.work-systems-for-tracking-not-defined` | Open; nothing is gathered from that system | Stop and raise the open question (open question 1) |
| *Proposed.* Progress is to be shown naming who carries or delivered which work, and no rule says who may see it | `pt.undecided.member-progress-visibility-not-defined` | Open; the progress is shown without naming members | Stop and raise the open question (open question 3) |
| A decision that used status later found wrong is to be reopened by the correction alone | `pt.not-ready.no-consensus-decision-to-record` | The decision stands until the team reaches consensus to reopen it (guarantee 6) | Take the reopening to the team's consensus decision (steward survey, Management 7) |
| Tracking is asked to choose an option in a trade-off, to decide something about a member, or to change the planned work, a match, an allocation or a TMLU | `pt.declined.outside-progress-tracking` | Nothing of these changes (guarantees 4 and 5) | Trade-off reporting and Consensus decision-making for trade-offs; Work planning for planned work; Commitment and capacity matching for matches; Responsibility allocation for responsibilities; TMLU negotiation or TMLU review for commitments |
| The content of a member's TMLU is asked for through tracking, or is to be put into the progress | `pt.not-permitted.tmlu-content-stays-in-team` (exists) | Nothing of the content is given (guarantee 5) | Ask for a fact about it only; the content is handled in TMLU negotiation, TMLU review and TMLU record keeping |

The earlier row for `pt.undecided.tracked-status-found-wrong-at-review` was removed by the steward survey decision Management 7 (7 December 2026): wrong status is corrected on record, the members are told, and a decision is reopened only by consensus.

## Rules enforced

- `pt:catalog/invariant/consensus-not-voting`: guarantee 4 and the declined row.
- `pt:catalog/policy/team-keeps-its-own-tmlu-records`: guarantee 5 and the not-permitted row.
- "The team manages its own projects; there is no project manager role above it" (domain map, Project management); no catalog rule entry. Shows as the capability as a whole.
- Legal holds and the retention schedule reach the records each team keeps itself (domain map, Decisions from review); no catalog entry linked. Would show as how long the progress is kept (open question 6).

Guarantees 1 to 3 rest on the graph's mode and mode reason, which are candidates.

## Related capabilities

Edges to capabilities of `pt:journey/work-planning-cycle` only.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| `pt:capability/progress-tracking` | requires | `pt:capability/work-planning` | Precondition 1: the planned work tracked is Work planning's output, which names Progress tracking as a receiver (`pt:catalog/contract/work-planning`, guarantee 1 and Outputs) |
| `pt:capability/commitment-and-capacity-matching` | precedes | `pt:capability/progress-tracking` | Stage 3 before stage 4; the matches are "available for planning and tracking the team's work" (its guarantee 2). Not `requires`: no source says tracking cannot run without matches (open question 3) |
| `pt:capability/progress-tracking` | precedes | `pt:capability/trade-off-reporting` | Stage 4 before stage 5; Trade-off reporting takes "Progress of the planned work" from this capability "when the trade-off touches work under way" (its Inputs). Not `requires`: it is needed only for such trade-offs |

No edge to `pt:capability/responsibility-allocation` (stage 3): no source relates tracking to the allocation. No edge to `pt:capability/consensus-decision-making` or `pt:capability/budget-tracking-and-variance` (stage 5) beyond the order of the stages: progress reaches the team's decision through Trade-off reporting, and no context-map row links Project management with Team budget & P&L. No edge to `pt:capability/roadmap-item-handoff` (stage 1): it reaches tracking through Work planning.

## Links

- Capability entry: [`../capabilities/progress-tracking.md`](../capabilities/progress-tracking.md)
- Specification: [`../specifications/progress-tracking.feature`](../specifications/progress-tracking.feature)
- Rules: [`consensus-not-voting`](../invariants/consensus-not-voting.md); [`team-keeps-its-own-tmlu-records`](../policies/team-keeps-its-own-tmlu-records.md)
- Decisions: Product Team domain map, Management domain row "Project management"; Decisions from review, "How far do legal holds and the retention schedule reach?".
- Capability contracts it follows or hands to: [`work-planning.md`](work-planning.md), [`commitment-and-capacity-matching.md`](commitment-and-capacity-matching.md), [`trade-off-reporting.md`](trade-off-reporting.md).
- Cross-domain contracts it relies on: none. The row "progress & trade-offs" runs inside the Management domain, where a model may be shared. The row "planned work" ([`project-management-to-product-engineering-planned-work.md`](project-management-to-product-engineering-planned-work.md)) carries nothing back to Project management (its open question 1).

## Open questions

1. From which work systems status may be gathered, what an AI agent may read there about a member's work, and which link carries status from Product engineering to Project management (none in the context map). Needs agreement from `pt-product-development`.
2. What "coordinating it across members" covers beyond making progress visible.
3. Whether the progress the members see names who carries or delivered which work, and so whether the matches are an input.
4. Settled; no longer open: status found wrong at the review is corrected on record, the members are told, and a decision that used it is reopened only by consensus (guarantee 6; steward survey, Management 7).
5. Who reviews afterwards: the mode reason says "members"; the Work coordinator is the candidate owner.
6. Where the progress is recorded, and for how long.
7. Whether any law on monitoring employees' work applies to gathering status (US federal and the states involved, not listed; Canada by province). The RAG holds no source.
