---
id: pt:catalog/capability/glossary-drafting
status: accepted
steward: pt:role/domain-modeler
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [pt:capability/glossary-drafting]
sources:
  - ontologies/product-team/knowledge-graph/graph.yaml
  - ontologies/product-team/domain-models/domain-map.md
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/product-team/domain-models/journey-map.md
  - pt:catalog/policy/evidence-becomes-knowledge-only-through-the-catalog
  - pt:catalog/contract/strategic-domain-modeling
  - guidelines/product-ontology/03-knowledge-authority.md
  - guidelines/product-ontology/08-how-to-build.md
---

# Glossary drafting

The team can draft and grow its product's glossary of its ubiquitous language: each term with its definition, what it is not, its owner domain and its synonyms, and, once verified, its terms by language and identifier format (graph description, meaning unchanged).

## Where it sits

Domain modeling & context mapping subdomain, Product Ontology domain, Product Team ("Strategic domain modeling, subdomains, bounded contexts and their relationships", Product Team domain map). (A subdomain says where the responsibility lives; it does not act.) It spans, per the graph:

- Catalog stewardship & change control, "destination of drafted terms for approval". Both subdomains are in the Product Ontology domain, so they may share a model; the context-map row "Domain modeling & context mapping | Catalog stewardship & change control | agreed model" carries what is agreed.
- Knowledge acquisition & practitioner research, "source of the words practitioners actually use" (same domain).
- The Technical Team's Ontology engineering methods, "source of the method for the authoritative catalog" (context-map row "Domain modeling & context mapping | ontology methods, coaching | Into the Product Team").

## Roles

- Accountable: Domain modeler (`pt:role/domain-modeler`).
- Contributing: Practitioner researcher (`pt:role/practitioner-researcher`), "evidence of usage and synonyms"; Education content author (`pt:role/education-content-author`), "terms as customers meet them in help content"; Catalog steward (`pt:role/catalog-steward`), "preparation of terms for approval".

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate. Mode: AI-led and human-approved. Provider: in-house. Reason given in the graph: "AI drafts terms, definitions and synonyms from evidence well; each draft entry needs a person's review before it goes forward for approval."

## Starts when

- In `pt:journey/existing-product-ontology-build`, stage 10 ("Drafting of the glossary"), after the domain map (stage 7), the context map (stage 8) and the reuse of shared semantic models (stage 9).
- Whenever a new term or a new meaning of a word comes up: guide 8, step 8, says to start the glossary early and "keep it growing", and step 15 sends new terms from the specifications to the glossary.

## Ends when

Each drafted term entry has been reviewed by the Domain modeler and put forward to Meaning approval (`pt:capability/meaning-approval`), stating what the term is, what it is not and which domain owns it (guide 8, step 8: "A term is ready when you can say what it is, what it is not, and which domain owns it"). Nothing drafted here is approved meaning: it becomes part of the approved catalog only through Meaning approval ([evidence becomes knowledge only through the catalog](../policies/evidence-becomes-knowledge-only-through-the-catalog.md); guidelines rules 2 and 5, *Established*).

## Exceptions

Settled by a source:

- A drafted entry the Domain modeler has not reviewed, or has returned, does not go forward (graph mode reason).
- A term whose owner domain cannot be named is not ready (guide 8, step 8).
- An identifier format is not stated until it is verified; until then the entry says to ask for the identifier as entered (guide 8, step 8: "Don't invent identifier formats"). The identifier-format column is itself *Proposed* in guide 8.
- A word with more than one meaning gets one term per meaning (guide 8, step 8).

Not settled (open questions):

- Which languages the product supports, and so which terms by language are drafted (the column is *Proposed* in guide 8).
- Who verifies an identifier format, and against what.
- How the Education content author's terms reach this subdomain from Customer onboarding & education.

## Rules it depends on

- [Evidence becomes approved knowledge only through the catalog](../policies/evidence-becomes-knowledge-only-through-the-catalog.md) (Product Team, draft): a drafted term is a proposal, not approved meaning.
- Guidelines rules 2 and 5 (*Established*, `guidelines/product-ontology/README.md`); guide 8, step 8 (how-to guide; the terms-by-language and identifier-format columns are *Proposed*). No catalog entry restates them.
- Approved engineering principles (Technical Team): EP-DOM-02 and EP-DOM-07 (`engineering-principles-domain-modelling.md`); EP-AI-08 (`engineering-principles-ai.md`; its Product Teams line binds once `pt-product-ontology` agrees).

## Used by

| Journey | Stage |
| --- | --- |
| `pt:journey/existing-product-ontology-build` | 10, Drafting of the glossary (written for this one) |
| `pt:journey/initial-ontology-establishment` | 9, Drafting of the glossary |

## Specification

[`../specifications/glossary-drafting.feature`](../specifications/glossary-drafting.feature)

## Contract

[`../contracts/glossary-drafting.md`](../contracts/glossary-drafting.md) (draft)

## Open questions

1. Which languages the product supports, so which terms by language are drafted; and whether the *Proposed* terms-by-language and identifier-format columns apply at all until ratified.
2. Who verifies an identifier format, and what counts as verification (guide 8 asks for a source footnote, not who checks it).
3. No context-map row carries the Education content author's terms, as customers meet them in help content, from Customer onboarding & education into Domain modeling & context mapping (graph contributing role only).
4. Whether a glossary entry is approved term by term or the glossary as a whole, and whether the Domain modeler's review is the "preparation for approval" the Catalog steward contributes or a separate step.
5. Whether a term may be drafted before the domain map is agreed (guide 8 starts the glossary at step 8, before approval of the model), given that an owner domain must be named before it is ready.
