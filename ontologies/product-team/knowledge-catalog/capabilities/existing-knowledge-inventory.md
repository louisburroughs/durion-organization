---
id: pt:catalog/capability/existing-knowledge-inventory
status: accepted
steward: pt:role/practitioner-researcher
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [pt:capability/existing-knowledge-inventory]
sources:
  - ontologies/product-team/knowledge-graph/graph.yaml
  - ontologies/product-team/domain-models/domain-map.md
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/product-team/domain-models/journey-map.md
  - ontologies/technical/domain-models/context-map.md
  - pt:catalog/policy/evidence-becomes-knowledge-only-through-the-catalog
  - guidelines/product-ontology/08-how-to-build.md
  - guidelines/product-ontology/README.md
  - mgmt:rag/organizational-operating-model
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Product Ontology 4)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Product Ontology 15)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Product Ontology 17)
---

# Existing knowledge inventory

The team can list every artifact the product already holds (documents, code, decision records, stories, contracts, tool artifacts and agent configuration) and record for each its target in the ontology, its authority, its currency and whether it is generated (graph description, meaning unchanged).

## Where it sits

Knowledge acquisition & practitioner research subdomain, Product Ontology domain, Product Team (Product Team domain map). (A subdomain says where the responsibility lives; it does not act.) The graph relates it to Product engineering ("Source of code, architecture decisions, stories and generated artifacts"), to New product & ontology proposals ("Source of the proposed ontology and the proposing team's findings, for a new venture"), to Catalog stewardship & change control ("Destination of currency judgements; marking of historical material as superseded") and to the Technical Team's Ontology engineering methods ("Source of the layer and concept-kind definitions each artifact is mapped to").

## Roles

- Accountable: Practitioner researcher (`pt:role/practitioner-researcher`).
- Contributing: Domain modeler (`pt:role/domain-modeler`), "judgement of each artifact's target concept kind"; Product engineer (`pt:role/product-engineer`), "identification of generated artifacts and their generators"; Catalog steward (`pt:role/catalog-steward`), "judgement of each artifact's authority and currency".
- In `pt:journey/existing-product-ontology-build`, stage 5, the Ontology methodologist (Technical Team) is also named; at stage 6, the Catalog steward and the Practitioner researcher.

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate. Mode: AI-led and human-approved. Provider: in-house. Reason given in the graph: "AI can list and classify every artifact; a role holder must confirm each artifact's authority and currency, which the files alone do not show."

## Starts when

- `pt:journey/existing-product-ontology-build`, stage 5 ("Inventory of existing artifacts"): the team has decided by consensus to build the ontology of the product it already runs (journey trigger) and the bundle is set up (stage 4).
- `pt:journey/initial-ontology-establishment`, stage 4 ("Inventory of the proposal and the proposers' findings"): a new venture's proposed ontology has been received.

## Ends when

Every existing artifact is listed with its kind, its target in the ontology, its authority, its currency and whether it is generated (with its source and generator), the authority and currency of each are confirmed by a person, and what is not current has been passed to Catalog stewardship & change control to be marked as superseded or historical (journey stage 6, "Marking of historical and superseded material"). How-to guide 8, step 3, gives the same columns and says the inventory is "a working note, not part of the bundle"; its checklist asks that "every existing artifact has a target, an authority and a currency; nothing historical comes in without `status: deprecated`".

## Exceptions

Settled by a catalog rule, the graph or the guidelines:

- An artifact's authority or currency is not taken from AI classification alone: a person confirms it (graph mode reason).
- The inventory approves no meaning. An artifact listed as accepted meaning in the old material is not thereby approved into the product's catalog ([evidence becomes approved knowledge only through the catalog](../policies/evidence-becomes-knowledge-only-through-the-catalog.md); guidelines rule 2, *Established*).
- An artifact that is not current is not brought into the bundle as current (guide 8, step 3: "Everything you bring in that is not current gets `status: deprecated` or stays out"; a how-to guide, not a ratified rule).
- A generated artifact is recorded with its source and generator; the source is what is curated (guide 8, step 3: "you curate the source, never the output"; graph contributing role of the Product engineer).

Decided 7 December 2026 (steward survey):

- An existing artifact holding personal data (for example old research notes or interview transcripts) is listed by kind only and passed to Research privacy safeguards (Product Ontology 4; needs agreement from `tech-knowledge-engineering`).
- At the team's request, the Technical Team may produce drafts from the running product's code and stories, as labelled proposals the team reviews; screen and endpoint stories become evidence, and conflicts with code are listed as gaps for the steward (Product Ontology 17; needs agreement from `tech-knowledge-engineering`). Each draft states that personal data was masked, with its masking record id; a draft without the statement is not taken in (C-05; fifth open register, pt5-060, Proposal; contract guarantee 10).
- The product's ontology bundle is recorded as Durion IP by notice after the inventory, and the notice is updated when its origin changes (Product Ontology 15; the recording is Business Support's Intellectual property support; needs agreement from `bss-legal`).

Not settled (open questions):

- How the product's existing artifacts reach this subdomain: no context-map row carries them from Product engineering.

## Rules it depends on

- [Evidence becomes approved knowledge only through the catalog](../policies/evidence-becomes-knowledge-only-through-the-catalog.md) (Product Team, draft).
- Guidelines rule 6 (*Established*): "Don't treat a plausible AI-generated rule as an established industry fact": a rule found in an old artifact keeps the authority the inventory confirms, no more.
- How-to guide 8, step 3 (inventory columns, currency) and its checklist item 3: a method, not a ratified rule.

## Used by

| Journey | Stage |
| --- | --- |
| `pt:journey/existing-product-ontology-build` | 5, Inventory of existing artifacts (with RAG source curation and Reverse engineer existing product, Technical Team); 6, Marking of historical and superseded material (with Catalog version history) |
| `pt:journey/initial-ontology-establishment` | 4, Inventory of the proposal and the proposers' findings (with Authorized venture handover); read for its general behaviour only |

## Specification

[`../specifications/existing-knowledge-inventory.feature`](../specifications/existing-knowledge-inventory.feature)

## Contract

[`../contracts/existing-knowledge-inventory.md`](../contracts/existing-knowledge-inventory.md) (draft)

## Open questions

1. No context-map row carries the product's existing code, architecture decisions, stories and business-rule documents from Product engineering to Knowledge acquisition & practitioner research. The journey's "Comes from" names the hand-over and the graph has the relation; the domain coupling is a Partnership between Product Ontology and Product Development.
2. For a new venture, the row "proposed ontology" lands in Domain modeling & context mapping, not in this subdomain; whether the inventory reads it there is not recorded.
3. *Decided 7 December 2026 (Product Ontology 4):* listed by kind and passed to Research privacy safeguards.
4. Where the inventory, a working note outside the bundle (guide 8, step 3), is kept and for how long, and whether it is redone when the product keeps changing during the build (journey gap, stage 24).
5. Who confirms an artifact's target concept kind: the graph names the Domain modeler as contributing, but the mode reason asks only for authority and currency to be confirmed by a person.
6. The Technical Team's row "ontology methods, coaching" lands in Domain modeling & context mapping; the graph relates this capability, in Knowledge acquisition & practitioner research, to Ontology engineering methods for the concept-kind definitions. No row lands here.
7. Whether the founding documents guide 8, step 3, says to bring into the RAG first go through RAG source curation as ordinary sources (with licence confirmation) or are recorded by the inventory.
