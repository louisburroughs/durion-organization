---
id: bss:catalog/contract/responsibility-cover-planning
status: accepted
steward: bss:role/bss-tmlu-record-keeper
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: bss:capability/responsibility-cover-planning
graph_nodes: [bss:capability/responsibility-cover-planning]
sources:
  - bss:catalog/capability/responsibility-cover-planning
  - bss:catalog/specification/responsibility-cover-planning
  - bss:catalog/contract/member-departure-handover
  - bss:catalog/contract/responsibility-allocation
  - mgmt:catalog/contract/leave-administration
  - mgmt:catalog/invariant/only-management-ends-employment
  - ontologies/business-support/domain-models/domain-map.md
  - ontologies/business-support/domain-models/context-map.md
  - ontologies/business-support/domain-models/journey-map.md
  - ontologies/business-support/knowledge-graph/graph.yaml
  - ontologies/management/domain-models/journey-map.md
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Team Management 9)
---

# Responsibility cover planning: capability contract

Promises the Business Support Team that each responsibility only one member can carry ends with either a second member who has agreed to cover it or a visible record that it has no cover; and promises a member on long absence, and the Management Team, that the team arranges its cover without administering the leave or holding the reason for the absence. It sits in **Responsibilities & TMLUs** (Business Support Team, Team Management). In `mgmt:journey/long-absence` it is used at stage 3. The grouping of inputs and outputs is *Proposed*; the facts come from the cited sources.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The allocation of responsibilities | Which member carries which of the team's responsibilities | Responsibilities & TMLUs (`bss:capability/responsibility-allocation`, the team's own records) | yes; held in Responsibilities & TMLUs | always |
| The view of work that depends on a single member | Which of the team's work only one member does | Project management (Business Support work coordinator; graph, "View of work that depends on a single member") | yes | always |
| *Proposed.* The service levels that cover protects | Which published service levels depend on the responsibility | Service catalog & service levels, Service Management (graph relation). No context-map row (open question 1) | no | Open |
| That a member is on long absence | That a member is, or will be, on long absence and, if known, until when; never the reason | Payroll & benefits, Management Team, where the leave is administered, on the context-map row "The fact of a long absence, of the return and of a non-return, from Payroll & benefits"; what the team is told beyond the fact, by whom and when is Open (open question 1; `mgmt:catalog/contract/leave-administration`, its Open output "Notice of an absence to the member's team") | yes; the leave record stays in Payroll & benefits | when a long absence starts it |
| *Proposed.* The covering member's agreement | That the member who would cover agrees to cover | The member concerned, in person (no role in the graph stands for a member) | yes | always, before a cover arrangement is recorded |
| *Proposed.* The approval | That the proposed cover arrangement, or the recording of a dependency without cover, is approved | Business Support TMLU record keeper (*Proposed*; open question 3) | no | always, before anything is recorded |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The single-member dependencies found | Which responsibilities only one member can carry | Business Support TMLU record keeper; Business Support work coordinator | yes |
| The cover arrangement | Which member has agreed to cover which responsibility, and whether for an absence | Responsibilities & TMLUs; Project management (Business Support work coordinator, for replanning; `bss:journey/long-absence-cover`, stage 3) | yes; held in Responsibilities & TMLUs |
| The dependency without cover | Which responsibility has no member able to cover it; *Proposed:* not the holder | Business Support work coordinator (Team risk reporting, `bss:journey/key-person-cover-planning`, stage 4; `bss:journey/team-risk-reporting`, stage 1); the team, for its budget check and its consensus between a staffing need and outside help (steward survey, Team Management 9) | no |

## Preconditions

1. The team's responsibilities are allocated among its members and the allocation is held in Responsibilities & TMLUs (specification, all scenarios, Given; made true by `bss:capability/responsibility-allocation`, guarantee 1 of its contract).
2. Where the work starts from a long absence: the team knows that a member is, or will be, on long absence ("In a member's long absence the team arranges cover and does not administer the leave", Given; `mgmt:journey/long-absence`, stages 1 and 2 before stage 3). How the team comes to know is Open (open question 1).

## Guarantees

