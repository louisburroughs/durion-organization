---
id: mgmt:catalog/contract/responsibility-deputy-cover
status: accepted
steward: mgmt:role/management-responsibilities-steward
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: mgmt:capability/responsibility-deputy-cover
graph_nodes: [mgmt:capability/responsibility-deputy-cover]
sources:
  - mgmt:catalog/capability/responsibility-deputy-cover
  - mgmt:catalog/specification/responsibility-deputy-cover
  - mgmt:catalog/contract/member-departure-handover
  - mgmt:catalog/contract/leave-administration
  - mgmt:catalog/policy/workplace-technology-within-security-and-access-policies
  - ontologies/management/knowledge-graph/graph.yaml
  - ontologies/management/domain-models/domain-map.md
  - ontologies/management/domain-models/context-map.md
  - ontologies/management/domain-models/journey-map.md
  - ontologies/management/domain-models/decisions-steward-survey.md (Human Resources 16)
  - ontologies/management/domain-models/reviews/open-register-2/CONFIRMATIONS.md (point 16)
---

# Responsibility deputy cover: capability contract

Promises the Management Team that each responsibility one of its members holds has a named deputy who has agreed, or is reported as having none; that when a member is suddenly unavailable or absent for a long period the team knows the deputy for each of that member's responsibilities; and that deputy cover reallocates nothing, administers no leave and grants no access. It sits in **Responsibilities & TMLUs** (Management Team, Team Management domain) and is used at stage 3 of `mgmt:journey/long-absence` when the absent employee is a Management Team member. The grouping of inputs and outputs, and the terms *deputy*, *deputy cover* and *deputy activation*, are *Proposed*.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The allocation of responsibilities | Which member holds which responsibility | Responsibilities & TMLUs (Responsibility allocation) | yes; held in Responsibilities & TMLUs | always |
| The proposed deputy | Which member is proposed to step in for a responsibility | Management Team responsibilities steward | yes | when a deputy is named |
| The deputy's agreement | That the proposed member agrees to deputise | The member proposed; the graph has no role for a member as such | yes | always, before a deputy is recorded (rests on the candidate mode reason) |
| *Proposed.* That a member is suddenly unavailable | That a Management Team member is unavailable without notice; never the reason. Open: who says so and on what evidence (entry, open question 6) | Open | yes | when deputies step in for a sudden unavailability |
| That a member is or will be absent for a long period | The fact of the long absence, and of the return; never the reason. Open: what makes an absence long (entry, open question 7) | Payroll & benefits (Leave administration), at the start of the absence and at return, on the row "Payroll & benefits -> Responsibilities & TMLUs" (steward survey decision, Human Resources 16) | yes; the leave record stays in Payroll & benefits | when cover is planned for a long absence |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The deputy cover | For each responsibility a member holds: the named deputy | Responsibilities & TMLUs; Management Team responsibilities steward | yes; held in Responsibilities & TMLUs |
| A responsibility with no deputy | Which responsibility has no named deputy; it names no person (*Proposed*, following the coverage finding) | Responsibilities & TMLUs; Management Team responsibilities steward. *Proposed:* Open: whether it also goes to Membership & hiring (entry, open question 4) | no |
| The deputy activation | That the named deputy has stepped in for a responsibility of an unavailable or absent member | Responsibilities & TMLUs; Project management (Management Team work coordinator, "replanning of the absent member's work") | yes; held in Responsibilities & TMLUs |
| *Proposed.* Critical accounts the deputy may need | Open: what is passed, if anything; no context-map row (entry, open question 1) | Open (Workplace technology & support; graph, "emergency access to critical accounts the deputy may need") | Open |

## Preconditions

1. An allocation of responsibilities among the Management Team's members exists (specification, Background; made true by `mgmt:capability/responsibility-allocation`).
2. Where deputies are to step in or cover is planned for an absence: the sudden unavailability or the long absence of a Management Team member is known to the team ("The named deputies step in when a member is suddenly unavailable", Given; "In a long absence the team has its deputies to plan from, and the leave stays in Payroll & benefits", Given).

