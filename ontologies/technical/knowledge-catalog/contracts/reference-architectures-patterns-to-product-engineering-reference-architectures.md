---
id: tech:catalog/contract/reference-architectures-patterns-to-product-engineering-reference-architectures
status: draft
steward: TBD
version: 0.1.0
supersedes:
contract_kind: cross-domain
context_map_link:
  from: tech:subdomain/reference-architectures-patterns
  to: pt:subdomain/product-engineering
  carries: "reference architectures"
  maps:
    - ontologies/technical/domain-models/context-map.md
    - ontologies/product-team/domain-models/context-map.md
graph_nodes:
  - tech:subdomain/reference-architectures-patterns
  - pt:subdomain/product-engineering
  - tech:capability/reference-architecture-publication
  - pt:capability/architecture-and-framework-selection
sources:
  - "ontologies/technical/domain-models/context-map.md (Other Durion teams, Product Teams: Reference architectures & patterns | reference architectures | Out to the team)"
  - "ontologies/product-team/domain-models/context-map.md (Other Durion teams, Technical Team: Product engineering | reference architectures | Into the Product Team)"
  - "ontologies/technical/domain-models/domain-map.md (Reference architectures & patterns; purpose; scope decision 'Architecture & platform services'; Decisions from review 'Who approves technical standards?')"
  - "ontologies/product-team/domain-models/domain-map.md (Product engineering)"
  - tech:catalog/capability/reference-architecture-publication
  - tech:catalog/specification/reference-architecture-publication
  - tech:catalog/contract/reference-architecture-publication
  - pt:catalog/contract/architecture-and-framework-selection
---

# Reference architectures: cross-domain contract

Reference architectures & patterns publishes proven reference architectures, each with its observability pattern, to every Product Team's Product engineering, which may adopt, adapt or not use them in choosing its own product's architecture. Written from Reference architecture publication (`tech:journey/reference-architecture-lifecycle`, stage 4).

## Context-map link realized

- Technical context map, Other Durion teams, Product Teams: "Reference architectures & patterns | reference architectures | Out to the team" (`ontologies/technical/domain-models/context-map.md`).
- Product Team context map, Other Durion teams, Technical Team: "Product engineering | reference architectures | Into the Product Team" (`ontologies/product-team/domain-models/context-map.md`).

The two maps word what crosses the same way, and both show it one way, into the Product Team.

## Owner

Reference architectures & patterns subdomain, Architecture & Standards domain, Technical Team. It owns the meaning of a published reference architecture. Product engineering is its customer and chooses its own product's architectures and frameworks within the approved standards (`pt:catalog/contract/architecture-and-framework-selection`). A subdomain says where the responsibility lives; the accountable role is a separate question. The coupling pattern for Architecture & Standards to Product Teams is not recorded in the Technical context map (open question 2).

## Exposed

| What | Kind of fact | Personal data | When it is available |
| --- | --- | --- | --- |
| A published reference architecture | An architecture the Reference architect has vouched for as proven, with its observability pattern | no | Once published (capability contract, preconditions 2 to 4 and guarantee 1) |

A drafted, declined or unvouched architecture is not exposed (capability contract, guarantee 2).

## Required

| What | Kind of fact | Personal data | When it is needed |
| --- | --- | --- | --- |
| Nothing from Product engineering to publish | A team takes up an architecture by its own choice | no | Open: whether a team reports that it adopted one, and on which row (open question 3) |

## Permitted interactions

This is a **service** from the Technical Team to the Product Teams (published once, adopted by choice), never an approval gate in either direction (`CLAUDE.md`, context-map design rules; Technical domain map, "Demonstrate, don't police").

| Who (subdomain or role) | May | May not |
| --- | --- | --- |
| Reference architectures & patterns | Publish vouched-for architectures; say what an architecture is for and what it is not | Choose, approve or reject a team's architecture; require a team to adopt an architecture (only standards approved in Standards bind); build or run anything in a product |
| Product engineering (Product Team) | Adopt, adapt or not use a published architecture; depart from it without an exception | Ask the Technical Team to choose its architecture or to run it |

## Shared meaning

| Term | Glossary | Note |
| --- | --- | --- |
| Reference architecture | none | No glossary defines it; proposed in this run's notes for the Technical glossary |
| Observability pattern | tech | Proposed term; what a pattern contains is not defined |
| Adoption | tech | The team's own choice; whether adopting a reference architecture is recorded is undecided |

## Error behaviour

| When | Code | What the other side does next |
| --- | --- | --- |
| Published architectures are asked for and none has been published | `tech.not-found.no-reference-architecture-published` | Carries on with its own architecture choice |
| A drafted architecture is read as published | `tech.not-ready.reference-architecture-not-vouched` | Waits for publication |
| An architecture is treated as binding, or an exception is sought for departing from it | `tech.declined.reference-architecture-is-not-a-requirement` | Looks to approved standards for requirements; departing needs no exception |
| The Technical Team is asked to choose, build or run the product's architecture | `tech.declined.product-architecture-is-chosen-by-the-product-team` | Chooses in Architecture and framework selection |

## Links

- Capability contracts on each side: Technical: [`reference-architecture-publication`](reference-architecture-publication.md). Product Team: [`architecture-and-framework-selection`](../../../product-team/knowledge-catalog/contracts/architecture-and-framework-selection.md) (Inputs, "Reference architectures, technical standards proposed, frameworks"; precondition 2).
- Specifications: [`../specifications/reference-architecture-publication.feature`](../specifications/reference-architecture-publication.feature)
- Rules: [`tools-development-sandboxes-are-non-production`](../policies/tools-development-sandboxes-are-non-production.md); [`one-register-of-recommendations-and-adoptions`](../policies/one-register-of-recommendations-and-adoptions.md)
- Decisions: Technical domain map, purpose and Decisions from review "Who approves technical standards?"; scope decision "Architecture & platform services".

## Open questions

1. What a published architecture contains (capability entry, open question 4).
2. The Technical context map's domain coupling table records no pattern for Architecture & Standards to Product Teams.
3. Whether a team's adoption of a reference architecture comes back, and on which row; the row runs one way, and whether the one register holds reference architectures is undecided (`tech.undecided.what-counts-as-a-recommendation`). Needs agreement from `pt-product-development`.
4. Withdrawal of a superseded architecture and notice to adopting teams (capability entry, open question 3): no Exposed row covers it until it is decided.
