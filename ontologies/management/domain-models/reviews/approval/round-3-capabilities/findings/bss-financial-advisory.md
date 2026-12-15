# bss-financial-advisory: 10 capabilities, 1 flagged

| Id | Kind (1-5) | Source | Proposal |
| --- | --- | --- | --- |
| `bss:capability/profit-participation-calculation` | 3 | `ontologies/business-support/domain-models/decisions-steward-survey.md` (C-04 Profit: the profit is "Advisory's definition", Business Support Financial Advisory; open register 4 BOARD-ANSWERS); `ontologies/business-support/domain-models/domain-map.md` (Product economics & profit participation: "using Financial Advisory's profit definition and the participation percentages and reserve set elsewhere") | Old description: "Calculates each team's profit participation under the Management Team's profit rules and issues the result to the team." New description: "Calculates each team's profit participation from Financial Advisory's profit definition and the participation percentages and reserve the Management Team's rules set, and issues the result to the team." Name, `part_of` and `relates_to` unchanged. |

Checked for duplicates: `mgmt:capability/profit-participation-rule-setting` sets the rules this capability applies, so the two are not duplicates. `product-p-l-reporting` builds the P&L and `product-results-explanation` walks the team through it, which the domain map treats as separate parts of "explaining each team's numbers".

No other findings: I consent to the rest.
