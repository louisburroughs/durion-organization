---
id: pt:catalog/capability/innovation-capture
status: accepted
steward: pt:role/innovation-liaison
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [pt:capability/innovation-capture]
sources:
  - ontologies/product-team/domain-models/domain-map.md
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/product-team/domain-models/journey-map.md
  - ontologies/product-team/knowledge-graph/graph.yaml
  - ontologies/technical/domain-models/journey-map.md
  - ontologies/business-support/domain-models/journey-map.md
  - mgmt:rag/organizational-operating-model
  - mgmt:catalog/policy/ip-assignment-reserved-to-the-management-team
  - bss:catalog/policy/retention-schedule-and-legal-holds-reach-everything
  - pt:catalog/contract/innovation-sharing
  - pt:catalog/contract/new-product-idea-referral
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Product Evolution 10)
---

# Innovation capture

Notices and records innovations discovered in the team while it builds and runs its product. Capture puts an innovation in Local innovation, in the team's own terms; it shares nothing, passes nothing on and assigns no intellectual property.

## Where it sits

Local innovation subdomain, Product Evolution domain, Product Team (`pt:subdomain/local-innovation`). (A subdomain says where the responsibility lives; it does not act.)

The graph relates the capability to Product engineering (`pt:subdomain/product-engineering`, "source of discoveries made while building"). The context map carries that link: "Product engineering | Local innovation | discoveries | Innovation is often discovered while building", and at domain level "Product Evolution ↔ Product Development | Partnership | The roadmap sets priorities; building surfaces discoveries". The row crosses a domain boundary; no cross-domain contract for it exists yet, and Product engineering owns what is exposed (open question 6).

## Roles

- Accountable: Innovation liaison (`pt:role/innovation-liaison`), whose role description includes "capturing innovations discovered in the team".
- Contributing: none recorded in the graph for this capability. The journey stages that use it also name the Product engineer (`pt:journey/feature-delivery`, stage 8; `pt:journey/local-innovation-sharing`, stage 1) and the Domain modeler (`pt:journey/shared-model-contribution`, stage 1). The Innovation liaison contributes to Feature implementation ("collection of discoveries made while building features"; `pt:catalog/capability/feature-implementation`).

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate. Mode: AI-autonomous, with AI-assisted as a secondary mode. Provider: in-house. Reason given in the graph: "AI can log candidate innovations from the team's work as it happens at low risk; members add what only they notice." Under that mode an innovation is recorded without waiting for a person, and the Innovation liaison reviews what was recorded afterwards.

## Starts when

- Something new is discovered in the team while it builds or runs its product (graph description; `pt:journey/local-innovation-sharing`, trigger: "A member notices a new technique, tool or pattern while building or running the product").
- A feature has been built and released, and what was found while building it is to be captured (`pt:journey/feature-delivery`, stage 8, "Capture of innovations found while building").
- The Management Team has decided to retire the product: capture gathers the innovations held and the product's reusable knowledge (its ontology, lessons) for the harvest, before records are disposed of and the product is switched off (decisions from the steward survey, Product Evolution 10). In `pt:journey/product-retirement` it is used at stage 6, "Harvest of reusable knowledge and innovations".
- The team sees that a model it originated could serve other products (`pt:journey/shared-model-contribution`, stage 1, "Identification of a reusable model"). No context-map row carries a model from Domain modeling & context mapping to Local innovation (open question 7).

## Ends when

The innovation is held in Local innovation, in the team's own terms, where Local innovation trials, Innovation sharing and New product idea referral can take it up (domain map, Local innovation; `pt:catalog/contract/innovation-sharing`, precondition 1; `pt:catalog/contract/new-product-idea-referral`, precondition 1). The Innovation liaison's review afterwards does not hold the record back.

## Exceptions

Settled by the sources:

- Capture is asked to hand the innovation to the Technical Team or pass it on as a new product idea: it does not. Handing over happens only in Innovation sharing, once the Innovation liaison approves a write-up (`pt:catalog/contract/innovation-sharing`, guarantee 2); passing on happens only in New product idea referral, once the Innovation liaison approves it (`pt:catalog/contract/new-product-idea-referral`, guarantee 2).
- Capture is treated as recording or assigning Durion intellectual property: it does neither. Assigning IP is reserved outside the Product Team (`mgmt:catalog/policy/ip-assignment-reserved-to-the-management-team`, point 4); recording IP sits in Business Support's Intellectual property support (same policy, point 3).