## Guarantees

1. Every responsibility a member holds either has a named deputy or is reported as having no deputy ("A responsibility with no deputy is reported"; `mgmt:journey/mgmt-responsibility-coverage-cycle`, outcome).
2. No deputy is recorded until the member proposed has agreed to deputise ("A deputy is named only with that member's agreement"; graph mode reason, a candidate).
3. When a member is suddenly unavailable and the deputies are recorded as having stepped in, each named deputy holds the responsibility until the absence is understood, and Project management is told which responsibilities are held by a deputy ("The named deputies step in when a member is suddenly unavailable"; `mgmt:journey/mgmt-sudden-unavailability-cover`, stage 1 and outcome; graph relation to Project management).
4. In a long absence, for each responsibility the absent member holds, the named deputy or the lack of one is given to the Management Team responsibilities steward ("In a long absence the team has its deputies to plan from, and the leave stays in Payroll & benefits"; `mgmt:journey/long-absence`, stage 3).
5. Deputy cover reallocates no responsibility, administers no leave and holds no reason for an absence (same scenario and the one before; Management domain map, Decisions from review, "Where does a team member's long absence sit?"; `mgmt:catalog/contract/leave-administration`, guarantees 4 and 5).
6. Deputy cover holds and grants no access: emergency access to critical accounts is held in Workplace technology & support ("Deputy cover grants no access"; Management domain map, Decisions from review, break-glass access).

## Error behaviour

Codes are defined in the Management Team's [`errors.md`](errors.md). New codes are proposed in the run's notes.

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| No allocation of responsibilities exists to work from | `mgmt.not-ready.allocation-of-responsibilities-missing` (existing; worded for the coverage review, would need widening) | No deputy is recorded and no cover is reported | Has the responsibilities allocated (Responsibility allocation), then starts again |
| A deputy is to be recorded and the member proposed has not agreed | `mgmt.not-ready.deputy-not-agreed` (new) | No deputy is recorded; the responsibility stays reported as having no deputy (guarantee 2) | Asks the member, or proposes another. What happens when nobody agrees is Open |
| Deputies are to step in, or cover is asked for an absence, and no sudden unavailability or long absence of the member is known to the team | `mgmt.not-ready.member-unavailability-not-known` (new) | No deputy activation is recorded | Waits until the unavailability or absence is known to the team |
| *Proposed.* A deputy is asked for, or is to step in, for a responsibility that has no named deputy | `mgmt.not-found.deputy-not-named` (new) | Nothing is returned as a deputy; no activation is recorded for that responsibility | Names a deputy with that member's agreement, or takes the responsibility to Responsibility allocation |
| Deputy cover is asked to reallocate a responsibility, administer a leave or grant access | `mgmt.not-permitted.reallocation-leave-or-access-outside-deputy-cover` (new) | Nothing of the allocation, the leave or access changes (guarantees 5 and 6) | Takes it to Responsibility allocation, Payroll & benefits or Workplace technology & support |
| *Proposed.* Whether cover is stale is asked | `mgmt.undecided.stale-deputy-cover` (new) | No cover is reported as stale | Stops and raises the open question (entry, open question 3) |
| *Proposed.* No member agrees or is able to deputise, or the named deputy is unavailable too | `mgmt.undecided.no-deputy-available` (new) | No deputy is recorded or activated; nothing is passed to Membership & hiring on this capability's word | Stops and raises the open question (entry, open questions 4 and 5) |
| *Proposed.* Whether, in a long absence, the deputy holds the responsibility for the whole absence or only until the team reallocates is asked | `mgmt.undecided.deputy-cover-and-reallocation-in-long-absence` (new) | The deputies are given for planning only (guarantee 4); no activation for the length of the absence is recorded | Stops and raises the open question (entry, open question 2) |
| *Proposed.* Whether an absence counts as long is asked | `mgmt.undecided.long-absence-not-defined` (existing) | No cover is planned on an assumed length | Stops and raises the open question (entry, open question 7) |

