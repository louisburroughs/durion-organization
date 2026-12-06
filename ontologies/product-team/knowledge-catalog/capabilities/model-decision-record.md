---
id: pt:catalog/capability/model-decision-record
status: draft
steward: TBD
version: 0.1.0
graph_nodes: [pt:capability/model-decision-record]
sources:
  - ontologies/product-team/knowledge-graph/graph.yaml
  - ontologies/product-team/domain-models/domain-map.md
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/product-team/domain-models/journey-map.md
  - ontologies/technical/domain-models/journey-map.md
  - guidelines/product-ontology/README.md
  - guidelines/product-ontology/03-knowledge-authority.md
  - guidelines/product-ontology/08-how-to-build.md
  - pt:catalog/capability/strategic-domain-modeling
  - pt:catalog/capability/team-decision-record
---

# Model decision record

The team can record the reasons behind its modeling and context-boundary choices so that successors and other members can understand and continue the ontology without its original authors (graph description, meaning unchanged).

## Where it sits

Domain modeling & context mapping subdomain, Product Ontology domain, Product Team ("Strategic domain modeling, subdomains, bounded contexts and their relationships", Product Team domain map). (A subdomain says where the responsibility lives; it does not act.)

The graph relates the capability to two other subdomains:

- **Catalog stewardship & change control** (same domain): "destination of the reasoning, alongside the agreed model". The context-map row between the two is "agreed model" ("Agreed models are recorded in the catalog"); inside one domain the subdomains may share a model.
- **Product succession & continuity** (Product Evolution domain): "use of the record when the product and its knowledge are handed over". No context-map row carries the record there (Open questions, 5).

## Roles

Candidates from the graph; none is agreed.

- Accountable: Domain modeler (`pt:role/domain-modeler`).
- Contributing: Catalog steward (`pt:role/catalog-steward`; "Filing of the reasoning alongside the agreed catalog entries"); Continuity steward (`pt:role/continuity-steward`; "Check of the record for completeness at handover").
- In `pt:journey/existing-product-ontology-build` the Product engineer (`pt:role/product-engineer`) is also named at stages 7, 8 and 13, and in the Technical Team's journey *Recording an architecture decision* (stage 2, "Recording of the decision by the team") the Product engineer is the role named with this capability.

## How it is done

Candidate. Mode: AI-led and human-approved. Provider: in-house. Reason given in the graph: "AI can write the record from modeling discussions; the people who decided must confirm it states their reasons correctly."

## Starts when

A modeling or context-boundary choice has been made and its reasons are to be kept. In `pt:journey/existing-product-ontology-build`: at stage 7 (drawing of the domain map), stage 8 (drawing of the context map) and stage 13 (classification of rules, decision records and state models).

## Ends when

The record of the choice (its context, the options considered, the choice and the reasons) has been confirmed by the people who made the choice and is filed with the agreed model in Catalog stewardship & change control (graph relations; mode reason). *Proposed:* the four parts follow guide 3 ("Record the context, the options, the choice, the reasons and the steward who approved it", Domain Decision Records, *Proposed*) and guide 8, step 16 (*Proposed*).

## Exceptions

Settled by the graph or a catalog entry:

- A drafted record the people who decided have not confirmed is not the record, whoever or whatever drafted it (graph mode reason).
- Recording the reasons makes or changes no choice and approves no meaning: the model reaches the catalog only through Catalog stewardship & change control (context map, "agreed model"; guidelines rule 2, *Established*; [`strategic-domain-modeling`](strategic-domain-modeling.md), Exceptions).

Not settled (open questions):

- Whether the record also holds the decision behind each business rule, or only modeling and context-boundary choices (gap on stage 13 of `pt:journey/existing-product-ontology-build`).
- Whether it records architecture decisions (ADRs) as well as model decisions (gap in the Technical Team's journey *Recording an architecture decision*, stage 2).
- How a record is revisited or superseded when a choice changes.
- Who confirms a record when the people who made the choice are no longer in the team.

## Rules it depends on

- [Consensus, not voting](../invariants/consensus-not-voting.md) (Product Team, draft): where a modeling choice is the team's agreed model, it was agreed by consensus (`pt:catalog/capability/strategic-domain-modeling`); this capability records the reasons, not the agreement.
- [Evidence becomes approved knowledge only through the catalog](../policies/evidence-becomes-knowledge-only-through-the-catalog.md) (Product Team, draft): the record is not approved meaning.
- Product ontology guidelines, rule 10 (ADRs, *Established*) and rule 12 (DDRs, *Proposed*: favored, not yet mandated). No catalog entry states either; whether DDRs become mandatory is for the Management Team's Standards subdomain.

## Used by

- `pt:journey/existing-product-ontology-build`, stages 7, 8 and 13 (written for this journey).
- Also, per the journey maps: the Product Team's *Establishing a new product's ontology* (stages 6, 7 and 12), *Approving a new term or rule into the catalog* (stage 4), *Remodeling the domain for a change of scope* (stage 5), *Reviewing that approved rules are right in practice* (stage 4), *Contributing a model to the shared semantic registry* (stage 2), *Answering a records request about the ontology's history* (stage 3), *Preparing the ontology for handover to successors* (stage 2) and *Changing the product's scope* (stage 5); and the Technical Team's journeys *Releasing a new version of a shared model* (stage 1), *Assessing the ontology practice across products* (stage 2) and *Recording an architecture decision* (stage 2). Not examined here.

## Specification

[`../specifications/model-decision-record.feature`](../specifications/model-decision-record.feature)

## Contract

[`../contracts/model-decision-record.md`](../contracts/model-decision-record.md) (draft)

## Open questions

1. Whether the record holds the decision behind each business rule as well as modeling and context-boundary choices (journey gap, stage 13). The answer changes which choices this capability starts on and its relation to Rule classification and state modeling.
2. Whether it also records architecture decisions (Technical Team journey gap); guidelines rule 10 keeps ADRs apart, linked to the business decisions they implement.
3. Whether a model decision record is a DDR in `knowledge-catalog/decisions/` (guide 1 and guide 8, *Proposed*) and whether DDRs are mandated (rule 12, *Proposed*).
4. How a record is revisited or superseded, and who confirms it once its authors have left the team. The graph's purpose ("without its original authors") makes this the main use; no rule covers it.
5. No context-map row carries the record from Domain modeling & context mapping to Product succession & continuity, although the graph relates them.
6. Whether a record names the person who confirmed it (guide 8, step 16, names "the approving steward"), which would be personal data; this entry names roles only.
7. How long records are kept: the retention schedule sets no period for them (`bss:catalog/policy/retention-schedule-and-legal-holds-reach-everything`).
