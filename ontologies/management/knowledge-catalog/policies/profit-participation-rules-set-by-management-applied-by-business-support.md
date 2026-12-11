---
id: mgmt:catalog/policy/profit-participation-rules-set-by-management-applied-by-business-support
status: draft
steward: TBD
version: 0.1.0
supersedes:
graph_nodes: [mgmt:capability/profit-participation-rule-setting, mgmt:subdomain/accounting-financial-reporting]
rule_kind: application-policy
sources:
  - ontologies/management/domain-models/domain-map.md
  - ontologies/management/domain-models/context-map.md
  - ontologies/business-support/domain-models/domain-map.md
  - mgmt:rag/organizational-operating-model
  - ontologies/management/domain-models/reviews/open-register-3/FINAL-SET.md (P-01, P-20, P-42, P-49, R-23)
---

# Profit participation rules are set by the Management Team and applied by Business Support

Draft. Not agreed until the steward approves it.

The rules under which each team's profit participation is worked out are set in one place and applied in another, and the Management Team's own rules carry a check from outside the team.

1. **Where the rules sit.** The profit participation rules sit in Accounting & financial reporting (Finance & Investor Relations, Management Team).[^1]
2. **Who applies them.** Business Support applies the rules when it calculates each team's share; the calculation sits in its Product economics & profit participation subdomain, and the calculated allocations come back to Accounting & financial reporting.[^2]
3. **The check on the Management Team's own rules.** The Management Team sets the profit rules it is paid under; the board approves them.[^3]
4. **Distributable profit** (draft). Distributable profit is subscription revenue (after sales taxes) minus credits and refunds, which are booked as costs (point 5), minus direct costs, a share of shared costs, losses carried forward and a reserve set by The Board. No reserve percentage is set.[^4]
5. **Credits and refunds** (draft). A service credit or refund is booked as a cost in the period the books record it (Finance & Investor Relations 10), so it lowers that period's profit and participation. The Board kept Finance 10 on 10 December 2026 (K-23); the earlier wording, that it lowers revenue (P-20, P-49), is replaced. The effect on profit is the same. A closed period is never reopened.[^4]
6. **The Management Team's share** (draft). It is a percentage of distributable profit. The Management Team proposes it each year and the board sets it; no percentage is proposed until the profit definitions are agreed. The Management Team budget steward prepares the proposal and the Financial controller supplies the figures.[^4]
7. **Products not yet profitable** (draft). Each approved product gets its own funding envelope, an amount and a period from its costed business model, set by the Management Team at the investment decision, released in phases and reviewed at each one. No figure is set.[^4]

Points 4 to 7 are The Board's answers of 10 December 2026 (recommended options accepted); none rests on an outside source. Points 4, 5 and 7 were proposed by other domains' agents (`pt-finance`, `bss-financial-advisory`) and are written here because the rules sit in this subdomain.

## Classification

`application-policy`: choices recorded by decision, which a later decision could change.

## Open questions

- Who approves the profit participation rules for the Product Team, Business Support Team and Technical Team shares is not stated (gap in `mgmt:journey/profit-participation-rule-change`, stage 3). Point 3 covers only the rules the Management Team is paid under.
- *Answered* (point 6): how the Management Team's share is set and who agrees it (P-42, R-23). The percentage itself waits on the profit definitions.
- Whether Accounting & financial reporting confirms a calculated allocation before it is final, and how a team questions one, is not stated (gaps in `mgmt:journey/profit-participation-determination`, stage 3, and `bss:journey/profit-participation-calculation`, stage 4).
- Distributable profit, credits and refunds, and funding for products not yet profitable are now drafted (points 4, 5 and 7). Still open: the reserve's size, how shared costs are spread (the cost allocation method is an accounting policy of this subdomain, Finance & Investor Relations 10), payout timing, and the percentages (Product Team domain map, open question 4).

[^1]: `ontologies/management/domain-models/domain-map.md`, Finance & Investor Relations, Accounting & financial reporting row; Decisions from review, "Who owns the profit participation rules?".
[^2]: Same decision ("Business Support applies them"); `ontologies/management/domain-models/context-map.md`, Business Support Team and Accounting & financial reporting, "Profit participation rules out; calculated allocations back"; `ontologies/business-support/domain-models/domain-map.md`, Product economics & profit participation row.
[^3]: `ontologies/management/domain-models/domain-map.md`, Decisions from review, "The Management Team sets the profit rules it is paid under. Is there a check?".
[^4]: `ontologies/management/domain-models/reviews/open-register-3/FINAL-SET.md`: point 4 is P-49 (pt3-054), point 5 is P-20 (bss3-068), point 6 is P-42 (mgmt3-082) and R-23 (mgmt3-100), point 7 is P-01 (bss3-049).
