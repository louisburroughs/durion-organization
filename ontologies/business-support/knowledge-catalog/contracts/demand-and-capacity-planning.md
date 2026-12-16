---
id: bss:catalog/contract/demand-and-capacity-planning
status: accepted
steward: bss:role/service-demand-analyst
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: bss:capability/demand-and-capacity-planning
graph_nodes: [bss:capability/demand-and-capacity-planning]
sources:
  - bss:catalog/capability/demand-and-capacity-planning
  - bss:catalog/specification/demand-and-capacity-planning
  - bss:catalog/policy/usage-is-not-a-basis-for-charging
  - pt:catalog/invariant/consensus-not-voting
  - ontologies/business-support/domain-models/domain-map.md
  - ontologies/business-support/domain-models/context-map.md
  - ontologies/business-support/domain-models/journey-map.md
  - ontologies/business-support/knowledge-graph/graph.yaml
---

# Demand and capacity planning: capability contract

Promises the Business Support Team an approved demand view, drawn from recorded service usage, that shows where its capacity is needed; and promises every team that the view is never a basis for charging and never decides a hire. Limited to the journey *Hiring a Business Support Team member* (`bss:journey/member-hiring`, stage 1).

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| Recorded service usage | What each team has requested and used of Business Support's services (context map: "Requests are recorded as usage") | Service usage & demand reporting (Service usage recording); the requests come from Service catalog & service levels | no. Open: whether a usage record names the person who asked (entry, Personal data) | always |
| *Proposed.* Unmet and unlisted requests | Requests Business Support could not meet or does not list | Open | no | Open (entry, open question 5) |
| *Proposed.* Demand that does not show in usage | New ventures, retiring products, new obligations | Open: no defined route | no | Open (entry, open question 5) |
| *Proposed.* The approval of the demand view | That the Service demand analyst has approved a proposed demand view | Service demand analyst (`bss:role/service-demand-analyst`) | no | before the view is relied on |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| *Proposed.* The proposed demand view | A view of demand made from recorded service usage, awaiting approval | Service demand analyst | no |
| The approved demand view | Where Business Support's capacity is needed (context map: "Usage shows where capacity is needed") | Service catalog & service levels (context-map row "demand for capacity planning"); Project management and Membership & hiring in Team Management (graph and journey only: no context-map row, see open question 1) | no |

## Preconditions

1. Requests for Business Support services have been recorded as service usage (`bss:capability/service-usage-recording`; context map, "Requests are recorded as usage"; specification, first scenario).
2. *Proposed.* A demand view has been proposed before one is approved (specification, second scenario).

## Guarantees

1. The demand view rests on recorded service usage and shows where Business Support's capacity is needed ("A demand view is drawn from recorded usage").
2. *Proposed.* A demand view is relied on for planning only once the Service demand analyst has approved it; one that has not been approved is not relied on ("A demand view is relied on only once the Service demand analyst has approved it"; graph, mode).
3. The approved demand view is available to the Business Support Team's own capacity planning and to the identification of its staffing need ("The demand view informs the staffing need and leaves the decision with the team"; journey stage 1).
4. The demand view never decides that a vacancy is opened or that anyone is hired; that remains the team's decision by consensus ("The demand view informs the staffing need and leaves the decision with the team"; journey stage 2).
5. The demand view is never provided as a basis for charging a team ("The demand view is never a basis for charging a team").
6. The demand view carries no content of any coaching ("Coaching content does not appear in the demand view"; context map, design principle 3).

## Error behaviour

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| *Proposed.* No service usage has been recorded to draw a demand view from | `bss.not-ready.service-usage-not-recorded` | No demand view is proposed from nothing. Open: what stands in for usage for a new service | Have the requests recorded as usage (Service usage recording), then ask again |
| *Proposed.* A demand view is read or relied on and none has been approved | `bss.not-ready.demand-view-not-approved` | No unapproved view is relied on (guarantee 2) | Ask the Service demand analyst for the approval. Open: what happens when a view is not approved |
| The demand view is asked for as a basis for charging a team | `bss.declined.usage-not-a-basis-for-charging` | The view is not provided for that purpose; no team is charged (guarantee 5) | Nothing; teams are not charged for Business Support's services |
| *Proposed.* Unmet or unlisted requests are to be counted in the demand view | `bss.undecided.unmet-requests-in-demand-view` | The view rests on recorded usage only (guarantee 1) | Stops and raises the open question (entry, open question 5) |
| *Proposed.* Demand that does not show in usage is to be counted in the demand view | `bss.undecided.demand-from-outside-usage` | The view rests on recorded usage only (guarantee 1) | Stops and raises the open question (entry, open question 5) |
| *Proposed.* The demand view is to be handed to Team Management as an agreed message | `bss.undecided.demand-view-handover-message` | Open: no context-map row and no cross-domain contract carries it | Stops and raises the open question (open question 1) |

## Rules enforced

- `bss:catalog/policy/usage-is-not-a-basis-for-charging`: guarantee 5 and the decline.
- `pt:catalog/invariant/consensus-not-voting` (worded for a Product Team; for Business Support the domain map's "Making the team's own collective decisions by consensus"): guarantee 4.
- The confidentiality wall around coaching (context map, design principle 3; no catalog entry yet): guarantee 6.

## Related capabilities

Edges inside `bss:journey/member-hiring` only. Both rest on the graph's descriptions of the other capabilities, whose contracts belong to Team Management; they are reported here because this capability is the one required.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| Team capacity planning (`bss:capability/team-capacity-planning`) | requires | Demand and capacity planning | It balances the team's capacity "against expected demand for its services"; the demand view is where that demand comes from (graph descriptions; stage 1) |
| Staffing needs identification (`bss:capability/staffing-needs-identification`) | requires | Demand and capacity planning | It works out the skills and roles the team lacks "from service demand and members' commitments" (graph description; stage 1) |

Service usage recording (`bss:capability/service-usage-recording`) makes precondition 1 true but is not used by this journey, so no edge is reported.

## Links

- Capability entry: [`../capabilities/demand-and-capacity-planning.md`](../capabilities/demand-and-capacity-planning.md)
- Specification: [`../specifications/demand-and-capacity-planning.feature`](../specifications/demand-and-capacity-planning.feature)
- Rules: [`../policies/usage-is-not-a-basis-for-charging.md`](../policies/usage-is-not-a-basis-for-charging.md)
- Decisions: Business Support domain map, Scope decisions, "Funding"; Decisions from review, "How does Business Support run itself?" and "What is shared on escalation?"
- Cross-domain contracts it relies on: none. The row "demand for capacity planning" is inside the Service Management domain, where subdomains share a model; no row reaches Team Management.

## Open questions

1. No context-map row carries the demand view from Service usage & demand reporting to Team Management (Project management, Membership & hiring); the context map says the Team Management subdomains have no recorded links yet. No cross-domain contract was written.
2. What the Service demand analyst's approval covers: the demand view (as written here), or also where capacity goes, as the graph's reason for the mode suggests (entry, open question 1). Guarantee 4 follows the journey's stage 2.
3. What happens when a proposed demand view is not approved is not recorded; no decline is written.
4. Where this capability ends and Team capacity planning starts (entry, open question 4): the two `requires` edges assume the demand view is produced here and the balance against capacity is struck there.
5. Whether a usage record holds personal data (entry, Personal data). If it does, the Inputs table changes and Data Management & Security must review it.
6. Planning period, unmet requests, demand from outside usage, and how coaching demand is shown: entry, open questions 5 to 7.
