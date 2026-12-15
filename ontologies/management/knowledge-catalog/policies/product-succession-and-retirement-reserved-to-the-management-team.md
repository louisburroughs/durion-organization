---
id: mgmt:catalog/policy/product-succession-and-retirement-reserved-to-the-management-team
status: accepted
steward: mgmt:role/portfolio-steward
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5a (policies and invariants)"
supersedes:
graph_nodes: [mgmt:capability/product-succession-and-retirement, mgmt:subdomain/product-portfolio-management, pt:subdomain/product-succession-continuity]
rule_kind: application-policy
sources:
  - mgmt:rag/organizational-operating-model
  - ontologies/management/domain-models/domain-map.md
  - ontologies/product-team/domain-models/context-map.md
  - mgmt:catalog/invariant/only-management-ends-employment
---

# The succession, transfer and retirement of a product are reserved to the Management Team

1. **The Management Team decides.** Whether a product's team is split, successors are recruited, the product is transferred to another team, or the product continues to be supported is decided by the Management Team, not by the product's own team.[^1] The decision sits in Product portfolio management.[^2]
2. **The Product Team carries it out.** A product retirement (customer notice, data return or deletion, ending contracts, switching off) is carried out by the Product Team, in Product succession & continuity. Product portfolio management still decides the retirement.[^3]
3. **A team does not abandon its product.** Abandoning a product, or materially changing corporate obligations, without approval is reserved outside the Product Team.[^4]
4. **A successful product remains supported.**[^5]
5. **The decision ends nobody's employment.** Team removal does not terminate employment;[^6] each ending of employment is a termination decision of the Management Team, in Employment & separation.[^7]
6. **A reserved decision, not a routine gate.** Succession is one of the explicit reserved decisions (ventures, succession, failure, terminations, IP and contracts above delegated limits); everything else is the team's to decide by consensus.[^8]

## Classification

`application-policy`: a choice Durion has made about where a decision sits, stated in the operating model (a working draft) and carried by the Management domain map and the Product Team context map. A later decision could change it.

## Open questions

- What a succession, transfer or retirement is judged on. No criteria are recorded, and "successful" (point 4) is not defined.
- How the Management Team reaches the decision. Consensus is the rule for the Management Team and this decision is not on Governance's list of decisions that belong to the CEO or the CTO (Management domain map, open question 6); whether the board takes part is not recorded.
- Where the members of a retired product's team go next (gap in `mgmt:journey/product-succession-or-retirement`, stage 5).
- Whether a Product Team may contest the decision.

[^1]: `mgmt:rag/organizational-operating-model`, "Product evolution and succession".
[^2]: `ontologies/management/domain-models/domain-map.md`, Product portfolio management row ("succession, transfer and retirement of products").
[^3]: `ontologies/management/domain-models/domain-map.md`, Decisions from review, "Who carries out a product retirement (customer notice, data return or deletion, ending contracts, switching off)?".
[^4]: `mgmt:rag/organizational-operating-model`, Product Teams, table "Reserved outside the Product Team".
[^5]: `mgmt:rag/organizational-operating-model`, "Product evolution and succession": "A successful product must remain supported."
[^6]: `mgmt:rag/organizational-operating-model`, "Consensus, not voting", the "To define" paragraph.
[^7]: `mgmt:catalog/invariant/only-management-ends-employment`; `ontologies/management/domain-models/domain-map.md`, Decisions from review, "Who owns employment termination?".
[^8]: `ontologies/product-team/domain-models/context-map.md`, design rule 4, "Reserved decisions are explicit", and section 2, "Management Team → Product Evolution".
