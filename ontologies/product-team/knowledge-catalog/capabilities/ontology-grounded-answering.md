---
id: pt:catalog/capability/ontology-grounded-answering
status: accepted
steward: pt:role/support-specialist
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [pt:capability/ontology-grounded-answering]
sources:
  - ontologies/product-team/domain-models/domain-map.md (Customer Experience, Customer support)
  - ontologies/product-team/domain-models/context-map.md (section 1, rows "grounded answers", "questions & complaints"; between domains, "Product Ontology → Go-to-Market and Customer Experience | Published language"; section 2, Customer Experience shared kernel; section 3, "Customers | Customer support | support requests")
  - ontologies/product-team/domain-models/journey-map.md (Correcting a wrong catalog entry, stage 7; Resolving a customer support request, stages 2 and 4; Resolving a customer complaint, stage 2; Preparing support and education for a release, stage 3; Correcting what customers were told from a wrong catalog entry)
  - ontologies/product-team/knowledge-graph/graph.yaml
  - pt:catalog/contract/catalog-stewardship-change-control-to-customer-support-grounded-answers
  - pt:catalog/contract/approved-knowledge-publishing
  - pt:catalog/contract/catalog-error-correction
  - pt:catalog/contract/support-request-handling
  - pt:catalog/contract/support-issue-pattern-capture
  - pt:catalog/contract/help-content-currency
  - pt:catalog/policy/evidence-becomes-knowledge-only-through-the-catalog
  - pt:catalog/policy/catalog-updated-before-behavior-changes
  - guidelines/product-ontology/README.md
---

# Ontology-grounded answering

Interpreting customer questions and composing answers from the product's approved catalog so that support says what the product actually does. (Graph description; candidate capability, `props.basis: map`.)

This entry is written for *Correcting a wrong catalog entry* (`pt:journey/catalog-error-correction`, stage 7, "Correction of support answers and help content"). The capability's other journeys were read for its general shape.

## Where it sits

Customer support subdomain, Customer Experience domain, Product Team: "Answering customers and guiding resolution, using the product ontology to interpret questions" (domain map). (A subdomain says where the responsibility lives; it does not act.) It shares one model of customer, account, request and feedback with the rest of Customer Experience (context map, section 2, "Customer Experience | Shared kernel").

It answers from the published language over the row "Catalog stewardship & change control | Customer support | grounded answers | Support answers from the approved catalog" (context map, section 1), a published language between the Product Ontology and Customer Experience domains ([cross-domain contract](../contracts/catalog-stewardship-change-control-to-customer-support-grounded-answers.md); this capability is its receiving side). The graph relates it to Catalog stewardship & change control as the "source of the approved catalog that answers are grounded in". Questions reach it as customer support requests held in Customer support (row "Customers | Customer support | support requests | Two-way", section 3, through an anti-corruption layer; Support request handling).

## Roles

- Accountable: Support specialist (`pt:role/support-specialist`).
- Contributing: Education content author (`pt:role/education-content-author`): "Reusable answers drafted from the approved catalog".
- At stage 7 of `pt:journey/catalog-error-correction` the journey map names the Support specialist and the Education content author.

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate, from the graph. Mode: AI-autonomous. Provider: in-house. Reason: "Composing answers from the approved catalog is retrieval and wording that AI does well; a role samples answers afterwards." The sampling role, and how often answers are sampled, are not recorded (open question 3).

## Starts when

- In general: a customer support request asks a question that Customer support interprets against the approved catalog (`pt:journey/support-request-resolution`, stages 2 and 4; `pt:journey/customer-complaint-resolution`, stage 2).
- For a release: support is made ready to answer questions on what the release changes (`pt:journey/release-education-readiness`, stage 3; not covered in depth).
- In this journey: a correction of an approved catalog entry has been approved and Customer support is told what was wrong and since when (`pt:catalog/contract/catalog-error-correction`, guarantee 3; its output "The correction notice" to Customer support, row "grounded answers"). The notice crosses on that row with that content (open register pt-106 (`ontologies/management/domain-models/reviews/open-register/FINAL-SET.md`)).

## Ends when

- For a question: an answer resting only on the published language has been given, or the question has been found not answerable from the published language and left to the Support specialist (*Proposed* reading of the graph description and the grounded-answers contract).
- In this journey: every *reusable answer* (*Proposed* term: an answer kept for reuse across requests, composed from the approved catalog; graph contributing edge of the Education content author) that rests on the corrected entry has been either recomposed from the corrected version or withdrawn. The journey's outcome is that "support answers ... follow it" (journey map).

Telling customers who were given a wrong answer is not part of it: Support request handling tells them, from the correction notice (steward survey, Product Ontology 13; open register 2, confirmation 16). Which customers received such an answer is open (open question 1).

## Exceptions

