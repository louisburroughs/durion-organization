---
id: pt:catalog/contract/new-product-ontology-proposals-to-domain-modeling-context-mapping-proposed-ontology
status: accepted
steward: pt:role/venture-proposer
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: cross-domain
context_map_link:
  from: pt:subdomain/new-product-ontology-proposals
  to: pt:subdomain/domain-modeling-context-mapping
  carries: proposed ontology
  maps: [ontologies/product-team/domain-models/context-map.md]
graph_nodes: [pt:subdomain/new-product-ontology-proposals, pt:subdomain/domain-modeling-context-mapping]
sources: [ontologies/product-team/domain-models/context-map.md, ontologies/product-team/domain-models/domain-map.md, ontologies/product-team/domain-models/journey-map.md, ontologies/product-team/knowledge-graph/graph.yaml, pt:catalog/capability/proposed-ontology-drafting, pt:catalog/specification/proposed-ontology-drafting, pt:catalog/contract/proposed-ontology-drafting, "ontologies/product-team/domain-models/decisions-steward-survey.md (Product Evolution 2)"]
---

# New product & ontology proposals to Domain modeling & context mapping, proposed ontology: cross-domain contract

Promises Domain modeling & context mapping (Product Team, Product Ontology domain) that the proposed ontology it is given is an outline the Venture proposer has approved, and that it is a proposal only. The link is inside one team but between two of its domains (Product Evolution and Product Ontology), so only an agreed message crosses.

## Context-map link realized

- Product Team context map, section 1, Subdomain connections: "New product & ontology proposals | Domain modeling & context mapping | proposed ontology | A new product starts with a proposed ontology" (`ontologies/product-team/domain-models/context-map.md`).
- The same map, section 2, between domains: "Product Evolution → Product Ontology | Customer–supplier | Scope changes and new proposals start with the model."

The graph gives the same link as the capability's relation to Domain modeling & context mapping: "destination and modeling of the proposed ontology". The word "modeling" there points to something coming back from Domain modeling & context mapping; the context-map row runs one way only (question 2).

## Owner

New product & ontology proposals (Product Team, Product Evolution) owns the meaning of "proposed ontology". Domain modeling & context mapping is its customer. (A subdomain says where the responsibility lives; the accountable role is a separate question.)

## Exposed

| What | Kind of fact | Personal data | When it is available |
| --- | --- | --- | --- |
| The proposed ontology | The approved outline of the ontology a new product would start from. *Proposed:* Open: what it contains (capability entry, open question 1) | no | When the Venture proposer has approved the outline (`pt:catalog/contract/proposed-ontology-drafting`, guarantees 1 and 3) |

## Required

| What | Kind of fact | Personal data | When it is needed |
| --- | --- | --- | --- |
| *Proposed.* Open | The map shows nothing flowing this way. The graph names the Domain modeler's "Modelling of the proposed ontology's subdomains and contexts" as a contribution to the drafting (question 2) | no | Open |

## Permitted interactions

An **agreed message** between two domains of one team.

| Who (subdomain or role) | May | May not |
| --- | --- | --- |
| New product & ontology proposals | Make the approved proposed ontology available | Present a draft outline as the proposed ontology; present the proposed ontology as an authorized venture or as approved meaning (capability contract, guarantees 2 and 4) |
| Domain modeling & context mapping | Start the modelling of a new product from the proposed ontology. Before a venture is authorized the outline is kept as `status: draft` in the proposing team's product ontology repository, and it moves to the new product's repository once the venture is authorized (Product Evolution 2) | Treat the proposed ontology as an agreed model or as approved meaning; agreed models are recorded only through Catalog stewardship & change control (context map, "agreed model") |

## Shared meaning

| Term | Glossary | Note |
| --- | --- | --- |
| *Proposed.* Proposed ontology | Product Team | In the glossary; definition still to be confirmed |
| Product ontology guidelines | Product Team | In the glossary. The guidelines themselves are in `guidelines/product-ontology/` |

## Error behaviour

| When | Code | What the other side does next |
| --- | --- | --- |
| The Venture proposer reviewed the outline and did not approve it | `pt.declined.ontology-outline-not-approved` | Does not start from it; a declined outline is not the proposed ontology and supports no proposal |

An outline not yet reviewed has no code: nothing is made available until the Venture proposer approves it (`pt:catalog/contract/proposed-ontology-drafting`, guarantee 2). `pt.not-ready.proposed-ontology-not-approved` was replaced by The Board's answer C-08 B (second confirmation cycle, 10 December 2026).

## Links

- Capability contracts on each side: [`proposed-ontology-drafting.md`](proposed-ontology-drafting.md). Receiving side: [`strategic-domain-modeling.md`](strategic-domain-modeling.md) (Product Evolution 2), input "What is to be modelled".
- Specifications: [`../specifications/proposed-ontology-drafting.feature`](../specifications/proposed-ontology-drafting.feature)
- Rules: none in a catalog.
- Decisions: Product Team decisions from the steward survey, Product Evolution 2 (`ontologies/product-team/domain-models/decisions-steward-survey.md`); The Board, C-08 B (second confirmation cycle, 10 December 2026).

## Open questions

1. *Settled (Product Evolution 2):* the proposing team's, where the draft is kept as `status: draft` in its product ontology repository; it moves to the new product's own repository once the venture is authorized, so there is one version that travels.
2. Whether anything flows back. The graph has the Domain modeler contribute modelling to the drafting; the context map shows one direction only.
3. *Settled (Product Evolution 2):* Strategic domain modeling drafts and holds the outline; Scope change modeling stays for changes to an existing product. The map still names no capability.
4. The Technical Team's journey `tech:journey/new-product-ontology-start` takes the proposed ontology in at stage 1. No context-map row carries a proposed ontology to the Technical Team; this contract does not cover it.
