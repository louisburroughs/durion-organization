# mgmt-finance-investor-relations: round 5a findings

## Stewards
| Rule id | Steward role |
| --- | --- |
| mgmt:catalog/policy/billing-and-collection-through-the-standard-billing-service | mgmt:role/billing-operations-specialist |
| mgmt:catalog/policy/books-kept-per-team-and-consolidated | mgmt:role/financial-controller |
| mgmt:catalog/policy/fraud-controls-operated-in-finance-under-compliance-strategy | mgmt:role/financial-controller |
| mgmt:catalog/policy/non-payment-stops-service-in-central-billing | mgmt:role/billing-operations-specialist |
| mgmt:catalog/policy/portfolio-capital-apart-from-corporate-own-spending | mgmt:role/treasurer |
| mgmt:catalog/policy/profit-participation-rules-set-by-management-applied-by-business-support | mgmt:role/financial-controller |
| mgmt:catalog/policy/profit-sharing-follows-team-membership | mgmt:role/financial-controller |
| mgmt:catalog/policy/spend-reported-back-to-each-team | mgmt:role/payables-specialist |

## Findings
| Rule id | Kind (1-6) | Source | Proposal |
| --- | --- | --- | --- |
| billing-and-collection-through-the-standard-billing-service | 1, 4 | Management `decisions-steward-survey.md`, Finance & Investor Relations 13; domain map, Tax & statutory filings row | Point 5. Old: "Sales tax is handled by the billing provider." New: "The billing service calculates and collects sales tax. Billing service configuration sets each plan's sales tax treatment before the plan goes live; Tax & statutory filings oversees it and decides each difference before the books or the configuration are corrected." |
| billing-and-collection-through-the-standard-billing-service | 5 | Finance & Investor Relations 13 and 5 | Remove the open questions "What 'handled by the billing provider' leaves with Durion for sales tax" (settled by 13) and "How the team's set-up of plans and central billing's configuration of the billing service divide" (settled by 5: Revenue collection configures and sets stop or resumption; Pricing & subscriptions activates subscriptions). |
| billing-and-collection-through-the-standard-billing-service | 2 | Point 3 (configuration and data sit here); domain map, "Is the standard billing service part of the finance system?" | Add `mgmt:capability/billing-service-configuration` to `graph_nodes`. |
| books-kept-per-team-and-consolidated | 5 | Domain map, Accounting & financial reporting row ("Each team registers its agreed budget once here", conflict 6) | Remove the open question "Whether a team's agreed operating budget is registered in the books". Add it as point 6: "Each team registers its agreed budget once here; Payables reads it from here." |
| books-kept-per-team-and-consolidated | 5 | Finance & Investor Relations 10; open register 5, P-29 | Replace the open question "How a cost that belongs to several teams, or to none, is attributed. Not recorded." with "The cost allocation method is an accounting policy here (Finance & Investor Relations 10); corporate costs are not allocated to products (P-29). The method itself is not yet adopted." |
| non-payment-stops-service-in-central-billing | 5 | Finance & Investor Relations 5 | Remove "How this capability and the Product Team's subscription payment terms capability divide the work (gap at stage 3)". Add to point 2: "The product's billing integration applies the stop or resumption automatically and reports back." |
| profit-participation-rules-set-by-management-applied-by-business-support | 2 | Point 10; Finance & Investor Relations 10 | Add `mgmt:capability/accounting-policy-maintenance` to `graph_nodes` (the cost allocation method is an accounting policy). |
| profit-participation-rules-set-by-management-applied-by-business-support | 4 | CLAUDE.md, "Two different boards" | Point 10. Old: "stay until The Board adopts the method (The Board, P-29, ...)". New: "stay until the method is adopted (P-29, fifth open register, 11 December 2026)". The Board (the user) must not appear as an actor in a rule. |
| profit-participation-rules-set-by-management-applied-by-business-support | 4 | Point 6 text | Point 6 says twice that the base is measured once before any team's participation is deducted, and twice that the percentage waits for the first audited accounts. Delete the second sentence of each pair: "The base is measured once, before any team's participation is deducted;" (keep the rest of that sentence from "the Management Team's, Business Support's...") and "The percentage is decided later, when the first audited yearly accounts are known (P-04, fifth open register); no figure is set." (move "P-04" into the earlier citation). |
| profit-sharing-follows-team-membership | 5 | Open register 4, P-08 (mgmt4-068) | Move the "Settled (P-08)" bullet out of Open questions into a new point 5, "A member who leaves mid-period", with the same text. |
| profit-sharing-follows-team-membership | 5 | Open register 4, BOARD-ANSWERS (C-04) | Old: "The percentages, and the definition of the profit they apply to, are not recorded." New: "The percentages are not recorded. The profit they apply to is Business Support Financial Advisory's definition (C-04; see the profit participation rules, point 4)." |
| spend-reported-back-to-each-team | 4 | Round 3 (capabilities accepted) | Point 3. Old: "is a destination in the knowledge graph (candidate);" New: "is a destination in the knowledge graph;". |

No other findings: I consent to the rest.
