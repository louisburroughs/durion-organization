---
id: pt:catalog/capability/architecture-and-framework-selection
status: draft
steward: TBD
version: 0.1.0
graph_nodes: [pt:capability/architecture-and-framework-selection]
sources:
  - ontologies/product-team/domain-models/domain-map.md
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/product-team/domain-models/journey-map.md
  - ontologies/management/domain-models/context-map.md
  - ontologies/product-team/knowledge-graph/graph.yaml
  - mgmt:rag/organizational-operating-model
  - pt:catalog/invariant/consensus-not-voting
  - tech:catalog/contract/reusable-frameworks-components-to-product-engineering-frameworks-standard-billing-integration
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Product Development 16)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Product Ontology 3)
  - ontologies/technical/domain-models/decisions-steward-survey.md (Architecture & Standards 2)
---

# Architecture and framework selection

Choosing and recording the product's architectures and frameworks within the approved standards, and asking for an exception to a standard where the team needs one. In the journey "Establishing the product's production environment" it is used in stage 1, "Choice of hosting and providers", beside the team's own purchasing.

This is a candidate capability (`props.status: candidate`, `basis: map` in the graph). Nothing in this entry is agreed until its steward approves it.

## Where it sits

Subdomain **Product engineering**, in the Product Team's **Product Development** domain (`pt:subdomain/product-engineering`). The domain map gives the subdomain "Building, coding and testing the product to the approved catalog and contracts, using the team's chosen architectures, frameworks and approved standards".

The graph relates the capability to three subdomains of other teams:

- **Reference architectures & patterns** (Technical Team): source of reference architectures. Context-map row "Product engineering | reference architectures | Into the Product Team".
- **Technical standards** (Technical Team): proposal of the technical standards and advice on an exception. Context-map row "Product engineering | technical standards | Into the Product Team".
- **Standards** (Management Team): approval of the standards and decision on an exception the team asks for. Context-map rows "Product engineering | approved standards | Into the Product Team" and "Product engineering | Requests for an exception to an approved standard; the decision back | Two-way" (both teams' maps; the Management map words it "Product Teams | Standards | Requests for an exception to an approved standard; the decision back").

Frameworks also come in on the row "Product engineering | frameworks, standard billing integration | Into the Product Team" (Reusable frameworks & components, Technical Team); its cross-domain contract leaves the frameworks half open (`tech:catalog/contract/reusable-frameworks-components-to-product-engineering-frameworks-standard-billing-integration`, open question 1).

## Roles

All roles are candidates from the graph. None is agreed.

- **Accountable:** Product engineer (`pt:role/product-engineer`).
- **Contributing:** Delivery engineer (`pt:role/delivery-engineer`): deployment and operability considerations for the choice. Site reliability engineer (`pt:role/site-reliability-engineer`): reliability and observability considerations.
- **Named on journey stages, without a graph edge to the capability:** Team purchasing coordinator (`pt:role/team-purchasing-coordinator`, this journey's stage 1); Consensus facilitator (`pt:role/consensus-facilitator`, "Choosing and recording the product's architecture", stages 3 and 4, and "Obtaining an exception to a standard", stages 3 and 5); Reference architect (`tech:role/reference-architect`) and Standards proposer (`tech:role/standards-proposer`), Technical Team; Standards steward (`mgmt:role/standards-steward`, Management Team).

The Product engineer, the accountable role, is not named on stage 1 of this journey (open question 2).

## How it is done

Candidate, from the graph:

- **Mode:** AI-assisted.
- **Provider:** in-house.
- **Reason given in the graph:** "Long-lived trade-offs decided by team consensus need people's judgement and accountability; AI researches options and drafts the record."

## Starts when

Drawn from the triggers of the journeys that use the capability (candidates):

- The team needs a new architecture, framework or significant technical direction for its product (`pt:journey/architecture-decision`).
- A product is about to serve its first customers and its hosting and providers are to be chosen (`pt:journey/production-environment-establishment`, stage 1).
- The team finds that an approved standard does not fit its product (`pt:journey/standards-exception`).
- A component or dependency, or an AI model the product uses, changes (`pt:journey/component-and-dependency-upkeep`, `pt:journey/ai-model-change`, stage 3).

## Ends when

- The choice is recorded and the team builds to it (outcome of `pt:journey/architecture-decision`). The operating model asks that technical architecture decisions be kept "in ADRs, with links to the business decisions they implement" (`mgmt:rag/organizational-operating-model`, section on the knowledge catalog); it is evidence, not policy. Architecture decision records stay in Product engineering's own ADR set and link both ways to Domain Decision Records (Product Ontology 3); sharing them with the Technical Team is voluntary and feeds Decision input to standards (Architecture & Standards 2). Where the team's consensus records are kept is open (open question 4).
- Or a request for an exception has gone to Standards, and Standards' decision has been applied: "The exception is granted and recorded, or refused and the product built to the standard" (outcome of `pt:journey/standards-exception`, candidate).

## Exceptions

Settled by a recorded decision or the context map:

- **Only approved standards bind.** The team accepts as given only Management-approved standards, Business Support's security and privacy policies, and legal and financial obligations (Product Team context map, design principle 3). The operating model: "only standards approved by the Management Team are binding"; the Technical Team "demonstrates technical possibilities" rather than "policing architectural choices". A reference architecture or framework the Technical Team offers is not binding by itself.
- **The team does not decide an exception.** "A team asks **Standards** for an exception, and Standards decides after the Technical Team's advice" (Product Team domain map, Decisions from review, "Who proposes retiring an approved standard, and who decides an exception to one?").
- **Collective decisions are by consensus, never by vote** ([consensus, never voting](../invariants/consensus-not-voting.md)), where a choice is the team's collective one.
- **Nothing is bought here.** Hosting and providers are bought and contracted in Purchasing & outside services (domain map, Finance); this capability chooses and records.
- **Who agrees a choice, and the linked record.** Hosting and providers are an architecture choice made here, then bought through Purchasing & outside services; engineers decide choices inside the product; choices that change cost, vendors or the whole product need team consensus, and that consensus record is the linked business decision (decided 7 December 2026, Product Development 16; needs agreement from `tech-architecture-standards` and `pt-finance`).

Not settled; each is an open question:

- Whether the team may build to a departure while its request is with Standards.

## Rules it depends on

- [Consensus, never voting](../invariants/consensus-not-voting.md) (`pt`, invariant): where the choice is the team's.

Recorded statements this capability rests on, for which no catalog rule entry exists and which this entry does not turn into rules:

- The context map's conformist relationship "Management Team → Product Development: Approved standards and security and legal constraints only" (Product Team context map).
- The decision on exceptions quoted above (Product Team domain map, Decisions from review).
- "The Technical Team runs nothing for the team" (Product Team context map, section 4).

No approved standard is in any catalog, so what a choice must stay within is not recorded (open question 3).

## Used by

Product Team journeys:

| Journey | Stage |
| --- | --- |
| `pt:journey/production-environment-establishment`, Establishing the product's production environment | 1, Choice of hosting and providers |
| `pt:journey/architecture-decision`, Choosing and recording the product's architecture | 1, Framing of the choice; 4, Recording of the decision |
| `pt:journey/standards-exception`, Obtaining an exception to a standard | 1, Statement of the need and its reason; 5, Application of the decision |
| `pt:journey/component-and-dependency-upkeep` | 3 |
| `pt:journey/ai-model-change` | 3 |

Other teams' journeys (from their graphs; not examined for this draft):

| Journey | Stage |
| --- | --- |
| `tech:journey/technical-standard-proposal` | 8 |
| `tech:journey/reference-architecture-lifecycle` | 5 |
| `tech:journey/product-technology-transfer-support` | 1 |

## Specification

[`../specifications/architecture-and-framework-selection.feature`](../specifications/architecture-and-framework-selection.feature)

## Contract

[`../contracts/architecture-and-framework-selection.md`](../contracts/architecture-and-framework-selection.md) (draft)

## Open questions

1. **Is the choice of hosting and providers an architecture choice?** Stage 1 of this journey, "Choice of hosting and providers", uses this capability with the team's purchasing capabilities. Whether the hosting choice is made and recorded here, or is only a purchase, is not recorded. Settled on 7 December 2026 (Product Development 16): it is an architecture choice made here, then bought through Purchasing & outside services, so the capability belongs in stage 1.
2. **The accountable role is not on stage 1.** The stage names the Delivery engineer and the Team purchasing coordinator; the Product engineer owns the capability.
3. **No approved standard is written.** Without one, what a choice must stay within cannot be checked (Management Team, Standards; needs agreement from `mgmt-shared-operations`).
4. **Where the architecture decision is recorded**: in the team's decision record (`pt:capability/team-decision-record`), in a separate architecture decision record kept with the Technical Team's ADR practice, or both. The Technical glossary defines "Architecture decision record" as "kept with the method of Architecture decision practice (ADRs)".
5. **Which choices need consensus.** Settled on 7 December 2026 (Product Development 16): engineers decide choices inside the product; choices that change cost, vendors or the whole product need team consensus, whose record is the linked business decision. Where that record is kept stays with open question 4.
6. **Building while an exception is pending**, and what a refused exception means for work already built.
7. **No cross-domain contract** for the row carrying exception requests and decisions; the meaning of an exception is Standards', so it is the Management Team's to write.
