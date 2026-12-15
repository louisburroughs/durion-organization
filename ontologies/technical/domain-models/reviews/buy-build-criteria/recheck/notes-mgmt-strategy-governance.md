# Recheck notes: Strategy & Governance (class: supporting), 14 December 2026

47 tool designs reviewed. Default for a supporting domain: open-source adopt or buy-and-extend; a full SaaS needs a written reason; legal judgement goes to an outside expert through Legal.

Before: 26 buy, 14 build, 5 manual, 1 provider_handover, 1 not_decided.
After: 36 open_source, 2 buy_and_extend, 2 build, 6 manual, 1 provider_handover, 0 buy, 0 not_decided.

| capability | was | now | reason |
| --- | --- | --- | --- |
| above-limit-contract-signature | buy | buy_and_extend | Thin e-signature platform plus Durion's limit and approval steps; a full corporate-records SaaS would own core governance data. |
| above-limit-price-decision | buy | open_source | Low-volume approval on an open-source workflow platform. |
| above-limit-purchase-decision | buy | open_source | Same platform as the price decision. |
| board-membership-changes | buy | open_source | Records platform Durion runs; legal filings go through Legal and the registered agent. |
| board-reporting | buy | open_source | Open-source reporting; a board-portal SaaS would hold core governance data. |
| brand-usage-rules | buy | open_source | Shared documentation and publishing platform. |
| business-model-development | buy | open_source | Document and planning workspace; thinking is the team's own. |
| code-of-conduct-stewardship | buy | open_source | Publishing platform; employment-law wording advised via Legal. |
| company-benchmarking | build | open_source | Open-source data and analysis workspace with Durion's own measures. |
| conflict-of-interest-rule-setting | buy | open_source | Publishing platform; Delaware-law advice from an outside expert via Legal. |
| corporate-bonus-rule-setting | buy | open_source | Publishing platform; wage and bonus law advised via Legal. |
| corporate-brand-stewardship | buy | open_source | Open-source documentation and asset platform; generic work. |
| corporate-communications | buy | open_source | Open-source publishing platform with Durion's approval steps. |
| corporate-performance-measurement | buy | open_source | Open-source reporting and dashboards; deterministic. |
| corporate-records-keeping | buy | open_source | Records stay in Durion's hands; a SaaS would own core data. |
| corporate-restructuring-and-transactions | manual | manual | Rare, judgement-heavy; counsel via Legal; records on the records platform. |
| delegated-limit-setting | buy | open_source | Publishing platform plus machine-readable limits. |
| disclosure-policy | buy | open_source | Publishing platform; disclosure-law advice via Legal. |
| emergency-communications-coordination | buy | buy_and_extend | Thin out-of-band messaging platform, with Durion's lists and templates on top; must work when Durion's own systems are down. |
| escalated-deadlock-resolution | manual | manual | Human-only; outcome recorded in the records platform. |
| executive-decision-list | buy | open_source | A short list with history on the documentation platform. |
| industry-and-analyst-relations | manual | manual | Human-only relationship work. |
| internal-capability-assessment | build | open_source | Shared open-source planning workspace. |
| internal-corporate-announcements | buy | open_source | Shared publishing platform. |
| investment-case-management | build | open_source | Open-source case and workflow platform with Durion's case structure on top. |
| investor-feedback-intake | build | open_source | Open-source form and case-tracking platform. |
| ip-ownership-and-assignment-approval | not_decided | open_source | Approval on the shared workflow platform; the IP record stays in Business Support; legal advice via Legal. |
| management-member-complaint-intake | manual | manual | Human-only, sensitive, low volume. |
| market-intelligence-gathering | build | open_source | Open-source collection and search platforms with Durion's sources; hosted-AI data rules apply. |
| media-relations | buy | open_source | Mostly human work; shared publishing platform. |
| new-venture-authorization | build | open_source | Shared case and workflow platform. |
| operating-procedure-documentation | build | open_source | Open-source documentation platform with version history. |
| organization-ontology-stewardship | build | build | Durion's own product (SilverGraph), built on open-source parts. |
| outside-auditor-arrangement | provider_handover | provider_handover | Third-party; the audit firm does the audit and reports to the board of directors. |
| product-cover-arrangement | build | open_source | Shared planning and workflow platform. |
| product-sale-and-spin-off | build | manual | Rare one-off work led by people; legal and tax by outside counsel via Legal. |
| product-succession-and-retirement | build | open_source | Shared case and workflow platform. |
| product-team-rebuilding | manual | manual | Human-only. |
| reserved-authority-definition | buy | open_source | Publishing platform. |
| risk-appetite-setting | buy | open_source | Publishing platform linked to the risk register. |
| signing-authority-register | buy | open_source | Register on the records platform Durion runs. |
| strategic-partnership-planning | build | open_source | Shared planning and case platform; contract terms via Legal. |
| strategic-theme-setting | buy | open_source | Publishing platform. |
| team-failure-determination | build | build | Small, distinctive method (signs of failure still open); no platform offers it. |
| tmlu-procedure-stewardship | buy | open_source | Publishing platform; employment-law wording via Legal; no individual TMLUs kept. |
| venture-establishment | build | open_source | Shared case and workflow platform. |
| vision-and-mission-stewardship | buy | open_source | Publishing platform. |

## Questions for The Board

None.

## Cross-team points

- **Shared platforms.** Most lines assume three open-source platforms Durion runs: a documentation and publishing platform, a records platform, and a case and workflow platform. They should be one component each, chosen once by Component sourcing and shared with other domains (Risk & Compliance, Shared Operations). Needs agreement from `tech-architecture-standards` (Component sourcing) and `mgmt-shared-operations`. Procurement's subscription register is not affected: no `buy` remains here, and the two `buy_and_extend` lines are thin subscriptions it should list.
- **Corporate records and signing.** `corporate-records-keeping`, `board-membership-changes`, `signing-authority-register` and above-limit signature share the records platform; the same choice should serve `mgmt-risk-compliance` and Business Support Legal's contract repository where records overlap.
- **IP.** `ip-ownership-and-assignment-approval` runs only the approval; the one IP record stays with `bss-legal` (conflict 11).
- **Legal judgement.** Where Governance sets a rule that touches law (conflict of interest, disclosure, bonus, code of conduct, TMLU procedures), I kept `open_source` because the rule is Governance's own and only the advice is legal; the advice comes through `bss-legal`. The graph's provider stays in-house.
- **Outside auditor.** Consistent with the graph (third-party).

## Proposals

- Treat `product-sale-and-spin-off` and `corporate-restructuring-and-transactions` as `manual` with outside counsel through Legal, rather than `provider_handover`, because the graph's provider is in-house and Durion itself decides; if The Board prefers a hand-over for the legal part, the graph's provider would change (needs agreement from `bss-legal`).
