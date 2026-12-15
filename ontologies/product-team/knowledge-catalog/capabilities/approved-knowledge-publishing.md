---
id: pt:catalog/capability/approved-knowledge-publishing
status: accepted
steward: pt:role/catalog-steward
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [pt:capability/approved-knowledge-publishing]
sources:
  - ontologies/product-team/knowledge-graph/graph.yaml
  - ontologies/product-team/domain-models/domain-map.md (Product Ontology, Catalog stewardship & change control)
  - ontologies/product-team/domain-models/context-map.md (design principle 1; rows "grounded answers", "accurate positioning", "approved knowledge"; Published language)
  - ontologies/product-team/domain-models/journey-map.md
  - guidelines/product-ontology/README.md (rules 2, 5 and 15, Established)
  - guidelines/product-ontology/03-knowledge-authority.md
  - mgmt:rag/organizational-operating-model
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Product Evolution 16)
---

# Approved knowledge publishing

Making the approved catalog available as the product's published language for support, marketing and customer education.

## Where it sits

Subdomain **Catalog stewardship & change control**, in the Product Team's **Product Ontology** domain (`pt:subdomain/catalog-stewardship-change-control`). The subdomain says where the responsibility sits; it does not act.

The graph relates the capability to three subdomains, and the Product Team context map carries a row for each:

- **Customer support** ("answers from the approved catalog"): row "Catalog stewardship & change control | Customer support | grounded answers | Support answers from the approved catalog".
- **Marketing** ("accurate positioning of the product"): row "Catalog stewardship & change control | Marketing | accurate positioning | Marketing describes the product accurately".
- **Customer onboarding & education** ("guides written from approved knowledge"): row "Catalog stewardship & change control | Customer onboarding & education | approved knowledge | Guides, help content and training are written from the approved catalog".

The pattern between the domains is a **published language**: "Marketing and support speak the product's approved language, so what is sold and supported matches what is built" (context map, Product Ontology to Go-to-Market and Customer Experience).

## Roles