## Rules enforced

- No policy or invariant about deputies exists. Guarantees 1, 2, 3 and 4 rest on the accepted specification.
- Management domain map, Decisions from review, "Where does a team member's long absence sit?" (no catalog policy states it yet): guarantee 5.
- Management domain map, Decisions from review, "Who holds emergency (break-glass) access to critical accounts held by one person or one team?", and `mgmt:catalog/policy/workplace-technology-within-security-and-access-policies`: guarantee 6.

## Related capabilities

Edges to capabilities of `mgmt:journey/long-absence` only.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| Leave administration (`mgmt:capability/leave-administration`) | triggers | Responsibility deputy cover (`mgmt:capability/responsibility-deputy-cover`) | Replaces the earlier `precedes` (second confirmation cycle, Q-048, 10 December 2026). Condition: only the notice of a long absence (`leave-administration` guarantee 7) triggers it. Not `requires`, because deputy cover also runs for sudden unavailability and as standing cover. Payroll & benefits tells the team, fact only, at the start of a long absence and at return, on the context-map row "Payroll & benefits -> Responsibilities & TMLUs" (steward survey decision, Human Resources 16); `mgmt.undecided.absence-notice-to-team` no longer applies here (second open register, Confirmation 16) |

No edge to the other three teams' capabilities of stage 3 (`bss:capability/responsibility-cover-planning`, `tech:capability/responsibility-cover-planning`, `pt:capability/long-absence-cover`): each applies to an absent member of its own team, so they are alternatives, not steps of one another. No edge to the capabilities of stages 4 to 6: no source relates them to cover in the team.

## Links

- Capability entry: [`../capabilities/responsibility-deputy-cover.md`](../capabilities/responsibility-deputy-cover.md)
- Specification: [`../specifications/responsibility-deputy-cover.feature`](../specifications/responsibility-deputy-cover.feature)
- Rules: none of its own; [`../policies/workplace-technology-within-security-and-access-policies.md`](../policies/workplace-technology-within-security-and-access-policies.md) for the access a deputy may need.
- Decisions: Management domain map, Decisions from review: "Where does a team member's long absence sit?"; "Who holds emergency (break-glass) access to critical accounts held by one person or one team?"; "Who holds the company-wide view of key-person dependency?"
- Neighbouring contracts: [`member-departure-handover`](member-departure-handover.md) (guarantee 4, cover planned for a long absence); [`leave-administration`](leave-administration.md) (guarantees 4 and 5).
- Cross-domain contracts it relies on: none exists, and none was written. What passes to Project management stays inside the Team Management domain, where subdomains may share a model. The row Payroll & benefits -> Responsibilities & TMLUs (Human Resources 16) carries the fact of a long absence and of the return; no cross-domain contract is written for it. No context-map row links Responsibilities & TMLUs with Workplace technology & support for a deputy's access.

## Open questions

1. *Settled in part (steward survey decision, Human Resources 16; second open register, Confirmation 16):* the notice of a long absence and of the return comes in from Payroll & benefits, fact only, on the row "Payroll & benefits -> Responsibilities & TMLUs". Still open: no context-map row carries anything about critical accounts a deputy may need out (entry, open question 1).
2. In a long absence, whether the named deputy holds the responsibility for the whole absence or only until the team reallocates by consensus; and how this capability and Member departure handover divide the planning of cover (entry, open question 2).
3. When cover is stale (entry, open question 3).
4. What happens when no member agrees or is able to deputise, or the deputy is unavailable too; whether such a responsibility is passed to Membership & hiring (entry, open questions 4 and 5).
5. Who records that a member is suddenly unavailable, on what evidence, and what happens when that member holds the responsibilities steward role (entry, open question 6).
6. What counts as a long absence (entry, open question 7).
7. Whether a deputy is named per responsibility, per subdomain or per role (entry, open question 8).
8. The hand-back when the member returns: no capability names it (entry, open question 11).
