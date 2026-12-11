---
id: mgmt:catalog/policy/team-failure-determination-reserved-to-the-management-team
status: draft
steward: TBD
version: 0.1.0
supersedes:
graph_nodes: [mgmt:capability/team-failure-determination, mgmt:subdomain/product-portfolio-management]
rule_kind: application-policy
sources:
  - mgmt:rag/organizational-operating-model
  - ontologies/management/domain-models/domain-map.md
  - ontologies/product-team/domain-models/context-map.md
  - mgmt:catalog/invariant/only-management-ends-employment
  - ontologies/management/domain-models/reviews/open-register-5/BOARD-ANSWERS.md (P-30, P-31)
---

# Determining that a Product Team is failing is reserved to the Management Team

Draft. Not agreed until the steward approves it.

1. **The Management Team determines.** Whether a Product Team is failing, and whether to continue supporting its product, is determined by the Management Team.[^1] The determination sits in Product portfolio management.[^2]
2. **A team does not declare a team failing.** Declaring a team failing is reserved outside the Product Team.[^3]
3. **The determination ends nobody's employment.** Each ending of employment is a termination decision of the Management Team, in Employment & separation.[^4]
4. **A reserved decision, not a routine gate.** Failure is one of the explicit reserved decisions (ventures, succession, failure, terminations, IP and contracts above delegated limits); everything else is the team's to decide by consensus.[^5]

## Classification

`application-policy`: a choice Durion has made about where a decision sits, stated in the operating model (a working draft) and carried by the Management domain map and the Product Team context map. A later decision could change it.

## Open questions

- What "failing" means. A failing team is judged on signs of poor decision-making, not on its product's results, and a failing product is a separate question with its own named signals (The Board, P-30 and P-31, fifth open register, 11 December 2026; draft). Which signs of poor decision-making count is not stated (gap in `mgmt:journey/failing-team-response`, stage 3).
- How the Management Team reaches the determination: consensus is its rule, and this decision is not on a recorded list of decisions that belong to the CEO or the CTO (Management domain map, open question 6); whether the board takes part is not recorded.
- Whether the team is heard before the determination (the journey's stage 2 is a proposal), and whether it may contest it.
- Whether a determination of failing can refer members to a termination case (`mgmt:journey/termination`, stage 1), beside the recorded responses of support, cover, rebuilding, transfer or retirement.

[^1]: `mgmt:rag/organizational-operating-model`, "Product evolution and succession": "It also determines whether a team is failing and whether to continue supporting its product."; "Management Team": "failure determination".
[^2]: `ontologies/management/domain-models/domain-map.md`, Product portfolio management row ("determining whether a team is failing").
[^3]: `mgmt:rag/organizational-operating-model`, Product Teams, table "Reserved outside the Product Team": "declare a team failing".
[^4]: `mgmt:catalog/invariant/only-management-ends-employment`.
[^5]: `ontologies/product-team/domain-models/context-map.md`, design rule 4, "Reserved decisions are explicit".
