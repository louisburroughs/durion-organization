---
id: pt:catalog/capability/bounded-context-mapping
status: accepted
steward: pt:role/domain-modeler
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [pt:capability/bounded-context-mapping]
sources:
  - mgmt:rag/organizational-operating-model
  - ontologies/product-team/domain-models/domain-map.md
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/product-team/domain-models/journey-map.md
  - ontologies/product-team/knowledge-graph/graph.yaml
  - guidelines/product-ontology/README.md
  - guidelines/product-ontology/02-lifecycle.md
  - guidelines/product-ontology/08-how-to-build.md
  - pt:catalog/invariant/consensus-not-voting
  - pt:catalog/capability/strategic-domain-modeling
  - pt:catalog/contract/strategic-domain-modeling
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Product Ontology 1)
---

# Bounded context mapping

Defining the product's bounded contexts and the relationships and integration patterns between them.

## Where it sits

Subdomain **Domain modeling & context mapping**, in the Product Team's **Product Ontology** domain (`pt:subdomain/domain-modeling-context-mapping`). The domain map gives the subdomain "Strategic domain modeling, subdomains, bounded contexts and their relationships"; this capability restates the second half of that responsibility (graph, `basis: map`). (A subdomain says where the responsibility lives; it does not act.)

The graph relates the capability to no other subdomain. Its output, the product's context map, becomes part of what the Product Team context map calls the **agreed model**: "Domain modeling & context mapping | Catalog stewardship & change control | agreed model | Agreed models are recorded in the catalog". That row is inside the Product Ontology domain, where subdomains may share a model.

The Technical Team's method reaches the subdomain on the row "Domain modeling & context mapping | ontology methods, coaching | Into the Product Team" (Product Team context map, section 4; open host service, "adopted by demonstrated value. The team stays accountable for its ontology and its product").

## Roles

Candidates from the graph. None is agreed.

- **Accountable:** Domain modeler (`pt:role/domain-modeler`): "Responsibility for the product's strategic domain model: its subdomains, bounded contexts and the relationships between them, kept consistent with the product ontology guidelines."
- **Contributing:** Contract and tool curator (`pt:role/contract-and-tool-curator`): "Integration patterns reflected in the cross-domain contracts". Product engineer (`pt:role/product-engineer`): "Feasibility input on context boundaries in the code".

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate, from the graph:

- **Mode:** AI-assisted.
- **Provider:** in-house.
- **Reason given in the graph:** "Context boundaries and integration patterns are design trade-offs people must weigh; AI proposes maps and checks them against the design rules."

Guide 2, step 2 (*Established*): "Define subdomains, bounded contexts, ownership and permitted dependencies, using DDD relationships: shared kernel, partnership, customer–supplier, conformist, open host service, published language and anti-corruption layer. APIs and events implement these relationships; they do not define their semantics." Its output is the product's `domain-models/context-map.md`. Guide 8, step 7, says what a context map records: what flows between each pair of domains, in which direction, and the DDD relationship; an anti-corruption layer to every external party; which exchanges are messages and which are calls, and every permitted exception with its reason. The "design rules" the AI checks a map against are the context-mapping guidance of guide 2 (*Proposed*): only agreed messages cross between domains, an anti-corruption layer at every external boundary, conformist only for constraints that cannot be negotiated, and a link to another team or product shown in both maps.

## Starts when

A model of the product's domain exists, draft or agreed, and its bounded contexts are to be drawn or redrawn. In `pt:journey/existing-product-ontology-build` it is stage 8, "Drawing of the context map", after the domain map is drawn (stage 7). Other journeys start it when a scope change is modelled or a term is placed in the model (see "Used by").

## Ends when

The team has agreed the product's context map as part of its model, and it is available to Catalog stewardship & change control as part of the agreed model (context map, "agreed model"). In `pt:journey/existing-product-ontology-build` the team's agreement is stage 15, "Team agreement of the model"; in `pt:journey/scope-change-remodeling` the contexts reworked at stage 2 are agreed at stage 4, "Team agreement of the reworked model".

Recording the map in the catalog is not this capability: it sits in Catalog stewardship & change control. Recording the reasons behind a boundary choice is Model decision record (`pt:capability/model-decision-record`; graph description: "the reasons behind modeling and context-boundary choices"). Writing the cross-domain contract that realizes a link is Contract definition (`pt:capability/contract-definition`).

## Exceptions

Settled by the sources:

- **The map has not been agreed.** A drafted map is a draft, whoever or whatever drafted it: "AI proposes maps" (graph, mode reason); "AI-generated work stays subject to human accountability" (guidelines, rule 5, *Established*).
- **A drafted link departs from a context-mapping rule.** The rules are tagged *Proposed*; a team follows a proposed rule "unless your team has a reason not to, and record that reason" (guidelines README, "How to read the rules"). A departure stands only with its reason recorded; the reason belongs in Model decision record.
- **The team cannot reach consensus on the map, or a vote is proposed.** The map stays undecided; a vote settles nothing ([Consensus, never voting](../invariants/consensus-not-voting.md), points 2 and 3).
- **A link is taken as a contract.** A link says what flows and by which pattern; APIs and events realize it, and a cross-domain contract is written for it in Contract definition (guide 2, step 2; guidelines rule 7, *Established*).
- **The map is taken for approved meaning.** It becomes part of the authoritative catalog only through Catalog stewardship & change control (context map, "Agreed models are recorded in the catalog"; guidelines, rule 2, *Established*).

- **A role confirms the map alone.** It is not agreed: the context map needs the team's consensus (steward survey, Product Ontology 1, decided 7 December 2026).

Not settled; each is an open question:

- Whether the context map belongs to the "agreed model" the context-map row carries; the Product Team glossary defines "Agreed model" as the division into subdomains only (open question 2).
- Where dividing into subdomains ends and context mapping begins (open question 3).

## Rules it depends on

- [Consensus, never voting](../invariants/consensus-not-voting.md) (`pt:catalog/invariant/consensus-not-voting`, invariant, draft): the map is agreed by the team, not by vote.

It is also governed by the approved engineering principles EP-DOM-01 One owner per fact, placed by meaning, and EP-DOM-04 Our identifiers; outside codes are aliases ([engineering-principles-domain-modelling.md](../../../technical/knowledge-catalog/policies/engineering-principles-domain-modelling.md), Technical Team). No other catalog policy or invariant governs it, and this entry adds none. It rests on these recorded statements, which it does not turn into rules:

- Product ontology guidelines, [one-page summary](../../../../guidelines/product-ontology/README.md#the-rules-on-one-page): rules 2, 4, 5 and 7 (*Established*).
- [Guide 2](../../../../guidelines/product-ontology/02-lifecycle.md), step 2 (*Established*) and its context-mapping guidance (*Proposed*).
- [Guide 8](../../../../guidelines/product-ontology/08-how-to-build.md), step 7.

## Used by

| Journey | Stage |
| --- | --- |
| `pt:journey/existing-product-ontology-build`, Building the ontology of an existing product | 8, Drawing of the context map |
| `pt:journey/initial-ontology-establishment`, Establishing a new product's ontology | 7, Drawing of the context map |
| `pt:journey/scope-change-remodeling`, Remodeling the domain for a change of scope | 2, Rework of the model and contexts |
| `pt:journey/product-scope-change`, Changing the product's scope | 2, Modelling of the change |
| `pt:journey/meaning-approval`, Approving a new term or rule into the catalog | 2, Placement in the domain model |
| `pt:journey/architecture-decision`, Choosing and recording the product's architecture | 1, Framing of the choice |

This entry, its specification and its contract were written for the first journey; what the others ask of the capability has not been examined (open question 6).

## Specification

[`../specifications/bounded-context-mapping.feature`](../specifications/bounded-context-mapping.feature)

## Contract

[`../contracts/bounded-context-mapping.md`](../contracts/bounded-context-mapping.md) (draft).

## Open questions

1. *Decided 7 December 2026 (steward survey, Product Ontology 1):* the context map needs the team's consensus, as the specification already says; the Domain modeler's confirmation is not enough.
2. **Whether the context map is part of the "agreed model".** The glossary's "Agreed model" covers the division into subdomains; the context-map row "agreed model" does not say whether contexts and links travel on it. No other row carries a context map to Catalog stewardship & change control.
3. **Where subdomains end and contexts begin.** Guide 2 puts subdomains with bounded contexts in step 2; the graph puts subdomains in Strategic domain modeling and contexts here (same question as `pt:catalog/capability/strategic-domain-modeling`, open question 6).
4. **The design rules are proposed, not approved.** What the AI checks a map against is guide 2's *Proposed* context-mapping guidance and the repository's own design rules; none is an approved standard.
5. **The product's links to Durion's teams.** Guide 2 asks that a link crossing to another team or product appear in both maps. How a product's map and the organization's team maps are kept in step, and who changes the other side, is not recorded.
6. **The other journeys.** Placement of a term (meaning approval), framing an architecture choice and modelling a scope change use the capability; whether each needs the team's agreement, or only the Domain modeler's work inside an agreed map, is not recorded.
7. **The roles are candidates.** Who holds "Domain modeler", "Contract and tool curator" and "Product engineer" is a role question, parked in the Management domain map's open questions.
