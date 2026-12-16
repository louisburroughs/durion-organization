---
id: bss:catalog/contract/staffing-needs-identification
status: accepted
steward: bss:role/bss-membership-coordinator
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: bss:capability/staffing-needs-identification
graph_nodes: [bss:capability/staffing-needs-identification]
sources:
  - bss:catalog/capability/staffing-needs-identification
  - bss:catalog/specification/staffing-needs-identification
  - pt:catalog/invariant/consensus-not-voting
  - mgmt:catalog/policy/hiring-within-corporate-procedures
  - ontologies/business-support/domain-models/domain-map.md
  - ontologies/business-support/domain-models/context-map.md
  - ontologies/business-support/domain-models/journey-map.md
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Team Management 4)
  - ontologies/management/domain-models/decisions-steward-survey.md (Team Management 15)
  - ontologies/management/domain-models/decisions-steward-survey.md (Human Resources 15)
---

# Staffing needs identification: capability contract

Promises the Business Support Team that a stated staffing need states the skills and roles it lacks, was worked out from service demand and members' commitments, and had its wording confirmed by a person before it was passed on; and that stating a need decides nothing: the need goes to the budget check (stage 2) and then to the team's consensus decision on opening a vacancy (stage 3), and is not a consensus decision of its own (decision of 5 December 2026, Management domain map, Decisions from review). It sits in **Membership & hiring** (Business Support Team, Team Management) and is used at stage 1 of `bss:journey/member-hiring`. The grouping of inputs and outputs is *Proposed*.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The demand view | The demand for the Business Support Team's services | Service usage & demand reporting (Service Management domain); Service demand analyst | no | always |
| The view of work against commitments | Where the team's work exceeds its members' commitments | Project management; Business Support work coordinator | yes, where it shows one member's commitments; held in the team's own records (Project management; Responsibilities & TMLUs) | always |
| Workforce planning for the company | People strategy and workforce planning; it informs the team's need and binds it to nothing (Management steward survey, Human Resources 15) | Talent acquisition, Management Team. No context-map row (open question 1) | no | when the team uses it; never a condition |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The drafted staffing need | The skills and roles the team lacks, as drafted | Business Support membership coordinator | no |
| The stated staffing need | The skills and roles the team lacks, with its wording confirmed by the accountable role (not an approval for the team) | Team budget & profit-share allocation (Operating budget management), for the check at stage 2; then Consensus decisions & escalation (Consensus decision-making), for the decision on opening a vacancy at stage 3 | no |
| No staffing need | That no need was stated | Membership & hiring | no |

## Preconditions

