---
id: pt:catalog/capability/strategic-domain-modeling
status: accepted
steward: pt:role/domain-modeler
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [pt:capability/strategic-domain-modeling]
sources:
  - mgmt:rag/organizational-operating-model
  - ontologies/product-team/domain-models/domain-map.md
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/product-team/domain-models/journey-map.md
  - ontologies/product-team/knowledge-graph/graph.yaml
  - ontologies/technical/domain-models/context-map.md
  - ontologies/technical/domain-models/journey-map.md
  - guidelines/product-ontology/README.md
  - guidelines/product-ontology/02-lifecycle.md
  - pt:catalog/invariant/consensus-not-voting
  - pt:catalog/capability/proposed-ontology-drafting
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Product Evolution 2)
---

# Strategic domain modeling

Modelling the product's domain and dividing it into subdomains, using the Technical Team's ontology methods and coaching.

## Where it sits

Subdomain **Domain modeling & context mapping**, in the Product Team's **Product Ontology** domain (`pt:subdomain/domain-modeling-context-mapping`). The domain map gives the subdomain "Strategic domain modeling, subdomains, bounded contexts and their relationships", and says of the domain: "The team is accountable for its product ontology. The Technical Team supplies the methods and tooling; the product ontology guidelines set the rules." (A subdomain says where the responsibility lives; it does not act.)

The graph relates the capability to two other subdomains:

- **Ontology engineering methods** (Technical Team, `tech:subdomain/ontology-engineering-methods`): "source of ontology methods and coaching". Both teams' context maps carry the link: "Domain modeling & context mapping | ontology methods, coaching | Into the Product Team" (Product Team map) and "Ontology engineering methods | ontology methods, coaching | Out to the team" (Technical Team map). The pattern is an open host service: "Methods, tooling and reusable assets, adopted by demonstrated value. The team stays accountable for its ontology and its product."
- **Catalog stewardship & change control** (Product Team, same domain): "destination of the agreed model for the catalog". The Product Team context map: "Domain modeling & context mapping | Catalog stewardship & change control | agreed model | Agreed models are recorded in the catalog".

The graph gives this capability no relation to New product & ontology proposals, although `pt:journey/new-product-proposal` uses it at the stage where the proposed ontology is drafted. It was decided on 7 December 2026 that this capability drafts that outline (steward survey, Product Evolution 2; open question 1).

## Roles

Candidates from the graph. None is agreed.

- **Accountable:** Domain modeler (`pt:role/domain-modeler`): "Responsibility for the product's strategic domain model: its subdomains, bounded contexts and the relationships between them, kept consistent with the product ontology guidelines."
- **Contributing:** Practitioner researcher (`pt:role/practitioner-researcher`): "Practitioner evidence behind the subdomain boundaries". Catalog steward (`pt:role/catalog-steward`): "Intake of the agreed model into the catalog".
- **In the journey `pt:journey/new-product-proposal`:** stage 3 names the Venture proposer (`pt:role/venture-proposer`) and the Domain modeler. The graph gives the Venture proposer no edge to this capability (open question 1).

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate, from the graph:

- **Mode:** AI-assisted.
- **Provider:** in-house.
- **Reason given in the graph:** "Dividing the domain is a strategic judgement the team makes by consensus; AI can draft and challenge options but not own the choice."

The lifecycle guide (guide 2, step 1, tagged Established) describes the step: "Define the business scope. Distinguish core differentiators from supporting and generic domains. [...] Strategic importance does not set how rigorously knowledge is captured." Its output is the product's domain map. The guide puts "Define subdomains, bounded contexts, ownership and permitted dependencies" in step 2; the graph puts dividing the domain into subdomains in this capability and bounded contexts in Bounded context mapping (`pt:capability/bounded-context-mapping`). The entry follows the graph (open question 6).

## Starts when

A product's domain is to be modelled, or its division is to be reconsidered. The journeys that use the capability start it in different ways (see "Used by"). In `pt:journey/new-product-proposal` it is stage 3, "Drafting of the proposed ontology": an idea for a new product has been taken up in New product & ontology proposals and the ontology the new product would start from is being outlined, with the Domain modeler contributing "Modelling of the proposed ontology's subdomains and contexts" ([Proposed ontology drafting](proposed-ontology-drafting.md), Roles).

## Ends when