1. Each responsibility found to be carried by one member only ends with a recorded cover arrangement or a record that it has no cover ("A responsibility only one member can carry gets a second member able to cover it"; "A dependency left without cover stays visible and ends no employment"; `bss:journey/key-person-cover-planning`, outcome and stage 4).
2. *Proposed.* No cover arrangement is recorded until the member who would cover has agreed ("No cover arrangement is recorded without the covering member's agreement"; graph mode reason, a candidate).
3. *Proposed.* Nothing is recorded, as a cover arrangement or as a dependency without cover, until the Business Support TMLU record keeper has approved it (first and fourth scenarios; graph mode, a candidate).
4. In a long absence the team arranges cover for what only the absent member can carry; the capability administers no leave, determines no leave right and holds no reason for the absence ("In a member's long absence the team arranges cover and does not administer the leave"; domain map, Decisions from review, "Where does a team member's long absence sit?"; `mgmt:catalog/contract/leave-administration`, guarantees 4 and 5).
5. *Proposed:* A dependency without cover is shown to the Business Support work coordinator; recording it opens no vacancy, states no staffing need and changes no employment ("A dependency left without cover stays visible and ends no employment"; `mgmt:catalog/invariant/only-management-ends-employment`).
6. The capability holds and grants no access, emergency access included (entry, Exceptions; `bss:catalog/policy/emergency-access-not-held-in-identity-access-management`; `bss:catalog/policy/access-follows-access-policy`). No scenario.
7. When no present member can cover, the dependency without cover goes to the team, which makes its own budget check and then decides by consensus between a staffing need passed to Membership & hiring and outside help within its limits; this capability makes neither decision ("When no present member can cover, the team decides after its budget check"; steward survey, Team Management 9).

## Error behaviour

Codes marked (exists) are in the team's [`errors.md`](errors.md); the others are new with this contract. `bss.undecided.own-cover-no-member-able` is no longer used: what follows when no present member can cover is settled (guarantee 7; steward survey, Team Management 9), and it is not an error.

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| The team's allocation of responsibilities is not held in Responsibilities & TMLUs | `bss.not-ready.own-responsibilities-not-allocated` | No dependency is listed and nothing is recorded | Have the responsibilities allocated (Responsibility allocation), then start again |
| *Proposed.* A cover arrangement is to be recorded and the member who would cover has not agreed | `bss.not-ready.own-cover-member-not-agreed` | No cover arrangement is recorded; the responsibility still shows as depending on a single member (guarantee 2) | Ask the member, or propose another member |
| *Proposed.* The Business Support TMLU record keeper has not approved the cover arrangement, or the recording of a dependency without cover | `bss.not-ready.own-cover-not-approved` | Nothing is recorded (guarantee 3) | Put the proposal to the Business Support TMLU record keeper |
| The capability is asked to administer or explain the leave, or to settle anything of the employment side | `bss.not-permitted.employment-side-not-handled-in-team` (exists) | Nothing of the leave or the employment is changed or disclosed (guarantee 4) | Payroll & benefits for a leave; Employment & separation for a departure (Management Team) |
| *Proposed.* Cover is asked for an absence, and no source says whether it is a long absence | `bss.undecided.own-long-absence-not-defined` | Open: no length is defined | Stop and raise the open question (open question 4) |
| *Proposed.* The team is to learn of a long absence and no source says how or what it is told | `bss.undecided.departure-or-absence-notice-to-team` (exists) | Open; no reason for an absence is taken in | Stop and raise the open question (open question 1) |
| *Proposed.* It must be known whether arranging cover in a long absence is this capability's or Member departure handover's | `bss.undecided.own-cover-and-departure-handover-split` | Open; nothing is recorded twice on the caller's assumption | Stop and raise the open question (open question 2) |
| *Proposed.* Cover is to end because the absent member returns | `bss.undecided.return-from-long-absence` (exists) | Open; the cover stands | Stop and raise the open question (open question 7) |

## Rules enforced

No policy or invariant in the Business Support catalog governs the cover itself.

- `mgmt:catalog/invariant/only-management-ends-employment`: guarantee 5 and the error `bss.not-permitted.employment-side-not-handled-in-team`.
- Business Support domain map, Decisions from review, "Where does a team member's long absence sit?": precondition 2 and guarantee 4. "Who holds the company-wide view of key-person dependency?": the capability as a whole.
- `bss:catalog/policy/emergency-access-not-held-in-identity-access-management` and `bss:catalog/policy/access-follows-access-policy`: guarantee 6.

