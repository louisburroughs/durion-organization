---
id: mgmt:catalog/policy/books-kept-per-team-and-consolidated
status: accepted
steward: mgmt:role/financial-controller
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5a (policies and invariants)"
supersedes:
graph_nodes: [mgmt:capability/team-and-consolidated-bookkeeping, mgmt:subdomain/accounting-financial-reporting]
rule_kind: application-policy
sources:
  - ontologies/management/domain-models/domain-map.md
  - ontologies/management/domain-models/context-map.md
  - ontologies/product-team/domain-models/domain-map.md
  - ontologies/business-support/domain-models/domain-map.md
---

# The Management Team keeps the books, per team and consolidated

The books are kept in one place for every team and for the corporation as a whole. A team owns its budget and its decisions; it does not keep its own books.

1. **Where it sits.** The books (per-team and consolidated accounts, the period close and financial statements) sit in Accounting & financial reporting (Finance & Investor Relations, Management Team).[^1]
2. **Per team and consolidated.** Accounts are kept for each team and for the corporation as a whole.[^1]
3. **What is recorded.** Every product's revenue lands in its team's books; every payment is recorded; payroll is recorded in each team's books.[^2]
4. **The teams do not keep them.** A Product Team has its operating budget and its product P&L; the Management Team keeps the books.[^3] Business Support explains each team's numbers from the books the Management Team keeps.[^4]
5. **A service, not a gate.** Keeping the books approves, refuses or changes nothing in a team's budget or spending: an interface to a Product Team is never a routine approval gate.[^5]
6. **Agreed budgets.** Each team registers its agreed budget once here; Payables reads it from here.[^1]

## Classification

`application-policy`: a choice recorded in the domain maps and confirmed in review, which a later decision could change.

## Open questions

- Which accounting standards the books follow. Accounting policy maintenance (`mgmt:capability/accounting-policy-maintenance`) would state them; nothing is in the catalog or the RAG.
- The cost allocation method is an accounting policy here (Finance & Investor Relations 10); corporate costs are not allocated to products (P-29, fifth open register). The method itself is not yet adopted.

[^1]: `ontologies/management/domain-models/domain-map.md`, Finance & Investor Relations, Accounting & financial reporting row; "Responsibilities confirmed in review", "The books: per-team and consolidated accounts, the period close and financial statements"; the same row ("Each team registers its agreed budget once here, and Payables reads it from here", conflict 6).
[^2]: `ontologies/management/domain-models/context-map.md`, section 1: Revenue collection & billing operations to Accounting & financial reporting ("Revenue by team"); Payables to Accounting & financial reporting ("Payments"); Payroll & benefits to Accounting & financial reporting ("Payroll costs").
[^3]: `ontologies/product-team/domain-models/domain-map.md`, Finance, Team budget & P&L row ("The Management Team keeps the books").
[^4]: `ontologies/business-support/domain-models/domain-map.md`, Financial Advisory, Product economics & profit participation row ("built from the books the Management Team keeps").
[^5]: `CLAUDE.md`, context-map design rules.
