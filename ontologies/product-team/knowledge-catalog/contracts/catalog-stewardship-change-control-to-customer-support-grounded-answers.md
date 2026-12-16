---
id: pt:catalog/contract/catalog-stewardship-change-control-to-customer-support-grounded-answers
status: accepted
steward: pt:role/catalog-steward
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: cross-domain
context_map_link:
  from: pt:subdomain/catalog-stewardship-change-control
  to: pt:subdomain/customer-support
  carries: grounded answers
  maps: [ontologies/product-team/domain-models/context-map.md]
graph_nodes: [pt:subdomain/catalog-stewardship-change-control, pt:subdomain/customer-support]
sources: [ontologies/product-team/domain-models/context-map.md, ontologies/product-team/domain-models/domain-map.md, ontologies/product-team/domain-models/journey-map.md, ontologies/product-team/knowledge-graph/graph.yaml, pt:catalog/capability/approved-knowledge-publishing, pt:catalog/specification/approved-knowledge-publishing, pt:catalog/contract/approved-knowledge-publishing, ontologies/product-team/domain-models/decisions-steward-survey.md (Product Ontology 13), ontologies/management/domain-models/reviews/open-register/register-product-team.md (pt-106)]
---

# Catalog stewardship & change control to Customer support, grounded answers: cross-domain contract

Promises Customer support (Product Team, Customer Experience domain) that the published language it answers from is the approved catalog, unchanged, and nothing else. The link is inside one team but between two of its domains (Product Ontology and Customer Experience), so only an agreed message crosses.

## Context-map link realized

- Product Team context map, section 1, Subdomain connections: "Catalog stewardship & change control | Customer support | grounded answers | Support answers from the approved catalog" (`ontologies/product-team/domain-models/context-map.md`).
- The same map, between domains: "Product Ontology → Go-to-Market and Customer Experience | **Published language** | Marketing and support speak the product's approved language, so what is sold and supported matches what is built."

The graph gives the same link as the capability's relation to Customer support: "answers from the approved catalog".

## Owner

Catalog stewardship & change control (Product Team, Product Ontology) owns the meaning of what is exposed. Customer support is its customer. (A subdomain says where the responsibility lives; the accountable role is a separate question.)

## Exposed

| What | Kind of fact | Personal data | When it is available |
| --- | --- | --- | --- |
| The published language | The approved catalog, as the product's language | no | When an entry is approved and its version recorded (`pt:catalog/contract/approved-knowledge-publishing`, preconditions 1 and 2, guarantee 1) |
| *Proposed.* That the published language has changed | A fact about the published language | no | When approved meaning changes (the same contract, guarantee 4) |
| The correction notice | That a catalog entry was corrected: what was wrong in the approved entry, since when, *Proposed:* and which answers given from it were wrong; approved by the Catalog steward | no | When a catalog correction is made (`pt:catalog/contract/catalog-error-correction`, output to Customer support; steward survey, Product Ontology 13; open register, pt-106) |

## Required

| What | Kind of fact | Personal data | When it is needed |
| --- | --- | --- | --- |
| *Proposed.* Open | The map shows nothing flowing this way. Questions and complaints go from Customer support to Customer feedback & discovery, not to the catalog (they travel on their own row, Product Ontology 11) | no | Open |

## Permitted interactions

A **published language**, as the context map names the pattern.

| Who (subdomain or role) | May | May not |
| --- | --- | --- |
| Catalog stewardship & change control | Make the approved catalog available as the published language; send the correction notice on this row when an entry is corrected | Publish an entry that is not approved; add, reword or correct meaning in publishing (capability contract, guarantees 2 and 3) |
| Customer support | Interpret customers' questions and answer from the published language; on the correction notice, tell the customers given an answer from the corrected entry (Support request handling, guarantee 10) | Treat evidence, a proposal or a draft as a rule of the product; change the meaning of an entry. A meaning it finds wrong goes to Catalog stewardship & change control on the row "Recurring questions the approved catalog does not answer, and suspected catalog errors" (Product Ontology 11; open register 4, pt4-062) |

## Shared meaning

| Term | Glossary | Note |
| --- | --- | --- |
| Approved catalog | Product Team | Product Team glossary |
| Published language | Product Team | Product Team glossary |

## Error behaviour

| When | Code | What the other side does next |
| --- | --- | --- |
| *Proposed.* A term or rule is looked for in the published language and it is not there | `pt.not-found.published-language-entry-not-found` | Checks whether the entry is approved; rests no answer on unapproved material as a rule |
| An entry has not been approved | `pt.not-ready.entry-not-approved-for-publishing` | Waits; the entry is evidence or a proposal |

## Links

- Capability contracts on each side: [`approved-knowledge-publishing.md`](approved-knowledge-publishing.md). Receiving side: [`ontology-grounded-answering.md`](ontology-grounded-answering.md) and, for the correction notice, [`support-request-handling.md`](support-request-handling.md). The event `pt:event/approved-knowledge-publishing/published-language-for-grounded-answers` is consumed by the Ontology-grounded answering tool design (confirmations of 10 December 2026, point 23).
- Specifications: [`../specifications/approved-knowledge-publishing.feature`](../specifications/approved-knowledge-publishing.feature)
- Rules: none in a catalog. Product ontology guidelines, rules 2 and 3 (Established).
- Decisions: steward survey, Product Ontology 13 (the correction notice crosses on this row); Product Ontology 11 and open register 4, pt4-062 (what Customer support sends back travels on its own row). Open register, pt-106, is the work item that added the correction notice to this row.

## Open questions

1. Whether the product's own AI agent, when it answers customers, is on this link or on another; not examined.
2. Settled (Product Ontology 11; open register 4, pt4-062): recurring unanswered questions and suspected catalog errors go back on their own row, not on this one.
3. The row carries "grounded answers"; what is exposed is the published language answers are grounded in. The answers themselves are Customer support's.
