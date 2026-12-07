---
id: pt:catalog/policy/bonus-structure-within-corporate-rules
status: draft
steward: TBD
version: 0.1.0
supersedes:
graph_nodes: [pt:capability/bonus-structure-design, pt:subdomain/profit-participation-allocation]
rule_kind: application-policy
sources:
  - mgmt:rag/organizational-operating-model
  - ontologies/product-team/domain-models/domain-map.md
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/management/domain-models/domain-map.md
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Finance 1)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Finance 3)
---

# The team sets its own bonus structure, within corporate rules

Draft. Not agreed until the steward approves it.

Deciding a Product Team's bonus structure is delegated to that team, within corporate rules. The team decides the structure; the bonuses are paid by the Management Team.

## Statement

1. A Product Team decides its own bonus structure, within corporate rules.[^1]
2. Bonuses are one of the three uses (marketing, bonuses, R&D) to which the team may allocate its share of net subscription profits.[^2]
3. Membership in the Product Team is required to take part in defining its bonus structure.[^3]
4. The bonus structure is a collective decision of the team, so it is made by consensus ([`../invariants/consensus-not-voting.md`](../invariants/consensus-not-voting.md)).[^4]
5. The team does not pay bonuses. The bonuses it allocates from its profit participation are paid in Payroll & benefits (Management Team).[^5]

## Standing of this entry

A policy, not an invariant: a choice of the operating model that a recorded decision could change. The domain maps it cites are themselves `status: draft`.

- Point 3 rests on the operating model only, which is a working draft and evidence, not policy. No domain map repeats it; the steward should confirm it.
- Point 4 is not stated in one sentence by any source. It follows from the domain map's "decides collectively by consensus" applied to a decision the map delegates to the team, and from the candidate journey `pt:journey/bonus-structure-and-payout`, stage 3 ("Agreement of the structure and allocations by consensus"). The steward should confirm that the bonus structure is a collective decision.

## Depends on rules held elsewhere

- Consensus, never voting: [`../invariants/consensus-not-voting.md`](../invariants/consensus-not-voting.md).
- Published roles and base pay: [`../../../management/knowledge-catalog/policies/published-roles-and-base-pay.md`](../../../management/knowledge-catalog/policies/published-roles-and-base-pay.md), point 6: base pay stays the published rate for the role, and team members can add to their earnings through profit sharing.
- The corporate rules themselves. They are not recorded anywhere in the repository: no catalog entry, domain map or RAG document says what a bonus structure must stay within (open question 1).

## Governs

- [`../capabilities/bonus-structure-design.md`](../capabilities/bonus-structure-design.md)

## Open questions

1. What "corporate rules" for a bonus structure are, and which Management Team subdomain sets them. The graph relates the capability to Governance ("the corporate rules the structure must stay within"); the candidate journey reads "the corporate bonus and pay rules" from Role and pay frameworks (Talent acquisition). Neither holds a bonus rule today.
2. Whether point 3 means that every member takes part, and whether a person who is not a member (an adviser from Business Support, for example) may contribute without taking part in the decision.
3. Whether this entry is an `application-policy` or, once the corporate rules are set as parameters, a `configurable-policy`.

[^1]: `ontologies/product-team/domain-models/domain-map.md`, "What the team decides, and what is reserved", delegated column: "decide its bonus structure within corporate rules"; Finance, Profit participation allocation row: "setting its bonus structure within corporate rules". Product Team context map, link Profit participation allocation to Responsibilities & TMLUs: "The team sets its bonus structure within corporate rules".
[^2]: Same domain map, Finance, Profit participation allocation row; operating model (`mgmt:rag/organizational-operating-model`), "Profit participation and compensation".
[^3]: Operating model, "Profit participation and compensation": "Membership in a Product Team is required to participate in defining its bonus structure."
[^4]: `ontologies/product-team/domain-models/domain-map.md`, Purpose.
[^5]: `ontologies/management/domain-models/domain-map.md`, Human Resources, Payroll & benefits row: "including paying the bonuses teams allocate from their profit participation"; Product Team context map, Management Team: "Profit participation allocation | bonus allocations | Out to the Management Team".