- **Accountable:** Catalog steward (`pt:role/catalog-steward`).
- **Contributing:** Education content author (`pt:role/education-content-author`; "Use of the published language in guides and help content"); Product marketer (`pt:role/product-marketer`; "Use of the published language in marketing material").
- **In the journeys, from other roles:** Support specialist (`pt:role/support-specialist`; interpretation of a customer's question against the approved catalog). The graph gives this role no edge to the capability (Open questions, 6). In `pt:journey/product-transfer`, stage 2: Continuity steward (`pt:role/continuity-steward`) and Domain modeler (`pt:role/domain-modeler`).

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate, from the graph: mode **deterministic**; provider **in-house**. Reason given there: "Publishing already approved entries is a build step from the catalog; no judgement is added after approval."

## Starts when

An entry of the catalog has been approved, or approved meaning has changed. In `pt:journey/meaning-approval` it is stage 6, after the approval of meaning (stage 4) and the recording of the version (stage 5). In `pt:journey/catalog-first-behavior-change` it is stage 8, after the catalog has been updated (stage 3).

In `pt:journey/product-transfer` it is used at stage 2, "Transfer of the ontology and product knowledge". What it does there is not recorded (Open questions, 1).

## Ends when

The approved catalog is available to Customer support, Marketing and Customer onboarding & education as the product's published language (graph description; outcome of `pt:journey/meaning-approval`: "approved, versioned in the catalog and published as the product's language").

Writing the answers, the marketing material and the guides from it is not this capability: each sits in the subdomain that receives the published language.

## Exceptions

Settled by the sources:

- **The entry is not approved.** It is not published. Evidence, research findings and proposals "become policy only when a steward approves them into the catalog" (guide 3, Established; guidelines rule 2). The capability publishes "already approved entries" only (graph, mode reason).
- **Publishing is asked to add to, reword or correct the meaning.** It does none of these: "no judgement is added after approval" (graph, mode reason). A change of meaning goes through Catalog stewardship & change control first (guidelines rule 3, Established); a wrong entry is corrected by Catalog error correction (`pt:capability/catalog-error-correction`).
- **Approved meaning has changed.** The published language follows the approved catalog (`pt:journey/catalog-first-behavior-change`, stage 8, "Update of help content and positioning").
- **The published language is taken for a decision to make the catalog public.** It is not one. The curated catalog is "proprietary business intellectual capital by default, subject to rights, licensing and explicit publication decisions" (guidelines rule 15 and guide 3, Established). This capability makes the approved catalog available to three subdomains of the team.

Decided 7 December 2026 (steward survey, Product Evolution 16): a change of meaning's version is recorded at approval, before publishing, in every journey, and the change is in force from release; publishing does not put it in force.

Decided 10 December 2026 (third open register, pt3-043.3): in a product transfer this capability does nothing of its own. The published language stays published as it is; the bundle passes by Product handover, and the complete version history with its holds passes from Catalog stewardship & change control to Product succession & continuity.

Not settled; each is an open question:

- For what content, and how, a decision to publish catalog content outside the team is made; who makes it is decided (the team, by consensus, on row 130; pt3-045, pt4-063) (2).
- What happens to published language already in use when an entry is corrected or retired (4).

## Rules it depends on

No catalog policy or invariant governs this capability, and this entry adds none. It rests on these recorded statements, which it does not turn into rules:

- Product ontology guidelines, [one-page summary](../../../../guidelines/product-ontology/README.md#the-rules-on-one-page): rule 2 (the catalog is authoritative; RAG is evidence), rule 3 (update the catalog before changing business behavior), rule 5 (human stewards decide meaning) and rule 15 (the curated catalog is proprietary intellectual capital by default). All four are tagged Established. The guidelines are `status: draft`, approved in the Management Team's Standards subdomain and proposed by the Technical Team.
- [Guide 3, Knowledge authority and change control](../../../../guidelines/product-ontology/03-knowledge-authority.md): "Evidence is not policy" (Established).
- Product Team context map, design principle 1: "Every part of the team works from the same approved catalog: development builds to it, support answers from it, marketing describes the product with it."

## Used by

| Journey | Stage |
| --- | --- |
| `pt:journey/product-transfer`, Transferring a product to successors or another team | 2, Transfer of the ontology and product knowledge |
| `pt:journey/meaning-approval` | 6, Publication to support, marketing and education |
| `pt:journey/catalog-first-behavior-change`, Changing product behavior through the catalog first | 8, Update of help content and positioning |
| `pt:journey/existing-product-ontology-build`, Building the ontology of an existing product | 24, Adoption of the bundle as the team's working source |

The journey map also shows it in journeys of Go-to-Market, Customer Experience and Product Evolution (reading of the approved catalog for the product's language; correction and reissue of marketing material; interpretation of a customer's question; rewriting of help content; design of training; transfer of knowledge into the ontology and operating procedures). Only the first journey in the table has been taken through phases 5 to 8; what the others ask of the capability has not been examined (Open questions, 7).

## Specification

[`../specifications/approved-knowledge-publishing.feature`](../specifications/approved-knowledge-publishing.feature)

## Contract

[`../contracts/approved-knowledge-publishing.md`](../contracts/approved-knowledge-publishing.md) (draft). Cross-domain contracts it publishes under, all owned by Catalog stewardship & change control: [grounded answers, to Customer support](../contracts/catalog-stewardship-change-control-to-customer-support-grounded-answers.md); [accurate positioning, to Marketing](../contracts/catalog-stewardship-change-control-to-marketing-accurate-positioning.md); [approved knowledge, to Customer onboarding & education](../contracts/catalog-stewardship-change-control-to-customer-onboarding-education-approved-knowledge.md).

## Open questions

1. **What the capability does in a product transfer.** `pt:journey/product-transfer` uses it at stage 2. The graph's description names three audiences (support, marketing and customer education), all in the team that holds the catalog; a receiving team or successors are not among them. Whether stage 2 means that the published language is made available to the receivers, that it is brought up to date before the ontology passes, or that this capability does not belong in the stage, was not recorded. The ontology itself passes by Product handover (`pt:catalog/contract/product-handover`, guarantee 2). *Decided* (third open register, pt3-043.3, 10 December 2026): the capability does nothing of its own in a transfer; the published language stays published as it is, and the existing routes carry the bundle and its history. `pt.undecided.published-language-in-product-transfer` retires with no replacement, and the gap on stage 2 of `pt:journey/product-transfer` can be removed.
2. **Publication outside the team.** Guidelines rule 15 speaks of "explicit publication decisions". Who makes one, and for what content, is not recorded; the operating model lists "ontology stewardship, approval and publication boundaries" among the decisions to ratify (guidelines README, Status). The third open register (pt3-045, 10 December 2026) settled that a decision to publish part of the curated catalog is the team's consensus decision under its decision rights, and that licensing to others stays reserved outside the team; what content and how is still not recorded. *Decided (fourth open register, pt4-063, 11 December 2026):* this capability keeps no separate undecided case; its contract stops with `pt.not-ready.publication-not-decided-by-team` when no team consensus decision is recorded, and with `pt.not-permitted.catalog-licensing-reserved` for licensing (both proposed codes).
3. **Whether the version is recorded before publishing.** *Decided* (Product Evolution 16): yes, at approval, before publishing, in every journey. `pt:journey/product-transfer` still uses both capabilities in one stage with no order.
4. **Correction and retirement.** What becomes of answers, marketing material and guides already written from an entry that is later corrected or retired is the receiving subdomains' and Catalog error correction's to say; this entry states only that the published language follows the approved catalog.
5. **Who approves meaning.** *Decided* (Product Ontology 1; third open register R-44, 10 December 2026): the Catalog steward brings meaning to approval and records it; the approval is the team's, by consensus or under its decision rights. Publishing takes "approved" as given.
6. **The Support specialist has no graph edge to the capability,** although the context map carries "grounded answers" to Customer support and the journey map names the role. Reported in the run's notes.
7. **The other journeys.** Not examined, including whether the product's own AI agent reads the published language when it answers customers.
8. **The roles are candidates.** Who holds "Catalog steward" is a role question, parked in the Management domain map's open questions.
9. **Personal data.** The approved catalog is expected to hold none; nothing in the repository states that as a rule. No legal point is stated in this entry.
