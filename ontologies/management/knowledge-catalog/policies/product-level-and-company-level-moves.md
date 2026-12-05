---
id: mgmt:catalog/policy/product-level-and-company-level-moves
status: draft
steward: TBD
version: 0.1.0
supersedes:
graph_nodes: [mgmt:capability/product-sale-and-spin-off, mgmt:capability/corporate-restructuring-and-transactions, mgmt:subdomain/product-portfolio-management, mgmt:subdomain/strategy]
rule_kind: application-policy
sources:
  - ontologies/management/domain-models/domain-map.md
  - ontologies/management/domain-models/context-map.md
---

# Product-level moves sit in Product portfolio management, company-level ones in Strategy

Draft. Not agreed until the steward approves it.

1. **Product-level moves.** Selling or spinning off a product sits in Product portfolio management.[^1]
2. **Company-level moves.** Company-level restructuring, mergers, acquisitions and exit sit in Strategy.[^2]
3. **Neither is handled in the other.** A move that concerns the company as a whole is not handled as the sale of a product, and the sale or spin-off of one product is not handled as a company-level transaction.[^1]
4. **The people side sits elsewhere.** Collective measures and outplacement when many people leave sit in Employment & separation (Human Resources), whichever kind of move causes the departures.[^3]
5. **Who binds the corporation.** The list of who may sign for or bind the company, and the signing of contracts above delegated limits, sit in Governance.[^4]

## Classification

`application-policy`: a recorded decision about where two kinds of move sit. A later decision could change it.

## Open questions

- Where the line falls for a move that concerns several products, or most of the company's products, at once.
- Which of these moves need the board's approval or a shareholder vote. That depends on Delaware (US) law and the corporate documents, neither of which is in the RAG; no rule is stated here.
- Strategy & Governance is one domain (shared kernel), so a move that turns out to be of the other kind passes between the two subdomains without an agreed message; whether one is wanted is not recorded.

[^1]: `ontologies/management/domain-models/domain-map.md`, Decisions from review, "Who owns restructuring, mergers, acquisitions and exit?"; Product portfolio management row ("selling or spinning off a product").
[^2]: Same decision; Strategy row ("company-level restructuring, mergers, acquisitions and exit").
[^3]: `ontologies/management/domain-models/domain-map.md`, Decisions from review, "Who owns people strategy, workforce planning, collective redundancy and outplacement?".
[^4]: `ontologies/management/domain-models/domain-map.md`, Governance row; Decisions from review, "Who keeps the corporation's own records and the list of who may bind it ...?".
