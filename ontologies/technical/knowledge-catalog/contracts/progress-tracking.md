---
id: tech:catalog/contract/progress-tracking
status: accepted
steward: tech:role/work-coordinator
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: tech:capability/progress-tracking
graph_nodes: [tech:capability/progress-tracking]
sources:
  - tech:catalog/capability/progress-tracking
  - tech:catalog/specification/progress-tracking
  - tech:catalog/contract/commitment-matching
  - tech:catalog/contract/team-work-planning
  - tech:catalog/contract/tmlu-review
  - tech:catalog/contract/team-risk-reporting
  - pt:catalog/policy/team-keeps-its-own-tmlu-records
  - ontologies/technical/domain-models/domain-map.md
  - ontologies/technical/domain-models/context-map.md
  - ontologies/technical/domain-models/journey-map.md
  - ontologies/technical/knowledge-graph/graph.yaml
  - ontologies/technical/domain-models/decisions-steward-survey.md (Team Management 12)
---

# Progress tracking: capability contract

Promises the Technical Team's members that the progress of the team's work is gathered and made visible to them without anyone acting on each item, that nothing is recorded on a guess, and that the Work coordinator reviews its accuracy afterwards. Promises a member whose commitments are in question that the evidence of delivered work given to a TMLU review is built from the work matched to the member's confirmed commitments, never from the TMLU's content, and that tracking itself raises no shortfall and changes nothing it tracks. It sits in **Project management** (Technical Team, Team Management domain). In `tech:journey/tmlu-commitment-shortfall` (stage 1) it gives that evidence. The grouping of inputs and outputs, and "shown as not known", are *Proposed*; the facts come from the cited sources.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The team's work plan | The team's own work as the team has chosen and ordered it | Project management (`tech:capability/team-work-planning`) | yes where it names which member carries which work (team work planning, open question 6) | always |
| *Proposed.* The status of planned work | How each piece of planned work stands, gathered from work systems (graph mode reason) | Open: which work systems is not recorded (open question 1) | yes where it shows which member did the work | always |
| The confirmed matches | Which planned work is matched to which member's commitment, confirmed by the member and approved (`tech:catalog/contract/commitment-matching`, guarantees 1 and 2) | Project management (`tech:capability/commitment-matching`) | yes | for evidence about a member |
| The request for evidence of delivered work | That a member or the team has raised a shortfall in a member's TMLU commitments, and the TMLU review asks for the evidence (journey trigger; stage 1; Team Management 12) | Responsibilities & TMLUs (TMLU review; the TMLU steward, `tech:role/tmlu-steward`, as a candidate) | yes: it shows that a named member's commitments are in question | always, before any evidence is given (Team Management 12) |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| *Proposed.* The progress of the team's work | How the team's planned work stands, with work whose status could not be gathered shown as not known | The team's members; Work coordinator (`tech:role/work-coordinator`). Also read by Team risk reporting (`tech:catalog/contract/team-risk-reporting`, input "Progress of the team's work") | no where it names no member; whether it names members is Open (open question 4) |
| Evidence of delivered work | The progress of the planned work matched to one member's confirmed commitments; never the content of the member's TMLU | TMLU review (`tech:capability/tmlu-review`; Responsibilities & TMLUs), which takes it from Project management (Team Management 12) | yes; the team's own record |
| *Proposed.* The record for the review afterwards | What was gathered and recorded, for the Work coordinator's review of its accuracy | Work coordinator | yes where it shows which member did the work |
| Evidence found wrong | That the recorded status behind evidence already given to a TMLU review has proved wrong | TMLU review, which is reopened; the member concerned is told (Team Management 12) | yes |

## Preconditions

1. The Technical Team has a work plan (made true by `tech:capability/team-work-planning`; specification, Background).
2. For evidence of delivered work: the person is a member of the Technical Team, and planned work has been matched to that member's commitments, confirmed by the member and approved (`tech:catalog/contract/commitment-matching`, guarantee 1; specification, Background and "Evidence of delivered work is given for a raised shortfall"). The evidence rests on the matches, not on the TMLU.
3. *Proposed.* The status of planned work can be gathered from work systems (graph mode reason; "The progress of the team's work is visible to its members"). Open: which work systems, and what may be read (open question 1).

## Guarantees

1. *Proposed.* The progress of the team's work is recorded from the status gathered and is visible to the team's members without anyone acting on each item ("The progress of the team's work is visible to its members"; graph description and mode reason).
2. *Proposed.* No status is recorded on a guess: work whose status cannot be gathered is shown as not known ("Status that cannot be gathered is not guessed").
3. *Proposed.* The Work coordinator reviews the accuracy of what was recorded afterwards; the progress does not wait for that review ("The Work coordinator reviews the accuracy afterwards"; graph mode reason, "a role reviews accuracy afterwards").
4. Evidence of delivered work for a member shows the progress of the planned work matched to that member's confirmed commitments and holds nothing of the content of the member's TMLU ("Evidence of delivered work is given for a raised shortfall"; `pt:catalog/policy/team-keeps-its-own-tmlu-records`, point 4).
5. Tracking raises no shortfall and decides nothing about a member, and it changes no work plan, no match, no allocation and no TMLU ("Tracking raises no shortfall and changes nothing it tracks"; journey trigger, "A member or the team finds").
6. Evidence of a member's delivered work is given only on request, after a member or the team has raised a shortfall; nobody is pointed to a possible shortfall unasked ("No evidence about a member is given unasked"; Team Management 12).
7. If the recorded status behind evidence already given to a TMLU review proves wrong, the TMLU review is reopened and the member is told ("Evidence later found wrong reopens the TMLU review"; Team Management 12).

## Error behaviour

