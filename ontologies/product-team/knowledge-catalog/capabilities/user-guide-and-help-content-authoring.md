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
---

# User guide and help content authoring

Writing and maintaining user guides and help content from the product's approved catalog. Each piece is approved by the accountable role before it is published, because customers rely on it. (Graph description and mode reason; candidate capability, `props.basis: map`.)

This entry is written for *Launching a product or major release to market* (`pt:journey/product-launch`, stage 4, "Readiness check across sales, support and education"). The capability's other journeys were read for its general shape.

## Where it sits

Customer onboarding & education subdomain, Customer Experience domain, Product Team: "the user guides, help content and training they learn the product from, written from the product ontology" (domain map; Decisions from review, "Who onboards customers and writes user guides and help content?"). (A subdomain says where the responsibility lives; it does not act.) It shares one model of customer, account, request and feedback with the rest of Customer Experience, Customer support among them (context map, section 2, "Customer Experience | Shared kernel").

It writes from the approved catalog over the row "Catalog stewardship & change control | Customer onboarding & education | approved knowledge" (context map, section 1; [cross-domain contract](../contracts/catalog-stewardship-change-control-to-customer-onboarding-education-approved-knowledge.md), published language). No context-map row carries anything between this subdomain and Marketing (launch coordination), DevOps (release notice) or Customers (the published content) (open questions 2 to 4).

## Roles

Candidates from the graph; none is agreed.

- Accountable: Education content author (`pt:role/education-content-author`).
- Contributing: Support specialist (`pt:role/support-specialist`): "Gaps in help content revealed by support questions".
- At stage 4 of `pt:journey/product-launch` the journey map also names the Product marketer and the Account executive (for the readiness check as a whole, in Product launch coordination) and the Support specialist. The Catalog steward is named beside this capability at stage 3 of `pt:journey/help-content-update` (Approved knowledge publishing), with no graph edge to it.

## How it is done

Candidate, from the graph. Mode: AI-led and human-approved. Provider: in-house. Reason: "AI can write guides from the approved catalog; a person approves each before publication because customers rely on it."

## Starts when

A need for a guide or a piece of help content is stated (*Proposed* term: the help content need: what the content is for, what product change or gap it answers, and for which customers). The sources show these occasions:

- a new product or major release is to be launched, and the readiness check covers education (`pt:journey/product-launch`, stage 4; `pt:journey/release-education-readiness`, stage 2, triggered when launch coordination asks Customer Experience to prepare);
- a catalog change, a release or a gap support revealed affects what customers learn from (`pt:journey/help-content-update`, stages 3 and 5);
- a catalog entry is corrected and help content written from it is wrong (`pt:journey/wrong-answer-correction`, stage 3);
- a new customer's users are first trained (`pt:journey/customer-onboarding`, stage 7).

## Ends when

The Education content author has approved the content and it can be published, and Customer support has been told what it now says (`pt:journey/help-content-update`, stage 5, "Publication and notice to support"); or the content is declined at the check and does not stand. For a launch, the state of the content for the release can be stated to the readiness check (`pt:journey/product-launch`, stage 4); how that reaches Product launch coordination is open (open question 2).

## Exceptions

Settled by the graph, the maps or a catalog contract:

- Content that has not been approved is not published (graph, mode reason; candidate).
- Content describes the product only with meaning from the approved catalog; evidence, a proposal or a draft entry is not described as what the product does ([cross-domain contract](../contracts/catalog-stewardship-change-control-to-customer-onboarding-education-approved-knowledge.md), Permitted interactions; guidelines rule 2, Established).
- A meaning the content needs that is not in the catalog is not written into the content; it is not this capability's to add (same contract: Customer onboarding & education may not "change the meaning of an entry").

Not settled; each is an open question:

- Who checks the accessibility of help content before publication (gap at stage 4 of `pt:journey/help-content-update`) (open question 1).
- How the readiness of the content reaches Product launch coordination, and what "ready" means for a launch (open question 2).
- How content reaches customers, and whether that is a decision to publish catalog content outside the team (open questions 4 and 5).
- Whether help content passes Governance's disclosure gate (open question 6).