Settled by the graph, the maps or a catalog contract:

- **Only the published language is stated as what the product does.** Evidence, a proposal or a draft entry is not given to a customer as a rule of the product ([grounded answers](../contracts/catalog-stewardship-change-control-to-customer-support-grounded-answers.md), Permitted interactions; [`evidence-becomes-knowledge-only-through-the-catalog`](../policies/evidence-becomes-knowledge-only-through-the-catalog.md), statement 3; guidelines rule 2, Established).
- **Answering changes no meaning.** Customer support may not change the meaning of an entry; a meaning it finds wrong goes to Catalog stewardship & change control (same contract). By what route is open: no context-map row runs back (open question 4).
- **A correction not yet approved changes no answer.** Nobody is told of a correction before the Catalog steward approves it, and a declined correction leaves the approved catalog unchanged ([`pt:catalog/contract/catalog-error-correction`](../contracts/catalog-error-correction.md), guarantees 1 and 3).
- **Answers follow the catalog, never lead it.** An answer does not describe behaviour the catalog does not yet state ([`catalog-updated-before-behavior-changes`](../policies/catalog-updated-before-behavior-changes.md), statement 1).
- **Answers are given without a person approving each one first**, and a role samples them afterwards (graph mode reason; candidate).

Not settled; each is an open question:

- Which customers received an answer resting on a given entry (gap on stage 2 of `pt:journey/wrong-answer-correction`).
- The sampling (open question 3), and the route back for a suspected wrong meaning (open question 4).

## Rules it depends on

- [`evidence-becomes-knowledge-only-through-the-catalog`](../policies/evidence-becomes-knowledge-only-through-the-catalog.md) (Product Team policy, draft), statement 3.
- [`catalog-updated-before-behavior-changes`](../policies/catalog-updated-before-behavior-changes.md) (Product Team policy, draft), statement 1. Its statement 2 does not name support answers; it is applied here only to statement 1.
- Product ontology guidelines, rule 2 (Established), carried by the [grounded answers](../contracts/catalog-stewardship-change-control-to-customer-support-grounded-answers.md) contract.
- That AI answers without a person approving each answer rests on the graph's candidate mode only; no catalog rule states it.

Jurisdiction: answers composed by AI go to customers in the US, and possibly Canada later. Whether US federal law or the law of the US states involved (not listed) requires telling a customer that an answer was composed by AI, or governs a wrong statement about what the product does, and where Canada (federal and provincial) differs, is not stated here: the RAG holds no source for it.

## Used by

- `pt:journey/catalog-error-correction` (*Correcting a wrong catalog entry*), stage 7, "Correction of support answers and help content", beside Help content currency. This entry is written for it.
- Also, per the graph and not covered in depth: `pt:journey/support-request-resolution` (stages 2 and 4), `pt:journey/customer-complaint-resolution` (stage 2), `pt:journey/release-education-readiness` (stage 3).

## Specification

[`../specifications/ontology-grounded-answering.feature`](../specifications/ontology-grounded-answering.feature)

## Contract

[`../contracts/ontology-grounded-answering.md`](../contracts/ontology-grounded-answering.md) (draft). Cross-domain contract it relies on: [grounded answers](../contracts/catalog-stewardship-change-control-to-customer-support-grounded-answers.md) (receiving side). It writes none.

## Open questions

1. **Customers given a wrong answer.** Settled as to whether and which capability (steward survey, Product Ontology 13): they are told, by Support request handling, from the correction notice. Still open: how they are found. `pt:journey/wrong-answer-correction` puts the notice in Support request handling (stage 4) and names no capability that traces which customers received an answer from a given entry (gap on its stage 2).
2. **What crosses with a correction.** *Settled (open register pt-106 (`ontologies/management/domain-models/reviews/open-register/FINAL-SET.md`); Product Ontology 13):* the correction notice, with what was wrong and since when, crosses to Customer support on the row "grounded answers", and the grounded-answers contract exposes it.
3. **Sampling.** Which role samples answers afterwards, how often, and what follows a wrong answer found in a sample; the mode reason names no role.
4. **Route back to the catalog.** How a meaning found wrong or missing in Customer support is reported; no context-map row runs from Customer support to Catalog stewardship & change control (grounded-answers contract, open question 2).
5. **Reusable answers.** Whether reusable answers are kept in Customer support or are help content kept in Customer onboarding & education; the graph's contributing edge of the Education content author does not say.
6. **The product's own AI agent.** Whether an answer the product's AI agent gives a customer is on this capability or elsewhere (grounded-answers contract, open question 1).
7. **Personal data.** A customer's question may carry the customer contact's details; what an answer record holds, whether it names a person, and how long it is kept are not decided.
8. **Law** on AI-composed answers to customers and on wrong statements about the product (US federal and state, states not listed; then Canada): no source in the RAG.
