---
id: pt:catalog/contract/catalog-stewardship-change-control-to-customer-onboarding-education-approved-knowledge
status: accepted
steward: pt:role/catalog-steward
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: cross-domain
context_map_link:
  from: pt:subdomain/catalog-stewardship-change-control
  to: pt:subdomain/customer-onboarding-education
  carries: approved knowledge
  maps: [ontologies/product-team/domain-models/context-map.md]
graph_nodes: [pt:subdomain/catalog-stewardship-change-control, pt:subdomain/customer-onboarding-education]
sources: [ontologies/product-team/domain-models/context-map.md, ontologies/product-team/domain-models/domain-map.md, ontologies/product-team/domain-models/journey-map.md, ontologies/product-team/knowledge-graph/graph.yaml, pt:catalog/capability/approved-knowledge-publishing, pt:catalog/specification/approved-knowledge-publishing, pt:catalog/contract/approved-knowledge-publishing]
---

# Catalog stewardship & change control to Customer onboarding & education, approved knowledge: cross-domain contract

Promises Customer onboarding & education (Product Team, Customer Experience domain) that the published language its guides, help content and training are written from is the approved catalog, unchanged, and nothing else. The link is inside one team but between two of its domains (Product Ontology and Customer Experience), so only an agreed message crosses.

## Context-map link realized

- Product Team context map, section 1, Subdomain connections: "Catalog stewardship & change control | Customer onboarding & education | approved knowledge | Guides, help content and training are written from the approved catalog" (`ontologies/product-team/domain-models/context-map.md`).
- The same map, between domains: "Product Ontology → Go-to-Market and Customer Experience | **Published language** | Marketing and support speak the product's approved language, so what is sold and supported matches what is built."

The graph gives the same link as the capability's relation to Customer onboarding & education: "guides written from approved knowledge". The domain map gives the subdomain "the user guides, help content and training they learn the product from, written from the product ontology".

## Owner

Catalog stewardship & change control (Product Team, Product Ontology) owns the meaning of what is exposed. Customer onboarding & education is its customer. (A subdomain says where the responsibility lives; the accountable role is a separate question.)

## Exposed

| What | Kind of fact | Personal data | When it is available |
| --- | --- | --- | --- |
| The published language | The approved catalog, as the product's language | no | When an entry is approved and its version recorded (`pt:catalog/contract/approved-knowledge-publishing`, preconditions 1 and 2, guarantee 1) |
| *Proposed.* That the published language has changed | A fact about the published language | no | When approved meaning changes (the same contract, guarantee 4) |

## Required

| What | Kind of fact | Personal data | When it is needed |
| --- | --- | --- | --- |
| *Proposed.* Open | The map shows nothing flowing this way | no | Open |

## Permitted interactions

A **published language**, as the context map names the pattern.

| Who (subdomain or role) | May | May not |
| --- | --- | --- |
| Catalog stewardship & change control | Make the approved catalog available as the published language | Publish an entry that is not approved; add, reword or correct meaning in publishing (capability contract, guarantees 2 and 3). Write the guides, help content or training: those are Customer onboarding & education's (domain map) |
| Customer onboarding & education | Write guides, help content and training from the published language, and bring them up to date when it changes | Treat evidence, a proposal or a draft as what the product does; change the meaning of an entry |

## Shared meaning

| Term | Glossary | Note |
| --- | --- | --- |
| Approved catalog | Product Team | Product Team glossary |
| Published language | Product Team | Product Team glossary |

## Error behaviour

| When | Code | What the other side does next |
| --- | --- | --- |
| *Proposed.* A term or rule is looked for in the published language and it is not there | `pt.not-found.published-language-entry-not-found` | Checks whether the entry is approved; writes nothing as the product's behaviour on unapproved material |
| An entry has not been approved | `pt.not-ready.entry-not-approved-for-publishing` | Waits; the entry is evidence or a proposal |

## Links

- Capability contracts on each side: [`approved-knowledge-publishing.md`](approved-knowledge-publishing.md). Receiving side: [`user-guide-and-help-content-authoring.md`](user-guide-and-help-content-authoring.md), [`customer-training-delivery.md`](customer-training-delivery.md) and [`help-content-currency.md`](help-content-currency.md). The event `pt:event/approved-knowledge-publishing/published-language-as-approved-knowledge` is consumed by the User guide and help content authoring tool design (confirmations of 10 December 2026, point 23).
- Specifications: [`../specifications/approved-knowledge-publishing.feature`](../specifications/approved-knowledge-publishing.feature)
- Rules: none in a catalog. Product ontology guidelines, rules 2 and 3 (Established).
- Decisions: Product Team domain map, Decisions from review, "Who onboards customers and writes user guides and help content?" (a new subdomain, Customer onboarding & education).

## Open questions

1. What becomes of guides, help content and training already written from an entry that is later corrected or retired. Catalog error correction (`pt:capability/catalog-error-correction`) names "correction of help content written from the wrong entry"; its entry is [`catalog-error-correction`](../capabilities/catalog-error-correction.md). On the Customer onboarding & education side, Help content currency finds content a change reaches and brings it in step (Product Ontology 14). What is still open for corrected or retired entries is not recorded.
2. How Customer onboarding & education reports a meaning it finds wrong or missing; no row runs back to Catalog stewardship & change control.
3. Guides and help content reach customers. Whether that needs an explicit publication decision under guidelines rule 15 is not recorded.
