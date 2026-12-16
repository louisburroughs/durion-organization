---
id: mgmt:catalog/contract/commitment-matching
status: accepted
steward: mgmt:role/management-work-coordinator
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: mgmt:capability/commitment-matching
graph_nodes: [mgmt:capability/commitment-matching]
sources:
  - mgmt:catalog/capability/commitment-matching
  - mgmt:catalog/specification/commitment-matching
  - mgmt:catalog/contract/team-work-planning
  - mgmt:catalog/contract/member-departure-handover
  - mgmt:catalog/contract/responsibility-allocation
  - mgmt:catalog/contract/leave-administration
  - ontologies/management/knowledge-graph/graph.yaml
  - ontologies/management/domain-models/domain-map.md
  - ontologies/management/domain-models/context-map.md
  - ontologies/management/domain-models/journey-map.md
  - ontologies/management/domain-models/decisions-steward-survey.md (Team Management 3, 5)
---

# Commitment matching: capability contract

Promises the Management Team that planned work is matched to a member only when that member has confirmed taking it on (the only approval of a match), that work no member's commitments cover goes back to Responsibility allocation rather than being allocated here, and that matching allocates no responsibility and reads no TMLU. It sits in **Project management** (Management Team, Team Management) and is used at stage 5 of `mgmt:journey/mgmt-member-departure-handover`. The grouping of inputs and outputs, and the term *commitment match*, are *Proposed*.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The planned work | The drafted, revised or current plan of the team's work, including the departing or absent member's open commitments to replan | Project management (`mgmt:capability/team-work-planning`, outputs "The draft or revised plan" and "The team's current work plan"); Management Team work coordinator | yes; held in Project management | always. *Proposed:* Open: whether the draft or only the approved plan is matched (entry, open question 4) |
| The allocation of responsibilities | Which member holds which responsibility, after any reallocation | Responsibilities & TMLUs (`mgmt:capability/responsibility-allocation`, output "The allocation of responsibilities"), same domain; Management Team responsibilities steward | yes; held in Responsibilities & TMLUs | always |
| Members' commitment facts | Each member's capacity and availability, never TMLU content (third open register mgmt3-061, option B, 10 December 2026) | Responsibilities & TMLUs ([Member TMLU record keeping](member-tmlu-record-keeping.md), `check-member-tmlu-record`), same domain | yes | always |
| That a member is not available | That a member has left, is absent or is on leave, and when; never the reason | Responsibilities & TMLUs (departure handover; deputy cover), same domain; for a long absence, Payroll & benefits (Human Resources 16; mgmt-079). *Proposed:* Open for other leave: no context-map row carries the notice from Payroll & benefits (entry, open question 7) | yes | when a member is not available |
| The member's confirmation | That the member confirms taking on the matched work. It is the only approval of the match (steward survey decision, Team Management 3) | The member; the graph has no role for a member as such, so the work coordinator records it | yes | always, before a match stands (graph mode reason, candidate) |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The proposed commitment match | Which planned work is proposed for which member | Management Team work coordinator; the member, for confirmation | yes |
| The commitment match | Which planned work is matched to which member, confirmed by the member | Project management (the team's plan; Progress tracking) | yes; held in Project management |
| Unmatched work | Which planned work no member's commitments cover; it names no person | Responsibilities & TMLUs (Responsibility allocation), same domain; then, if reallocation does not close it, Membership & hiring (steward survey decision, Team Management 5) | no |

## Preconditions

1. Planned work to match exists, drafted or revised in Project management (specification, Background; made true by `mgmt:capability/team-work-planning`).
2. The Management Team's allocation of responsibilities is recorded (specification, Background; made true by `mgmt:capability/responsibility-allocation`). After a departure, the new allocation is recorded (steward survey decision, Team Management 5).
3. Before a match stands: the member has confirmed taking the work on ("Planned work is matched to a member who confirms it"; "A match the member has not confirmed does not stand"; graph mode reason, candidate).
4. *Removed by the steward survey decision (Team Management 3):* the member's confirmation is the only approval; no second approval is needed before a match is passed on. The number is kept so that the tool design's references stay stable.

## Guarantees

1. Each piece of planned work considered is matched to a member who confirmed taking it on, or is reported as unmatched ("Planned work is matched to a member who confirms it"; "Work no member's commitments cover goes back to Responsibility allocation").
2. A proposed match binds no member and changes nothing in the plan until precondition 3 holds; no approval other than the member's is asked for ("A match the member has not confirmed does not stand"; graph mode; steward survey decision, Team Management 3).
3. When a member departs, the open commitments passed on for replanning are matched only once the new allocation is recorded; each is then matched to a remaining member who confirmed it, or is reported as unmatched ("A departing member's open commitments are matched only after the new allocation"; "A departing member's open commitments are matched to the members who remain"; `mgmt:catalog/contract/member-departure-handover`, guarantee 2; steward survey decision, Team Management 5).
4. Matching allocates no responsibility and changes neither the allocation of responsibilities nor any TMLU; unmatched work goes back to Responsibility allocation ("Work no member's commitments cover goes back to Responsibility allocation"; domain map, Project management and Responsibilities & TMLUs; `mgmt:catalog/contract/team-work-planning`, guarantee 5; steward survey decision, Team Management 5).
5. Matching holds no reason for a member's absence or departure, and no content of a TMLU (entry, Exceptions and Personal data; no scenario).

## Error behaviour

New codes are proposed in the run's notes for `contracts/errors.md`.

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| A match is to be proposed and no planned work is drafted, revised or current | `mgmt.not-ready.planned-work-to-match-missing` (new) | Nothing is proposed | Has the work planned (Team work planning), then starts again |
| No allocation of responsibilities exists to match against | `mgmt.not-ready.allocation-of-responsibilities-missing` (existing; worded for the coverage review, would need widening) | Nothing is proposed | Has the responsibilities allocated (Responsibility allocation), then starts again |
| A match is to stand and the member has not confirmed it | `mgmt.not-ready.commitment-match-not-confirmed-by-member` (new) | The work is not matched to that member (guarantee 2) | Asks the member, or proposes another member |
| *Proposed.* A match is asked for and none has been made for that work | `mgmt.not-found.commitment-match-not-found` (new) | Nothing is returned | Has the work matched |
| Matching is asked to allocate or reallocate a responsibility | `mgmt.declined.commitment-matching-allocates-no-responsibility` (new) | No responsibility is allocated (guarantee 4) | Takes the need to Responsibility allocation |
| After a departure, work is to be matched before the new allocation is recorded | `mgmt.not-ready.allocation-of-responsibilities-missing` (existing; would need widening) | Nothing is matched (guarantee 3) | Waits for Responsibility allocation to record the new allocation |
| *Proposed.* Whether matching comes before or after the plan is approved has to be known | `mgmt.undecided.matching-and-plan-approval-order` (new) | Nothing is matched on the caller's assumption about the order | Stops and raises the open question (entry, open question 4) |
| *Proposed.* A match would leave a member overcommitted and a measure is needed | `mgmt.undecided.overcommitment-measure` (existing) | No member is reported as overcommitted | Stops and raises the open question (entry, open question 5) |
| *Proposed.* A member declines a proposed match and the disagreement is to be settled | `mgmt.undecided.declined-commitment-match` (new) | The match does not stand | Stops and raises the open question (entry, open question 6) |

The row for `mgmt.undecided.management-tmlu-not-ratified` was removed with no replacement (second confirmation cycle, Q-001, 10 December 2026): Management Team members have TMLUs (Coaching & Advice 13).

## Rules enforced

- No policy or invariant in a catalog governs this capability. Precondition 3 and guarantees 1 and 2 rest on the decided scenarios "Planned work is matched to a member who confirms it" and "A match the member has not confirmed does not stand", and on the steward survey decision (Team Management 3). Guarantee 3 rests on the journey, the departure handover contract and the steward survey decision (Team Management 5). Guarantee 4 rests on the domain map's split between Project management and Responsibilities & TMLUs.

## Related capabilities

Edges to capabilities of `mgmt:journey/mgmt-member-departure-handover` only.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| Commitment matching | requires | Team work planning (`mgmt:capability/team-work-planning`) | Precondition 1: there is planned work to match only because Team work planning drafted, revised or approved it (its contract's outputs name Commitment matching). Both in stage 5 |
| Commitment matching | requires | Responsibility allocation (`mgmt:capability/responsibility-allocation`) | Precondition 2: work is matched against the allocation of responsibilities, which Responsibility allocation records (stage 4 before stage 5; graph relation "source of members' responsibilities and commitments") |
| Commitment matching | requires | Member TMLU record keeping (`mgmt:capability/member-tmlu-record-keeping`) | The commitment facts always come from the record (mgmt3-061 B); confirmed as `requires` (fourth open register mgmt4-050 (a)). Outside this journey's edges, kept here because the graph holds it |

No edge to Member departure handover: its open commitments reach this capability through Team work planning (its guarantee 2), not directly.

## Links

- Capability entry: [`../capabilities/commitment-matching.md`](../capabilities/commitment-matching.md)
- Specification: [`../specifications/commitment-matching.feature`](../specifications/commitment-matching.feature)
- Rules: none in a catalog.
- Decisions: the domain map's Team Management rows; steward survey decisions, Team Management 3 (the member's confirmation is the only approval) and 5 (matching waits for the new allocation; unmatched work goes back to allocation).
- Capability contracts it follows or feeds: [`team-work-planning.md`](team-work-planning.md), [`responsibility-allocation.md`](responsibility-allocation.md), [`member-departure-handover.md`](member-departure-handover.md), [`progress-tracking.md`](progress-tracking.md)
- The same capability in other teams: [Commitment matching](../../../technical/knowledge-catalog/contracts/commitment-matching.md) (Technical Team).
- Cross-domain contracts it relies on: none. Everything it takes in and hands on inside the Team Management domain may share a model. The notice of leave from Payroll & benefits (`mgmt:journey/leave-request`, stage 3) has no context-map row, so no cross-domain contract was written.

## Open questions

1. *Settled (third open register mgmt3-061, option B, 10 December 2026):* matching reads the commitment facts (capacity and availability, never TMLU content) from [Member TMLU record keeping](member-tmlu-record-keeping.md) (Inputs).
2. *Settled (steward survey decision, Team Management 3):* nobody besides the member approves a match.
3. *Settled (steward survey decision, Team Management 5):* unmatched work goes back to Responsibility allocation, then to Membership & hiring.
4. Whether matching comes before or after the plan is approved (entry, open question 4).
5. What overcommitted means (entry, open question 5).
6. A member who declines a match (entry, open question 6).
7. The notice of leave from Payroll & benefits has no context-map row (entry, open question 7).
8. Guarantee 5 has no scenario.
