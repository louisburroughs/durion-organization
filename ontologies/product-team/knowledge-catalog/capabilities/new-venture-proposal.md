---
id: pt:catalog/capability/new-venture-proposal
status: accepted
steward: pt:role/venture-proposer
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [pt:capability/new-venture-proposal]
sources:
  - ontologies/product-team/domain-models/domain-map.md
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/management/domain-models/context-map.md
  - ontologies/product-team/domain-models/journey-map.md
  - ontologies/management/domain-models/journey-map.md
  - ontologies/product-team/knowledge-graph/graph.yaml
  - pt:catalog/invariant/consensus-not-voting
  - mgmt:rag/organizational-operating-model
---

# New venture proposal

Prepares and submits a proposal for a new ontology or application for the Management Team to decide whether to authorize. The team proposes; it does not start the venture. The decision comes back to the proposing team.

## Where it sits

New product & ontology proposals subdomain, Product Evolution domain, Product Team. (A subdomain says where the responsibility lives; it does not act.) The decision on the venture sits in the Management Team's Product portfolio management.

## Roles

- Accountable: Venture proposer (`pt:role/venture-proposer`).
- Contributing: Domain modeler (`pt:role/domain-modeler`: modelling input to the proposed ontology in the proposal).
- The journeys also name, at the stages that use this capability: Innovation liaison (`pt:role/innovation-liaison`, preparation), Consensus facilitator (`pt:role/consensus-facilitator`, the team's agreement to submit) and Team governance liaison (`pt:role/team-governance-liaison`, submission).

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate. Mode: AI-assisted. Provider: in-house. Reason given in the graph: the team puts its own judgement and credibility behind a proposal to the Management Team; AI helps assemble and write it.

## Starts when

A new product idea has an approved [opportunity assessment](opportunity-assessment.md), a reviewed proposed ontology (`pt:capability/proposed-ontology-drafting`) and an approved [business model outline](product-business-model-outline.md), and the team takes up whether to propose it (`pt:journey/new-product-proposal`, stages 2 to 5).

## Ends when

The proposing team has received the Management Team's decision on the venture: authorized, or declined with reasons (`pt:journey/new-product-proposal`, stage 8; outcome of `mgmt:journey/new-venture-to-running-team`). An authorized venture passes to [Authorized venture handover](authorized-venture-handover.md).

## Exceptions

Settled by the maps:

- The team has not reached consensus to propose. The proposal is a collective decision (context map, section 2: "The roadmap and proposals are collective decisions"; graph: Consensus decisions & escalation is the "source of the team's consensus to propose"), so nothing is submitted ([consensus, never voting](../invariants/consensus-not-voting.md)).
- The team treats its proposal as authority to start the new product. Replacing the product mandate with an entirely new product is reserved outside the team (domain map, "What the team decides, and what is reserved"); the proposal authorizes nothing.

Not settled; each is an open question:

- The team withdraws a submitted proposal, or wants to submit a declined one again.
- A part of the proposal (assessment, proposed ontology, outline) is missing and the team still wants to submit.
- No decision comes back.

## Rules it depends on

- [Consensus, never voting](../invariants/consensus-not-voting.md) (Product Team, draft): the decision to propose is a collective decision.
- Product Team domain map, Product Evolution: "Proposing a new ontology or application. The Management Team decides whether to authorize a new venture." and the reserved column ("Replace the product mandate with an entirely new product"). No catalog entry states this rule yet; the decision it reserves sits in Product portfolio management.
- Product Team context map, design rule 4: "Reserved decisions are explicit. The Management Team decides on ventures".
- Incubation criteria for new products are set per venture: Product portfolio management sets the envelope, time box and milestones when it authorizes the venture, within the portfolio envelope Capital planning sets, with a standing default review (fourth open register P-36 and C-08, The Board, 11 December 2026; draft; the default kept by fifth open register P-25, pt5-070, The Board, 11 December 2026, and rechecked after the first venture's results). A proposal is not judged against them here.

## Used by

- `mgmt:journey/new-venture-to-running-team`, stage 1, "Preparation of the proposal".
- Also, in the graphs, not taken through phase 5: `pt:journey/new-product-proposal` (stage 6, "Submission of the proposal") and `bss:journey/new-product-economics` (stage 1).

## Specification

[`../specifications/new-venture-proposal.feature`](../specifications/new-venture-proposal.feature)

## Contract

[`../contracts/new-venture-proposal.md`](../contracts/new-venture-proposal.md) (draft). Cross-domain: [`new-product-ontology-proposals-to-product-portfolio-management-proposals`](../contracts/new-product-ontology-proposals-to-product-portfolio-management-proposals.md) (draft).

## Open questions

1. The Management journey's trigger says "a Product Team, the Technical Team or the Management Team submits a new product or ontology proposal". This capability is a Product Team's; how a proposal from the Technical Team or the Management Team is prepared, and whether it uses the four stage 1 capabilities, is not recorded.
2. Whether every part (opportunity assessment, proposed ontology, business model outline) must be present for a proposal to be submitted. The journey places them before submission; no decision makes them conditions.
3. What a proposal must contain and what the Management Team decides it against. *Settled for incubation criteria (fourth open register P-36, C-08):* set per venture at authorization, no company-wide figures.
4. Withdrawal, resubmission after a decline, and what the team may do while the decision is pending.
5. Whether the proposal is recorded in the team decision record, and whether the decision received is.
6. Whether the proposal names people (for example members willing to join the venture). *Proposed:* it names none; whether members of the proposing team may join is undecided (gap in `pt:journey/authorized-venture-handover`).
7. The row to the Management Team is one row for proposals, venture, succession and failure decisions; whether a venture decision returns to this subdomain under the same message as succession and failure decisions is not recorded.
