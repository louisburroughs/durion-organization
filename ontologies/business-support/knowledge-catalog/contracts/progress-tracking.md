---
id: bss:catalog/contract/progress-tracking
status: accepted
steward: bss:role/bss-work-coordinator
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: bss:capability/progress-tracking
graph_nodes: [bss:capability/progress-tracking]
sources:
  - bss:catalog/capability/progress-tracking
  - bss:catalog/specification/progress-tracking
  - bss:catalog/contract/team-work-planning
  - bss:catalog/contract/work-to-commitment-matching
  - bss:catalog/contract/tmlu-review
  - bss:catalog/contract/team-risk-reporting
  - bss:catalog/policy/business-support-team-keeps-its-own-tmlu-records
  - ontologies/business-support/domain-models/domain-map.md
  - ontologies/business-support/domain-models/context-map.md
  - ontologies/business-support/domain-models/journey-map.md
  - ontologies/business-support/knowledge-graph/graph.yaml
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Team Management 7)
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Team Management 8)
---

# Progress tracking: capability contract

Promises the Business Support Team that the progress of its work items against its approved work plan is gathered and made visible without anyone acting on each item, that nothing is recorded on a guess, and that the outcome is reviewed afterwards. Promises a member that evidence of delivered work given to a TMLU review rests on the work matched to the member, never on the content of the member's TMLU, and that tracking changes nothing it shows. It sits in **Project management** (Business Support Team, Team Management). In `bss:journey/team-work-planning-cycle` it is used at stage 4. The grouping of inputs and outputs, and "shown as not known", are *Proposed*; the facts come from the cited sources.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The team's current work plan | Which work the team plans, and which member is planned to do it | Project management (`bss:capability/team-work-planning`, its contract's output "The team's current work plan") | yes; held in Project management | always |
| *Proposed.* The status of planned work items | How each planned work item stands | Open: no source says where status is gathered from (open question 1) | yes where it shows which member did the work | always |
| The matched work | Which planned work is matched to which member, who accepted it | Project management (`bss:capability/work-to-commitment-matching`, its contract's output "The matched work") | yes | for evidence about a member |
| The request for evidence of delivered work | That evidence of a member's delivered work is wanted for a TMLU review | Responsibilities & TMLUs (`bss:catalog/contract/tmlu-review`, input "Evidence of work delivered against the commitments"; Business Support TMLU record keeper), same domain | yes: it shows a named member's commitments are under review | when a TMLU review asks |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The progress of the team's work | How the team's planned work items stand against the plan, *Proposed:* with those whose status could not be gathered shown as not known | The team's members; Business Support work coordinator, for replanning (`bss:journey/team-work-planning-cycle`, stage 5). Also read as plan data by Team risk reporting (`bss:catalog/contract/team-risk-reporting`, input "Plan data") | *Proposed:* no where it names no member; whether it names members is Open (open question 4) |
| Evidence of delivered work | *Proposed:* The progress of the work matched to one member; never the content of the member's TMLU | Business Support TMLU record keeper, for TMLU review (Responsibilities & TMLUs; steward survey, Team Management 8) | yes; the team's own record |
| *Proposed.* The record for the review afterwards | What was gathered and recorded, for the review of its accuracy | Business Support work coordinator (*Proposed*; open question 2) | yes where it shows which member did the work |

## Preconditions

1. The Business Support Team has a current, approved work plan (specification, Background; made true by `bss:capability/team-work-planning`, its contract's guarantee 1: "progress can be tracked against it").
2. *Proposed.* For evidence of delivered work: the person is a member of the Business Support Team, and planned work has been matched to that member, who accepted it ("Evidence of delivered work for a TMLU review rests on matched work only", Given; made true by `bss:capability/work-to-commitment-matching`, its contract's guarantee 1).
3. *Proposed.* The status of planned work items can be gathered ("The progress of the team's work against the plan is visible without action per item", Given; graph mode reason). Open: from where (open question 1).

## Guarantees

1. *Proposed.* The progress of the team's work against the plan is recorded from the status gathered and is visible to the team's members and the work coordinator without anyone acting on each item ("The progress of the team's work against the plan is visible without action per item"; graph description and mode reason).
2. *Proposed.* No status is recorded on a guess: a work item whose status cannot be gathered is shown as not known ("Status that cannot be gathered is not guessed").
3. *Proposed.* The outcome is reviewed after it is recorded; the progress does not wait for the review ("The outcome is reviewed after it is recorded"; graph mode reason, "the team reviews the outcome periodically"). The reviewing role is *Proposed* (open question 2).
4. *Proposed.* Evidence of delivered work for a member shows the progress of the work matched to that member and holds nothing of the content of the member's TMLU ("Evidence of delivered work for a TMLU review rests on matched work only"; `bss:catalog/policy/business-support-team-keeps-its-own-tmlu-records`, point 4, *Proposed* there).
5. Tracking changes no work plan, no match, no allocation and no TMLU, raises no shortfall and gives no review result ("Tracking acts on nothing it shows"; `bss:catalog/contract/tmlu-review`, guarantee 2; `bss:journey/team-work-planning-cycle`, stage 5).
6. Tracking only shows a deviation from the plan; it passes no deviation on to replanning or TMLU review and opens no review of a member. Any member may raise what it shows (steward survey, Team Management 7; "A deviation is shown and passed on to nobody").

## Error behaviour

Codes marked (exists) are in the team's [`errors.md`](errors.md); the others are new with this contract.

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| Progress is to be tracked and the team has no current work plan | `bss.not-found.own-work-plan-not-found` (exists) | Nothing is recorded as progress | Have a plan drafted and approved (Team work planning) |
| *Proposed.* The status of a planned work item cannot be read where it is gathered | `bss.provider-unavailable.own-work-status-not-readable` | No status is recorded on a guess; the item is shown as not known (guarantee 2) | Try again; the outcome is reviewed afterwards |
| *Proposed.* Status is to be gathered from a source, or about a member's work, and no source says where it may be gathered or what may be read | `bss.undecided.own-work-status-sources-not-defined` | Open; nothing is gathered from that source | Stop and raise the open question (open question 1) |
| *Proposed.* It matters how or how often the team reviews the tracked outcome | `bss.undecided.own-progress-review-not-defined` | Open; recorded progress stays visible | Stop and raise the open question (open question 2) |
| *Proposed.* A deviation from the plan is to be identified, and no rule says what counts as one | `bss.undecided.own-plan-deviation-not-defined` | Open; the progress is shown and nothing is passed on by tracking (guarantee 6) | Stop and raise the open question (open question 3) |
| *Proposed.* Progress is to be shown naming who carries or delivered which work, or a member's evidence is to be read by someone other than the TMLU record keeper and the work coordinator, and no rule says who may see it | `bss.undecided.own-member-progress-visibility-not-defined` | Open; the progress is shown without naming members | Stop and raise the open question (open question 4) |
| *Proposed.* The review finds recorded status wrong, and no rule says what follows | `bss.undecided.own-tracked-status-found-wrong-at-review` | Open; the record stands as recorded | Stop and raise the open question (open question 5) |
| *Proposed.* Evidence is asked for a person who is not a member of the Business Support Team | `bss.not-found.own-tracked-person-not-a-team-member` | No evidence is given | Check which person is meant |
| *Proposed.* Evidence is asked for a member and no planned work is matched to that member | `bss.not-found.own-no-matched-work-for-member` | No evidence is given; nothing is set against the TMLU instead | Have the work matched (Work-to-commitment matching), or hold the review without the evidence |
| *Proposed.* The content of a member's TMLU is asked for through tracking, or is to be put into the evidence | `bss.not-permitted.own-tmlu-content-stays-in-team-records` (exists) | Nothing of the content is given (guarantee 4) | Ask TMLU review or TMLU record keeping, where the content is handled |
| Tracking is asked to change the plan, a match, an allocation or a TMLU, to raise a shortfall, to pass a deviation on, to open a review of a member, or to give a review result | `bss.declined.outside-own-progress-tracking` | None of these changes (guarantees 5 and 6) | Team work planning for the plan; Work-to-commitment matching for matches; Responsibility allocation; TMLU review and TMLU negotiation for commitments |

## Rules enforced

- `bss:catalog/policy/business-support-team-keeps-its-own-tmlu-records`: guarantee 4, the Personal data columns and the content error row.
- `bss:catalog/policy/retention-schedule-and-legal-holds-reach-everything`: would show as how long the progress and the evidence are kept; no period is set (entry, open question 7).

Guarantees 1 to 3 rest on the graph's mode and mode reason, which are candidates. Guarantee 6 rests on the steward survey, Team Management 7 (7 December 2026). Guarantee 5 rests on the planning cycle's stage 5 and on `bss:catalog/contract/tmlu-review`, guarantee 2.

## Related capabilities

Edges to capabilities of `bss:journey/team-work-planning-cycle` only.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| `bss:capability/progress-tracking` | requires | `bss:capability/team-work-planning` | Precondition 1: there is an approved plan to track against only because planning made it the current plan (its contract, guarantee 1; stage 2 before stage 4) |
| `bss:capability/progress-tracking` | requires | `bss:capability/work-to-commitment-matching` | Precondition 2, for evidence about a member: the matched work exists only because matching recorded it (its contract, guarantee 1, and output "The matched work" to Progress tracking; stage 3 before stage 4) |
| `bss:capability/progress-tracking` | precedes | `bss:capability/tmlu-review` | Stage 4 before stage 5; TMLU review takes evidence of work delivered from Progress tracking (`bss:catalog/contract/tmlu-review`, Inputs). Not `requires`, and not `triggers`: tracking opens no review; a member raises it (steward survey, Team Management 7) |
| `bss:capability/progress-tracking` | parallel_with | `bss:capability/service-level-performance-reporting` | Both in stage 4, "Tracking of progress"; no source shows that either needs the other |

Replanning in stage 5 uses Team work planning again; no edge from tracking to planning is written, as the pair already has `requires` in the other direction and tracking only shows deviations and triggers nothing (steward survey, Team Management 7).

## Links

- Capability entry: [`../capabilities/progress-tracking.md`](../capabilities/progress-tracking.md)
- Specification: [`../specifications/progress-tracking.feature`](../specifications/progress-tracking.feature)
- Rules: [The Business Support Team keeps its own TMLU records](../policies/business-support-team-keeps-its-own-tmlu-records.md); [The retention schedule and legal holds reach everything Durion holds](../policies/retention-schedule-and-legal-holds-reach-everything.md)
- Decisions: Business Support domain map, Decisions from review, "How does Business Support run itself?".
- Capability contracts it follows or feeds: [`team-work-planning.md`](team-work-planning.md), [`work-to-commitment-matching.md`](work-to-commitment-matching.md), [`tmlu-review.md`](tmlu-review.md), [`team-risk-reporting.md`](team-risk-reporting.md).
- Cross-domain contracts it relies on: none; everything it takes and hands over stays inside the Team Management domain, which may share a model.

## Open questions

1. Where status is gathered from, and what an AI agent may read there about a member's work.
2. How and how often the team reviews the tracked outcome; whether by consensus or through the accountable role. The reviewing role is *Proposed*.
3. What counts as a deviation from the plan. Whether tracking passes it on is settled: it only shows it (steward survey, Team Management 7, 7 December 2026).
4. Whether the progress the members see names who carries or delivered which work, and who besides the TMLU record keeper and the work coordinator may read a member's evidence.
5. What follows when the review finds recorded status wrong, including evidence already given to a TMLU review.
6. Whether any law on monitoring employees' work applies (US federal and the states involved, not listed; Canada by province). The RAG holds no source.
7. Where the progress and the evidence are recorded, and for how long.
