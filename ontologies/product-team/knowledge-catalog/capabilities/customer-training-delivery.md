---
id: pt:catalog/capability/customer-training-delivery
status: accepted
steward: pt:role/education-content-author
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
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
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Customer Experience 1)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Customer Experience 2)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Customer Experience 11)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (pt-108)
  - ontologies/management/domain-models/reviews/open-register/register-product-team.md (pt-079)
---

# Customer training delivery

Designing and delivering the training customers learn the product from. Live training is led by a person who adapts to the customer; AI can draft the course material for approval. (Graph description and mode reason; candidate capability, `props.basis: map`.)

This entry is written for *Expanding an existing customer account* (`pt:journey/account-expansion`, stage 6, "Additional training"). Its home journey, *Designing and delivering customer training* (`pt:journey/customer-training-programme`), and its other journeys were read for its general shape.

## Where it sits

Customer onboarding & education subdomain, Customer Experience domain, Product Team: "the user guides, help content and training they learn the product from, written from the product ontology" (domain map; Decisions from review, "Who onboards customers and writes user guides and help content?"). (A subdomain says where the responsibility lives; it does not act.) It shares one model of customer, account, request and feedback with the rest of Customer Experience (context map, section 2, "Customer Experience | Shared kernel").

Training is written from the approved catalog over the row "Catalog stewardship & change control | Customer onboarding & education | approved knowledge | Guides, help content and training are written from the approved catalog" (context map, section 1; [cross-domain contract](../contracts/catalog-stewardship-change-control-to-customer-onboarding-education-approved-knowledge.md), receiving side). No context-map row runs from this subdomain to Customers (open question 3).

## Roles

- Accountable: Education content author (`pt:role/education-content-author`).
- Contributing: Onboarding specialist (`pt:role/onboarding-specialist`): "Delivery of training to newly onboarded customers".
- At stage 6 of `pt:journey/account-expansion` the journey map names the Onboarding specialist and the Education content author. At stage 3 of `pt:journey/at-risk-account-recovery` it also names the Customer success partner and the Support specialist, with no graph edge to this capability.

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate, from the graph. Mode: AI-assisted, with AI-led and human-approved as a secondary mode. Provider: in-house. Reason: "Live training is led by a person who adapts to the customer; AI can draft the course material for approval."

## Starts when

A training need is stated (*Proposed* term: the training need: what the training is for, which customers' users, and on what occasion). The sources show these occasions (`pt:journey/customer-training-programme`, trigger: "A training need appears from onboarding, account reviews, support patterns or a product change"):

- an expanded account calls for training on what it now uses, once the customer has accepted any setup the expansion needed (`pt:journey/account-expansion`, stage 6; Decisions from review, steward survey, Customer Experience 2);
- a new customer's users are first trained, once the customer has accepted its setup (`pt:journey/customer-onboarding`, stage 7); onboarding ends when this first training has been given (Customer Experience 1);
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
- **Training on a setup follows the customer's acceptance of it**, for a new customer and for an expansion alike (Customer Experience 1 and 2).
- **Accessibility guidance for training** comes from the Technical Team's accessibility practice guidance, which covers training and reaches Customer onboarding & education by a new context-map row in both teams' maps; no separate Product Team capability is needed (Customer Experience 11).
- **The accessibility check of training is made at the approval of the course material, before launch readiness.** Training is not released to customers until the check has passed with the Technical Team's guidance; the point, the guidance row and the code `pt.not-ready.help-content-accessibility-not-checked` are the same as for help content, the code widened in meaning to training material (open register, pt-108).

Not settled; each is an open question:

- Which standard binds the accessibility of training in law (open question 1).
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

- `pt:journey/account-expansion` (*Expanding an existing customer account*), stage 6, "Additional training". This entry is written for it.
- Also, per the graph and not covered in depth: `pt:journey/customer-training-programme` (stages 1 to 3), `pt:journey/customer-onboarding` (stage 7), `pt:journey/at-risk-account-recovery` (stage 3), `pt:journey/release-education-readiness` (stage 2).

## Specification

[`../specifications/customer-training-delivery.feature`](../specifications/customer-training-delivery.feature)

## Contract

[`../contracts/customer-training-delivery.md`](../contracts/customer-training-delivery.md) (draft). Cross-domain contract it relies on: [approved knowledge](../contracts/catalog-stewardship-change-control-to-customer-onboarding-education-approved-knowledge.md) (receiving side).

## Open questions

1. **Accessibility of training.** Settled as to when (open register, pt-108): the check is made at the approval of the course material, before launch readiness, with the Technical Team's guidance (Customer Experience 11). Still open: which accessibility standard binds customer training in law (US federal and state first, then Canada), not in the RAG (evidence question, E).
2. **Record of who was trained.** Whether the customer's users who attend are recorded, where, and for how long; that record would be personal data.
3. **How training reaches customers.** No context-map row from Customer onboarding & education to Customers; the customer rows run to Sales & customer contracts, Customer support and Customer success & accounts only.
4. **Publication outside the team and the disclosure gate.** Where course material handed to customers becomes publishing catalog content (guidelines rule 15), and whether it passes Governance's disclosure gate. Needs agreement from `mgmt-strategy-governance` on the gate.
5. **Training and the agreed terms.** Whether training must be covered by the customer's plan or contract, and what follows a request beyond it.
6. **Boundary with Help content currency.** Whether training is brought in step with the catalog by this capability's approval or by Help content currency's (`pt:catalog/contract/help-content-currency`, open question 9).
7. **Order with setup.** Settled (Customer Experience 2; open register, pt-079): training follows acceptance in an expansion as for a new customer; in `pt:journey/account-expansion` setup is stage 4, the change of the subscription stage 5 and training stage 6.
8. **Request from launch coordination.** Settled (open register 3, pt3-046 code 71): the row "Marketing → Customer onboarding & education" (Go-to-Market 10) carries a launch request and the confirmation back; `pt.undecided.launch-readiness-handover-not-agreed` is retired.
