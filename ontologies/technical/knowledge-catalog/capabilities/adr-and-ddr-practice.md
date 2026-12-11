---
id: tech:catalog/capability/adr-and-ddr-practice
status: draft
steward: TBD
version: 0.1.0
graph_nodes: [tech:capability/adr-and-ddr-practice]
sources:
  - ontologies/technical/knowledge-graph/graph.yaml (candidate capability, its mode, mode reason, roles and relation to tech:subdomain/architecture-decision-practice-adrs; tech:capability/adr-method-and-templates; none agreed)
  - ontologies/technical/domain-models/domain-map.md (Knowledge Engineering, Specification & contract methods; Architecture & Standards, Architecture decision practice (ADRs))
  - ontologies/technical/domain-models/context-map.md (design principles 1 and 2; section 2, "Knowledge Engineering → Product Teams, Open host service"; section 4, Product Teams row "Specification & contract methods | specification & contract templates | Out to the team")
  - ontologies/product-team/domain-models/context-map.md (Technical Team row "Catalog stewardship & change control | specification & contract templates | Into the Product Team")
  - ontologies/product-team/domain-models/journey-map.md (Building the ontology of an existing product, stage 13 and its gap)
  - ontologies/technical/domain-models/journey-map.md (Releasing specification and contract methods, stage 3 and its gap; Recording an architecture decision, stages 1 and 2 and their gaps)
  - "guidelines/product-ontology/03-knowledge-authority.md (Decision records: ADRs Established, DDRs Proposed; Decisions while modelling, Proposed)"
  - guidelines/product-ontology/08-how-to-build.md (step 16, items 2 and 3)
  - guidelines/product-ontology/README.md (rules 10 and 12; Status)
  - mgmt:rag/organizational-operating-model
  - tech:catalog/policy/product-teams-stay-accountable-for-their-ontologies
  - tech:catalog/contract/specification-contract-methods-to-catalog-stewardship-change-control-specification-contract-templates
  - ontologies/technical/domain-models/decisions-steward-survey.md (Knowledge Engineering 10)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (tech-057)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (tech-058)
---

# DDR practice

Maintains the practice for recording domain decisions (DDRs) alongside specifications; ADR practice sits in Architecture decision practice (ADRs). (Relabelled from "ADR and DDR practice", id unchanged: `FINAL-SET.md` tech-058. The graph description earlier read "Maintains the practice for recording architecture and domain decisions alongside specifications".)

## Where it sits

Subdomain **Specification & contract methods**, in the Technical Team's **Knowledge Engineering** domain: "User stories into capabilities, Gherkin acceptance criteria, capability and cross-domain contracts, ADR and DDR practice" (Technical domain map). The subdomain says where the responsibility sits; it does not act.

The practice reaches Product Teams with the specification and contract templates, on the row "Specification & contract methods | specification & contract templates | Out to the team" (Technical context map, section 4), received in the Product Team's **Catalog stewardship & change control**. The coupling is an **open host service** (section 2).

The graph relates the capability to **Architecture decision practice (ADRs)**, in Architecture & Standards ("the architecture decision record practice"), whose responsibility is "How architecture decisions are recorded and linked to the business decisions they implement" (Technical domain map). That subdomain holds *ADR method and templates* (`tech:capability/adr-method-and-templates`), "Defining how architecture decisions are recorded, with the templates and guidance teams use to record them". The overlap the journeys flagged is settled: **ADR practice sits in Architecture decision practice (ADRs) and DDR practice in Specification & contract methods, with an agreed link between them** (decided 7 December 2026, Technical survey decisions, Knowledge Engineering 10). This capability therefore keeps the DDR practice and its link to ADR practice; the ADR method and templates are Architecture decision practice's. No context-map row carries the agreed link yet (open question 1).

## Roles

Candidates from the graph; none is agreed.

- **Accountable:** Specification practice coach (`tech:role/specification-practice-coach`).
- **Contributing:** Ontology methodologist (`tech:role/ontology-methodologist`): "Domain decision records within the ontology lifecycle".
- Named at stage 13 of `pt:journey/existing-product-ontology-build`, as users in their own team: the Catalog steward, the Domain modeler and the Product engineer (Product Team).

## How it is done

Candidate, from the graph: mode **AI-led, human-approved**; provider **in-house**. Reason given there: "The decision-record practice is largely template and convention that AI can maintain; a role holder approves changes to it." An AI agent drafts; a person holding the Specification practice coach role approves or declines before anything is offered.

## Starts when

- In `pt:journey/existing-product-ontology-build` (stage 13, "Classification of rules, decision records and state models"): a Product Team records the decisions found in its existing product, and takes up the practice to do so.
- In `tech:journey/specification-method-release` (stage 3, "Alignment of DDR practice with ADR practice") and `tech:journey/architecture-decision-recording` (stage 1, "Supply of the ADR method and templates").

## Ends when

