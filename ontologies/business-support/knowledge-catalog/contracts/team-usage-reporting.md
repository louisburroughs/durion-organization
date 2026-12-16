---
id: bss:catalog/contract/team-usage-reporting
status: accepted
steward: bss:role/service-demand-analyst
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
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
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Team Management other 17)
  - ontologies/management/domain-models/reviews/open-register-3/FINAL-SET.md (bss3-045, bss3-048; P-15; R-09)
  - ontologies/management/domain-models/reviews/open-register-4/FINAL-SET.md (bss4-056, bss4-057, bss4-058; R-14)
  - ontologies/management/domain-models/reviews/open-register-5/BOARD-ANSWERS.md (P-16, R-01)
  - pt:catalog/invariant/consensus-not-voting
---

# Team usage reporting: capability contract

Promises every team (each Product Team, the Technical Team, the Management Team and the Business Support Team itself) a usage report, drawn from its recorded service usage, that it can read beside its own budget and P&L, and that every team may read (Team Management other 17); and promises every team that a usage report is never a basis for charging, counts usage per team and per service only with no named individuals, and carries no coaching or TMLU content. In the journey *Reviewing team capacity against demand* (`bss:journey/capacity-and-staffing-review`, stage 1) it promises that the reports issued are to hand for the comparison of demand with capacity.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| Recorded service usage | What a team has requested and used of Business Support's services (context map: "Requests are recorded as usage") | Service usage & demand reporting (Service usage recording); Service request coordinator supplies "the recorded requests behind each report" (graph) | no: a usage record and a usage report keep only the team and the service and name no individual; the requester's name and the request as the team worded it are never copied into them (Team Management other 17; Q-110) | always |
| *Proposed.* The reporting period | The period a usage report covers | Open: no reporting period is defined (entry, open question 3) | no | always |
| A wish to read a usage report | That a role of any team asks for a team's usage report, its own or another team's (Team Management other 17). An input fact, not a request Business Support approves | Each team's budget steward, for its own team's report (R-09, bss3-077, The Board, 10 December 2026): Team finance steward (`pt:role/team-finance-steward`, Product Team), Business Support budget steward (`bss:role/bss-budget-steward`), Team budget steward (`tech:role/team-budget-steward`, Technical Team), Management budget steward (`mgmt:role/management-budget-steward`) | no | when a report is read |
| Whether the team has fewer than 5 members | Needed to apply the small-group rule (guarantees 9 and 10). Only yes or no ("fewer than 5") enters the report; the count itself is not copied into it | The team's own Membership & hiring, member count at the end of the reporting period, as a number only, with no names (bss4-056, fourth open register, 11 December 2026): `pt:subdomain/membership-hiring` (each Product Team), `tech:subdomain/membership-hiring`, `mgmt:subdomain/membership-hiring`, `bss:subdomain/membership-hiring`. Each team's membership role gives the count (R-01, fifth open register, The Board, 11 December 2026): `pt:role/membership-coordinator`, `tech:role/membership-coordinator`, `mgmt:role/management-membership-steward`, `bss:role/bss-membership-coordinator`; the Service demand analyst (`bss:role/service-demand-analyst`) receives it and uses it only for the small-group rule | no | always, when a report is issued |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The usage report | What one team requested and used of Business Support's services in a reporting period, counted per team and per service, as information and never as a charge | Every team (Team Management other 17): Team budget & P&L, Product Team (context-map row "usage reports"; cross-domain contract below); Team budget & profit-share allocation in the Technical Team, the Management Team and the Business Support Team (context-map rows drawn, receiving subdomain confirmed: C-11 item 5, Q-081; one cross-domain contract each, copied from the Product Team's, bss3-045) | no |
| The Business Support-wide total of confidential-service use | The use of confidential services (coaching, conflict coaching) by teams with fewer than 5 members, counted together in one total and never per team (P-15), from service request counts only, never from coaching records | Published in Service usage & demand reporting with the period's usage reports, as one line ("Confidential services used by teams with fewer than 5 members, all such teams together"), readable by every team that may read usage reports (guarantee 2) and used by the Service demand analyst for capacity; it names no team and no person; published only under guarantee 10 (bss4-057, fourth open register, 11 December 2026) | no |
| The reason a confidential-service line is withheld | Only when the line is withheld (guarantee 11): the periods and "withheld under P-15", never a count or a team; nothing is sent when the line is merged (P-16, option A, fifth open register, The Board, 11 December 2026) | Enterprise risk (`mgmt:subdomain/enterprise-risk`, Management Team). No context-map row is drawn yet; P-16 says one follows. Which operation and event carry it, and which role receives it, are not named | no |
| The usage reports issued | The same reports, to hand for the comparison of demand with capacity | Service demand analyst, Service usage & demand reporting (journey stage 1). Open: Project management in Team Management, where no context-map row reaches (open question 2) | no |

