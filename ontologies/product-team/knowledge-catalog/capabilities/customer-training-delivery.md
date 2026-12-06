---
id: pt:catalog/capability/customer-training-delivery
status: draft
steward: TBD
version: 0.1.0
graph_nodes: [pt:capability/customer-training-delivery]
sources:
  - ontologies/product-team/domain-models/domain-map.md
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/product-team/domain-models/journey-map.md
  - ontologies/product-team/knowledge-graph/graph.yaml
  - pt:catalog/contract/catalog-stewardship-change-control-to-customer-onboarding-education-approved-knowledge
  - pt:catalog/contract/approved-knowledge-publishing
  - pt:catalog/contract/user-guide-and-help-content-authoring
  - pt:catalog/contract/help-content-currency
  - pt:catalog/contract/customer-onboarding
  - mgmt:catalog/policy/disclosure-gate-for-what-leaves-the-company
  - guidelines/product-ontology/README.md
---

# Customer training delivery

Designing and delivering the training customers learn the product from. Live training is led by a person who adapts to the customer; AI can draft the course material for approval. (Graph description and mode reason; candidate capability, `props.basis: map`.)

This entry is written for *Expanding an existing customer account* (`pt:journey/account-expansion`, stage 5, "Additional setup and training"). Its home journey, *Designing and delivering customer training* (`pt:journey/customer-training-programme`), and its other journeys were read for its general shape.

## Where it sits

Customer onboarding & education subdomain, Customer Experience domain, Product Team: "the user guides, help content and training they learn the product from, written from the product ontology" (domain map; Decisions from review, "Who onboards customers and writes user guides and help content?"). (A subdomain says where the responsibility lives; it does not act.) It shares one model of customer, account, request and feedback with the rest of Customer Experience (context map, section 2, "Customer Experience | Shared kernel").

Training is written from the approved catalog over the row "Catalog stewardship & change control | Customer onboarding & education | approved knowledge | Guides, help content and training are written from the approved catalog" (context map, section 1; [cross-domain contract](../contracts/catalog-stewardship-change-control-to-customer-onboarding-education-approved-knowledge.md), receiving side). No context-map row runs from this subdomain to Customers (open question 3).

## Roles

Candidates from the graph; none is agreed.

- Accountable: Education content author (`pt:role/education-content-author`).
- Contributing: Onboarding specialist (`pt:role/onboarding-specialist`): "Delivery of training to newly onboarded customers".
- At stage 5 of `pt:journey/account-expansion` the journey map names the Onboarding specialist and the Education content author. At stage 3 of `pt:journey/at-risk-account-recovery` it also names the Customer success partner and the Support specialist, with no graph edge to this capability.

## How it is done

Candidate, from the graph. Mode: AI-assisted, with AI-led and human-approved as a secondary mode. Provider: in-house. Reason: "Live training is led by a person who adapts to the customer; AI can draft the course material for approval."

## Starts when

