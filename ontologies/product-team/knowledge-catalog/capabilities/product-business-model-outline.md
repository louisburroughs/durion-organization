---
id: pt:catalog/capability/product-business-model-outline
status: accepted
steward: pt:role/venture-proposer
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [pt:capability/product-business-model-outline]
sources:
  - ontologies/product-team/domain-models/domain-map.md
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/product-team/domain-models/journey-map.md
  - ontologies/management/domain-models/journey-map.md
  - ontologies/management/domain-models/context-map.md
  - ontologies/business-support/domain-models/journey-map.md
  - ontologies/product-team/knowledge-graph/graph.yaml
  - mgmt:rag/organizational-operating-model
---

# Product business model outline

Sets out, as part of a new product proposal, how the proposed product would earn and what it would need before it pays for itself. The outline goes with the proposal to the Management Team, which weighs it in the venture decision; it asks for no funding and sets none.

## Where it sits

New product & ontology proposals subdomain, Product Evolution domain, Product Team. (A subdomain says where the responsibility lives; it does not act.)

## Roles

- Accountable: Venture proposer (`pt:role/venture-proposer`).
- Contributing: Business analyst (`pt:role/business-analyst`: commercial analysis drawn from the existing product).
- The journey `pt:journey/new-product-proposal` names Business Support's Pricing and budget advisor (`bss:role/pricing-and-budget-advisor`) at this stage; the graph links the capability to Business Support's Product economics & profit participation ("explanation of product economics for the outline").

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate. Mode: AI-led and human-approved. Provider: in-house. Reason given in the graph: AI can model earnings and funding needs from stated assumptions; a role holder must own the assumptions and approve the outline.

## Starts when

A venture proposal is being prepared for a new product idea (`pt:journey/new-product-proposal`, stage 4, "Outline of the business model", after the assessment of the opportunity).

## Ends when

The outline is approved by the accountable role, with the assumptions it rests on stated, and is part of the venture proposal.

## Exceptions

Not settled; each is an open question, except where a decision is cited.

- The proposed product would not pay for itself, or not within any period the outline can state. A product not yet profitable is funded from its own envelope (P-01, P-37; open question 2); what follows when the product would not pay for itself within the venture's time box is the review P-36 sets, held by Product portfolio management, not here.
- The assumptions rest on prices, plans or subscriptions of the existing product that do not carry over to the new one.
- Business Support's explanation of product economics is not available when the outline is due.

## Rules it depends on

- No catalog policy or invariant governs this capability yet.
- Product Team domain map, Product Evolution: "The Management Team decides whether to authorize a new venture." The outline informs that decision and never stands in for it.
- Management context map, section 2: the investment case is the one published message from Product portfolio management to Capital planning. The outline is not an investment case and is not sent to Capital planning.
- Product Team domain map, open question 1 (pricing limits) is not defined, and of open question 4 only the funding of a product not yet profitable is settled (P-01, P-37), so the outline states assumptions, not commitments.

## Used by

- `mgmt:journey/new-venture-to-running-team`, stage 1, "Preparation of the proposal".
- Also, in the graphs, not taken through phase 5: `pt:journey/new-product-proposal` (stage 4), `pt:journey/new-product-initial-budget` (stage 1, "Receipt of the authorized venture and its business model outline") and `bss:journey/new-product-economics` (stage 1).

## Specification

[`../specifications/product-business-model-outline.feature`](../specifications/product-business-model-outline.feature)

## Contract

[`../contracts/product-business-model-outline.md`](../contracts/product-business-model-outline.md) (draft)

## Open questions

1. What an outline must contain beyond how the product would earn and what it would need before it pays for itself. *Settled for incubation criteria (fourth open register P-36 and C-08, The Board, 11 December 2026; draft):* Product portfolio management sets each venture's envelope, time box and milestones at authorization, within the portfolio envelope Capital planning sets; no company-wide figures; a standing default review opens after two consecutive quarters of losses beyond the envelope or a milestone missed by more than one quarter, unless the authorization says otherwise (default kept by fifth open register P-25, pt5-070, The Board, 11 December 2026; rechecked after the first venture's results; figures not checked against a Durion number). The outline sets none of them (contract guarantee 7).
2. *Settled (third open register P-01; fourth open register P-37, draft):* a product not yet profitable is funded from its own envelope, set by the Management Team at the investment decision from the costed business model; that funding counts as a loss carried forward and is repaid from later profit before any participation is paid. The outline states the need; it does not state where the funding comes from.
3. No context-map row carries Pricing & subscriptions' experience, or Business Support's explanation of product economics, into New product & ontology proposals. The graph implies both; the nearest rows end in Team budget & P&L and Profit participation allocation.
4. How the outline relates to the investment case that Product portfolio management prepares at stage 2 of the journey: whether the case is drawn from the outline is not recorded.
5. No row carries the outline to Team budget & P&L of the new or receiving team, although `pt:journey/new-product-initial-budget` starts from it.
6. Whether pricing assumptions in the outline must fit the team pricing limit, which belongs to the existing product and whose value is not defined.