Not settled; each is an open question:

- The review afterwards finds that what was recorded is not an innovation, or is wrong.
- The record would name the member who made the discovery, or hold customer information.
- The innovation may be Durion IP and Business Support should be told.
- The discovery was made while running the product (SRE, DevOps) or in the product's model, not while building.

## Rules it depends on

- [`mgmt:catalog/policy/ip-assignment-reserved-to-the-management-team`](../../../management/knowledge-catalog/policies/ip-assignment-reserved-to-the-management-team.md): capture assigns no intellectual property (points 3 and 4).
- [`bss:catalog/policy/retention-schedule-and-legal-holds-reach-everything`](../../../business-support/knowledge-catalog/policies/retention-schedule-and-legal-holds-reach-everything.md): the record of an innovation is a record the team keeps itself; Records management & retention sets how long it is kept, and Local innovation carries that out. No period is set.
- Product Team domain map, Product Evolution, Local innovation row: "Innovations discovered in the team, shared with the Technical Team to generalize and reuse". No catalog policy states it.
- Operating model (working draft): "Innovation begins anywhere; the Technical Team helps make it reusable", and the proposed lifecycle "discover, share, experiment, generalize, validate, package and disseminate" (Figure 2). Evidence, not policy; the lifecycle is not agreed.

## Used by

- `pt:journey/local-innovation-sharing`, stage 1, "Capture of the innovation".
- `pt:journey/feature-delivery`, stage 8, "Capture of innovations found while building".
- `pt:journey/shared-model-contribution`, stage 1, "Identification of a reusable model".
- `pt:journey/product-retirement`, stage 6, "Harvest of reusable knowledge and innovations".
- `tech:journey/innovation-intake-and-experiment`, stage 1, "Sharing of the local innovation" (this run).
- `bss:journey/ip-recording`, stage 1, "Notice of the new asset". That stage carries a gap: "No capability obliges teams to notify Legal of new IP; trigger route not decided."

## Specification

[`../specifications/innovation-capture.feature`](../specifications/innovation-capture.feature)

## Contract

[`../contracts/innovation-capture.md`](../contracts/innovation-capture.md) (draft). Capture hands nothing across a domain boundary itself; what it holds leaves Local innovation through Innovation sharing ([`../contracts/local-innovation-to-technology-research-experiments-innovations-discovered-locally.md`](../contracts/local-innovation-to-technology-research-experiments-innovations-discovered-locally.md)) or New product idea referral (same domain).

## Open questions

1. What follows when the Innovation liaison's review afterwards finds a record that is not an innovation or is wrong: whether it is corrected, withdrawn or kept as it is. No source says.
2. What a record of an innovation must hold, and whether it may name the member who made the discovery or hold customer information. *Proposed:* it describes the innovation in the team's own terms and names no person and no customer; not reviewed by Data Management & Security (the same proposal stands for the write-up in `pt:catalog/capability/innovation-sharing`, open question 4).
3. Whether capture must tell Business Support's Intellectual property support of an innovation that may be Durion IP (gap on stage 1 of `bss:journey/ip-recording`; recording comes before any disclosure outside Durion and is not a prior step for sharing inside it (third open register P-65, pt3-069)). No context-map row carries such a notice. Needs agreement from `bss-legal` (Intellectual property support).
4. Whether the Innovation liaison alone reviews what is recorded, or the team does. The graph names a role holder for the mode; the Product Evolution domain is a partnership whose shared model includes "innovation".
5. What AI may read of the team's work to notice innovations (code, work items, conversations), and whether that reads anything about a member. Not recorded.
6. The row "Product engineering | Local innovation | discoveries" crosses from Product Development into Product Evolution; no cross-domain contract carries it. Product engineering owns what is exposed, so the contract is `pt-product-development`'s to write (also `pt:catalog/capability/feature-implementation`, open question 4).
7. Discoveries made while running the product (the trigger says "building or running"), and models the team originated (`pt:journey/shared-model-contribution`, stage 1), have no context-map row into Local innovation: only Product engineering's row exists.
8. Where records of innovations are kept and for how long: the retention schedule reaches them; no period is set.
9. The roles are candidates; who holds the Innovation liaison role is a role question, parked in the Management domain map's open questions.
