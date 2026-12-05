---
id: pt:catalog/policy/team-selects-members-from-the-technical-team
status: draft
steward: TBD
version: 0.1.0
supersedes:
graph_nodes: [pt:capability/technical-team-member-selection, pt:subdomain/membership-hiring]
rule_kind: application-policy
sources:
  - mgmt:rag/organizational-operating-model
  - ontologies/product-team/domain-models/domain-map.md
  - ontologies/technical/domain-models/domain-map.md
---

# The team selects members from the Technical Team

A Product Team may take a member from those the Technical Team makes available, and a Technical Team member moves to a Product Team only when that team selects them.

## Statement

1. Selecting members from the Technical Team is delegated to the Product Team and sits in its Membership & hiring.
2. A member of the Technical Team moves to a Product Team only when that Product Team selects the member. Being made available decides nothing.
3. The selection is a collective decision of the team, so it is made by consensus ([`../invariants/consensus-not-voting.md`](../invariants/consensus-not-voting.md)).

## Where it comes from

- Product Team domain map, Management domain, subdomain *Membership & hiring*: "selecting members from the Technical Team"; "What the team decides, and what is reserved", delegated column: "recruit available members or arrange exchanges" (`ontologies/product-team/domain-models/domain-map.md`).
- Technical Team domain map, subdomain *Advancement & transfer pathways*: "Moving to another team needs that team to select the member: a Product Team, or the Business Support Team."; Decisions from review, "Who decides a transfer?": "The member must be **selected** by a Product Team or the Business Support Team." (`ontologies/technical/domain-models/domain-map.md`).
- Operating model, Product Teams table: "recruit available members or arrange exchanges"; Technical Team safeguard: "A member moves to another team when a Product Team or the Business Support Team selects them."

Point 3 is not stated in one sentence by any source. It follows, as in [the team selects its own members](team-selects-its-own-members.md), from the domain map's "decides collectively by consensus" applied to a decision the map delegates to the team, and the journey `pt:journey/technical-team-member-selection` uses Consensus decision-making at its selection stage; the steward should confirm it.

## Standing of this entry

Draft. A policy, not an invariant: a choice of the operating model that a recorded decision could change. Point 2 states the Technical Team's decision from the Product Team's side; the Technical Team has no catalog entry for it yet. The domain maps cited are themselves `status: draft`.

## What this entry does not say

How a team selects a member from the Technical Team is not yet defined (Product Team domain map, open question 3). Nothing here says whether the member must agree, whether a vacancy, a published role or the team's own budget check is a condition, or whether the transfer changes the member's role or pay.

## Governs

- [`../capabilities/technical-team-member-selection.md`](../capabilities/technical-team-member-selection.md)
