---
id: pt:catalog/contract/ontology-grounded-answering
status: accepted
steward: pt:role/support-specialist
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: pt:capability/ontology-grounded-answering
graph_nodes: [pt:capability/ontology-grounded-answering]
sources:
  - pt:catalog/capability/ontology-grounded-answering
  - pt:catalog/specification/ontology-grounded-answering
  - pt:catalog/contract/catalog-stewardship-change-control-to-customer-support-grounded-answers
  - pt:catalog/contract/approved-knowledge-publishing
  - pt:catalog/contract/catalog-error-correction
  - pt:catalog/contract/support-request-handling
  - pt:catalog/contract/support-issue-pattern-capture
  - pt:catalog/contract/help-content-currency
  - pt:catalog/policy/evidence-becomes-knowledge-only-through-the-catalog
  - pt:catalog/policy/catalog-updated-before-behavior-changes
  - ontologies/product-team/domain-models/domain-map.md
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/product-team/domain-models/journey-map.md
  - ontologies/product-team/knowledge-graph/graph.yaml
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Product Ontology 13)
  - ontologies/management/domain-models/reviews/open-register-2/CONFIRMATIONS.md (point 16)
  - ontologies/management/domain-models/reviews/open-register-4/FINAL-SET.md (pt4-062)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (pt-106)
---

# Ontology-grounded answering: capability contract

Promises the Support specialist, Customer support and, through them, the product's customers that an answer states as what the product does only meaning from the published language, that a question the published language does not answer is not answered as a rule of the product, and that once a correction of an approved entry is approved, the reusable answers resting on it follow the corrected version. It sits in **Customer support** (Product Team, Customer Experience). Written for `pt:journey/catalog-error-correction`, stage 7; the capability's other journeys were read for inputs. The grouping of inputs and outputs, the term "reusable answer" and the recording of the entries and versions an answer rests on are *Proposed*. It states no law.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The customer's question | What a customer asked, as held in a customer support request | Customer support (Support request handling; context map, section 3, row "support requests" from Customers) | yes, possibly: the request may carry the customer contact's details; held in Customer support | when a question is to be answered |
| The published language | The approved catalog, as the product's language | Catalog stewardship & change control ([grounded answers](catalog-stewardship-change-control-to-customer-support-grounded-answers.md), Exposed) | no | always |
| That the published language has changed | A fact about the published language | Catalog stewardship & change control (same contract, Exposed; `pt:catalog/contract/approved-knowledge-publishing`, guarantee 4) | no | when an entry changes |
| The correction notice | What was wrong in an approved entry and since when, approved by the Catalog steward | Catalog error correction, Catalog stewardship & change control (`pt:catalog/contract/catalog-error-correction`, output to Customer support, row "grounded answers"). The grounded-answers contract exposes it (open register pt-106 (`ontologies/management/domain-models/reviews/open-register/FINAL-SET.md`); Product Ontology 13) | no | in `pt:journey/catalog-error-correction`, stage 7 |
| Reusable answers held | Answers kept for reuse across requests, *Proposed:* with the entries and versions each rests on (*Proposed*) | Customer support; drafted with the Education content author (graph contributing edge) | *Proposed:* no, as *Proposed* | always |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The answer | An answer to the customer's question, resting only on the published language, *Proposed:* with the entries and versions it rests on (*Proposed*) | Customer support (for the customer, by Support request handling) | yes, possibly: given in a request that may name the customer contact; held in Customer support |
| *Proposed.* A question not answered from the approved catalog | That the published language does not answer the question | Support specialist; for patterns, Support issue pattern capture (same subdomain) | yes, possibly (as the request) |
| Recomposed or withdrawn reusable answers | Reusable answers that rested on a corrected entry, now resting on the corrected version, or withdrawn | Customer support; Education content author | *Proposed:* no, as *Proposed* |
| *Proposed.* Answers open to sampling | The answers given, for a role to sample afterwards | Open: no role is recorded (open question 3) | yes, possibly |

## Preconditions