*Proposed* boundary, drawn from the candidate journeys and not from a decision: the Specification practice coach has approved or declined a drafted practice, and an approved one is available to Product Teams with the specification and contract templates. Recording a product's decisions is not this capability: it sits with the Product Team (Model decision record, in Domain modeling & context mapping, for the decisions the journey records at stage 13).

## Exceptions

Settled by the guidelines, a domain map, a context map or a catalog rule:

- **Two kinds of record, kept apart.** Technical architecture decisions are kept in ADRs, with links to the business decisions they implement (guide 3, *Established*; rule 10). Material behavioral choices are recorded as Domain Decision Records with the context, the options, the choice, the reasons and the steward who approved it (guide 3; rule 12). Business meaning is a catalog concept; how software is built is an ADR or engineering standard, linked where it implements a business decision (guide 8, step 16).
- **DDRs are proposed, not mandated.** Rule 12 is "*Proposed: favored, not yet mandated*", and the operating model lists "DDR adoption" among the decisions to ratify before scaling (guidelines README, Status; `mgmt:rag/organizational-operating-model`). The practice never presents a DDR as required.
- **Structural decisions while modelling** are recorded in the owning domain map's "Decisions from review" table (guide 3, "Decisions while modelling", *Proposed*); "Decisions that change product behaviour later become DDRs".
- **A draft is not the practice.** A drafted practice is offered only once the Specification practice coach has approved it; a declined draft does not stand (graph mode reason; candidate).
- **The team records and approves its own decisions.** The practice records no team's decision and approves none; only a standard approved in Standards binds a team ([policy](../policies/product-teams-stay-accountable-for-their-ontologies.md), points 1 to 3).
- **DDRs here, ADRs there.** The ADR method and templates are maintained in Architecture decision practice (ADRs); this capability maintains the DDR practice and keeps it linked to ADR practice, so that a DDR can point to the ADRs that implement it and an ADR to the DDR it implements. It drafts or changes no ADR method or template of its own (Knowledge Engineering 10).

Not settled; each is an open question:

- What a product's decision record holds at stage 13 (open question 2).
- How teams learn that the practice changed (open question 3).

## Rules it depends on

- [Product Teams stay accountable for their own ontologies; Knowledge Engineering supplies methods and tooling](../policies/product-teams-stay-accountable-for-their-ontologies.md) (Technical Team, draft).

## Used by

- `pt:journey/existing-product-ontology-build`, "Building the ontology of an existing product", stage 13, Classification of rules, decision records and state models. The specification and contract are written for this journey.
- Also, in the graphs: `pt:journey/initial-ontology-establishment` (stage 12), `tech:journey/specification-method-release` (3), `tech:journey/architecture-decision-recording` (1).

## Specification

[`../specifications/adr-and-ddr-practice.feature`](../specifications/adr-and-ddr-practice.feature)

## Contract

[`../contracts/adr-and-ddr-practice.md`](../contracts/adr-and-ddr-practice.md) (draft), and the cross-domain contract for the row "specification & contract templates": [`../contracts/specification-contract-methods-to-catalog-stewardship-change-control-specification-contract-templates.md`](../contracts/specification-contract-methods-to-catalog-stewardship-change-control-specification-contract-templates.md) (draft).

## Personal data

None in the practice. A DDR records "the steward who approved it" (guide 3); the practice should name that by role, but whether a role or a person is named is not decided (open question 4).

## Jurisdiction

No legal point arises: the practice is internal method. Whether decision records must be kept for a period is a records question for Business Support's Records management & retention, not stated here, for the US, Canada or elsewhere.

## Open questions

1. **Where ADR practice sits.** Decided 7 December 2026 (Knowledge Engineering 10): ADRs in Architecture decision practice (ADRs), DDRs here, with an agreed link (Where it sits; Exceptions). Decided 9 December 2026 (`FINAL-SET.md` tech-057 and tech-058): the capability is relabelled "DDR practice" (id unchanged) with the description above, and **the ADR-DDR link carries identifiers only, in both directions** (the id and status of the ADR or DDR, and for a DDR the ADR it should be read with) and no text; the ADR's link to its business decision stays in `business-decision-traceability`; neither practice changes or approves the other's records. Still to carry through (steward): the Technical domain map's wording for Specification & contract methods ("ADR and DDR practice" becomes "DDR practice"), and a context-map row for the agreed link, if one is wanted.
2. **What a product's decision record holds.** "Whether Model decision record also holds the decision behind each business rule, or only modeling and context-boundary choices, is not stated" (gap, `pt:journey/existing-product-ontology-build`, stage 13). The practice can say what a DDR records (guide 3) but not which of a product's decisions go into which record. Needs agreement from `pt-product-ontology`.
3. **Notice of a changed practice.** No capability tells teams that the practice changed; `tech.undecided.specification-method-change-notice-not-defined`.
4. **Who a DDR names as approver.** Guide 3 asks for "the steward who approved it"; whether the record names a role or a person is not decided.
5. **Role question, parked:** who holds the Specification practice coach role belongs in the Management domain map's open questions.
