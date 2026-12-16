---
id: bss:catalog/contract/team-capacity-planning
status: accepted
steward: bss:role/bss-work-coordinator
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: bss:capability/team-capacity-planning
graph_nodes: [bss:capability/team-capacity-planning]
sources:
  - bss:catalog/capability/team-capacity-planning
  - bss:catalog/specification/team-capacity-planning
  - pt:catalog/invariant/consensus-not-voting
  - ontologies/business-support/domain-models/domain-map.md
  - ontologies/business-support/domain-models/context-map.md
  - ontologies/business-support/domain-models/journey-map.md
  - ontologies/business-support/knowledge-graph/graph.yaml
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Team Management 4)
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Team Management 9)
---

# Team capacity planning: capability contract

Promises the Business Support Team a balance, agreed by its consensus, of its available capacity against expected demand for its services, in which a shortfall is shown and made known as a possible staffing need; and promises its members that no balance changes their workload before the team has agreed it and that a shortfall alone opens no vacancy and engages no outside help. It sits in **Project management** (Business Support Team, Team Management). The grouping of inputs and outputs is *Proposed*.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The view of expected demand | Expected demand for the team's services, drawn from usage. Never a basis for charging a team (domain map) | Service usage & demand reporting, Service Management (Demand and capacity planning). Open: no context-map row carries it to Project management | no | always |
| The team's available capacity | What the team can carry. Open: what it is measured from (entry, open question 1) | Project management; members' commitments are held in Responsibilities & TMLUs, the team's own records | yes, where it rests on a member's commitments; no TMLU content is handed over | always |
| The team's agreement of the balance | That the team has agreed the drafted capacity balance by consensus (steward survey, Team Management 4) | Consensus decisions & escalation (Consensus decision-making); the Business Support work coordinator confirms that the record matches what the team agreed | no | always, before the balance stands |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The agreed capacity balance | Whether available capacity covers expected demand, and where it falls short | Project management (the team's work planning) | no |
| The capacity shortfall, as a possible staffing need | That demand exceeds capacity, and for which services | Membership & hiring (Staffing needs identification); Business Support membership coordinator | no |

## Preconditions

1. A view of expected demand for the team's services exists (specification, Background; made true by `bss:capability/demand-and-capacity-planning`, graph edge "source of demand for capacity planning").
2. The team's available capacity is set out (specification, Background). Open: which capability makes it true (entry, open question 1).

## Guarantees

1. Where expected demand is more than available capacity, the agreed balance shows the shortfall, and the shortfall is made known to the Business Support membership coordinator as a possible staffing need ("A capacity shortfall is shown and made known as a possible staffing need").
2. Where available capacity covers expected demand, the balance shows no shortfall and no possible staffing need is made known from it ("Capacity that covers demand raises no staffing need").
3. A balance the team has not agreed by consensus does not stand and changes no member's workload; the work coordinator drafts it and confirms the record's wording but never makes it stand alone ("A capacity balance the team has not agreed changes nobody's workload"; "The work coordinator drafts the balance and confirms the record, but does not approve it alone"; steward survey, Team Management 4).
4. A shortfall never opens a vacancy by itself: what to do about it remains the team's own decision by consensus ("A capacity shortfall does not itself open a vacancy").
5. A shortfall is met only by the team's consensus choice between a staffing need passed to Membership & hiring and outside help within its limits, taken after its own budget check in both cases ("The team chooses between a staffing need and outside help after its own budget check"; steward survey, Team Management 9).

## Error behaviour

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| *Proposed.* No view of expected demand exists | `bss.not-ready.demand-view-missing` | No balance is drafted | Ask for the view of demand (Demand and capacity planning), then ask again |
| *Proposed.* The team's available capacity is not set out | `bss.not-ready.team-capacity-not-set-out` | No balance is drafted | Set it out in Project management, then ask again |
| A balance is asked for and the drafted one has not been agreed by the team | `bss.not-ready.capacity-balance-not-approved` | The draft does not stand (guarantee 3) | Take the draft to the team's consensus decision |
| The team does not agree the draft | `bss.declined.capacity-balance-not-accepted` | The draft does not stand; any earlier agreed balance still does | Change the draft and propose it again |
| *Proposed.* No rule says how capacity and demand are measured, or when a difference is a shortfall | `bss.undecided.capacity-shortfall-measure` | Open | Stops and raises the open question (entry, open questions 1 and 2) |

## Rules enforced

- `pt:catalog/invariant/consensus-not-voting` (point 1, as far as the Business Support domain map and the operating model extend it to this team): guarantees 3, 4 and 5.

No policy or invariant in a catalog states that the balance is agreed by consensus (guarantee 3) or that outside help follows the budget check (guarantee 5); they rest on the steward survey, Team Management 4 and 9.

## Related capabilities

Edges to capabilities of `bss:journey/member-hiring`, and one edge that rests on the steward survey (Team Management 9), at the end of the table.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| Team capacity planning | requires | Demand and capacity planning (`bss:capability/demand-and-capacity-planning`) | Precondition 1: the view of expected demand is produced there (graph edge to Service usage & demand reporting, "source of demand for capacity planning") |
| Team capacity planning | precedes | Staffing needs identification (`bss:capability/staffing-needs-identification`) | Guarantee 1; `bss:journey/capacity-and-staffing-review`, stages 1 and 2. Mere order here: that capability's contract is written by another run and says whether it requires the shortfall |
| Team capacity planning | precedes | Operating budget management (`bss:capability/operating-budget-management`) | Guarantee 5: a shortfall is met only by the team's consensus choice between a staffing need and outside help, after its own budget check (steward survey, Team Management 9; graph edge resting on it). Mere order |

## Links

- Capability entry: [`../capabilities/team-capacity-planning.md`](../capabilities/team-capacity-planning.md)
- Specification: [`../specifications/team-capacity-planning.feature`](../specifications/team-capacity-planning.feature)
- Rules: [`consensus-not-voting`](../../../product-team/knowledge-catalog/invariants/consensus-not-voting.md)
- Decisions: Business Support domain map, Decisions from review, "How does Business Support run itself?".
- Cross-domain contracts it relies on: none exists. No context-map row links Service usage & demand reporting to Project management.

## Open questions

1. No context-map row carries the view of expected demand from Service usage & demand reporting to Project management, so no cross-domain contract was written and the tool design has no event.
2. What available capacity is measured from, and which capability sets it out (precondition 2).
3. How capacity and demand are measured, and when a difference is a shortfall or a lasting one.
4. Settled; no longer open: the balance is agreed by the team's consensus, and the work coordinator confirms that the record matches it (steward survey, Team Management 4). The tool design names the work coordinator as the role that confirms the record.
5. The shortfall goes to Membership & hiring inside Team Management, where subdomains may share a model; no agreed message is defined.
6. Partly settled: guarantee 5's edge to Operating budget management (`bss:capability/operating-budget-management`) is now in the graph and the table (contract-tables review, G2-170). Still no typed edge to the outside-help capabilities; listed for the graph.
