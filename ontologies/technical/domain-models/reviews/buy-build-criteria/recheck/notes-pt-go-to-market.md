# Recheck notes: Go-to-Market (pt:domain/go-to-market, class core)

Reviewed 14 December 2026 against the buy-or-build criteria. Guidance for a Product Team, not a gate.

| capability | was | now | reason |
| --- | --- | --- | --- |
| analytics-data-preparation | buy | open_source | Open-source data platform; core data stays with Durion. |
| billing-service-configuration | buy | buy | Billing is the specialist-service class; one standard billing service by recorded decision. |
| campaign-management | buy | open_source | Open-source marketing automation; Durion adds spend and approval limits. |
| channel-performance-analysis | buy | open_source | Open-source analytics over prepared data. |
| commercial-results-reporting | buy | open_source | Open-source reporting platform; Durion adds definitions. |
| contract-signature-routing | buy | build | Small deterministic check driven by Governance's signatory list. |
| customer-analysis | buy | open_source | Open-source analytics; customer data stays in Durion's hands. |
| customer-contract-register | buy | open_source | Open-source customer and document platform; core data not given to a SaaS. |
| customer-dispute-referral | buy | open_source | A case hand-over, not legal judgement; workflow in the same customer platform. |
| customer-screening-referral | buy | open_source | Only refers to Compliance, which screens; workflow step. |
| customer-terms-negotiation | buy | open_source | Customer platform plus Durion's terms check; out-of-standard terms go to Legal. |
| lead-generation | buy | open_source | Open-source customer platform records leads. |
| market-and-competitor-analysis | buy | open_source | Open-source research repository. |
| marketing-effectiveness-analysis | buy | open_source | Open-source analytics. |
| marketing-goal-setting | buy | build | Small draft-and-agree record, cheap to build. |
| marketing-material-compliance-check | not_decided | build | Team's own rule check against Business Support guidance; legal questions go to Legal. |
| marketing-materials-production | buy | open_source | Open-source content and asset platform. |
| new-account-handover | buy | build | Small automatic step on the register. |
| opportunity-management | buy | open_source | Open-source customer relationship platform. |
| payment-terms-and-service-suspension | buy | buy | Billing and card processing, specialist-service class; recorded decision. |
| plan-and-subscription-design | buy | build | Small distinctive record; billing gets only the agreed plan. |
| price-setting | buy | build | Small record checked against the pricing limit. |
| product-brand-management | buy | build | Small record with AI consistency check. |
| product-launch-coordination | buy | open_source | Open-source work planning platform. |
| product-positioning | buy | build | Small distinctive record. |
| revenue-expectation-forecasting | buy | build | Inside the team budget application Durion builds. |
| sales-channel-selection | buy | build | Small proposal-and-agree record. |
| sales-readiness-confirmation | not_decided | build | Small checklist and confirmation record. |
| sales-target-setting | buy | build | Small draft-and-agree record. |
| subscription-order-handling | buy | buy | Billing, specialist-service class; recorded decision. |
| usage-analysis | buy | open_source | Open-source analytics over prepared usage data. |

Counts: before 29 buy, 2 not_decided. After 16 open_source, 12 build, 3 buy.

## Questions for The Board

None.

## Cross-team points

- Eleven capabilities share one open-source customer platform (campaigns, leads, opportunities, register, referrals, terms). Component sourcing should confirm one platform base; needs agreement from `pt-product-development`.
- Marketing material compliance check: advertising-law judgement belongs with Legal (outside expert instructed through `bss-legal`). Needs agreement from `bss-legal` that a rule check built on Business Support guidance is enough and that Legal handles questions on request.
- Lead generation: consent and anti-spam rules (US federal and state; Canada's CASL) are legal advice, not built; same agent.
- Billing capabilities depend on the standard billing service and Revenue collection & billing operations (Business Support); conflict 22 still stands.
- Open-source licences: Legal's pre-cleared list applies when a platform is chosen.

## Proposals

- Proposal: pick one open-source customer platform and one open-source analytics platform for the whole domain, so the team adds no new subscriptions. Builds on criteria 4 and 5. Adopting it needs the Product Team's decision.
