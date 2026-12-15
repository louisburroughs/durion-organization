# Recheck notes: Financial Advisory (bss:domain/financial-advisory), class generic

14 December 2026. Ten tool designs reviewed against the buy-or-build criteria.

| capability | was | now | reason |
| --- | --- | --- | --- |
| budget-planning-advice | build | build | Distinctive advice behaviour, small AI-assisted piece, no extra subscription. |
| cost-allocation | buy | open_source | Deterministic, generic class; open-source data and reporting platform plus Durion's allocation method. SaaS would hold finance data and add a subscription. |
| cost-driver-analysis | buy | open_source | Same platform as the team budget application; Durion adds the analysis. |
| credit-and-refund-advice | buy | open_source | Intake is plumbing for an open-source service-request platform; the financial-effect advice is added by Durion. Not legal judgement. |
| expense-advice | buy | open_source | Same open-source platform; Durion adds advice and review step. |
| funding-and-phasing-options | buy | open_source | Same open-source platform; Durion adds the option logic. |
| pricing-advice | build | build | Distinctive pricing-within-limit behaviour; no platform does it; small. |
| product-p-l-reporting | buy | open_source | Deterministic reporting fits open-source reporting platforms. |
| product-results-explanation | build | build | Distinctive AI-assisted explanation; hosted-model rules (criterion 7) apply if used. |
| profit-participation-calculation | build | build | Applies Management's rules; Durion-specific; no platform; no legal reading built in. |

Counts: before 6 buy, 4 build; after 6 open_source, 4 build.

## Questions for The Board

None.

## Cross-team points

- The "team budget application" is one component shared by seven of these capabilities and by Product Team budget capabilities (`pt-finance`). The open-source platform should be chosen once, by Component sourcing (`tech-architecture-standards`), not per capability.
- credit-and-refund-advice shares the Business Support service request desk with other Business Support domains (needs agreement from `bss-service-management`).
- Cost allocation and P&L reporting read the Management Team's books; the platform must take data from `mgmt-finance-investor-relations` without changing them.

## Proposals

- Proposal: one open-source data and reporting platform, run by Durion, serving cost-allocation, cost-driver-analysis, expense-advice, funding-and-phasing-options and product-p-l-reporting, with the four `build` pieces as extensions on it. Builds on the criteria's criteria 4 and 5. Adopting it needs Component sourcing's choice and Legal's licence check (pre-cleared list).
