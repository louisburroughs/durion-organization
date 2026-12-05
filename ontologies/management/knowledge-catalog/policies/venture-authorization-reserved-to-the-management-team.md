---
id: mgmt:catalog/policy/venture-authorization-reserved-to-the-management-team
status: draft
steward: TBD
version: 0.1.0
supersedes:
graph_nodes: [mgmt:capability/new-venture-authorization, mgmt:subdomain/product-portfolio-management, pt:subdomain/new-product-ontology-proposals]
rule_kind: application-policy
sources:
  - mgmt:rag/organizational-operating-model
  - ontologies/management/domain-models/domain-map.md
  - ontologies/product-team/domain-models/domain-map.md
  - ontologies/product-team/domain-models/context-map.md
---

# Authorizing a new venture is reserved to the Management Team

Draft. Not agreed until the steward approves it.

1. **A team may propose.** A Product Team may improve its ontology within the scope of its existing product, and may propose a new ontology or application.[^1]
2. **The Management Team decides.** Whether a proposal becomes a new venture is decided by the Management Team, not by the team that proposes it.[^2] The decision sits in Product portfolio management.[^3]
3. **A team does not replace its own mandate.** Replacing the existing product mandate with an entirely new product is reserved outside the Product Team.[^4]
4. **A reserved decision, not a routine gate.** It is one of the explicit reserved decisions (ventures, succession, failure, terminations, IP and contracts above delegated limits); everything else is the team's to decide by consensus.[^5]

## Classification

`application-policy`: a choice Durion has made about where a decision sits, stated in the operating model (a working draft) and carried by both domain maps. A later decision could change it.

## Open questions

- What a proposal is judged on. No criteria are recorded (the Product Team domain map lists incubation criteria for new products as open).
- How the Management Team reaches the decision. Consensus is the rule for the Management Team and the venture decision is not on Governance's list of decisions that belong to the CEO or the CTO; whether the board or investors take part is not recorded.
- Whether the Technical Team or the Management Team may also propose a venture: the candidate journey's trigger says so, and the context maps carry proposals from Product Teams only.

[^1]: `mgmt:rag/organizational-operating-model`, "Product evolution and succession"; `ontologies/product-team/domain-models/domain-map.md`, New product & ontology proposals row.
[^2]: Same sources: "The Management Team decides whether to authorize a new venture".
[^3]: `ontologies/management/domain-models/domain-map.md`, Product portfolio management row ("authorizing new ventures").
[^4]: `mgmt:rag/organizational-operating-model`, Product Teams, table "Reserved outside the Product Team".
[^5]: `ontologies/product-team/domain-models/context-map.md`, design rule 4, "Reserved decisions are explicit".
