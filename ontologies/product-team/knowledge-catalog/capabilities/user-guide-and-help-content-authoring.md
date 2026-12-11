---
id: pt:catalog/capability/user-guide-and-help-content-authoring
status: draft
steward: TBD
version: 0.1.0
graph_nodes: [pt:capability/user-guide-and-help-content-authoring]
sources:
  - ontologies/product-team/domain-models/domain-map.md
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/product-team/domain-models/journey-map.md
  - ontologies/product-team/knowledge-graph/graph.yaml
  - pt:catalog/contract/catalog-stewardship-change-control-to-customer-onboarding-education-approved-knowledge
  - pt:catalog/contract/approved-knowledge-publishing
  - pt:catalog/contract/release-planning-and-rollback
  - pt:catalog/contract/change-impact-tracing
  - mgmt:catalog/policy/disclosure-gate-for-what-leaves-the-company
  - guidelines/product-ontology/README.md
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Customer Experience 10)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Customer Experience 11)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Go-to-Market 11)
  - ontologies/management/domain-models/decisions-steward-survey.md (Shared Operations other 19)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Go-to-Market 10)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Product Ontology 14)
---

# User guide and help content authoring

Writing and maintaining user guides and help content from the product's approved catalog. Each piece is approved by the accountable role before it is published, because customers rely on it. (Graph description and mode reason; candidate capability, `props.basis: map`.)

This entry is written for *Launching a product or major release to market* (`pt:journey/product-launch`, stage 4, "Readiness check across sales, support and education"). The capability's other journeys were read for its general shape. A product launch reaches education readiness only through *Preparing customers and support for a release* (`pt:journey/release-education-readiness`), whose result the launch stage calls; the launch does not use this capability directly (Decisions from review, steward survey, Customer Experience 10).

## Where it sits

Customer onboarding & education subdomain, Customer Experience domain, Product Team: "the user guides, help content and training they learn the product from, written from the product ontology" (domain map; Decisions from review, "Who onboards customers and writes user guides and help content?"). (A subdomain says where the responsibility lives; it does not act.) It shares one model of customer, account, request and feedback with the rest of Customer Experience, Customer support among them (context map, section 2, "Customer Experience | Shared kernel").

It writes from the approved catalog over the row "Catalog stewardship & change control | Customer onboarding & education | approved knowledge" (context map, section 1; [cross-domain contract](../contracts/catalog-stewardship-change-control-to-customer-onboarding-education-approved-knowledge.md), published language). The row "Marketing → Customer onboarding & education" (Go-to-Market 10) carries a launch readiness request and the confirmation back. No context-map row carries anything between this subdomain and DevOps (release notice) or Customers (the published content) (open questions 3 and 4).

## Roles

Candidates from the graph; none is agreed.

- Accountable: Education content author (`pt:role/education-content-author`).
- Contributing: Support specialist (`pt:role/support-specialist`): "Gaps in help content revealed by support questions".
- At stage 4 of `pt:journey/product-launch` the journey map also names the Product marketer and the Account executive (for the readiness check as a whole, in Product launch coordination) and the Support specialist. The Catalog steward is named beside this capability at stage 3 of `pt:journey/help-content-update` (Approved knowledge publishing), with no graph edge to it.

## How it is done

Candidate, from the graph. Mode: AI-led and human-approved. Provider: in-house. Reason: "AI can write guides from the approved catalog; a person approves each before publication because customers rely on it."

## Starts when

A need for a guide or a piece of help content is stated (*Proposed* term: the help content need: what the content is for, what product change or gap it answers, and for which customers). The sources show these occasions:

- a new product or major release is to be launched, and launch coordination asks Customer Experience to prepare (`pt:journey/release-education-readiness`, stage 2); the launch's readiness check at stage 4 of `pt:journey/product-launch` calls that journey's result (Customer Experience 10);
- a catalog change, a release or a gap support revealed affects what customers learn from (`pt:journey/help-content-update`, stages 3 and 5);
- a catalog entry is corrected and help content written from it is wrong (`pt:journey/wrong-answer-correction`, stage 3);
- a new customer's users are first trained (`pt:journey/customer-onboarding`, stage 7).

## Ends when

The Education content author has approved the content, its accessibility has been checked, it has been published from one source to the support desk's help centre and as in-product help, and Customer support has been told what it now says (`pt:journey/help-content-update`, stage 5, "Publication and notice to support"); or the content is declined at the check and does not stand. For a launch, the state of the content for the release is part of the result of *Preparing customers and support for a release*, which the launch's readiness check calls (Customer Experience 10); the context-map row for it is still open (open question 2).

## Exceptions

Settled by the graph, the maps or a catalog contract:

- Content that has not been approved is not published (graph, mode reason; candidate).
- Content describes the product only with meaning from the approved catalog; evidence, a proposal or a draft entry is not described as what the product does ([cross-domain contract](../contracts/catalog-stewardship-change-control-to-customer-onboarding-education-approved-knowledge.md), Permitted interactions; guidelines rule 2, Established).
- A meaning the content needs that is not in the catalog is not written into the content; it is not this capability's to add (same contract: Customer onboarding & education may not "change the meaning of an entry").
- **One source, two channels.** Approved help content is written once here from the approved catalog and published from that one source to both the support desk's help centre and in-product help. This is the default for every Product Team, which may add further channels for its product (Decisions from review, steward survey, Shared Operations other 19, answered by Customer Experience; the same answer is recorded in the Technical and Business Support tables).
- **Accessibility is checked here, when content is approved,** using Product design & UX's Accessibility design and the Technical Team's accessibility practice guidance, which covers help content and training and reaches Customer onboarding & education by a new context-map row in both teams' maps (Customer Experience 11; Go-to-Market 11).
- **A launch does not call this capability directly**: it reaches it through release education readiness (Customer Experience 10). Education confirms its own readiness explicitly, as each area does (Go-to-Market 10).
- **Content found lagging is rewritten here.** When the catalog changes ahead of behaviour, Help content currency finds the affected content and this capability rewrites it, approved in step with the catalog and published at release; on a rollback the content reverts (Product Ontology 14).

Not settled; each is an open question:

- What "ready" means for help content beyond "help content published" (support's minimum list, open register 3, P-51). The row that carries the readiness result is settled: "Marketing → Customer onboarding & education" (Go-to-Market 10; open register 3, pt3-046 code 71).
- Whether publication through the help centre and in-product help is a decision to publish catalog content outside the team (open question 5).
- Whether help content passes Governance's disclosure gate (open question 6).

## Rules it depends on

- Product ontology guidelines, rule 2 (Established): only approved meaning is described as what the product does. Carried by the [cross-domain contract](../contracts/catalog-stewardship-change-control-to-customer-onboarding-education-approved-knowledge.md); no catalog policy states it for this capability.
- Product ontology guidelines, rule 15 (Established): the curated catalog is proprietary by default. Where help content stops describing the product and starts publishing catalog content is open (`pt.undecided.publication-outside-the-team`).
- [`disclosure-gate-for-what-leaves-the-company`](../../../management/knowledge-catalog/policies/disclosure-gate-for-what-leaves-the-company.md) (Management Team policy, draft). Whether it reaches a Product Team's own messages to its customers is open in that policy; this entry does not apply it.
- That a person approves each piece before publication rests on the graph's candidate mode only; no catalog rule states it.

Jurisdiction: help content reaches customers, and whether it must meet a digital accessibility standard (US federal law and the law of the US states involved, which are not listed; then Canada, federal and provincial) is not stated here: the RAG holds no source for it.

## Used by

- `pt:journey/product-launch` (*Launching a product or major release to market*), stage 4, "Readiness check across sales, support and education", beside Product launch coordination and Release planning and rollback. This entry is written for it. By the steward survey (Customer Experience 10) the launch should reach this capability only through `pt:journey/release-education-readiness`; the graph's direct use at stage 4 is to be removed.
- Also, per the graphs and not covered in depth: `pt:journey/release-education-readiness` (stage 2), `pt:journey/help-content-update` (stages 3 and 5), `pt:journey/wrong-answer-correction` (stage 3), `pt:journey/customer-onboarding` (stage 7).

## Specification

[`../specifications/user-guide-and-help-content-authoring.feature`](../specifications/user-guide-and-help-content-authoring.feature)

## Contract

[`../contracts/user-guide-and-help-content-authoring.md`](../contracts/user-guide-and-help-content-authoring.md) (draft). Cross-domain contract it relies on: [approved knowledge](../contracts/catalog-stewardship-change-control-to-customer-onboarding-education-approved-knowledge.md) (receiving side; its note that no capability contract existed on this side is answered for this capability).

## Open questions

1. **Accessibility of help content.** Settled where and with what (steward survey, Customer Experience 11 and Go-to-Market 11): checked here when content is approved, using Product design & UX's Accessibility design and the Technical Team's accessibility practice guidance. Still open: which accessibility standard binds help content in law (US federal and state first, then Canada), not in the RAG.
2. **Launch readiness.** Partly settled (Customer Experience 10): the launch reaches education readiness only through release education readiness, whose result the launch stage calls. The row is settled: "Marketing → Customer onboarding & education" (Go-to-Market 10; open register 3, pt3-046 code 71). Support's minimum list includes "help content published" (P-51, draft). Still open: what counts as the content being ready beyond that.
3. **Notice of what a release changes.** Release planning and rollback tells Customer support (its guarantee 5) with no context-map row from DevOps; whether the notice also reaches this subdomain, and how, is not recorded.
4. **How content reaches customers.** Settled (steward survey, Shared Operations other 19, answered by Customer Experience): from one source to the support desk's help centre and as in-product help; a team may add channels. Still open: the context map has no row from Customer onboarding & education to Customers.
5. **Publication outside the team.** Where describing the product in help content ends and publishing catalog content outside the team begins (guidelines rule 15; `pt.undecided.publication-outside-the-team`).
6. **Disclosure gate.** Whether help content passes Governance's disclosure gate (open in `mgmt:catalog/policy/disclosure-gate-for-what-leaves-the-company`). Needs agreement from `mgmt-strategy-governance`.
7. **Boundary with Help content currency** (`pt:capability/help-content-currency`, same subdomain): which capability decides that existing content must change, and which rewrites it. Both are used at stage 3 of `pt:journey/wrong-answer-correction`. Neither has a recorded rule.
8. **Content already published from a corrected or retired entry** (cross-domain contract, open question 1): what becomes of it, and how customers who relied on it are told.
9. **Personal data.** Whether content may show customer data or a person (for example in an example or an illustration); assumed not, as a proposal.