## Preconditions

1. The team's requests for Business Support services have been recorded as service usage (`bss:capability/service-usage-recording`; context map, "Requests are recorded as usage"; specification, first scenario).
2. A usage report has been issued before it is read (specification, second and fifth scenarios).

## Guarantees

1. A usage report shows what the team requested and used of Business Support's services and rests on the recorded service usage only ("A team's usage report is drawn from its recorded service usage").
2. An issued usage report is available to the team it is about, to read beside its own budget and P&L, and to every other team; reading it asks nobody to approve anything ("The usage report reaches the team it is about", "Every team may read every team's usage report"; both context maps, row "usage reports"; Team Management other 17).
3. A usage report is never provided as a basis for charging a team, and no team is charged for its use of Business Support services ("A usage report is never a basis for charging a team").
4. A usage report carries no content of any coaching and no content of any TMLU ("Coaching and TMLU content does not appear in a usage report"; context map, design principle 3).
5. The usage reports issued are to hand for the Service demand analyst beside the demand view when Business Support compares demand with its capacity ("Usage reports are to hand when Business Support compares demand with its capacity"; journey stage 1).
6. A usage report never decides how a gap between demand and capacity is closed; that remains the team's decision by consensus (same scenario; journey stage 3).
7. Every team receives a usage report: each Product Team, the Technical Team, the Management Team and the Business Support Team itself ("Every team receives a usage report"; Team Management other 17).
8. A usage report counts usage per team and per service only and names no individual, so it holds no personal data; the requester's name and the request as the team worded it are never copied into it ("A usage report counts per team and per service and names no one"; Team Management other 17; confirmed with Data Management & Security, Q-110, second confirmation cycle, 10 December 2026).
9. No group under 5 is reported. For a team with fewer than 5 members, its use of a confidential service (coaching, conflict coaching) is not shown in its usage report, per team or per service; it is counted only in one Business Support-wide total ("A small team's confidential-service use is counted only in a Business Support-wide total"; P-15, bss3-062 with mgmt3-084, The Board, 10 December 2026).
10. The Business Support-wide total of confidential-service use is published as one line with the period's usage reports. The line is published only when it covers two or more teams with fewer than 5 members. Otherwise it is merged into the next period's line. Its counts come from service request counts only, never from coaching records, and it names no team and no person ("The confidential-service line is published only when it covers two or more small teams"; bss4-057, fourth open register, 11 December 2026; P-15).
11. Merging the confidential-service line into the next period's line sends no reason to anyone. A reason goes to Enterprise risk (`mgmt:subdomain/enterprise-risk`) only when the line is withheld: it still does not cover two or more teams with fewer than 5 members after a number of periods not yet set. The reason gives the periods and "withheld under P-15" only, never a count or a team ("A confidential-service line that would cover only one small team is merged into the next period's line"; "A confidential-service line that is withheld sends its reason to Enterprise risk"; P-16, option A, fifth open register, The Board, 11 December 2026, following the exit-feedback precedent mgmt4-047). The number of periods is still open.

## Error behaviour

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| *Proposed.* No service usage has been recorded to draw the report from | `bss.not-ready.service-usage-not-recorded` | No usage report is issued from nothing. Open: whether a team with no usage in the period still gets a report | Have the requests recorded as usage (Service usage recording), then ask again |
| A usage report is asked for and none has been issued for that team and reporting period | `bss.not-found.usage-report-not-issued` | Nothing is returned in its place | Ask again once the report has been issued |
| A usage report is asked for as a basis for charging a team | `bss.declined.usage-not-a-basis-for-charging` | The report is not provided for that purpose; no team is charged (guarantee 3) | Nothing; teams are not charged for Business Support's services |
| *Proposed.* A report is to be issued and no reporting period is defined | `bss.undecided.usage-reporting-period` | Open | Stops and raises the open question (entry, open question 3) |

