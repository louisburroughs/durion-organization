---
id: bss:catalog/contract/service-usage-demand-reporting-to-team-budget-profit-share-allocation-usage-reports
status: accepted
steward: bss:role/service-demand-analyst
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: cross-domain
context_map_link:
  from: bss:subdomain/service-usage-demand-reporting
  to: bss:subdomain/team-budget-profit-share-allocation
  carries: "usage reports, counted per team and per service only (no named individuals)"
  maps:
    - ontologies/business-support/domain-models/context-map.md
graph_nodes:
  - bss:subdomain/service-usage-demand-reporting
  - bss:subdomain/team-budget-profit-share-allocation
sources:
  - ontologies/business-support/domain-models/context-map.md
  - ontologies/business-support/domain-models/domain-map.md
  - bss:catalog/contract/service-usage-demand-reporting-to-team-budget-pl-usage-reports
  - bss:catalog/capability/team-usage-reporting
  - bss:catalog/specification/team-usage-reporting
  - bss:catalog/policy/usage-is-not-a-basis-for-charging
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Team Management other 17; C-11)
  - ontologies/management/domain-models/reviews/open-register-3/FINAL-SET.md (bss3-045; P-15; R-09)
---

# Usage reports to the Business Support Team's own budget: cross-domain contract

What the Business Support Team, as a team with its own budget, may expect of the usage report issued about it from Service usage & demand reporting: a transparent view of what the team used, as information and never as a charge. Copied from the Product Team's contract ([`service-usage-demand-reporting-to-team-budget-pl-usage-reports.md`](service-usage-demand-reporting-to-team-budget-pl-usage-reports.md)) with only the receiver changed (bss3-045, third open register, 10 December 2026).

## Context-map link realized

Business Support context map, section 1: `| Service usage & demand reporting | Team budget & profit-share allocation | usage reports, counted per team and per service only (no named individuals) | ... |` (`ontologies/business-support/domain-models/context-map.md`). Both ends are inside the Business Support Team, in different domains (Service Management and Team Management), so only this agreed message crosses.

## Owner

**Service usage & demand reporting**, Service Management domain, owns the meaning of the usage report and so governs this contract. **Team budget & profit-share allocation** (Business Support, Team Management) is its customer and owns the team's budget and every decision on it.

## Exposed

| What | Kind of fact | Personal data | When it is available |
| --- | --- | --- | --- |
| The usage report | What the Business Support Team requested and used of its own services in a reporting period, counted per team and per service, drawn from recorded service usage; event `bss:event/team-usage-reporting/usage-report` | no (Q-110): no named individual, no requester's name, no request wording | Once issued. The reporting period is Open |

## Required

| What | Kind of fact | Personal data | When it is needed |
| --- | --- | --- | --- |
| Nothing | The row is one-way | no | – |

## Permitted interactions

Kind of interface: a **service**: information the team may read. It is not an approval gate and not a charge (policy `usage-is-not-a-basis-for-charging`).

| Who (subdomain or role) | May | May not |
| --- | --- | --- |
| Team budget & profit-share allocation (Business Support); the reader is the Business Support budget steward (`bss:role/bss-budget-steward`, R-09) | Read its own usage report, and any other team's (Team Management other 17); decide for itself what, if anything, to do with it | Be required to approve, accept or act on the report |
| Service usage & demand reporting | Issue the report from recorded service usage | Charge the team from it; show coaching or TMLU content in it; show a confidential service's use per team for a team with fewer than 5 members (P-15) |

## Shared meaning

| Term | Glossary | Note |
| --- | --- | --- |
| Service usage | bss | |
| Usage report | bss | |

## Error behaviour

Codes are defined in [`errors.md`](errors.md); raised by the capability contract.

| When | Code | What the other side does next |
| --- | --- | --- |
| The team asks for its usage report and none has been issued for that reporting period | `bss.not-found.usage-report-not-issued` | Asks again once the report has been issued |
| The usage report is asked for as a basis for charging the team | `bss.declined.usage-not-a-basis-for-charging` | Nothing; teams are not charged for Business Support's services |

## Links

- Capability contract: [`team-usage-reporting.md`](team-usage-reporting.md).
- Rules: [`../policies/usage-is-not-a-basis-for-charging.md`](../policies/usage-is-not-a-basis-for-charging.md)

## Open questions

1. The reporting period, and whether a report is issued when a team used nothing (as in the Product Team's contract).
2. Settled: the receiving side consumes it on `bss:operation/budget-to-actuals-tracking/record-budget-comparison`.
