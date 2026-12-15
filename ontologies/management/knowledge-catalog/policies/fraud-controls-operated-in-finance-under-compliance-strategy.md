---
id: mgmt:catalog/policy/fraud-controls-operated-in-finance-under-compliance-strategy
status: accepted
steward: mgmt:role/financial-controller
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5a (policies and invariants)"
supersedes:
graph_nodes: [mgmt:capability/financial-fraud-controls, mgmt:subdomain/accounting-financial-reporting, mgmt:subdomain/compliance]
rule_kind: application-policy
sources:
  - ontologies/management/domain-models/domain-map.md
  - ontologies/management/domain-models/context-map.md
---

# Finance operates the fraud controls under Compliance's strategy

The strategy against financial fraud and the controls that carry it out sit in two different domains. The strategy says what is to be prevented and detected; the controls are operated where the money moves.

1. **Where the controls sit.** Fraud controls (preventing, detecting and investigating financial fraud) sit in Accounting & financial reporting (Finance & Investor Relations, Management Team).[^1]
2. **Where the strategy sits.** The fraud-prevention strategy sits in Compliance (Risk & Compliance), which is responsible for it. Finance operates the controls under that strategy and does not set it.[^2]
3. **What crosses.** The fraud-prevention strategy passes from Compliance to Accounting & financial reporting.[^3]
4. **Expenses and cards.** Employee expenses and company cards sit in Payables; the fraud controls for them still sit in Accounting & financial reporting.[^4]

## Classification

`application-policy`: a choice recorded in the domain map and confirmed in review, which a later decision could change.

## Open questions

- What the strategy contains and which controls it calls for. Nothing is in the catalog or the RAG.
- How the operation of the controls is reported back to Compliance, and how Compliance's control testing reaches them: the context map carries the strategy one way only.
- Whether payroll is among the areas the controls cover. The capability's description names payments, expenses, cards, billing and the books.

[^1]: `ontologies/management/domain-models/domain-map.md`, Finance & Investor Relations, Accounting & financial reporting row ("Also fraud controls: preventing, detecting and investigating financial fraud under Compliance's strategy").
[^2]: `ontologies/management/domain-models/domain-map.md`, Risk & Compliance, Compliance row ("the fraud-prevention strategy that Finance operates"); Decisions from review, "Who owns employee expenses, company cards and financial fraud?" ("Compliance is responsible for the fraud-prevention strategy").
[^3]: `ontologies/management/domain-models/context-map.md`, section 1: Compliance to Accounting & financial reporting ("Fraud-prevention strategy"; "Finance operates the fraud controls under Compliance's strategy").
[^4]: `ontologies/management/domain-models/domain-map.md`, Decisions from review, "Who owns employee expenses, company cards and financial fraud?" ("expenses and cards in Payables, fraud controls in Accounting & financial reporting").
