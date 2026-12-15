---
id: pt:catalog/capability/help-content-currency
status: accepted
steward: pt:role/education-content-author
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [pt:capability/help-content-currency]
sources:
  - ontologies/product-team/domain-models/domain-map.md
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/product-team/domain-models/journey-map.md
  - ontologies/product-team/knowledge-graph/graph.yaml
  - pt:catalog/contract/catalog-stewardship-change-control-to-customer-onboarding-education-approved-knowledge
  - pt:catalog/contract/approved-knowledge-publishing
  - pt:catalog/contract/change-impact-tracing
  - pt:catalog/contract/user-guide-and-help-content-authoring
  - pt:catalog/policy/catalog-updated-before-behavior-changes
  - guidelines/product-ontology/README.md
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Customer Experience 11)
  - ontologies/management/domain-models/decisions-steward-survey.md (Shared Operations other 19)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Product Ontology 14)
---

# Help content currency

Keeping guides, help content and training in step with the catalog and the product as they change. Detecting content that lags a catalog change can be programmed and AI can redraft it; a person approves the update. (Graph description and mode reason; candidate capability, `props.basis: proposal`.)

This entry is written for *Changing product behavior through the catalog first* (`pt:journey/catalog-first-behavior-change`, stage 8, "Update of help content and positioning"). The capability's other journeys were read for its general shape.

## Where it sits

Customer onboarding & education subdomain, Customer Experience domain, Product Team: "the user guides, help content and training they learn the product from, written from the product ontology" (domain map; Decisions from review, "Who onboards customers and writes user guides and help content?"). (A subdomain says where the responsibility lives; it does not act.) It shares one model with the rest of Customer Experience, Customer support among them (context map, section 2, "Customer Experience | Shared kernel"), so a gap support reveals reaches it without a cross-domain message.

The graph relates it to Catalog stewardship & change control ("signals of catalog changes that content must follow") and to Customer support ("reports of gaps in help content revealed by support questions"). The first is carried by the context-map row "Catalog stewardship & change control | Customer onboarding & education | approved knowledge" ([cross-domain contract](../contracts/catalog-stewardship-change-control-to-customer-onboarding-education-approved-knowledge.md), which lets this subdomain "bring them up to date when it changes"). No context-map row carries notice of a release from Product Development (open question 3).

## Roles

- Accountable: Education content author (`pt:role/education-content-author`).
- Contributing: Support specialist (`pt:role/support-specialist`): "Reports of outdated or missing help content".
- At stage 8 of `pt:journey/catalog-first-behavior-change` the journey map also names the Product marketer, for positioning beside Approved knowledge publishing; the Product marketer has no graph edge to this capability.

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate, from the graph. Mode: AI-led and human-approved, with a deterministic secondary mode. Provider: in-house. Reason: "Detecting content that lags a catalog change can be programmed and AI can redraft it; a person approves the update."

*Proposed* reading of the two modes: finding the content that lags is the deterministic part; redrafting it and standing behind the update is the AI-led, human-approved part.

## Starts when

A *currency signal* (*Proposed* term: a fact that what customers learn from may no longer match the catalog or the product) reaches Customer onboarding & education. The sources show these signals:

- the published language has changed (cross-domain contract, Exposed, "That the published language has changed"; `pt:journey/catalog-first-behavior-change`, stage 8, beside Approved knowledge publishing; `pt:journey/help-content-update`, trigger "A catalog change");
- an impact report names help content a change of meaning reaches (`pt:catalog/contract/change-impact-tracing`, output "The impact report", to the Education content author; not a condition);
- a release changes the product (`pt:journey/help-content-update`, trigger; open question 3: no context-map row);
- support reveals a gap (`pt:journey/help-content-update`, stage 1; `pt:journey/support-request-resolution`, stage 6; graph role edge of the Support specialist);
- a catalog entry is corrected and content written from it is wrong (`pt:journey/wrong-answer-correction`, stage 3; `pt:journey/catalog-error-correction`, stage 7);
- training is evaluated and revised (`pt:journey/customer-training-programme`, stage 4), or an improvement's outcome is reviewed (`pt:journey/improvement-outcome-review`, stage 2); neither is covered in depth here.

## Ends when

Each piece of content the signal reaches has been identified, and for each either the Education content author has approved an update that brings it in step with the published language, or the update has been declined and the content stays as it was and is still recorded as lagging. Where the signal reaches no content, it ends with that finding. Outcome of `pt:journey/help-content-update`: "Guides, help content and training match the approved catalog and the product as released".

Publication of updated content and notice to Customer support sit with User guide and help content authoring (`pt:journey/help-content-update`, stage 5); this capability does not publish (open question 1).

## Exceptions

Settled by the graph, the maps or a catalog contract:

- An update that has not been approved does not stand (graph, mode reason, "a person approves the update"; candidate).
- Content is brought in step only with meaning from the approved catalog; evidence, a proposal or a draft entry is not written into it as what the product does ([cross-domain contract](../contracts/catalog-stewardship-change-control-to-customer-onboarding-education-approved-knowledge.md), Permitted interactions; guidelines rule 2, Established).
- Content is never brought ahead of the catalog: where the product's behaviour changes and the catalog does not yet say so, the content is not changed to describe the behaviour (`pt:catalog/policy/catalog-updated-before-behavior-changes`, statement 1; guidelines rule 3, Established). This capability changes no catalog entry.

- **This capability finds; authoring rewrites.** When the catalog changes ahead of behaviour, Help content currency finds the affected content and User guide and help content authoring rewrites it (steward survey, Product Ontology 14).
- **Approved in step with the catalog, published at release.** The rewritten content is approved in step with the catalog and published at release, not before (Product Ontology 14).
- **On a rollback the content reverts.** The catalog reverts only if the meaning is withdrawn (Product Ontology 14; the catalog's side sits in Catalog stewardship & change control).

Not settled; each is an open question:

- Which legal accessibility standard binds updated content, the disclosure gate, and whether customers who relied on wrong content are told (open questions 4, 6 and 7). The accessibility guidance comes from the Technical Team and covers help content and training (Decisions from review, steward survey, Customer Experience 11); updated content reaches customers as all help content does, from one source to the help centre and as in-product help (Shared Operations other 19, answered by Customer Experience).

## Rules it depends on

- Product ontology guidelines, rule 2 (Established): only approved meaning is described as what the product does. Carried by the [cross-domain contract](../contracts/catalog-stewardship-change-control-to-customer-onboarding-education-approved-knowledge.md).
- [`catalog-updated-before-behavior-changes`](../policies/catalog-updated-before-behavior-changes.md) (Product Team policy, draft): the journey this entry is written for rests on it. Its statement 2 lists what follows a catalog update (specifications, contracts, tests, code, tool metadata) and does not name help content; it is applied here only to statement 1.
- Product ontology guidelines, rule 15 (Established): the curated catalog is proprietary by default (`pt.undecided.publication-outside-the-team`).
- That a person approves each update rests on the graph's candidate mode only; no catalog rule states it.

Jurisdiction: whether updated help content must meet a digital accessibility standard (US federal law and the law of the US states involved, which are not listed; then Canada, federal and provincial) is not stated here: the RAG holds no source for it.

## Used by

- `pt:journey/catalog-first-behavior-change` (*Changing product behavior through the catalog first*), stage 8, "Update of help content and positioning", beside Approved knowledge publishing. This entry is written for it.
- Also, per the graph and not covered in depth: `pt:journey/help-content-update` (stages 1 and 2), `pt:journey/support-request-resolution` (stage 6), `pt:journey/customer-training-programme` (stage 4), `pt:journey/wrong-answer-correction` (stage 3), `pt:journey/improvement-outcome-review` (stage 2), `pt:journey/catalog-error-correction` (stage 7).

## Specification

[`../specifications/help-content-currency.feature`](../specifications/help-content-currency.feature)

## Contract

[`../contracts/help-content-currency.md`](../contracts/help-content-currency.md) (draft). Cross-domain contract it relies on: [approved knowledge](../contracts/catalog-stewardship-change-control-to-customer-onboarding-education-approved-knowledge.md) (receiving side). It writes none.

## Open questions

1. **Boundary with User guide and help content authoring** (same subdomain). Settled (Product Ontology 14): this capability finds affected content and authoring rewrites it. Still open: in `pt:journey/catalog-first-behavior-change`, stage 8, authoring is not used and the graph's mode reason says this capability's AI "can redraft"; the journey's stages and the mode reason are the graph's.
2. **Timing against the release.** Settled (Product Ontology 14): rewritten content is approved in step with the catalog and published at release; on a rollback the content reverts.
3. **Notice of a release.** No context-map row carries notice of what a release changes from Product Development to Customer onboarding & education (also open for User guide and help content authoring, its open question 3).
4. **Accessibility** of updated content. Partly settled (steward survey, Customer Experience 11): the Technical Team's accessibility practice guidance covers help content and training and reaches Customer onboarding & education on a new context-map row, so stage 4 of `pt:journey/help-content-update` has no capability gap. Still open: the binding legal rules, not in the RAG.
5. **How updated content reaches customers.** Settled (Shared Operations other 19, answered by Customer Experience): from one source to the help centre and as in-product help. Still open: no context-map row from Customer onboarding & education to Customers.
6. **Disclosure gate**: whether help content passes Governance's disclosure gate (open in `mgmt:catalog/policy/disclosure-gate-for-what-leaves-the-company`). Needs agreement from `mgmt-strategy-governance`.
7. **Customers who relied on wrong content**: whether and how they are told (gap on stage 7 of `pt:journey/catalog-error-correction`).
8. **Signal from a support gap that the catalog does not cover**: where a gap support reveals needs meaning the catalog lacks, no row runs back to Catalog stewardship & change control (cross-domain contract, open question 2).
9. **Positioning**: stage 8 also updates positioning (Product marketer); this entry covers help content only.
10. **Personal data**: whether content may show customer data or a person; assumed not, as a proposal.
