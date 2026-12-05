---
id: pt:catalog/capability/proposed-ontology-drafting
status: draft
steward: TBD
version: 0.1.0
graph_nodes: [pt:capability/proposed-ontology-drafting]
sources:
  - mgmt:rag/organizational-operating-model
  - ontologies/product-team/domain-models/domain-map.md
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/product-team/domain-models/journey-map.md
  - ontologies/product-team/knowledge-graph/graph.yaml
  - ontologies/management/domain-models/journey-map.md
  - ontologies/technical/domain-models/journey-map.md
  - guidelines/product-ontology/README.md
---

# Proposed ontology drafting

Outlining the proposed ontology that a new product would start from.

This is a candidate capability (`props.status: candidate`, `basis: proposal` in the graph). Nothing in this entry is agreed until its steward approves it.

## Where it sits

Subdomain **New product & ontology proposals**, in the Product Team's **Product Evolution** domain (`pt:subdomain/new-product-ontology-proposals`). The domain map gives the subdomain "Proposing a new ontology or application. The Management Team decides whether to authorize a new venture." (A subdomain says where the responsibility lives; it does not act.)

The graph relates the capability to one other subdomain:

- **Domain modeling & context mapping** (Product Team, Product Ontology domain): "destination and modeling of the proposed ontology". The Product Team context map carries the same link: "New product & ontology proposals | Domain modeling & context mapping | proposed ontology | A new product starts with a proposed ontology".

## Roles

Candidates from the graph. None is agreed.

- **Accountable:** Venture proposer (`pt:role/venture-proposer`).
- **Contributing:** Domain modeler (`pt:role/domain-modeler`): "Modelling of the proposed ontology's subdomains and contexts".
- **In the journeys:** the Management journey's stage 1 names the Venture proposer and the Innovation liaison (`pt:role/innovation-liaison`); the Technical Team journey's stage 1 names the Venture proposer and the Portfolio steward (Management Team, `mgmt:role/portfolio-steward`). What the Innovation liaison and the Portfolio steward do in this capability is not recorded (open question 7).

## How it is done

Candidate, from the graph:

- **Mode:** AI-led and human-approved.
- **Provider:** in-house.
- **Reason given in the graph:** "AI can outline a starting ontology from the idea and the guidelines; a role holder reviews it before it supports a proposal."

The guidelines named are the [product ontology guidelines](../../../../guidelines/product-ontology/README.md), which every product ontology follows (Product Team domain map, Purpose).

## Starts when

An idea for a new product, outside the existing product's scope, has been taken up in New product & ontology proposals and its ontology is to be outlined. In `pt:journey/new-product-proposal` this is stage 3, after the referral of the idea (stage 1) and the assessment of the opportunity (stage 2). In `mgmt:journey/new-venture-to-running-team` it is part of stage 1, "Preparation of the proposal", with no order given among that stage's four capabilities.

## Ends when

The Venture proposer has reviewed and approved an outline. The approved outline is the proposed ontology: it can support the new venture proposal (graph, mode reason) and is available to Domain modeling & context mapping (context map, "proposed ontology").

What happens to the proposed ontology after the Management Team's decision is not this capability: passing "the drafted ontology" to whoever takes up an authorized venture is [Authorized venture handover](authorized-venture-handover.md) (`pt:capability/authorized-venture-handover`), and building the new product's ontology from it is `pt:journey/initial-ontology-establishment`.

## Exceptions

Settled by the sources:

- **The outline has not been approved by the Venture proposer.** It is not the proposed ontology and supports no proposal (graph, mode reason: "a role holder reviews it before it supports a proposal").
- **The idea falls inside the existing product's scope.** No proposed ontology is drafted for it: improving the product within its existing scope sits in Product roadmap & improvement, whose scope changes go to Domain modeling & context mapping by their own link (domain map; context map, "scope changes").
- **The proposed ontology is taken for more than it is.** It authorizes nothing (the Management Team decides whether to authorize a new venture; domain map) and holds no approved meaning: it is a draft model, and meaning is approved only in a product's catalog by its human stewards (guidelines, rules 2 and 5, both Established).

Not settled; each is an open question:

- It cannot be said whether an idea is inside or outside the existing product's scope (open question 2).
- What an outline must contain before it can be approved (open question 1).
- The Management Team declines the proposal: what becomes of the proposed ontology (open question 5).

## Rules it depends on

No catalog policy or invariant governs this capability yet, and this entry adds none. It rests on these recorded statements, which it does not turn into rules:

- "Proposing a new ontology or application. The Management Team decides whether to authorize a new venture." (Product Team domain map, New product & ontology proposals; context map, design principle 4, "Reserved decisions are explicit"; operating model, a working draft, evidence only.) A policy for the reserved decision would belong where the decision sits, in the Management Team's Product portfolio management.
- "Replace the product mandate with an entirely new product" is reserved outside the Product Team (domain map, "What the team decides, and what is reserved").
- Product ontology guidelines, [one-page summary](../../../../guidelines/product-ontology/README.md#the-rules-on-one-page): rule 2 (the catalog is authoritative; RAG is evidence), rule 4 (work domain-first), rule 5 (domain agents propose; human stewards decide meaning; AI-generated work stays subject to human accountability), rule 15 (the curated catalog is proprietary intellectual capital by default). All four are tagged Established.

Related, not applied by this capability: [Consensus, never voting](../invariants/consensus-not-voting.md) (`pt`, invariant). The team's agreement to submit a proposal is a separate stage (`pt:journey/new-product-proposal`, stage 5); whether the proposed ontology itself needs the team's consensus is open question 3.

## Used by

| Journey | Stage |
| --- | --- |
| `mgmt:journey/new-venture-to-running-team`, Authorizing and establishing a new venture (Management graph) | 1, Preparation of the proposal |
| `pt:journey/new-product-proposal`, Proposing a new product or ontology | 3, Drafting of the proposed ontology |
| `pt:journey/initial-ontology-establishment`, Establishing a new product's ontology | 1, Receipt of the proposed ontology |
| `tech:journey/new-product-ontology-start`, Equipping a new product ontology (Technical graph) | 1, Intake of the proposed ontology |

Only the first has been taken through phases 5 to 8. The last two use the capability at a stage that receives the proposed ontology after authorization; nothing is drafted there (open question 6).

## Specification

[`../specifications/proposed-ontology-drafting.feature`](../specifications/proposed-ontology-drafting.feature)

## Contract

[`../contracts/proposed-ontology-drafting.md`](../contracts/proposed-ontology-drafting.md) (draft). Cross-domain contract: [`proposed ontology` to Domain modeling & context mapping](../contracts/new-product-ontology-proposals-to-domain-modeling-context-mapping-proposed-ontology.md).

## Open questions

1. **What a proposed ontology must contain** is not recorded. The graph says "outlining" and names the Domain modeler's "subdomains and contexts"; no source says whether it also holds a glossary, capabilities, sources of evidence or a proposed prefix, or how far it follows the how-to's phases. Until settled, the Venture proposer's approval is a judgement with no stated test.
2. **Where an idea stops being an improvement within the existing scope and becomes a new product** is not defined (the gap recorded on stage 3 of `pt:journey/product-scope-change`: "Where a scope change stops being an improvement and becomes a replacement of the product mandate (reserved to the Management Team) is not defined"). No scenario covers an unclear case.
3. **Whether the proposed ontology needs the team's consensus**, on its own or as part of the agreement to submit (`pt:journey/new-product-proposal`, stage 5), or the Venture proposer's approval alone. The graph's mode reason names "a role holder"; the context map says "The roadmap and proposals are collective decisions" (Management to Product Evolution, Consensus). The specification follows the graph; the steward should confirm.
4. **Which Domain modeling & context mapping receives the proposed ontology.** The context-map row is inside one team, and `pt:journey/new-product-proposal` stage 3 uses the proposing team's Strategic domain modeling; `pt:journey/initial-ontology-establishment` stage 1 has the new team's Domain modeler receive it. Whether the row means the proposing team's subdomain, the new team's, or both is not stated. Modelling input coming back from Domain modeling & context mapping has no context-map row (the row runs one way).
5. **What becomes of the proposed ontology when the proposal is declined or withdrawn**, and whether it may be revised and proposed again. Not recorded.
6. **Whether the capability is used at all after authorization.** Two journeys list it at a receiving stage. Whether the new team redrafts the proposed ontology, or only receives it through Authorized venture handover, is not stated.
7. **Who may propose.** The Management journey's trigger is "A Product Team, the Technical Team or the Management Team submits a new product or ontology proposal", but this capability and its roles exist only in the Product Team graph. Where a proposed ontology is drafted when the Technical Team or the Management Team proposes is not recorded.
8. **Who owns the proposed ontology as intellectual property** before and after authorization, and whether it is recorded with Business Support's IP recording, is not stated here; the Management journey's stage 6 uses IP ownership and assignment approval. No legal point is stated in this entry (US, Delaware and federal, first; Canada second: see the run's notes, evidence needed).
9. **Whether every new venture proposal needs a proposed ontology.** The subdomain covers "a new ontology or application"; whether a proposal for a new application on an existing ontology carries a proposed ontology is not recorded, so the link to New venture proposal is reported as order only.
10. **The roles "Venture proposer" and "Domain modeler" are candidates.** Who holds them is a role question, parked in the Management domain map's open questions.