## Rules it depends on

- Product ontology guidelines, rule 2 (Established): only approved meaning is described as what the product does. Carried by the [cross-domain contract](../contracts/catalog-stewardship-change-control-to-customer-onboarding-education-approved-knowledge.md); no catalog policy states it for this capability.
- Product ontology guidelines, rule 15 (Established): the curated catalog is proprietary by default. Where help content stops describing the product and starts publishing catalog content is open (`pt.undecided.publication-outside-the-team`).
- [`disclosure-gate-for-what-leaves-the-company`](../../../management/knowledge-catalog/policies/disclosure-gate-for-what-leaves-the-company.md) (Management Team policy, draft). Whether it reaches a Product Team's own messages to its customers is open in that policy; this entry does not apply it.
- That a person approves each piece before publication rests on the graph's candidate mode only; no catalog rule states it.

Jurisdiction: help content reaches customers, and whether it must meet a digital accessibility standard (US federal law and the law of the US states involved, which are not listed; then Canada, federal and provincial) is not stated here: the RAG holds no source for it.

## Used by

- `pt:journey/product-launch` (*Launching a product or major release to market*), stage 4, "Readiness check across sales, support and education", beside Product launch coordination and Release planning and rollback. This entry is written for it.
- Also, per the graphs and not covered in depth: `pt:journey/release-education-readiness` (stage 2), `pt:journey/help-content-update` (stages 3 and 5), `pt:journey/wrong-answer-correction` (stage 3), `pt:journey/customer-onboarding` (stage 7).

## Specification

[`../specifications/user-guide-and-help-content-authoring.feature`](../specifications/user-guide-and-help-content-authoring.feature)

## Contract

[`../contracts/user-guide-and-help-content-authoring.md`](../contracts/user-guide-and-help-content-authoring.md) (draft). Cross-domain contract it relies on: [approved knowledge](../contracts/catalog-stewardship-change-control-to-customer-onboarding-education-approved-knowledge.md) (receiving side; its note that no capability contract existed on this side is answered for this capability).

## Open questions

1. **Accessibility of help content.** No capability covers it (gap at stage 4 of `pt:journey/help-content-update`; Accessibility design covers the product interface). Which accessibility standard binds help content (US federal and state first, then Canada) is not in the RAG.
2. **Launch readiness.** What counts as the content being ready for a launch, and how its state reaches Product launch coordination (Marketing): no context-map row carries a request or a readiness answer between Marketing and Customer onboarding & education. Needs agreement from `pt-go-to-market`.
3. **Notice of what a release changes.** Release planning and rollback tells Customer support (its guarantee 5) with no context-map row from DevOps; whether the notice also reaches this subdomain, and how, is not recorded.
4. **How content reaches customers.** The context map has no row from Customer onboarding & education to Customers; the only customer rows run to Sales & customer contracts, Customer support and Customer success & accounts, through an anti-corruption layer.
5. **Publication outside the team.** Where describing the product in help content ends and publishing catalog content outside the team begins (guidelines rule 15; `pt.undecided.publication-outside-the-team`).
6. **Disclosure gate.** Whether help content passes Governance's disclosure gate (open in `mgmt:catalog/policy/disclosure-gate-for-what-leaves-the-company`). Needs agreement from `mgmt-strategy-governance`.
7. **Boundary with Help content currency** (`pt:capability/help-content-currency`, same subdomain): which capability decides that existing content must change, and which rewrites it. Both are used at stage 3 of `pt:journey/wrong-answer-correction`. Neither has a recorded rule.
8. **Content already published from a corrected or retired entry** (cross-domain contract, open question 1): what becomes of it, and how customers who relied on it are told.
9. **Personal data.** Whether content may show customer data or a person (for example in an example or an illustration); assumed not, as a proposal.