1. A question is to be answered: it is held as a customer support request in Customer support (Support request handling; scenarios "A customer's question is answered from the published language" and "A question the published language does not answer ...", Given).
2. What an answer states as what the product does is in the published language, that is, approved and published by Approved knowledge publishing (scenario "A customer's question is answered from the published language"; grounded-answers contract, Exposed; `pt:catalog/contract/approved-knowledge-publishing`, guarantee 1).
3. Before reusable answers follow a correction: the Catalog steward has approved the correction and Customer support has been told what was wrong and since when (scenarios "After an approved correction, reusable answers follow the corrected entry" and "A correction not yet approved changes no answer"; `pt:catalog/contract/catalog-error-correction`, guarantees 1 and 3).

## Guarantees

1. An answer states as what the product does only meaning from the published language and *Proposed:* records which approved entries, and which versions, it rests on (*Proposed* for the record) ("A customer's question is answered from the published language"; graph description).
2. A question the published language does not answer is not answered with evidence, a proposal or a draft entry as a rule of the product; *Proposed:* it is left to the Support specialist, marked as not answered from the approved catalog ("A question the published language does not answer is not answered as a rule of the product"; grounded-answers contract, Permitted interactions; `pt:catalog/policy/evidence-becomes-knowledge-only-through-the-catalog`, statement 3).
3. *Proposed.* Answers are given without a person approving each one first and are open to sampling afterwards ("Answers are given without waiting for a person and sampled afterwards"; graph mode reason). Which role samples, and how often, is Open (open question 3).
4. Once a correction is approved and Customer support is told, every reusable answer resting on the corrected entry is recomposed from the corrected version or withdrawn, and none rests on the superseded version any longer ("After an approved correction, reusable answers follow the corrected entry"; journey outcome, "support answers ... follow it").
5. A drafted correction that is not approved changes no answer; answers rest on the approved version ("A correction not yet approved changes no answer"; `pt:catalog/contract/catalog-error-correction`, guarantees 1 and 3).
6. It never changes the meaning of a catalog entry and never describes behaviour the catalog does not yet state ("A question the published language does not answer ..."; grounded-answers contract, Permitted interactions; `pt:catalog/policy/catalog-updated-before-behavior-changes`, statement 1).

7. Customers given a wrong answer are not told through this capability: Support request handling tells them, from the correction notice (steward survey, Product Ontology 13; `pt:catalog/contract/support-request-handling`, guarantee 10).

It promises nothing about finding which customers received an answer resting on a given entry (entry, open questions 1 and 2). A suspected wrong meaning reaches the catalog on the row "Customer support → Catalog stewardship & change control", widened to carry suspected catalog errors (open register 4, pt4-062; open question 4).

## Error behaviour

Codes marked *new* are proposed in the notes for the team's `contracts/errors.md`; the others exist. `pt.undecided.customers-told-of-wrong-answers` is no longer used here (open register 2, confirmation 16): Product Ontology 13 decides that Support request handling tells the affected customers (guarantee 7). `pt.undecided.support-patterns-to-catalog-handover-not-agreed` is no longer used here: the row carries suspected catalog errors, and the code retires with no replacement (open register 4, pt4-062).

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| *Proposed.* A question is to be answered and no such customer support request is held | `pt.not-found.support-request-not-found` | Nothing is composed (precondition 1) | Check which request is meant |
| A term or rule the answer would use is not in the published language | `pt.not-found.published-language-entry-not-found` | The product is not described with it; the question is left to the Support specialist (guarantee 2) | Check whether the entry is approved |
| The answer would rest on an entry not yet approved, or on evidence or a proposal | `pt.not-ready.entry-not-approved-for-publishing` | Nothing unapproved is stated as a rule of the product (guarantees 2 and 6) | Answer without it, or leave the question to the Support specialist |
| Reusable answers are to follow a correction the Catalog steward has not approved | `pt.not-ready.entry-correction-not-approved` | No answer changes; answers rest on the approved version (guarantee 5) | Wait for the correction to be approved |
| *Proposed.* A reusable answer is looked for and none is held | `pt.not-found.reusable-answer-not-found` (*new*) | Nothing is returned or changed | Check which answer or entry is meant |
| Answering is asked to change or correct the meaning of a catalog entry | `pt.not-permitted.answering-changes-no-meaning` (*new*) | No meaning is changed (guarantee 6) | Take the finding to Catalog stewardship & change control |
| *Proposed.* Customers given an answer resting on a corrected entry are to be found | `pt.undecided.answers-traced-to-customers` (*new*) | No customer is identified on an assumed trace | Stop and raise the open question (entry, open question 1) |
| *Proposed.* Answers are to be sampled and no role, frequency or follow-up is recorded | `pt.undecided.answer-sampling-not-defined` (*new*) | Answers are still given; none is presented as sampled | Stop and raise the open question (entry, open question 3) |
| *Proposed.* A question concerns an individual's personal data | `pt.undecided.privacy-request-routing-from-support` | It is not answered as an ordinary question on an assumed rule | Stop and raise the open question |

