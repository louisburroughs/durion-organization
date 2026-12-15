---
id: pt:catalog/capability/authorized-venture-handover
status: accepted
steward: pt:role/venture-proposer
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [pt:capability/authorized-venture-handover]
sources:
  - ontologies/product-team/domain-models/domain-map.md
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/management/domain-models/domain-map.md
  - ontologies/management/domain-models/context-map.md
  - ontologies/product-team/domain-models/journey-map.md
  - ontologies/management/domain-models/journey-map.md
  - ontologies/product-team/knowledge-graph/graph.yaml
  - mgmt:rag/organizational-operating-model
  - ontologies/management/domain-models/decisions-steward-survey.md (Strategy & Governance 13)
---

# Authorized venture handover

Passes the proposal, the drafted ontology and what the proposing team learned to whoever takes up the venture once the Management Team has authorized it, including the first members it forms for a new Product Team. The proposing team hands over knowledge; it does not form the new team, fund it or assign intellectual property.

## Where it sits

New product & ontology proposals subdomain, Product Evolution domain, Product Team. (A subdomain says where the responsibility lives; it does not act.) Forming the first members of a new Product Team sits in the Management Team's Product portfolio management (domain map, Decisions from review).

## Roles

- Accountable: Venture proposer (`pt:role/venture-proposer`).
- Contributing: Domain modeler (`pt:role/domain-modeler`: handover of the modelled proposed ontology).
- In the journeys, the Portfolio steward (`mgmt:role/portfolio-steward`, Management Team) takes part in the hand-over and in agreeing what passes with the venture.

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate. Mode: AI-assisted. Provider: in-house. Reason given in the graph: AI can package the documents, but passing on what was learned and forming first members depends on trust between people.

## Starts when

The Management Team has authorized the proposed venture (trigger of `pt:journey/authorized-venture-handover`) and whoever takes up the venture is known (in `mgmt:journey/new-venture-to-running-team`, after stage 5, "Forming of the first members").

## Ends when

Whoever takes up the venture holds the proposal, the drafted ontology and what the proposing team learned, and the proposing team's product is unaffected (outcome of `pt:journey/authorized-venture-handover`).

## Exceptions

Settled by the maps:

- The venture has not been authorized, or was declined: nothing is handed over as an authorized venture.
- Intellectual property is to be assigned with the hand-over: assigning IP is reserved outside the team (Product Team domain map, reserved column), and Product portfolio management owns Durion's intellectual property and approves the assignments Business Support prepares (Management domain map, Decisions from review). The hand-over assigns none.
- Intellectual property the venture needs comes from outside Durion: the hand-over waits until its assignment to Durion has been executed (approved in Product portfolio management and signed by a listed signatory) (Management Team's decisions from the steward survey, Strategy & Governance 13).

Not settled; each is an open question:

- Members of the proposing team want to join the new venture (gap in `pt:journey/authorized-venture-handover`, stage 2: not decided).
- The venture is taken up by the proposing team itself, or by another existing team, and not by a new Product Team.
- Nobody has yet been formed to take up the venture when the hand-over is due.
- What the proposing team learned includes facts about identifiable customers or practitioners.

## Rules it depends on

- No catalog policy or invariant governs this capability yet.
- Product Team domain map, Product Evolution: "The Management Team decides whether to authorize a new venture."
- Product Team domain map, Decisions from review: "Who forms the first members of a new Product Team, or rebuilds a team that has lost most of its people? **Product portfolio management.**"
- Product Team domain map, reserved column: "sign external contracts above delegated limits or assign IP". Management domain map, Decisions from review: "Who approves IP assignments and owns Durion's intellectual property? **Product portfolio management.**"
- Operating model (evidence): "A successful product must remain supported."

## Used by

- `mgmt:journey/new-venture-to-running-team`, stage 6, "Handover of the venture to its team".
- Also, in the graphs, not taken through phase 5: `pt:journey/authorized-venture-handover` (stages 2 and 3), `pt:journey/new-product-initial-budget` (stage 1), `pt:journey/initial-ontology-establishment` (stages 1 and 4) and `mgmt:journey/venture-financial-setup` (stage 1).

## Specification

[`../specifications/authorized-venture-handover.feature`](../specifications/authorized-venture-handover.feature)

## Contract

[`../contracts/authorized-venture-handover.md`](../contracts/authorized-venture-handover.md) (draft)

## Open questions

1. Whether members of the proposing team may join the new venture, and how (journey gap). A member leaving for the venture would also touch Membership & hiring and Responsibilities & TMLUs in the proposing team, and the Management Team's transfer procedures (domain map, open question 3).
2. Who "whoever takes up the venture" is in each case: the first members of a new Product Team, the proposing team itself, or another team. The graph description allows all three; only the first is described.
3. No context-map row carries the hand-over. The row to the Management Team reads "proposals ⇄ venture, succession & failure decisions", and a new Product Team has no row to the team that proposed it.
4. What "what the proposing team learned" holds, where it is kept, and whether it may contain personal data (customers, practitioners). *Proposed:* it is passed on by kind of finding and names no person.
5. Whether the receiver acknowledges the hand-over, and what shows it is complete.
6. The order of the hand-over and the recording and assignment of IP: `pt:journey/authorized-venture-handover` places IP after the transfer; the Management journey places both in stage 6. *Partly settled (Strategy & Governance 13):* the hand-over waits for the assignment of IP from outside Durion; the order for IP Durion already owns is not stated.
7. Whether the hand-over of the modelled proposed ontology to the new team's Domain modeling & context mapping is part of this capability or of Proposed ontology drafting (the graph links both to that subdomain).
8. What the proposing team still owes the venture after the hand-over, and how its roadmap and responsibilities are rebalanced (stage 5 of the Product Team journey).
