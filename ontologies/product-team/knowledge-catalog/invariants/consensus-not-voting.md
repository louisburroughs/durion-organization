---
id: pt:catalog/invariant/consensus-not-voting
status: draft
steward: TBD
version: 0.1.0
supersedes:
graph_nodes: [pt:capability/consensus-decision-making, pt:subdomain/consensus-decisions-escalation]
rule_kind: invariant
sources:
  - mgmt:rag/organizational-operating-model
  - ontologies/product-team/domain-models/domain-map.md
---

# Consensus, never voting

A Product Team makes its collective decisions by consensus. A majority vote is not a decision of the team, and the team has no internal tie-breaker.

## Statement

1. A collective decision of the team exists only when the team has reached consensus on it.
2. Majority votes and internal tie-breakers are not permitted.[^om]
3. When consensus cannot be reached, the matter stays undecided inside the team. Business Support can coach the team through it and advise it; an unresolved issue goes to the Management Team.[^dm]
4. Individuals act independently within agreed delegated authority; this rule covers collective decisions only.[^om]

## Where it comes from

- Domain map, Purpose: a Product Team "decides collectively by **consensus, never by voting**" (`ontologies/product-team/domain-models/domain-map.md`, "Purpose").
- Domain map, Management domain, subdomain *Consensus decisions & escalation*: "Making collective decisions by consensus. When consensus fails, Business Support can coach the team through it and advise it; unresolved issues go to the Management Team."
- Operating model, section "Consensus, not voting": "Teams must reach consensus on collective decisions; majority votes and internal tie-breakers are not permitted. Individuals act independently within agreed delegated authority."
- Product Team glossary, term *Consensus* (`../glossary.md`).

## Standing of this entry

Draft. Points 1 and 3 are stated in the domain map (itself `status: draft`). Points 2 and 4 rest on the operating model only, which is evidence and a working draft, not ratified policy. Nothing here is agreed until the steward approves it.

## What this entry does not say

The sources do not define what counts as consensus (for example whether it means every member's agreement or the absence of a reasoned objection), who must take part, or how a member's absence is treated. These are open questions, listed in [`../capabilities/consensus-decision-making.md`](../capabilities/consensus-decision-making.md). The escalation procedure and the criteria for persistent deadlock are still to define (domain map, open question 2).

## Governs

- [`../capabilities/consensus-decision-making.md`](../capabilities/consensus-decision-making.md)
- [`../capabilities/member-selection-and-hiring.md`](../capabilities/member-selection-and-hiring.md) (the selection decision)

[^om]: `mgmt:rag/organizational-operating-model`, `ontologies/management/rag/sources/Durion_Organizational_Operating_Model_Rev8.md`, section "Consensus, not voting" and the executive summary line "Teams make collective decisions by consensus, never by voting."
[^dm]: `ontologies/product-team/domain-models/domain-map.md`, "Purpose" and the Management domain table, row "Consensus decisions & escalation".
