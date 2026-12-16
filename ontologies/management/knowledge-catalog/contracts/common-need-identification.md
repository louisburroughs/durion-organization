---
id: mgmt:catalog/contract/common-need-identification
status: accepted
steward: mgmt:role/management-membership-steward
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: mgmt:capability/common-need-identification
graph_nodes: [mgmt:capability/common-need-identification]
sources:
  - mgmt:catalog/capability/common-need-identification
  - mgmt:catalog/specification/common-need-identification
  - bss:catalog/contract/staffing-needs-identification
  - pt:catalog/invariant/consensus-not-voting
  - mgmt:catalog/policy/hiring-within-corporate-procedures
  - ontologies/management/domain-models/domain-map.md
  - ontologies/management/domain-models/journey-map.md
  - ontologies/management/domain-models/decisions-steward-survey.md (Team Management 15)
---

# Need identification (common): capability contract

Promises the team that a stated membership need says what the team lacks and what a new member is needed for, and that stating a need decides nothing: the need goes to the budget check (stage 2) and then to the team's consensus decision on opening a vacancy (stage 3), and is not a consensus decision of its own (decision of 5 December 2026, Management domain map, Decisions from review). A slot's contract: written once for "the team"; each team's filler binds its own subdomain and roles and records its differences. Used at stage 1 of `mgmt:journey/common-member-hiring`. The grouping of inputs and outputs is *Proposed*.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The team's views of its work, responsibilities and members' commitments | Where the team's work or responsibilities exceed what its members have committed to. Which views is bound per team (entry, difference 2) | The team's own Team Management subdomains (bound per team) | yes, where a view shows one member's commitments; held in the team's own records | always |
| *Proposed.* Workforce planning for the company | People strategy and workforce planning. Open: how it bears on the team's need | Talent acquisition, Management Team | no | Open |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The stated membership need | What the team lacks and what a new member is needed for | The team's budget subdomain (Operating budget planning (common)), for the check at stage 2; then the team's Consensus decisions & escalation subdomain (Consensus decision-making (common)), for the decision on opening a vacancy at stage 3 | no |
| No membership need | That no need was stated | The team's Membership & hiring subdomain | no |

## Preconditions

1. The team's views of its work, responsibilities and members' commitments exist (specification, Background).

## Guarantees

1. A stated membership need says what the team lacks and what a new member is needed for, and goes to the check of the planned hire against the team budget ("A membership need is stated").
2. Stating a membership need opens no vacancy and decides nothing: what to do about the need is the team's consensus decision on opening a vacancy, at stage 3, after the budget check ("Stating a membership need does not open a vacancy").
3. A membership need names skills, roles or responsibilities, never a member or a candidate ("A membership need names no person").
4. In the Management, Business Support and Technical Teams no role approves a stated membership need: it goes straight to the team's own budget check. In a Product Team the Membership coordinator approves the drafted need, a recorded deviation of its hiring journey from the shape (The Board, round 5b, 15 December 2026; "No role approves a stated membership need"; steward survey decision, Team Management 15).

## Error behaviour

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| *Proposed.* A view the need is worked out from is missing | `mgmt.not-ready.membership-need-inputs-missing` | No membership need is stated | Obtain the missing view, then start again |
| *Proposed.* Whether a gap counts as a membership need cannot be told, because no measure is defined | `mgmt.undecided.membership-need-measure` | Open | Stop and raise the open question (entry, open question 1) |
| *Proposed.* The need appears to conflict with the company's workforce planning | `mgmt.undecided.membership-need-and-workforce-planning` | Open: no source says how the two relate | Stop and raise the open question (entry, open question 2) |

## Rules enforced

- `pt:catalog/invariant/consensus-not-voting` (points 1 and 2, as far as the sources extend them to every team): guarantee 2, for the decision on opening a vacancy. The capability never decides for the team.
- `mgmt:catalog/policy/hiring-within-corporate-procedures`: nothing is enforced here; a vacancy that follows a need is opened within the procedures, outside this capability.

## Related capabilities

Edges to capabilities of `mgmt:journey/common-member-hiring` only. The edge below rests on the decision of 5 December 2026, not on a filler's contract as first written: the Business Support filler's contract reported `triggers` Consensus decision-making, and was brought into line on 5 December 2026 (it now reports `precedes` Operating budget management).

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| Need identification (common) | precedes | Operating budget planning (common) (`mgmt:capability/common-operating-budget-planning`) | Guarantee 1: the stated need goes to the budget check (stage 1 before stage 2); the consensus on opening a vacancy follows the check, at stage 3 |

## Links

- Capability entry: [`../capabilities/common-need-identification.md`](../capabilities/common-need-identification.md)
- Specification: [`../specifications/common-need-identification.feature`](../specifications/common-need-identification.feature)
- Rules: [`consensus-not-voting`](../../../product-team/knowledge-catalog/invariants/consensus-not-voting.md), [`hiring-within-corporate-procedures`](../policies/hiring-within-corporate-procedures.md)
- Decisions: Management domain map, Decisions from review, 4 and 5 December 2026 (abstract and concrete journeys; a slot's entry, specification and contract are written once).
- Fillers' contracts: [`staffing-needs-identification`](../../../business-support/knowledge-catalog/contracts/staffing-needs-identification.md) (Business Support Team). The Technical and Management Teams' fillers have none yet; nor has the Product Team's filler (`pt:capability/membership-need-identification`, added by the decision of 5 December 2026 that every team fills every slot).
- Cross-domain contracts it relies on: none exists.

## Open questions

1. What makes a gap a membership need is not defined.
2. How the company's workforce planning bears on the team's need; the input is marked Open.
3. *Settled (Team Management 15; The Board, round 5b, 15 December 2026):* in the Management, Business Support and Technical Teams no role approves the drafted need; in a Product Team the Membership coordinator approves it, a recorded deviation; guarantee 4.
4. Which views the need is worked out from differs per team and is bound there (entry, difference 2).
5. What is recorded when no need is stated, and for how long.