The team has agreed, by consensus, a model of the domain and its division into subdomains (graph, mode reason). That is the **agreed model**, and it is available to Catalog stewardship & change control, where agreed models are recorded in the catalog (context map, "agreed model").

In `pt:journey/new-product-proposal` the capability ends for the journey when a drafted division of the new product's domain is available for the outline of the proposed ontology. That draft need not first be agreed by the team; it stays a draft (open question 2, decided 10 December 2026).

Recording the model in the catalog is not this capability: it sits in Catalog stewardship & change control. Recording the reasons behind the modelling choices is Model decision record (`pt:capability/model-decision-record`). Defining bounded contexts and their relationships is Bounded context mapping.

## Exceptions

Settled by the sources:

- **The team has not agreed the division.** A drafted division is a draft, whoever or whatever drafted it: "AI can draft and challenge options but not own the choice" (graph, mode reason); "AI-generated work stays subject to human accountability" (guidelines, rule 5, Established).
- **The team cannot reach consensus on the division.** The matter stays undecided inside the team; Business Support can coach and advise, and an unresolved issue goes to the Management Team ([Consensus, never voting](../invariants/consensus-not-voting.md), point 3).
- **A vote or a tie-breaker is proposed to settle the division.** It settles nothing (the same invariant, point 2).
- **The model is taken for approved meaning.** An agreed model becomes part of the authoritative catalog only when it is recorded there, in Catalog stewardship & change control (context map, "Agreed models are recorded in the catalog"; guidelines, rule 2, Established).
- **The Technical Team's method or coaching is taken as the decision.** The methods are "adopted by demonstrated value" and "the team stays accountable for its ontology" (context map, Technical Team to Product Ontology, open host service).
- **A draft division for a new product idea is taken for more than a proposal.** It authorizes nothing: "The Management Team decides whether to authorize a new venture" (domain map); the proposed ontology it supports "authorizes no venture and approves no meaning" (`pt:catalog/contract/proposed-ontology-drafting`, guarantee 4).

Decided 7 December 2026 (steward survey, Product Evolution 2):

- **The outline of a new product idea's proposed ontology** is drafted here, by the proposing team, kept as `status: draft` in the proposing team's product ontology repository, and moved to the new product's repository once the venture is authorized. Scope change modeling stays for changes to an existing product.

Decided 10 December 2026 (third open register, pt3-043.1):

- **A draft division for a new product idea** needs no team consensus before it supports the outline of the proposed ontology. It stays `status: draft`, and needs consensus only when it becomes the first model of an authorized product (Product Ontology 1).

Not settled; each is an open question:

- What "consensus" requires, and who must take part, when the team agrees a model (open question 3).
- What a model must contain before the team can agree it (open question 4).
- What happens to the model of a new product idea when the proposal is declined (open question 7).

## Rules it depends on

- [Consensus, never voting](../invariants/consensus-not-voting.md) (`pt:catalog/invariant/consensus-not-voting`, invariant, draft): the division of the domain is a judgement "the team makes by consensus" (graph, mode reason).

It is also governed by the approved engineering principles EP-DOM-02 One name, one concept, and EP-DOM-05 One master record per party; connections hang off it ([engineering-principles-domain-modelling.md](../../../technical/knowledge-catalog/policies/engineering-principles-domain-modelling.md), Technical Team). No other catalog policy or invariant governs it, and this entry adds none. It rests on these recorded statements, which it does not turn into rules:

- Product ontology guidelines, [one-page summary](../../../../guidelines/product-ontology/README.md#the-rules-on-one-page): rule 2 (the catalog is authoritative; RAG is evidence), rule 4 (work domain-first; the lifecycle is iterative, not a waterfall) and rule 5 (domain agents propose; human stewards decide meaning). All three are tagged Established. The guidelines are `status: draft`, approved in the Management Team's Standards subdomain and proposed by the Technical Team.
- [Guide 2, Building lifecycle](../../../../guidelines/product-ontology/02-lifecycle.md), step 1 (Established).
- Product Team domain map, Product Ontology: "The team is accountable for its product ontology."

## Used by

| Journey | Stage |
| --- | --- |
| `pt:journey/new-product-proposal`, Proposing a new product or ontology | 3, Drafting of the proposed ontology |
| `pt:journey/practitioner-research-round` | 1, Framing of the research question |
| `pt:journey/meaning-approval` | 2, Placement in the domain model |
| `pt:journey/shared-asset-change-response` | 3, Adaptation of the model |
| `pt:journey/existing-product-ontology-build` | 7, Drawing of the domain map |
| `pt:journey/initial-ontology-establishment`, Establishing a new product's ontology | 6, Drawing of the domain map |
| `tech:journey/new-product-ontology-start`, Equipping a new product ontology (Technical graph) | 3, Strategic domain modeling and context mapping |
| `tech:journey/ontology-coaching-engagement` (Technical graph) | 4, Application by the Product Team |
| `tech:journey/domain-agent-method-release` (Technical graph) | 7, Application of the method by the Product Team to its own ontology |

Only the first has been taken through phases 5 to 8. This entry, its specification and its contract were written for that journey; what the other eight ask of the capability has not been examined (open question 8).

## Specification

[`../specifications/strategic-domain-modeling.feature`](../specifications/strategic-domain-modeling.feature)

## Contract

[`../contracts/strategic-domain-modeling.md`](../contracts/strategic-domain-modeling.md) (draft). Cross-domain contract it receives under: [`proposed ontology` to Domain modeling & context mapping](../contracts/new-product-ontology-proposals-to-domain-modeling-context-mapping-proposed-ontology.md), owned by New product & ontology proposals.

## Open questions

1. **Which capability models a proposed ontology.** *Decided* (Product Evolution 2): this one; Scope change modeling stays for changes to an existing product. The graph still gives Scope change modeling (`pt:capability/scope-change-modeling`) the description "Rework the model first when the roadmap changes scope or a new ontology is proposed", the relation to New product & ontology proposals ("source of the proposed ontology") and the Venture proposer as a contributor; those graph edges and descriptions now state the old position (listed in the survey knock-on notes).
2. **Whether a draft division for a new product idea needs the team's consensus** before it supports the outline of the proposed ontology. *Decided* (third open register, pt3-043.1, 10 December 2026): no. The draft stays `status: draft` and needs consensus only when it becomes the first model of an authorized product (Product Ontology 1). Whether the outline itself is approved is checked with `pt.declined.ontology-outline-not-approved` (C-08 B). `pt.undecided.proposal-model-agreement` retires with no replacement. No scenario has been added for it yet.
3. **What consensus on a model requires**: who takes part, and what counts as agreement (the invariant leaves both open). Also whether every later change to the division needs the team's consensus, or only the first division.
4. **What a model must contain before it can be agreed.** Guide 2 names the business scope and core, supporting and generic domains; no source states a test, or how far the proposed ontology of a new product must go.
5. **Which team's Domain modeling & context mapping does the work for a new product idea.** *Decided* (Product Evolution 2): the proposing team's, which keeps the draft until the venture is authorized; it then moves to the new product's repository (`pt:journey/initial-ontology-establishment`, stage 6, is where the new product's domain map is drawn).
6. **Where dividing into subdomains ends and context mapping begins.** Guide 2 puts subdomains with bounded contexts in step 2; the graph puts subdomains here and bounded contexts in Bounded context mapping.
7. **What becomes of the model of a new product idea when the proposal is declined or withdrawn.** Not recorded (the same question as Proposed ontology drafting, open question 5).
8. **The other eight journeys.** A research question is framed, a term is placed in the model, a model is adapted to a shared asset's change and a domain map is drawn, all with this capability. Whether each of those needs the team's consensus, or only the Domain modeler's work inside an agreed model, is not recorded; the specification covers only what the sources state for any use.
9. **How the drafted division returns to New product & ontology proposals.** The only context-map row runs from New product & ontology proposals to Domain modeling & context mapping ("proposed ontology"). Reported in the run's notes; no link is invented here.
10. **How the team's consensus reaches this capability.** No context-map row runs from Consensus decisions & escalation to Domain modeling & context mapping. Reported in the run's notes.
11. **The roles are candidates.** Who holds "Domain modeler", "Practitioner researcher" and "Catalog steward" is a role question, parked in the Management domain map's open questions.
12. **Ownership of the model as intellectual property.** Guidelines rule 15 treats the curated catalog as proprietary by default; nothing states who owns a model drafted for a venture that is not authorized. No legal point is stated in this entry (US first, Delaware and federal; Canada second: see the run's notes, evidence needed).