A training need is stated (*Proposed* term: the training need: what the training is for, which customers' users, and on what occasion). The sources show these occasions (`pt:journey/customer-training-programme`, trigger: "A training need appears from onboarding, account reviews, support patterns or a product change"):

- an expanded account calls for training on what it now uses (`pt:journey/account-expansion`, stage 5);
- a new customer's users are first trained (`pt:journey/customer-onboarding`, stage 7);
- an at-risk account is to be recovered (`pt:journey/at-risk-account-recovery`, stage 3);
- a launch or major release is to reach customers (`pt:journey/release-education-readiness`, stage 2);
- support patterns show a need (`pt:journey/customer-training-programme`, stage 1).

## Ends when

The training has been delivered to the customer's users from course material the Education content author approved (`pt:journey/customer-training-programme`, stage 3, "Delivery to customers"); or the course material is declined and does not stand. Evaluation and revision of the training follow in Help content currency (same journey, stage 4); no capability measures training effectiveness (gap at that stage).

## Exceptions

Settled by the graph, the maps or a catalog contract:

- Course material that the Education content author has not approved is not used to train customers (graph, mode reason; candidate).
- Training describes the product only with meaning from the approved catalog; evidence, a proposal or a draft entry is not taught as what the product does ([cross-domain contract](../contracts/catalog-stewardship-change-control-to-customer-onboarding-education-approved-knowledge.md), Permitted interactions; guidelines rule 2, Established).
- Live training is led by a person, the Education content author or the Onboarding specialist (graph, mode reason and contributing role).

Not settled; each is an open question:

- Who checks the accessibility of training, and against what (open question 1).
- Whether a record is kept of which of the customer's users were trained, and where (open question 2).
- How training reaches customers, and whether course material handed to customers is publishing catalog content outside the team (open questions 3 and 4).
- Whether training is something the customer's agreed terms must cover (open question 5).

## Rules it depends on

- Product ontology guidelines, rule 2 (Established): only approved meaning is described as what the product does. Carried by the [cross-domain contract](../contracts/catalog-stewardship-change-control-to-customer-onboarding-education-approved-knowledge.md); no catalog policy states it for this capability.
- Product ontology guidelines, rule 15 (Established): the curated catalog is proprietary by default. Where course material stops describing the product and starts publishing catalog content is open (`pt.undecided.publication-outside-the-team`).
- [`disclosure-gate-for-what-leaves-the-company`](../../../management/knowledge-catalog/policies/disclosure-gate-for-what-leaves-the-company.md) (Management Team policy, draft). Whether it reaches a Product Team's own training for its customers is open in that policy; this entry does not apply it.
- That a person approves AI-drafted course material and leads live training rests on the graph's candidate mode only; no catalog rule states it.

Jurisdiction: training reaches customers' users, and whether it must meet a digital accessibility standard (US federal law and the law of the US states involved, which are not listed; then Canada, federal and provincial) is not stated here: the RAG holds no source for it.

## Used by

- `pt:journey/account-expansion` (*Expanding an existing customer account*), stage 5, "Additional setup and training", beside Customer onboarding. This entry is written for it.
- Also, per the graph and not covered in depth: `pt:journey/customer-training-programme` (stages 1 to 3), `pt:journey/customer-onboarding` (stage 7), `pt:journey/at-risk-account-recovery` (stage 3), `pt:journey/release-education-readiness` (stage 2).

## Specification

[`../specifications/customer-training-delivery.feature`](../specifications/customer-training-delivery.feature)

## Contract

[`../contracts/customer-training-delivery.md`](../contracts/customer-training-delivery.md) (draft). Cross-domain contract it relies on: [approved knowledge](../contracts/catalog-stewardship-change-control-to-customer-onboarding-education-approved-knowledge.md) (receiving side).

## Open questions

1. **Accessibility of training.** No capability covers it; which accessibility standard binds customer training (US federal and state first, then Canada) is not in the RAG.
2. **Record of who was trained.** Whether the customer's users who attend are recorded, where, and for how long; that record would be personal data.
3. **How training reaches customers.** No context-map row from Customer onboarding & education to Customers; the customer rows run to Sales & customer contracts, Customer support and Customer success & accounts only.
4. **Publication outside the team and the disclosure gate.** Where course material handed to customers becomes publishing catalog content (guidelines rule 15), and whether it passes Governance's disclosure gate. Needs agreement from `mgmt-strategy-governance` on the gate.
5. **Training and the agreed terms.** Whether training must be covered by the customer's plan or contract, and what follows a request beyond it.
6. **Boundary with Help content currency.** Whether training is brought in step with the catalog by this capability's approval or by Help content currency's (`pt:catalog/contract/help-content-currency`, open question 9).
7. **Order with setup.** In `pt:journey/customer-onboarding` training (stage 7) follows acceptance (stage 6); in `pt:journey/account-expansion` both are at stage 5 with no order.
8. **Request from launch coordination.** No context-map row carries a request from Marketing (`pt:journey/release-education-readiness`, stage 2); same point as `pt.undecided.launch-readiness-handover-not-agreed`.