1. A view of the demand for the team's services exists (specification, Background; graph, relates_to Service usage & demand reporting).
2. A view of where the team's work exceeds its members' commitments exists (specification, Background; graph, the work coordinator's contribution).

## Guarantees

1. A stated staffing need states the skills and roles the team lacks, worked out from the two views, and goes to the check of the planned hire against the team budget ("A staffing need is stated from demand and commitments").
2. A drafted staffing need is not passed on to the budget check until the Business Support membership coordinator confirms its wording; until then nothing changes. The confirmation is of the record, not an approval for the team, and no separate approval or consensus on the need is asked for ("A drafted staffing need is not passed on until a person confirms its wording"; steward survey, Team Management 4).
3. Stating a staffing need opens no vacancy and decides nothing: what to do about the need is the team's consensus decision on opening a vacancy, at stage 3, after the budget check ("Stating a staffing need does not open a vacancy").
4. A staffing need names skills and roles, never a member or a candidate ("A staffing need names skills and roles, not a person").
5. No role approves a stated staffing need: once its wording is confirmed (guarantee 2) it goes straight to the team's own budget check, and declining a draft's wording does not stop a member from stating the need ("No role approves a stated staffing need"; Management steward survey, Team Management 15).
6. The company's people strategy and workforce plan inform the need and bind it to nothing; a need that differs from the plan is stated all the same ("The company's workforce plan informs the need and binds it to nothing"; Management steward survey, Human Resources 15).

## Error behaviour

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| *Proposed.* The demand view or the view of work against commitments is missing | `bss.not-ready.staffing-need-inputs-missing` | No staffing need is drafted | Obtain the missing view (Service usage & demand reporting; Project management), then start again |
| A drafted staffing need is to be passed on to the budget check and the accountable role has not confirmed its wording | `bss.not-ready.staffing-need-not-approved` | The need is not passed on (guarantee 2) | Ask the Business Support membership coordinator to confirm or decline the draft's wording |
| *Proposed.* Whether a shortfall counts as a staffing need cannot be told, because no measure is defined | `bss.undecided.staffing-need-measure` | Open | Stops and raises the open question (entry, open question 2) |

## Rules enforced

- `pt:catalog/invariant/consensus-not-voting` (points 1 and 2, as far as the Business Support domain map and the operating model extend them to this team): guarantee 3, for the decision on opening a vacancy. The capability never decides for the team.
- `mgmt:catalog/policy/hiring-within-corporate-procedures`: nothing is enforced here; a vacancy that follows a need is opened within the procedures, outside this capability.

## Related capabilities

Edges to capabilities of `bss:journey/member-hiring`. The last row rests on the decision of 5 December 2026 (Management domain map, Decisions from review); it replaces the earlier row in which this capability `triggers` Consensus decision-making, which no longer holds.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| Team capacity planning (`bss:capability/team-capacity-planning`) | precedes | Staffing needs identification | Same stage here; in `bss:journey/capacity-and-staffing-review`, which this journey comes from, the comparison of demand with capacity (stage 1) comes before the staffing need (stage 2). Mere order: no source says which capability supplies the view in precondition 2 |
| Staffing needs identification | requires | Demand and capacity planning (`bss:capability/demand-and-capacity-planning`) | Precondition 1: a view of the demand for the team's services exists, and it comes from Service usage & demand reporting, where this capability sits (Inputs, "The demand view"; graph edge of the same type). Replaces the earlier `precedes` row, which treated the pair as mere order |
| Staffing needs identification | precedes | Operating budget management (`bss:capability/operating-budget-management`) | Guarantee 1: the stated need goes to the budget check (stage 1 before stage 2); the consensus on opening a vacancy follows the check, at stage 3 |

## Links

- Capability entry: [`../capabilities/staffing-needs-identification.md`](../capabilities/staffing-needs-identification.md)
- Specification: [`../specifications/staffing-needs-identification.feature`](../specifications/staffing-needs-identification.feature)
- Rules: [`consensus-not-voting`](../../../product-team/knowledge-catalog/invariants/consensus-not-voting.md), [`hiring-within-corporate-procedures`](../../../management/knowledge-catalog/policies/hiring-within-corporate-procedures.md)
- Decisions: Business Support domain map, Decisions from review, "How does Business Support run itself?"; Management domain map, Decisions from review, 5 December 2026 ("In hiring a team member, is the need for a new member agreed by consensus before the budget check?").
- Common version: [`common-need-identification`](../../../management/knowledge-catalog/contracts/common-need-identification.md) (Management catalog), the slot this capability fills.
- Cross-domain contracts it relies on: none exists. No context-map row carries the demand view or workforce planning into Membership & hiring.

## Open questions

1. No context-map row carries the demand view from Service usage & demand reporting, or workforce planning from Talent acquisition, into Membership & hiring. No cross-domain contract was written and the tool design has no event.
2. What makes a shortfall a staffing need is not defined.
3. Settled; no longer open: the accountable role confirms the wording of the drafted need before it goes to the budget check; it is not an approval for the team (guarantee 2; steward survey, Team Management 4).
4. Settled; no longer open: the company's workforce planning informs the team's need and binds it to nothing (guarantee 6; Management steward survey, Human Resources 15, 7 December 2026).
5. Which capability in Project management supplies the view of work against commitments.
6. What is recorded when no staffing need is stated, and for how long, is not recorded.
