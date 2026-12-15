---
id: pt:catalog/policy/team-arranges-member-exchanges
status: accepted
steward: pt:role/membership-coordinator
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5a (policies and invariants)"
supersedes:
graph_nodes: [pt:capability/member-exchange, pt:subdomain/membership-hiring]
rule_kind: application-policy
sources:
  - mgmt:rag/organizational-operating-model
  - ontologies/product-team/domain-models/domain-map.md
  - ontologies/product-team/domain-models/journey-map.md
---

# The team arranges exchanges of members

A Product Team may arrange an exchange of members with another team. The exchange is the team's own decision, taken by consensus, and it ends nobody's employment.

## Statement

1. Arranging exchanges of members with other teams is delegated to the Product Team and sits in its Membership & hiring.
2. The team's agreement to an exchange is a collective decision of the team, so it is made by consensus ([`../invariants/consensus-not-voting.md`](../invariants/consensus-not-voting.md)).
3. An exchange moves members between teams. It does not end anyone's employment ([only the Management Team ends employment](../../../management/knowledge-catalog/invariants/only-management-ends-employment.md)).

## Where it comes from

- Product Team domain map, Management domain, subdomain *Membership & hiring*: "arranging exchanges"; "What the team decides, and what is reserved", delegated column: "Remove a member from the team (not the company); recruit available members or arrange exchanges"; reserved column: "Terminate employment" (`ontologies/product-team/domain-models/domain-map.md`).
- Operating model, Product Teams table: "Remove a member from the team (not the company); recruit available members or arrange exchanges."
- Journey `pt:journey/member-exchange` (candidate), stage 1, "Proposal and agreement of the exchange in each team", which uses Consensus decision-making.

Point 2 is not stated in one sentence by any source. It follows, as in [the team selects its own members](team-selects-its-own-members.md) and [the team selects members from the Technical Team](team-selects-members-from-the-technical-team.md), from the domain map's "decides collectively by consensus" applied to a decision the map delegates to the team; the steward should confirm it.

## Standing of this entry

A policy, not an invariant: a choice of the operating model that a recorded decision could change. The domain map cited is itself `status: draft`, and the operating model is evidence, not policy.

## What this entry does not say

The procedure for exchanges between teams is not defined (Product Team domain map, open question 3; gap on stage 1 of `pt:journey/member-exchange`). Nothing here says how the other team agrees or how its agreement is recorded, whether each member concerned must agree, whether an exchange must be one member for one member, whether it is for a fixed time, or whether it changes a member's role, pay or profit-share eligibility.

## Governs

- [`../capabilities/member-exchange.md`](../capabilities/member-exchange.md)
