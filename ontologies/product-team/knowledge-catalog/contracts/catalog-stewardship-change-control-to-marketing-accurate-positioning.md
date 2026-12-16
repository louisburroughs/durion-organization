---
id: pt:catalog/contract/catalog-stewardship-change-control-to-marketing-accurate-positioning
status: accepted
steward: pt:role/catalog-steward
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: cross-domain
context_map_link:
  from: pt:subdomain/catalog-stewardship-change-control
  to: pt:subdomain/marketing
  carries: accurate positioning
  maps: [ontologies/product-team/domain-models/context-map.md]
graph_nodes: [pt:subdomain/catalog-stewardship-change-control, pt:subdomain/marketing]
sources: [ontologies/product-team/domain-models/context-map.md, ontologies/product-team/domain-models/domain-map.md, ontologies/product-team/domain-models/journey-map.md, ontologies/product-team/knowledge-graph/graph.yaml, pt:catalog/capability/approved-knowledge-publishing, pt:catalog/specification/approved-knowledge-publishing, pt:catalog/contract/approved-knowledge-publishing]
---

# Catalog stewardship & change control to Marketing, accurate positioning: cross-domain contract

Promises Marketing (Product Team, Go-to-Market domain) that the published language it describes the product with is the approved catalog, unchanged, and nothing else. The link is inside one team but between two of its domains (Product Ontology and Go-to-Market), so only an agreed message crosses.

## Context-map link realized

- Product Team context map, section 1, Subdomain connections: "Catalog stewardship & change control | Marketing | accurate positioning | Marketing describes the product accurately" (`ontologies/product-team/domain-models/context-map.md`).
- The same map, between domains: "Product Ontology → Go-to-Market and Customer Experience | **Published language** | Marketing and support speak the product's approved language, so what is sold and supported matches what is built."

The graph gives the same link as the capability's relation to Marketing: "accurate positioning of the product".

## Owner

Catalog stewardship & change control (Product Team, Product Ontology) owns the meaning of what is exposed. Marketing is its customer. (A subdomain says where the responsibility lives; the accountable role is a separate question.)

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
| Catalog stewardship & change control | Make the approved catalog available as the published language | Publish an entry that is not approved; add, reword or correct meaning in publishing (capability contract, guarantees 2 and 3). Decide the positioning, the materials or the campaigns: those are Marketing's (domain map) |
| Marketing | Describe the product in its positioning and materials with the published language | Treat evidence, a proposal or a draft as what the product does; change the meaning of an entry. Take the published language as a decision to publish catalog content outside the team (capability contract, guarantee 5; question 1) |

## Shared meaning

| Term | Glossary | Note |
| --- | --- | --- |
| Approved catalog | Product Team | Product Team glossary |
| Published language | Product Team | Product Team glossary |

## Error behaviour

| When | Code | What the other side does next |
| --- | --- | --- |
| *Proposed.* A term or rule is looked for in the published language and it is not there | `pt.not-found.published-language-entry-not-found` | Checks whether the entry is approved; describes nothing as the product's behaviour on unapproved material |
| An entry has not been approved | `pt.not-ready.entry-not-approved-for-publishing` | Waits; the entry is evidence or a proposal |
| Catalog content itself is to be published outside the team and no team consensus decision to publish it is recorded | `pt.not-ready.publication-not-decided-by-team` (fourth open register, pt4-063) | Publishes nothing of the catalog; takes the publication to the team's consensus decision on row 130 |
| Catalog content is to be licensed to another party | `pt.not-permitted.catalog-licensing-reserved` (fourth open register, pt4-063) | Licenses nothing; the matter stays reserved outside the team |

## Links

- Capability contracts on each side: [`approved-knowledge-publishing.md`](approved-knowledge-publishing.md). Receiving side: [`marketing-materials-production.md`](marketing-materials-production.md) and [`product-positioning.md`](product-positioning.md). The event `pt:event/approved-knowledge-publishing/published-language-for-accurate-positioning` is consumed by the Product positioning tool design (confirmations of 10 December 2026, point 23).
- Specifications: [`../specifications/approved-knowledge-publishing.feature`](../specifications/approved-knowledge-publishing.feature)
- Rules: none in a catalog. Product ontology guidelines, rules 2, 3 and 15 (Established).
- Decisions: third open register, pt3-045 open question 7; fourth open register, pt4-063 (`ontologies/management/domain-models/reviews/open-register-4/FINAL-SET.md`).

## Open questions

1. Where describing the product with the published language ends and publishing catalog content begins. Marketing material leaves the company; the curated catalog is proprietary by default, "subject to rights, licensing and explicit publication decisions" (guidelines rule 15). *Decided:* who makes such a decision: the team, by consensus under its decision rights, on row 130; licensing stays reserved outside the team (third open register, pt3-045 open question 7; fourth open register, pt4-063). Still open: where describing the product ends and publishing catalog content begins; Marketing's own files keep `pt.undecided.publication-outside-the-team`, narrowed to that question (`pt-go-to-market`). The Management Team's policy on what leaves the company (`mgmt:catalog/policy/disclosure-gate-for-what-leaves-the-company`) may bear on it; this contract does not apply it.
2. The row carries "accurate positioning"; what is exposed is the published language the positioning is checked against. Whether Catalog stewardship & change control also checks marketing material for accuracy is not recorded.
3. What becomes of marketing material already issued when an entry is corrected (the journey map has a stage "Correction and reissue" that uses Approved knowledge publishing with Marketing materials production; not examined).