## Rules enforced

- `pt:catalog/policy/evidence-becomes-knowledge-only-through-the-catalog`: guarantee 2 (nothing unapproved is a rule in an answer).
- `pt:catalog/policy/catalog-updated-before-behavior-changes`: guarantee 6, statement 1 only.
- Guidelines rule 2 (Established), carried by the grounded-answers contract: guarantees 1, 2 and 6.
- Guarantee 3 rests on the graph's candidate mode and mode reason; guarantees 4 and 5 rest on the journey and on `pt:catalog/contract/catalog-error-correction`, not on a catalog rule.

## Related capabilities

Edges within `pt:journey/catalog-error-correction` only.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| `pt:capability/ontology-grounded-answering` | requires | `pt:capability/catalog-error-correction` | Precondition 3: reusable answers follow a correction only because Catalog error correction approved it and told Customer support (its guarantees 1 and 3) |
| `pt:capability/ontology-grounded-answering` | parallel_with | `pt:capability/help-content-currency` | Both at stage 7, "Correction of support answers and help content"; one follows the correction in support answers, the other in help content |

Outside this journey, answering requires Approved knowledge publishing (precondition 2); that edge belongs to `pt:journey/support-request-resolution` and is not reported here.

## Links

- Capability entry: [`../capabilities/ontology-grounded-answering.md`](../capabilities/ontology-grounded-answering.md)
- Specification: [`../specifications/ontology-grounded-answering.feature`](../specifications/ontology-grounded-answering.feature)
- Rules: [`evidence-becomes-knowledge-only-through-the-catalog`](../policies/evidence-becomes-knowledge-only-through-the-catalog.md), [`catalog-updated-before-behavior-changes`](../policies/catalog-updated-before-behavior-changes.md) (statement 1); guidelines rule 2 (Established).
- Decisions: none recorded for this capability.
- Cross-domain contracts it relies on: [`catalog-stewardship-change-control-to-customer-support-grounded-answers.md`](catalog-stewardship-change-control-to-customer-support-grounded-answers.md) (receiving side). It writes none and emits no event.

## Open questions

1. How the customers who received an answer resting on a given entry are found. Settled (Product Ontology 13): customers given a wrong answer are told, by Support request handling (gap on stage 7 of `pt:journey/catalog-error-correction`; gap on stage 2 of `pt:journey/wrong-answer-correction`).
2. *Settled (open register pt-106 (`ontologies/management/domain-models/reviews/open-register/FINAL-SET.md`); Product Ontology 13):* the correction notice, with what was wrong and since when, crosses on the row "grounded answers"; the cross-domain contract exposes it.
3. Which role samples answers, how often, and what follows a wrong answer found in a sample.
4. *Settled (open register 4, pt4-062, option b):* a missing meaning that recurs as an unanswered question, and a suspected catalog error, both travel on the row "Customer support → Catalog stewardship & change control: Recurring questions the approved catalog does not answer, and suspected catalog errors" (Product Ontology 11, widened); `pt.undecided.support-patterns-to-catalog-handover-not-agreed` retires. Still open: no operation here is designed to send a suspected error, and no cross-domain contract is written for the row (both ends are in the Product Team).
5. Whether reusable answers are kept in Customer support or are help content in Customer onboarding & education.
6. Whether the product's own AI agent answering customers is on this capability.
7. What an answer record holds, whether it may name a person, and how long it is kept.
8. Law on AI-composed answers to customers and on wrong statements about the product (US federal and state, states not listed; then Canada): no source in the RAG.
