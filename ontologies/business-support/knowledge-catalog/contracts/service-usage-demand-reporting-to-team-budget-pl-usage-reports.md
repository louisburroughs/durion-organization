---
id: bss:catalog/contract/service-usage-demand-reporting-to-team-budget-pl-usage-reports
status: accepted
steward: bss:role/service-demand-analyst
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: cross-domain
context_map_link:
  from: bss:subdomain/service-usage-demand-reporting
  to: pt:subdomain/team-budget-pl
  carries: "usage reports"
  maps:
    - ontologies/business-support/domain-models/context-map.md
    - ontologies/product-team/domain-models/context-map.md
graph_nodes:
  - bss:subdomain/service-usage-demand-reporting
  - pt:subdomain/team-budget-pl
sources:
  - ontologies/business-support/domain-models/context-map.md
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/business-support/domain-models/domain-map.md
  - ontologies/business-support/domain-models/journey-map.md
  - bss:catalog/capability/team-usage-reporting
  - bss:catalog/specification/team-usage-reporting
  - bss:catalog/policy/usage-is-not-a-basis-for-charging
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Team Management other 17)
  - ontologies/management/domain-models/reviews/open-register-3/FINAL-SET.md (bss3-045; P-15; R-09)
---

# Usage reports to a Product Team: cross-domain contract

What a Product Team may expect of the usage report Business Support issues about it: a transparent view of what the team used, as information and never as a charge.

## Context-map link realized

The two maps word the row identically:

- Business Support context map, section 4, "Product Teams": `| Service usage & demand reporting | usage reports | Out to the team |` (`ontologies/business-support/domain-models/context-map.md`). This table does not name the Product Team subdomain.
- Product Team context map, section 4, "Business Support Team": `| Team budget & P&L | usage reports | Into the Product Team |` (`ontologies/product-team/domain-models/context-map.md`). This table does not name the Business Support subdomain.

The two ends are joined by the identical text and by the graph, which relates `bss:capability/team-usage-reporting` to `pt:subdomain/team-budget-pl` ("destination of the usage reports"). At domain level the pattern is **Open host service**: "Service Management → Product Teams ... Product Teams are customers" (Business Support context map).

## Owner

**Service usage & demand reporting**, Service Management domain, Business Support Team, owns the meaning of the usage report and so governs this contract. **Team budget & P&L** (Product Team, Finance) is its customer and owns the team's budget, its P&L and every decision on them.

## Exposed

| What | Kind of fact | Personal data | When it is available |
| --- | --- | --- | --- |
| The usage report | What the team requested and used of Business Support's services in a reporting period, counted per team and per service, drawn from recorded service usage; for a team with fewer than 5 members, confidential-service use is not shown and is counted only in a Business Support-wide total (P-15, The Board, 10 December 2026) | no (Q-110): no named individual, no requester's name, no request wording | Once issued (journey *Reporting service usage to teams*: "A reporting period ends"). The reporting period is Open |

## Required

| What | Kind of fact | Personal data | When it is needed |
| --- | --- | --- | --- |
| Nothing | The row is one-way ("Out to the team"; "Into the Product Team"). The usage itself arises from the team's service requests, which cross on the separate row "service catalog, service levels" | no | – |

## Permitted interactions

Kind of interface: a **service** (open host service): information the team may read. It is not an approval gate and not a charge (policy `usage-is-not-a-basis-for-charging`; Product Team context map: "Everything here is a service the team requests").

| Who (subdomain or role) | May | May not |
| --- | --- | --- |
| Team budget & P&L (Product Team) | Read its own usage report beside its budget and P&L, and any other team's usage report (Team Management other 17); decide for itself what, if anything, to do with it | Be required to approve, accept or act on the report |
| Service usage & demand reporting (Business Support) | Issue the report from recorded service usage | Charge the team from it, or provide it as a basis for charging; show coaching or TMLU content in it; show a confidential service's use per team for a team with fewer than 5 members (P-15) |

## Shared meaning

| Term | Glossary | Note |
| --- | --- | --- |
| Service usage | bss | |
| Usage report | bss | |
| Operating budget | pt | What the report is read beside. The Product Team journeys speak of "Business Support usage costs" (Open question 1) |

## Error behaviour

Codes are defined in [`errors.md`](errors.md); raised by the capability contract.

| When | Code | What the other side does next |
| --- | --- | --- |
| The team asks for its usage report and none has been issued for that reporting period | `bss.not-found.usage-report-not-issued` | Asks again once the report has been issued |
| The usage report is asked for as a basis for charging the team | `bss.declined.usage-not-a-basis-for-charging` | Nothing; teams are not charged for Business Support's services |

Settled and no longer raised: a team may read another team's usage report (Team Management other 17), so `bss.undecided.usage-report-readers` is not raised here; it is retired in `errors.md` with no replacement (Confirmation 16; Q-110, 10 December 2026).

## Links

- Capability contracts on each side: [`team-usage-reporting.md`](team-usage-reporting.md) (Business Support). Product Team side: [`budget-tracking-and-variance.md`](../../../product-team/knowledge-catalog/contracts/budget-tracking-and-variance.md), whose `record-budget-comparison` consumes the report.
- Specifications: [`../specifications/team-usage-reporting.feature`](../specifications/team-usage-reporting.feature)
- Rules: [`../policies/usage-is-not-a-basis-for-charging.md`](../policies/usage-is-not-a-basis-for-charging.md)
- Decisions: Business Support domain map, scope decision "Funding" ("An agreed percentage of total company profits. No charges to teams.")

## Open questions

1. **Cross-team wording, reported and not resolved.** The Product Team journey `pt:journey/operating-budget-setting` has a stage "Collection of people, purchasing and Business Support usage costs" with the gap "Whether Business Support services are charged to a team's budget, and on what basis, is not recorded in the domain maps"; the Business Support domain map says "No charges to teams". Needs agreement from `pt-finance`.
2. The reporting period, and whether a report is issued when a team used nothing.
3. *(Closed, Team Management other 17.)* Every team may read every team's usage report.
4. *(Closed, Q-110, second confirmation cycle, 10 December 2026.)* A usage record and a usage report hold no personal data when they keep only the team and the service and name no individual (Team Management other 17); the requester's name and the request as the team worded it are never copied into either. *(Closed, P-15, The Board, 10 December 2026.)* No group under 5 is reported; a team under 5 has its confidential-service use counted only in one Business Support-wide total.
5. *(Closed, bss3-045, third open register, 10 December 2026.)* This contract covers Product Teams; the Technical Team, the Management Team and the Business Support Team itself each have a copy with only the receiver changed, carrying the same event `bss:event/team-usage-reporting/usage-report`. The Product Team's reader is the Team finance steward (R-09).
6. *(Closed.)* `pt:tools/operations/budget-tracking-and-variance` consumes `bss:event/team-usage-reporting/usage-report` on `record-budget-comparison` (open register 2, point 23).
