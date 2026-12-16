---
id: mgmt:catalog/contract/responsibility-allocation
status: accepted
steward: mgmt:role/management-responsibilities-steward
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: mgmt:capability/responsibility-allocation
graph_nodes: [mgmt:capability/responsibility-allocation]
sources:
  - mgmt:catalog/capability/responsibility-allocation
  - mgmt:catalog/specification/responsibility-allocation
  - mgmt:catalog/contract/member-departure-handover
  - mgmt:catalog/contract/responsibility-coverage-review
  - mgmt:catalog/contract/responsibility-deputy-cover
  - mgmt:catalog/contract/team-work-planning
  - mgmt:catalog/contract/common-consensus-decision-making
  - mgmt:catalog/contract/own-deadlock-handling
  - mgmt:catalog/policy/consensus-unless-on-the-executive-decision-list
  - pt:catalog/invariant/consensus-not-voting
  - ontologies/management/knowledge-graph/graph.yaml
  - ontologies/management/domain-models/domain-map.md
  - ontologies/management/domain-models/context-map.md
  - ontologies/management/domain-models/journey-map.md
  - ontologies/management/domain-models/decisions-steward-survey.md (Team Management 1, 5, 6, 11)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (mgmt-069)
---

# Responsibility allocation: capability contract

Promises the Management Team that a responsibility is allocated to a member only when that member has accepted it and the team has reached consensus on it, that the resulting allocation of responsibilities is the one the team's other capabilities read, and that the allocation administers no leave, states no membership need, opens no vacancy and plans no work. It sits in **Responsibilities & TMLUs** (Management Team, Team Management) and is used at stage 4 of `mgmt:journey/mgmt-member-departure-handover`. The grouping of inputs and outputs is *Proposed*; the facts come from the cited sources.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The responsibilities to allocate | Which responsibilities are to be allocated or reallocated: a departing or absent member's, as handed over; an uncovered subdomain or an overcommitted member, as a confirmed coverage finding; a new member's first ones | Responsibilities & TMLUs (`mgmt:capability/member-departure-handover`, output "Who holds each responsibility afterwards"; `mgmt:capability/responsibility-coverage-review`, outputs "A confirmed coverage finding"), same subdomain; Membership & hiring (new member onboarding), same domain | yes, where it names the member who held them; held in Responsibilities & TMLUs | always |
| The current allocation of responsibilities | Which member holds which responsibility now | Responsibilities & TMLUs | yes; held in Responsibilities & TMLUs | always |
| *Proposed.* A proposed allocation | A balanced allocation proposed with AI help | Management Team responsibilities steward | yes | when one is proposed |
| The member's acceptance | That the member who is to take a responsibility on has accepted it | The member; the graph has no role for a member as such | yes | always, before the member is recorded as holding it (graph mode reason, candidate) |
| The team's consensus | That the team has reached consensus on the allocation. The consensus outcome is the team's decision record (steward survey decision, Team Management 1) | Consensus decisions & escalation (`mgmt:capability/consensus-decision-making`), same domain; Management Team consensus facilitator | yes (each member's position stays with the team) | always, before an allocation stands (graph mode reason; journey stage 4) |
| That a member's responsibilities need cover for a time | Only that cover is needed and for how long, with no complaint content | Employment & separation (Human Resources), where a complaint about the member is investigated (steward survey decision, Team Management 11), over the context-map row Employment & separation -> Responsibilities & TMLUs (Team Management 11); no cross-domain contract yet | yes | when a complaint about a member is being investigated |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The allocation of responsibilities | Which member holds which responsibility, after the change | Responsibilities & TMLUs (read by Member departure handover, Responsibility deputy cover, Responsibility coverage review); Project management (`mgmt:capability/commitment-matching`), same domain | yes; held in Responsibilities & TMLUs |
| A responsibility no member takes on | Which responsibility no member has accepted after reallocation was tried; it names no person | Membership & hiring (Membership needs assessment), same domain; Management Team membership steward (steward survey decisions, Team Management 5 and 6) | no |

## Preconditions

1. The responsibilities to allocate are set out: handed over by the departure handover, found by a confirmed coverage finding, or a new member's first ones (entry, "Starts when"; specification, Background; made true in this journey by `mgmt:capability/member-departure-handover`).
2. Before a member is recorded as holding a responsibility: the member has accepted it ("A departing member's responsibility is reallocated with acceptance and consensus", Given; graph mode reason, candidate).
3. Before an allocation stands: the team has reached consensus on it ("A departing member's responsibility is reallocated with acceptance and consensus", Given; made true by `mgmt:capability/consensus-decision-making`).

## Guarantees

1. A recorded allocation shows each responsibility held by a member who accepted it, with the team's consensus, and is the allocation of responsibilities that Project management and the team's other capabilities read ("A departing member's responsibility is reallocated with acceptance and consensus").
2. *Proposed.* A proposed allocation, whether drafted with AI help or by a member, binds no member and changes nothing until guarantee 1 holds ("A proposed allocation is not an allocation"; graph mode).
3. No allocation is settled by a vote or a tie-breaker; without consensus the matter stays with the team's consensus decision, and a deadlock follows the Management Team's own route in Consensus decisions & escalation ("The team does not settle an allocation by vote"; `pt:catalog/invariant/consensus-not-voting`; Management domain map, Decisions from review, "How are the Management Team's own deadlocks resolved?").
4. The allocation administers no leave, states no membership need, opens no vacancy and plans no work ("The allocation stays inside the team's own work"; Decisions from review, "Where does a team member's long absence sit?" and 5 December 2026; domain map, Project management).
5. The allocation holds no reason for a member's departure or absence (entry, Personal data; no scenario).
6. In a departure, who takes each responsibility is decided here, by the team's consensus; the departure handover records no reallocation of its own ("Who takes a departing member's responsibility is decided here, not by the handover"; steward survey decision, Team Management 5).
7. A gap or unmatched work comes back here first; only a responsibility reallocation has not closed is passed to Membership & hiring, as a gap that names no person ("A responsibility reallocation has not closed goes to Membership & hiring"; steward survey decisions, Team Management 5 and 6).
8. During an investigation of a complaint about a member, cover is allocated from the notice that the member's responsibilities need cover for a time; the allocation holds no complaint content ("During an open complaint the team plans cover from a notice without complaint content"; steward survey decision, Team Management 11).
9. Used at stage 1 of `mgmt:journey/mgmt-member-hiring` as a "consider" use only: the team considers how a new member's responsibilities would be allocated when it states the need; nothing is allocated, accepted or recorded, and no hand-over edge is drawn ("Responsibility allocation is only considered when the need is stated"; open register mgmt-069).

## Error behaviour

New codes are proposed in the run's notes for `contracts/errors.md`.

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| An allocation is to be made and no responsibilities to allocate are set out | `mgmt.not-ready.responsibilities-to-allocate-not-set-out` (new) | Nothing is proposed or recorded | Has the handover made, the coverage finding confirmed or the new member onboarded, then starts again |
| *Proposed.* The current allocation is to be read or changed and none exists | `mgmt.not-ready.allocation-of-responsibilities-missing` (existing; worded for the coverage review, would need widening) | Nothing is returned or changed | Has the team's responsibilities allocated in the first place |
| A member is to be recorded as holding a responsibility the member has not accepted | `mgmt.not-ready.responsibility-not-accepted-by-member` (new) | The member is not recorded as holding it (guarantee 2) | Asks the member, or proposes another member |
| An allocation is to stand and the team has not reached consensus | `mgmt.declined.consensus-not-reached` (existing) | No allocation stands (guarantees 2 and 3) | Keeps working on it; Business Support coaches the team through a deadlock and, if that does not resolve it, the CEO or the CTO answers by the matter's subject (Own-deadlock handling) |
| A vote or tie-breaker is proposed to settle an allocation | `mgmt.declined.vote-or-tie-breaker` (existing) | No allocation is recorded (guarantee 3) | Returns to seeking consensus |
| The allocation is asked to administer a leave, state a membership need, open a vacancy or plan work | `mgmt.not-permitted.leave-need-or-plan-outside-allocation` (new) | Nothing of the leave, the membership need, a vacancy or the plan changes (guarantee 4) | Takes it to Payroll & benefits, Membership & hiring or Project management |
| *Proposed.* An allocation touches the CEO's or the CTO's named authority | `mgmt.undecided.allocation-touching-named-authority` (new) | No allocation is recorded for that responsibility | Stops and raises the open question (entry, open question 3) |
| *Proposed.* Responsibilities are to be handed back to a member returning from a long absence | `mgmt.undecided.handing-back-after-long-absence` (new) | The allocation in force during the absence stands | Stops and raises the open question (entry, open question 5) |

The row for `mgmt.undecided.management-tmlu-not-ratified` was removed with no replacement (second confirmation cycle, Q-001, 10 December 2026): Management Team members have TMLUs (Coaching & Advice 13). Whether an allocation must be reflected in a member's TMLU stays open (entry, open question 7).

## Rules enforced

- `pt:catalog/invariant/consensus-not-voting` (worded for a Product Team; extended to the Management Team by its domain map): precondition 3, guarantee 3, the errors `mgmt.declined.consensus-not-reached` and `mgmt.declined.vote-or-tie-breaker`.
- `mgmt:catalog/policy/consensus-unless-on-the-executive-decision-list`: precondition 3; the error `mgmt.undecided.allocation-touching-named-authority` stands because the list has one entry only.
- Management domain map, Decisions from review (no catalog policy states them yet): "Where does a team member's long absence sit?" and the hiring decisions of 5 December 2026 (guarantee 4); "How are the Management Team's own deadlocks resolved?" (guarantee 3).
- Guarantee 2 rests on the graph's mode and a `@proposed` scenario; precondition 2 and guarantee 1 rest on the accepted specification.

## Related capabilities

Edges to capabilities of `mgmt:journey/mgmt-member-departure-handover` only.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| Member departure handover (`mgmt:capability/member-departure-handover`) | precedes | Responsibility allocation | Stage 3 before stage 4: the handover lists the departing member's responsibilities for Responsibility allocation, which decides (steward survey decision, Team Management 5). Mere order: the handover then carries the decision out |
| Responsibility allocation | requires | Consensus decision-making (`mgmt:capability/consensus-decision-making`) | Precondition 3: an allocation stands only on the team's consensus, which Consensus decision-making produces (journey stage 4; graph mode reason "the team must agree") |
| Responsibility allocation | precedes | Member departure handover (`mgmt:capability/member-departure-handover`) | The handover carries out the allocation once decided (steward survey decision, Team Management 5: "the handover lists and carries out"). Mere order; with the row above, the handover comes both before (listing) and after (carrying out) the decision |
| Responsibility allocation | precedes | Membership needs assessment (`mgmt:capability/membership-needs-assessment`) | Only a gap reallocation has not closed goes to Membership & hiring (steward survey decisions, Team Management 5 and 6). Outside this journey's edges, kept here because the graph holds it. Mere order |


Commitment matching (`mgmt:capability/commitment-matching`, stage 5) `requires` this capability; that edge is reported in the commitment matching contract and no `precedes` edge is added for the same pair.

## Links

- Capability entry: [`../capabilities/responsibility-allocation.md`](../capabilities/responsibility-allocation.md)
- Specification: [`../specifications/responsibility-allocation.feature`](../specifications/responsibility-allocation.feature)
- Rules: [`consensus-not-voting`](../../../product-team/knowledge-catalog/invariants/consensus-not-voting.md) (Product Team), [`consensus-unless-on-the-executive-decision-list`](../policies/consensus-unless-on-the-executive-decision-list.md)
- Decisions: Management domain map, Decisions from review: "Where does a team member's long absence sit?"; "How are the Management Team's own deadlocks resolved?"; the hiring decisions of 5 December 2026.
- Capability contracts it follows or feeds: [`member-departure-handover.md`](member-departure-handover.md), [`responsibility-coverage-review.md`](responsibility-coverage-review.md), [`responsibility-deputy-cover.md`](responsibility-deputy-cover.md), [`commitment-matching.md`](commitment-matching.md), [`common-consensus-decision-making.md`](common-consensus-decision-making.md)
- The same capability in other teams: [Responsibility allocation](../../../business-support/knowledge-catalog/contracts/responsibility-allocation.md) (Business Support Team).
- Cross-domain contracts it relies on: none. The row Employment & separation -> Responsibilities & TMLUs (Team Management 11) carries the cover notice; no cross-domain contract is written for it. Everything else it takes in and hands on stays inside the Team Management domain, where subdomains may share a model.

## Open questions

1. *Settled (steward survey decision, Team Management 5):* this capability decides; guarantee 6.
2. Whether a responsibility is a subdomain, a role or something finer (entry, open question 2).
3. An allocation that touches the CEO's or the CTO's named authority (entry, open question 3).
4. *Settled (steward survey decisions, Team Management 5 and 6):* guarantee 7.
5. Handing responsibilities back after a long absence (entry, open question 5).
6. *Settled (steward survey decision, Team Management 11):* guarantee 8. The context-map row Employment & separation -> Responsibilities & TMLUs carries the notice; no cross-domain contract is written for it yet.
7. *Settled (steward survey decision, Team Management 1):* the consensus outcome is the decision record; there is no second record in Team decision recording.
8. Guarantee 5 has no scenario.