Settled and no longer raised: how the use of a confidential service is shown for a small team (guarantee 9; P-15, The Board, 10 December 2026), so `bss.undecided.confidential-service-use-in-usage-report` is no longer raised and is to be retired with no replacement (bss3-048: "retire when bss3-062 sets the rule"). Who may read a usage report (every team, guarantee 2) and which teams receive one (every team, guarantee 7), both by Team Management other 17; `bss.undecided.usage-report-readers` and `bss.undecided.usage-report-for-non-product-team` are retired in `errors.md` with no replacement (Confirmation 16; for the readers code, also Q-110, 10 December 2026).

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
- Cross-domain contracts it relies on: [`service-usage-demand-reporting-to-team-budget-pl-usage-reports.md`](service-usage-demand-reporting-to-team-budget-pl-usage-reports.md) (draft, written with this contract); [`service-usage-demand-reporting-to-team-budget-profit-share-allocation-usage-reports.md`](service-usage-demand-reporting-to-team-budget-profit-share-allocation-usage-reports.md), [`service-usage-demand-reporting-to-tech-team-budget-profit-share-allocation-usage-reports.md`](service-usage-demand-reporting-to-tech-team-budget-profit-share-allocation-usage-reports.md) and [`service-usage-demand-reporting-to-mgmt-team-budget-usage-reports.md`](service-usage-demand-reporting-to-mgmt-team-budget-usage-reports.md) (draft, bss3-045, third open register, 10 December 2026).

## Open questions

1. *(Closed, R-09, bss3-077, The Board, 10 December 2026.)* Each team's budget steward reads its own team's report: Team finance steward (Product Team), Business Support budget steward, Team budget steward (Technical Team), Management budget steward. Every team may still read every team's report (Team Management other 17).
2. *(Closed, bss3-045, third open register, 10 December 2026.)* Every team receives a usage report on its own cross-domain contract, each copied from the Product Team's with only the receiver changed, all carrying the one event `bss:event/team-usage-reporting/usage-report`. Still open: a row to Project management for the capacity review is not drawn.
3. The reporting period, the rule a report is generated by, and whether usage reports follow the reporting standards (entry, open questions 3 and 4).
4. The plain-language summary AI may add: whether and how it is reviewed (entry, open question 5). No guarantee is written for it.
5. Closed (Q-110, second confirmation cycle, 10 December 2026): a usage record and a usage report hold no personal data when they keep only the team and the service and name no individual, and the requester's name and the request as the team worded it are never copied into either. *(Closed, P-15, The Board, 10 December 2026.)* How counts that could point to one person in a small team are shown: no group under 5 is reported, and a team under 5 has its confidential-service use counted only in one Business Support-wide total (guarantee 9).
6. A team with no usage in the period (entry, open question 6). How the use of a confidential service is shown is settled (guarantee 9).
7. *(Closed, bss4-056, fourth open register, 11 December 2026; role closed, R-01, fifth open register, The Board, 11 December 2026.)* Each team's own Membership & hiring gives a member count as a number only, no names; only yes or no ("fewer than 5") enters the report. Each team's membership role gives it: `pt:role/membership-coordinator`, `tech:role/membership-coordinator`, `mgmt:role/management-membership-steward`, `bss:role/bss-membership-coordinator`; the Service demand analyst receives it and uses it only for the small-group rule.
8. *(First half closed, bss4-057, fourth open register, 11 December 2026.)* The total is published as one line with the period's usage reports, readable by every team that may read them, and only when it covers two or more teams with fewer than 5 members (guarantee 10). *(Second half closed, C15, P-16, option A, fifth open register, The Board, 11 December 2026.)* Merging sends no reason; a reason goes to Enterprise risk only when the line is withheld (guarantee 11). Still open: the number of periods after which a merged line still under two small teams is withheld (a figure not yet set); the operation and event that send the reason; and the context-map row from Service usage & demand reporting to Enterprise risk that P-16 says follows.