Guarantees 2 and 3 rest on the graph's mode and mode reason, which are candidates. Guarantee 7 rests on the steward survey, Team Management 9 (7 December 2026).

## Related capabilities

Edges to capabilities of `mgmt:journey/long-absence`, and one edge that rests on the steward survey (Team Management 9), at the end of the table.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| `mgmt:capability/leave-administration` | precedes | `bss:capability/responsibility-cover-planning` | Notice of the absence and the leave rights (stages 1 and 2) come before cover in the team (stage 3); `bss:journey/long-absence-cover` "Comes from: Leave administration". Not `requires`: precondition 2 needs only that the team knows of the absence, and the leave administration contract leaves any notice to the team Open; the capability is also used with no absence |
| `bss:capability/responsibility-cover-planning` | precedes | `bss:capability/operating-budget-management` | Guarantee 7: when no present member can cover, the team makes its own budget check before its consensus between a staffing need and outside help (steward survey, Team Management 9; graph edge resting on it). Mere order: this capability makes neither decision |

Not reported: `parallel_with` the other teams' capabilities of stage 3 (`pt:capability/long-absence-cover`, `tech:capability/responsibility-cover-planning`, `mgmt:capability/responsibility-deputy-cover`). For one absence only the absent member's own team acts, so they are alternatives, not parallel work; no source relates them. No edge to `mgmt:capability/well-being-programmes`, `mgmt:capability/payroll-processing` or `mgmt:capability/benefits-administration`: nothing of the cover reaches them.

## Links

- Capability entry: [`../capabilities/responsibility-cover-planning.md`](../capabilities/responsibility-cover-planning.md)
- Specification: [`../specifications/responsibility-cover-planning.feature`](../specifications/responsibility-cover-planning.feature)
- Rules: [`only-management-ends-employment`](../../../management/knowledge-catalog/invariants/only-management-ends-employment.md); [`emergency-access-not-held-in-identity-access-management`](../policies/emergency-access-not-held-in-identity-access-management.md); [`access-follows-access-policy`](../policies/access-follows-access-policy.md)
- Decisions: Business Support domain map, Decisions from review: "Who holds the company-wide view of key-person dependency?"; "Where does a team member's long absence sit?".
- Capability contracts beside it: [`member-departure-handover.md`](member-departure-handover.md), [`responsibility-allocation.md`](responsibility-allocation.md); the Management Team's [`leave-administration.md`](../../../management/knowledge-catalog/contracts/leave-administration.md); the Technical Team's [`responsibility-cover-planning.md`](../../../technical/knowledge-catalog/contracts/responsibility-cover-planning.md) for the same stage.
- Cross-domain contracts it relies on: none exists, and none was written. The fact of a long absence comes from Payroll & benefits on its own context-map row; whether a cross-domain contract realizes that row is Open. No context-map row carries the service levels that cover protects, or the view of single-member work (open question 1).

## Open questions

1. No context-map row links Responsibilities & TMLUs (Business Support Team) with Service catalog & service levels or with Project management; the fact of a long absence comes from Payroll & benefits on its own row. Those rows of the tables above rest on the graph and the journeys only. What the notice holds is the Management Team's to decide; "never the reason" is this contract's own input wording.
2. Where this capability ends and Member departure handover starts in a long absence (entry, open question 2). The two contracts' guarantees overlap: handover guarantee 4 ("the member's responsibilities are covered by remaining members for the absence") and guarantee 4 here.
3. What the record keeper's approval covers beyond the covering member's agreement, on what grounds it may be withheld, and whether it is wanted at all.
4. What counts as a long absence.
5. Settled; no longer open: when no present member can cover, the team makes its budget check and then decides by consensus between a staffing need and outside help within its limits (guarantee 7; steward survey, Team Management 9, 7 December 2026). Still open: how the dependency reaches Membership & hiring and Team budget & profit-share allocation (no graph relation, same domain).
6. Whether a cover arrangement revises the covering member's TMLU, and how cover is built through knowledge transfer.
7. How cover ends on the member's return, or when the member does not return.
8. Guarantee 6 has no scenario.
9. Leave law: none is stated. US federal law first, then the states involved, which are not listed; Canada differs by province. The RAG holds no source on what an employer may tell a team about a member's absence.
