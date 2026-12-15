# bss-financial-advisory: round 5a findings

## Stewards
| Rule id | Steward role |
| --- | --- |
| bss:catalog/policy/alternatives-when-a-plan-does-not-fit | bss:role/pricing-and-budget-advisor |
| bss:catalog/policy/financial-advice-is-advisory | bss:role/pricing-and-budget-advisor |

## Findings
| Rule id | Kind (1-6) | Source | Proposal |
| --- | --- | --- | --- |
| bss:catalog/policy/financial-advice-is-advisory | 2 | `governed_by` edges in the Business Support, Management and Product Team `graph.yaml` (also flagged in `ontologies/business-support/domain-models/reviews/budget-planning-advice.md`) | Add to `graph_nodes`: bss:capability/operating-budget-management, bss:capability/funding-and-phasing-options, bss:capability/product-p-l-reporting, bss:capability/expense-advice, bss:capability/budget-and-limit-guidance, bss:capability/cost-allocation, bss:capability/pricing-advice, bss:capability/cost-driver-analysis, bss:capability/product-results-explanation, bss:capability/credit-and-refund-advice, mgmt:capability/common-operating-budget-planning, pt:capability/operating-budget-planning, pt:capability/revenue-and-cost-forecasting, pt:capability/revenue-expectation-forecasting, pt:capability/budget-tracking-and-variance, pt:capability/profit-share-allocation, pt:capability/financial-risk-reporting, pt:capability/price-setting, pt:capability/service-credit-and-refund-decisions, pt:capability/product-p-l-review. |
| bss:catalog/policy/alternatives-when-a-plan-does-not-fit | 2 | `governed_by` edges in the Business Support `graph.yaml` | Add to `graph_nodes`: bss:capability/expense-advice, bss:capability/budget-and-limit-guidance. |
| bss:catalog/policy/financial-advice-is-advisory | 4 | Says who instead of where; the rule governs `mgmt:capability/common-operating-budget-planning`, and the fifth open register, mgmt5-004 (b), has other teams working from operating budgets | Old: "Financial Advisory advises; the Product Team decides." New: "Advice given from Financial Advisory is advice; the team advised decides (a Product Team, or another Durion team on its own budget)." Old: "a team does not need Financial Advisory's agreement" New: "a team does not need agreement from Financial Advisory". |
| bss:catalog/policy/alternatives-when-a-plan-does-not-fit | 4 | Says who instead of where | Old: "Financial Advisory does not stop at saying so: it sets out funding, phasing or cost alternatives" New: "the advice from Financial Advisory does not stop at saying so: it sets out funding, phasing or cost alternatives". |
| bss:catalog/policy/alternatives-when-a-plan-does-not-fit | 4 | `decisions-steward-survey.md`, row bss2-023 | Old: "It does not promise that a fitting alternative exists." New: "It does not promise that a fitting alternative exists. When none fits, the advice says so and names what is missing (the remaining shortfall, or the inputs, funding or scope it lacked), and it is still not a refusal (bss2-023)." |
| bss:catalog/policy/alternatives-when-a-plan-does-not-fit | 5 | Open question 3 is answered by bss4-046 and mgmt5-004 (b), as the entry itself says | Move "What counts as 'does not fit'" out of Open questions into the statement: "A plan does not fit when, before a Product Team venture's first operating budget, it exceeds the venture's funding envelope; otherwise when it exceeds the team's operating budget (bss4-046; mgmt5-004 (b))." |

Not flagged, and left open: the pricing-as-alternative question, the one-wider-rule question, the list of non-negotiable financial constraints, and the possible `invariant` kind. No recorded decision settles them.

No other findings: I consent to the rest.
