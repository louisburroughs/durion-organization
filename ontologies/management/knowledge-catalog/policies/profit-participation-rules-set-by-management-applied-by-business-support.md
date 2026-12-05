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
---

# Profit participation rules are set by the Management Team and applied by Business Support

Draft. Not agreed until the steward approves it.

The rules under which each team's profit participation is worked out are set in one place and applied in another, and the Management Team's own rules carry a check from outside the team.

1. **Where the rules sit.** The profit participation rules sit in Accounting & financial reporting (Finance & Investor Relations, Management Team).[^1]
2. **Who applies them.** Business Support applies the rules when it calculates each team's share; the calculation sits in its Product economics & profit participation subdomain, and the calculated allocations come back to Accounting & financial reporting.[^2]
3. **The check on the Management Team's own rules.** The Management Team sets the profit rules it is paid under; the board approves them.[^3]

## Classification

`application-policy`: choices recorded by decision, which a later decision could change.

## Open questions

- Who approves the profit participation rules for the Product Team, Business Support Team and Technical Team shares is not stated (gap in `mgmt:journey/profit-participation-rule-change`, stage 3). Point 3 covers only the rules the Management Team is paid under.
- How the Management Team's share of corporate profits is set and who agrees it is tabled (Management domain map, open question 5). Point 3 records the board's approval of the rules, not how the share is arrived at.
- Whether Accounting & financial reporting confirms a calculated allocation before it is final, and how a team questions one, is not stated (gaps in `mgmt:journey/profit-participation-determination`, stage 3, and `bss:journey/profit-participation-calculation`, stage 4).
- The rules themselves are in no knowledge catalog: distributable profit, cost allocation, the treatment of losses and reserves, payout timing and funding for products that are not yet profitable are open (Product Team domain map, open question 4; the operating model lists them as proposed work to do before percentages are set).

[^1]: `ontologies/management/domain-models/domain-map.md`, Finance & Investor Relations, Accounting & financial reporting row; Decisions from review, "Who owns the profit participation rules?".
[^2]: Same decision ("Business Support applies them"); `ontologies/management/domain-models/context-map.md`, Business Support Team and Accounting & financial reporting, "Profit participation rules out; calculated allocations back"; `ontologies/business-support/domain-models/domain-map.md`, Product economics & profit participation row.
[^3]: `ontologies/management/domain-models/domain-map.md`, Decisions from review, "The Management Team sets the profit rules it is paid under. Is there a check?".