Codes with the prefix `tech` are defined in the Technical Team's [`errors.md`](errors.md). `tech.not-found.no-work-plan-yet`, `tech.not-ready.person-not-a-team-member` and `tech.not-permitted.tmlu-content-stays-in-the-team` exist there; the other six are new with this contract.

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| Progress is to be tracked and the team has no work plan | `tech.not-found.no-work-plan-yet` | Nothing is recorded as progress | Plan the team's work first (Team work planning) |
| *Proposed.* The status of planned work cannot be read from the work systems | `tech.provider-unavailable.work-status-not-readable` | No status is recorded on a guess; the work is shown as not known (guarantee 2) | Try again; the Work coordinator is told at the review afterwards |
| *Proposed.* Status is to be gathered from a work system, or about a member's work, and no source says which work systems or what may be read | `tech.undecided.work-systems-for-tracking-not-defined` | Open; nothing is gathered from that system | Stop and raise the open question (open question 1) |
| Evidence is asked for a person who is not a member of the Technical Team | `tech.not-ready.person-not-a-team-member` | No evidence is given | Wait until the person has joined the team as a member |
| *Proposed.* Evidence is asked for a member and no planned work is matched to that member's confirmed commitments | `tech.not-found.no-matched-work-for-member` | No evidence is given; nothing is set against the TMLU instead | Have the work matched and confirmed in Commitment matching, or hold the review without the evidence |
| The content of a member's TMLU is asked for through tracking, or is to be put into the evidence | `tech.not-permitted.tmlu-content-stays-in-the-team` | Nothing of the content is given (guarantee 4) | Ask TMLU review or TMLU record keeping, where the content is handled |
| *Proposed.* Progress is to be shown to the members naming who carries or delivered which work, or a member's evidence is to be read by someone other than the TMLU steward and the Work coordinator, and no rule says who may see it | `tech.undecided.member-progress-visibility-not-defined` | Open; the progress is shown without naming members | Stop and raise the open question (open question 4) |
| *Proposed.* The review afterwards finds recorded status wrong, and no rule says how the progress record itself is corrected or whether the members are told (for evidence already given, guarantee 7 applies) | `tech.undecided.tracked-status-found-wrong-at-review` | Open for the progress record; the TMLU review is reopened and the member told where evidence was given (guarantee 7) | Stop and raise the open question (open question 3) |
| Tracking is asked to find or raise a shortfall, to decide something about a member, or to change the plan, a match, an allocation or a TMLU | `tech.declined.outside-progress-tracking` | Nothing of these changes (guarantee 5) | A member or the team raises a shortfall; Team work planning for the plan; Commitment matching for matches; TMLU negotiation and TMLU review for commitments |

## Rules enforced

No policy or invariant in the Technical Team's catalog governs this capability.

- The team tracks the progress of its own work (Technical domain map, Project management); no catalog rule entry. Shows as the capability as a whole.
- `pt:catalog/policy/team-keeps-its-own-tmlu-records` (the Technical domain map states the same for this team): guarantee 4 and the content error row.
- Legal holds and the retention schedule reach the records each team keeps itself (Technical domain map, Decisions from review); no catalog entry. Would show as how long the progress and the evidence are kept (open question 8).

Guarantees 1 to 3 rest on the graph's mode reason, which is a candidate.

## Related capabilities

Edges to capabilities of `tech:journey/tmlu-commitment-shortfall` only.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| `tech:capability/progress-tracking` | precedes | `tech:capability/tmlu-review` | Both are in stage 1, "Raising of the shortfall in the team"; the TMLU review takes "Evidence of delivered work against the member's commitments" from Project management (`tech:catalog/contract/tmlu-review`, Inputs). Not `requires`: that contract leaves open whether a review can be held without it |

No edge to `tech:capability/consensus-decision-making` (stage 2) beyond the order of the stages: no source says the team's consensus attempt needs the evidence. The edge to `tech:capability/commitment-matching` (precondition 2) is outside this journey and is not reported here.

## Links

- Capability entry: [`../capabilities/progress-tracking.md`](../capabilities/progress-tracking.md)
- Specification: [`../specifications/progress-tracking.feature`](../specifications/progress-tracking.feature)
- Rules: [The team keeps its own TMLU records](../../../product-team/knowledge-catalog/policies/team-keeps-its-own-tmlu-records.md)
- Decisions: Technical domain map, Decisions from review: "How does the Technical Team run itself?"; "How far do legal holds and the retention schedule reach?".
- Capability contracts it follows or hands to: [`commitment-matching.md`](commitment-matching.md), [`team-work-planning.md`](team-work-planning.md), [`tmlu-review.md`](tmlu-review.md), [`team-risk-reporting.md`](team-risk-reporting.md).
- Cross-domain contracts it relies on: none; everything it hands over stays inside the Team Management domain, which may share a model.

## Open questions

1. From which work systems status may be gathered, and what an AI agent may read there about a member's work.
2. *Closed (Team Management 12):* evidence only on request, after a shortfall is raised (guarantee 6). Which role supplies it stays parked (Management open question 7).
3. How the progress record itself is corrected when the review afterwards finds status wrong. For evidence already given, guarantee 7 settles it (Team Management 12).
4. Whether the progress the members see names who carries or delivered which work, and who besides the TMLU steward and the Work coordinator may read a member's evidence. The Team risk reporting contract takes the progress as not personal data.
5. What counts as delivered, and over what period; the TMLU review interval is not stated.
6. Whether any law on monitoring employees' work applies to gathering status (US federal and the states involved, not listed; Canada by province). The RAG holds no source.
7. Whether the Work coordinator's review afterwards is a separate step with its own record, or only the approval after the effect.
8. Where the progress and the evidence are recorded, and for how long.
