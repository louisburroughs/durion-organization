---
id: bss:catalog/contract/team-usage-reporting
status: draft
steward: TBD
version: 0.1.0
supersedes:
contract_kind: capability
capability: bss:capability/team-usage-reporting
graph_nodes: [bss:capability/team-usage-reporting]
sources:
  - bss:catalog/capability/team-usage-reporting
  - bss:catalog/specification/team-usage-reporting
  - bss:catalog/policy/usage-is-not-a-basis-for-charging
  - ontologies/business-support/domain-models/domain-map.md
  - ontologies/business-support/domain-models/context-map.md
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/business-support/domain-models/journey-map.md
  - ontologies/business-support/knowledge-graph/graph.yaml
---

# Team usage reporting: capability contract

Promises each Product Team a usage report, drawn from its recorded service usage, that it can read beside its own budget and P&L; and promises every team that a usage report is never a basis for charging and carries no coaching or TMLU content. In the journey *Reviewing team capacity against demand* (`bss:journey/capacity-and-staffing-review`, stage 1) it promises that the reports issued are to hand for the comparison of demand with capacity.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| Recorded service usage | What a team has requested and used of Business Support's services (context map: "Requests are recorded as usage") | Service usage & demand reporting (Service usage recording); Service request coordinator supplies "the recorded requests behind each report" (graph) | no. Open: whether a usage record names the person who asked (entry, Personal data) | always |
| The reporting period | The period a usage report covers | Open: no reporting period is defined (entry, open question 3) | no | always |
| A team's wish to read its usage report | That a role of the team the report is about asks for it. An input fact, not a request Business Support approves | Team finance steward (`pt:role/team-finance-steward`), Team budget & P&L, Product Team | no | when a report is read |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The usage report | What one team requested and used of Business Support's services in a reporting period, as information and never as a charge | Team budget & P&L, Product Team (context-map row "usage reports"; cross-domain contract below) | no |
| The usage reports issued | The same reports, to hand for the comparison of demand with capacity | Service demand analyst, Service usage & demand reporting (journey stage 1). Open: Project management in Team Management, where no context-map row reaches (open question 1) | no |

## Preconditions

1. The team's requests for Business Support services have been recorded as service usage (`bss:capability/service-usage-recording`; context map, "Requests are recorded as usage"; specification, first scenario).
2. A usage report has been issued before it is read (specification, second and fifth scenarios).

## Guarantees

1. A usage report shows what the team requested and used of Business Support's services and rests on the recorded service usage only ("A team's usage report is drawn from its recorded service usage").
2. An issued usage report is available to the team it is about, to read beside its own budget and P&L; reading it asks the team to approve nothing ("The usage report reaches the team it is about"; both context maps, row "usage reports").
3. A usage report is never provided as a basis for charging a team, and no team is charged for its use of Business Support services ("A usage report is never a basis for charging a team").
4. A usage report carries no content of any coaching and no content of any TMLU ("Coaching and TMLU content does not appear in a usage report"; context map, design principle 3).
5. The usage reports issued are to hand for the Service demand analyst beside the demand view when Business Support compares demand with its capacity ("Usage reports are to hand when Business Support compares demand with its capacity"; journey stage 1).
6. A usage report never decides how a gap between demand and capacity is closed; that remains the team's decision by consensus (same scenario; journey stage 3).

## Error behaviour

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| No service usage has been recorded to draw the report from | `bss.not-ready.service-usage-not-recorded` | No usage report is issued from nothing. Open: whether a team with no usage in the period still gets a report | Have the requests recorded as usage (Service usage recording), then ask again |
| A usage report is asked for and none has been issued for that team and reporting period | `bss.not-found.usage-report-not-issued` | Nothing is returned in its place | Ask again once the report has been issued |
| A usage report is asked for as a basis for charging a team | `bss.declined.usage-not-a-basis-for-charging` | The report is not provided for that purpose; no team is charged (guarantee 3) | Nothing; teams are not charged for Business Support's services |
| A report is to be issued and no reporting period is defined | `bss.undecided.usage-reporting-period` | Open | Stops and raises the open question (entry, open question 3) |
| The use of a confidential service is to be shown in a usage report | `bss.undecided.confidential-service-use-in-usage-report` | No coaching or TMLU content is shown (guarantee 4); how the use itself is shown is open | Stops and raises the open question (entry, open question 6) |
| A team's usage report is asked for by someone outside that team and outside the Service demand analyst role | `bss.undecided.usage-report-readers` | The report stays available to the team it is about (guarantee 2) | Stops and raises the open question (entry, open question 1) |
| A usage report is to be issued to the Technical Team, the Management Team or the Business Support Team itself | `bss.undecided.usage-report-for-non-product-team` | Open: no context-map row carries it | Stops and raises the open question (entry, open question 2) |

## Rules enforced

- `bss:catalog/policy/usage-is-not-a-basis-for-charging`: guarantee 3 and the decline.
- The confidentiality wall around coaching, and teams keeping their own TMLU records (context map, design principle 3; no catalog entry yet): guarantee 4.
- `pt:catalog/invariant/consensus-not-voting` (worded for a Product Team; for Business Support the domain map's "Making the team's own collective decisions by consensus"): guarantee 6.

## Related capabilities

Edges inside `bss:journey/capacity-and-staffing-review` only.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| Team usage reporting | parallel_with | Demand and capacity planning (`bss:capability/demand-and-capacity-planning`) | Both are used in stage 1 and both rest on the same recorded service usage; neither contract takes the other's result as a precondition (journey stage 1; the two contracts' precondition 1) |

No edge to Team capacity planning is reported: its contract takes the view of expected demand as its input and does not name usage reports. Service usage recording (`bss:capability/service-usage-recording`) makes precondition 1 true but is not used by this journey, so no edge is reported.

## Links

- Capability entry: [`../capabilities/team-usage-reporting.md`](../capabilities/team-usage-reporting.md)
- Specification: [`../specifications/team-usage-reporting.feature`](../specifications/team-usage-reporting.feature)
- Rules: [`../policies/usage-is-not-a-basis-for-charging.md`](../policies/usage-is-not-a-basis-for-charging.md)
- Decisions: Business Support domain map, Scope decisions, "Funding"; Decisions from review, "How does Business Support run itself?" and "What is shared on escalation?"
- Cross-domain contracts it relies on: [`service-usage-demand-reporting-to-team-budget-pl-usage-reports.md`](service-usage-demand-reporting-to-team-budget-pl-usage-reports.md) (draft, written with this contract).

## Open questions

1. Who besides the team a report is about may read it, and whether usage reports reach Project management in Team Management for the capacity review: no context-map row, so no cross-domain contract and no agreed message (entry, open questions 1 and 2). Guarantee 5 names only the Service demand analyst.
2. Usage reports for the Technical Team, the Management Team and the Business Support Team itself: the domain map says "each team"; the context maps carry the row for Product Teams only.
3. The reporting period, the rule a report is generated by, and whether usage reports follow the reporting standards (entry, open questions 3 and 4).
4. The plain-language summary AI may add: whether and how it is reviewed (entry, open question 5). No guarantee is written for it.
5. Whether a usage record holds personal data (entry, Personal data). If it does, the Inputs and Outputs tables change and Data Management & Security must review them.
6. A team with no usage in the period, and how the use of a confidential service is shown (entry, open question 6).
