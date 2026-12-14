# Recheck notes: Finance & Investor Relations (14 December 2026)

Class: generic. 45 tool designs. Only `realization` and `realization_note` were changed.

| capability | was | now | reason |
| --- | --- | --- | --- |
| accounting-policy-maintenance | buy | open_source | Versioned policy documents fit an open-source document platform Durion runs. |
| billing-operations | buy | buy | Specialist-service class (PCI, sales tax); recorded decision. |
| billing-provider-management | buy | buy | Manages the standard billing service; same reason. |
| billing-service-configuration | buy | buy | Configured inside the standard billing service; same reason. |
| calculated-allocation-confirmation | buy | open_source | Step on core ledger data; open-source accounting platform plus own behaviour. |
| capital-allocation | buy | open_source | Budget data stays with Durion; open-source planning platform. |
| cash-flow-and-treasury-management | buy | open_source | Ledger and bank feeds on an open-source platform plus own forecasting. |
| central-revenue-collection | buy | buy | Standard billing service. |
| company-card-administration | buy | buy | Card issuer's platform carries card-data compliance; exit plan needed. |
| credit-facility-management | manual | manual | Few facilities, human negotiation. |
| due-diligence-support | buy | buy_and_extend | Thin data-room platform plus own request tracking. |
| employee-expense-reimbursement | buy | open_source | Payables/expense module on the open-source platform. |
| finance-system-configuration | buy | open_source | The finance system holds core data; open-source platform. |
| financial-fraud-controls | buy | open_source | Open-source rules/monitoring engine plus own rules. |
| financial-fraud-investigation | manual | manual | Rare, human judgement. |
| financial-statement-preparation | buy | open_source | Reporting from the open-source ledger. |
| financing-counsel-instruction | buy | build | Counsel is already outside; only a small record, part of the shared matter register. |
| fixed-asset-accounting | buy | open_source | Standard ledger module. |
| funding-envelope-accounting | buy | open_source | Ledger work; core data. |
| investor-feedback-handling | buy | open_source | Form and case platform Durion runs. |
| investor-pitching | buy | open_source | Contact and document platform Durion runs. |
| investor-reporting | buy | open_source | Reporting and publishing platform Durion runs. |
| non-payment-service-stop | buy | buy | Standard billing service. |
| offering-filings | provider_handover | provider_handover | Securities-law judgement; counsel through Legal. |
| overdue-payment-follow-up | buy | buy | Standard billing service. |
| payment-dispute-handling | buy | buy | Chargebacks run in the billing service. |
| payment-run-planning | buy | open_source | Payables function of the open-source platform. |
| period-close | buy | open_source | Core workflow; must not sit in a SaaS. |
| periodic-regulatory-disclosure | provider_handover | provider_handover | Securities law that may shift. |
| profit-participation-rule-setting | buy | open_source | Versioned published rules; document platform. |
| provision-and-liability-accounting | buy | open_source | Ledger entries; legal estimates come from counsel. |
| refund-and-credit-issuance | buy | buy | Standard billing service. |
| sales-tax-oversight | buy | build | Small reconciliation of the provider's reports with the ledger. |
| shareholder-vote-administration | buy | buy_and_extend | Thin records/signing platform plus own tallying. |
| statutory-financial-filing | provider_handover | provider_handover | Law-set duties; outside firm. |
| supplier-invoice-processing | buy | open_source | Payables module plus own AI extraction. |
| supplier-payment | buy | open_source | Payables module and bank interface. |
| tax-assessment-handling | buy | provider_handover | Tax-law judgement; outside tax firm. |
| tax-planning | provider_handover | provider_handover | Tax advice that shifts. |
| tax-return-preparation | provider_handover | provider_handover | The one outside tax firm. |
| team-and-consolidated-bookkeeping | buy | open_source | Core data and workflow; open-source ledger. |
| team-purchase-payment | buy | open_source | Payables step. |
| team-spend-reporting | buy | build | Small deterministic report over ledger data. |
| term-sheet-negotiation | buy | manual | Human negotiation; counsel advises separately. |
| treasury-controls-administration | buy | manual | Set in the bank portal and ledger roles; rare changes. |

Counts: before 38 buy, 5 provider_handover, 2 manual. After 21 open_source, 2 buy_and_extend, 9 buy, 3 build, 6 provider_handover, 4 manual.

## Questions for The Board

None.

## Cross-team points

- **One finance platform.** Most rows assume one open-source accounting platform that Durion runs (the "finance system"). Its choice depends on Component sourcing (`tech-architecture-standards`) and Procurement (`mgmt-shared-operations`); the realization values here do not name a product.
- **Billing.** The nine billing and card rows stay `buy` as the specialist-service class; vendor choice follows conflict 22 (Technical Team recommends, Procurement signs).
- **Company cards** (`company-card-administration`): kept `buy` on the reasoning that the issuer's platform carries the card-data burden. The criteria name only billing and IAM as the class, so this is an analogy; Component sourcing should confirm.
- **Legal matter register.** `financing-counsel-instruction` as `build` assumes the shared outside-counsel matter register (Business Support Legal / Risk & Compliance). Needs agreement from `bss-legal`.
- **Graph provider mismatch (F5-type).** `tax-assessment-handling` is `provider_handover` while the graph says `in-house`; the graph's `provider` may need a change. Similarly `shareholder-vote-administration` and the filings rely on counsel instructed through Legal.
- **Team budget application / bank.** `sales-tax-oversight` and `team-spend-reporting` read the ledger and the billing provider's reports; they need the same data access as the finance system.

## Proposals

- Treat company-card programme administration as a named member of the specialist-service class (card-data compliance), by a recorded Board decision proposed by Component sourcing. Invented here; builds on input 5.
