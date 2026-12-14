# Recheck notes: Finance (pt:domain/finance, class supporting), 14 December 2026

Criteria applied: supporting class, so the default is open source or buy-and-extend; a full-featured SaaS needs a reason and would hold core budget data. None of these capabilities is in the specialist-service class. None needs legal judgement itself (legal and tax duties sit with Business Support Legal, Human Resources and Payables).

| capability | was | now | reason |
| --- | --- | --- | --- |
| bonus-structure-design | not_decided | build | Small team-specific record; employment and payroll law stays with Human Resources and Legal. |
| budget-tracking-and-variance | buy | open_source | Open-source reporting platform on accounting data, variance rules added; SaaS would add a subscription and hold budget data. |
| financial-risk-reporting | buy | open_source | Same platform as the team budget application. |
| marketing-fund-allocation | build | build | Small, distinctive allocation record; kept. |
| operating-budget-planning | buy | open_source | Open-source planning platform linked to accounting; hiring-fit check added by Durion. |
| outside-service-contracting | buy | open_source | Open-source contract and vendor record; legal terms come from Business Support Legal. |
| product-p-l-review | buy | open_source | Same reporting platform; P&L is core finance data. |
| product-purchasing | buy | open_source | Open-source requisition and approval workflow with the team's limits added. |
| profit-share-allocation | build | build | Distinctive and small; kept. |
| purchase-submission-for-payment | buy | build | Small deterministic hand-off to Payables, part of the budget application. |
| r-d-fund-allocation | build | build | Same as marketing fund allocation; kept. |
| revenue-and-cost-forecasting | buy | open_source | Open-source analytics inside the budget application. |
| team-vendor-exit-planning | buy | open_source | Field set in the same vendor and contract record. |
| team-vendor-management | buy | open_source | Open-source vendor record; the team's vendors stay off Procurement's register. |

Counts: before 8 buy, 4 build, 0 open_source, 0 not_decided... exactly: buy 9, build 4, not_decided 1; after open_source 9, build 5.

## Questions for The Board

None.

## Cross-team points

- The team budget application should sit on one shared open-source reporting platform across the budget, P&L, forecasting and risk capabilities. It must connect to the accounting system of `mgmt-finance-investor-relations`.
- Profit-share allocation depends on Business Support Financial Advisory's definition of profit (`bss-financial-advisory`), and payout on `mgmt-human-resources`.
- Purchase submission hands over to Payables (`mgmt-finance-investor-relations`).
- Outside-service contracting uses Business Support Legal for contract terms (`bss-legal`).

## Proposals

- Proposal: one component, "team finance application", groups the nine open_source capabilities with the two build ones (purchase submission, fund allocations) as extensions. Needs Technical Team agreement.
