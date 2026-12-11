---
id: tech:catalog/capability/recommendation-and-adoption-register
status: draft
steward: TBD
version: 0.1.0
graph_nodes: [tech:capability/recommendation-and-adoption-register]
sources:
  - ontologies/technical/domain-models/domain-map.md (Reusable frameworks & components; Decisions from review, "How many registers does the Technical Team keep of what it has recommended and who adopted it?", "Who records the third-party and open-source components products ship?" and "How far do legal holds and the retention schedule reach?"; purpose rule "Demonstrate, don't police")
  - ontologies/technical/domain-models/context-map.md (subdomain links into Reusable frameworks & components; Product Teams, "frameworks, standard billing integration")
  - ontologies/technical/domain-models/journey-map.md (Sourcing and integrating the standard billing service; Keeping the recommendation and adoption register true; Advisory for a faulty shared component; Reviewing a recommendation after an outside change)
  - ontologies/management/domain-models/domain-map.md (Decisions from review, "Who records which third-party and open-source components each product ships?")
  - ontologies/technical/knowledge-graph/graph.yaml (candidate capability, roles and journeys; none agreed)
  - tech:catalog/policy/one-register-of-recommendations-and-adoptions
  - bss:catalog/policy/retention-schedule-and-legal-holds-reach-everything
  - ontologies/technical/domain-models/decisions-steward-survey.md (Architecture & Standards 9)
  - ontologies/technical/domain-models/decisions-steward-survey.md (Architecture & Standards 10)
  - ontologies/technical/domain-models/decisions-steward-survey.md (Architecture & Standards 12)
  - ontologies/technical/domain-models/decisions-steward-survey.md (Knowledge Engineering 4)
  - ontologies/technical/domain-models/decisions-steward-survey.md (AI & Agent Engineering 1)
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Data Management & Security 6)
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Data Management & Security 17)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (pt-085)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (tech-050)
  - ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (pt2-018)
  - ontologies/management/domain-models/reviews/open-register-3/FINAL-SET.md (R-28)
  - ontologies/management/domain-models/reviews/open-register-4/FINAL-SET.md (tech4-048, mgmt4-055, pt4-061)
  - ontologies/management/domain-models/reviews/open-register-5/FINAL-SET.md (mgmt5-040, tech5-033)
---

# Recommendation and adoption register

Keeps the Technical Team's one register of what it has recommended, covering components, frameworks and packaged innovations, and of which teams adopted each one. It also holds the standard billing integration, marked "required by policy", and every released version of an item the Technical Team releases (steward survey, Architecture & Standards 9 and 10). Adoption counts from each product's shipped-component record (Architecture & Standards 9).

## Where it sits

Subdomain **Reusable frameworks & components**, in the Technical Team's **Architecture & Standards** domain. The subdomain says where the responsibility sits; it does not act.

The graph relates the capability to:

- **Component sourcing (build or buy)**, same domain ("source of the sourcing recommendations to register"); context-map row "Component sourcing (build or buy) | Reusable frameworks & components | sourced or built components".
- **Packaging & dissemination**, in Experimentation & Innovation ("source of the packaged innovations recommended there and their adoptions, for the one register"); context-map row "Packaging & dissemination | Reusable frameworks & components | reusable components". The row carries components; no row carries adoption reports (Open questions 5).
- the Product Team's **Product engineering** ("recording of the components its own product ships; confirmation of what it adopted"). It was decided that adoption counts from each product's shipped-component record (steward survey, Architecture & Standards 9), so the register reads those records; no separate report is asked of a team. The records come in on the row Product engineering to Reusable frameworks & components, widened to "Shipped-component records, read for adoption; component adoptions recorded in the recommendation and adoption register by the adopting team's Product engineer (R-28)" (fourth open register, pt4-061, 11 December 2026). It also carries an adoption from a team's own purchase of a recommended component (open register 2, pt2-018). There is one row, not two.
- the Management Team's **Workplace technology & support**, for a corporate adoption: the row Workplace technology & support to Reusable frameworks & components, "Corporate adoption of a recommended item, recorded in the register (R-28)", one way (fourth open register, mgmt4-055, 11 December 2026), sent by `mgmt:capability/workplace-technology-planning` (fifth open register, mgmt5-040).
- the **Shared semantic model registry**, in Knowledge Engineering ("shared semantic models kept as a separate record, governed by the team that built each model").
- Business Support's **Records management & retention** ("setting of the retention and legal-hold rules the register follows"). No context-map row carries those rules to the Technical Team (Open questions 5).

## Roles

Candidates from the graph; none is agreed.

- **Accountable:** Component maintainer (`tech:role/component-maintainer`).
- **Contributing:** Sourcing analyst (`tech:role/sourcing-analyst`): "Sourcing recommendations for entry in the register".
- **Named with it in journeys:** Innovation disseminator (`tech:role/innovation-disseminator`), for packaged innovations and their adoptions; Product engineer (`pt:role/product-engineer`) and Delivery engineer (`pt:role/delivery-engineer`), on the adopting side.
- **Who records an adoption** (The Board, R-28, third open register, 10 December 2026): the adopting team. In a Product Team the Product engineer (`pt:role/product-engineer`) records it; for a corporate adoption the Workplace technology administrator (`mgmt:role/workplace-technology-administrator`) records it. Read with Architecture & Standards 9 (settled, fourth open register, tech4-048 (a), 11 December 2026): the Product engineer records the adoption from the team's own shipped-component record, and nothing else is asked of the team. A corporate adoption has no such record, so the Workplace technology administrator enters it directly.

## How it is done

Candidate, from the graph: mode **deterministic**; provider **in-house**. Reason given there: "A register of recommendations and adopters is record keeping that a system can update from recommendation and adoption events."

## Starts when

- The Technical Team recommends a component, a framework or a packaged innovation, or changes or withdraws a recommendation (`tech:journey/recommendation-register-upkeep`, stage 1; `tech:journey/recommended-component-watch`, stage 4; `tech:journey/build-or-buy-decision`, stage 6).
- A product's shipped-component record shows that it embeds something recommended: here, a product embedding the standard billing integration (`tech:journey/billing-service-sourcing-and-integration`, stage 7; `tech:journey/shared-component-lifecycle`, stage 4). Adoption counts from that record (steward survey, Architecture & Standards 9).
- The teams that adopted something must be identified, for example to warn them of a fault (`tech:journey/component-fault-advisory`, stage 2), or to tell adopters that a reference architecture is retired (`tech:journey/reference-architecture-lifecycle`, stage 6; steward survey, Architecture & Standards 12).
- The retention and legal-hold rules are applied to the register (`tech:journey/recommendation-register-upkeep`, stage 3).

## Ends when

The register shows the recommendation, or the adoption against the recommendation it belongs to; or the teams recorded as having adopted an item have been given to whoever asked.

## Exceptions

Settled by a recorded decision or a catalog rule:

- **One register.** No second register of recommendations or adoptions is kept ([policy](../policies/one-register-of-recommendations-and-adoptions.md), point 1).
- **Shared semantic models are not entered.** They stay a separate record in the Shared semantic model registry (same policy, point 2).
- **Not the record of what a product ships.** Each Product Team records its own product's third-party and open-source components (same policy, point 3).
- **A recommendation is not a requirement.** "Adoption is driven by demonstrated value. Only standards approved by the Management Team's Standards subdomain are binding" (Technical domain map, purpose). Recording a recommendation or an adoption asks nothing of a team.
- **Billing is entered marked "required by policy".** The standard billing integration is in the register, marked so that the non-binding rule above does not apply to it; its binding force comes from the billing policy, not from the register (steward survey, Architecture & Standards 9; [one standard billing service](../policies/one-standard-billing-service-for-every-product.md)).
- **Products' AI model dependencies are not kept here.** Model provider watch reads them from each product's shipped-component record (steward survey, Architecture & Standards 9).
- **Adoption counts from shipped-component records.** The adopting team's role records the adoption from its own shipped-component record, and no separate report is asked of the team (steward survey, Architecture & Standards 9; The Board, R-28; fourth open register, tech4-048).
- **A team's own purchase of a recommended component is an adoption (pt-085, 9 December 2026).** When a team buys a component Durion has recommended, within its limits and on its own contract, it is recorded in the register as an adoption, as for any adopter. A team holds no separate contract with a shared vendor for what the shared contract covers and orders under it through Procurement; ordering under the shared contract adds no approval gate on the team's purchase. The adoption is read from the product's shipped-component record, not from the team's purchase order: the order sends nothing to Component sourcing, and no row from Purchasing & outside services is drawn (open register 2, pt2-018).
- **Ontology quality tooling is a component in the register.** Its adoption is shown by the team's own dependency record, with no report asked of the team (Technical steward-survey decisions, Knowledge Engineering 4).
- **AI & Agent Engineering items.** Every released version of an MCP generator, agent framework, automation tool or model integration is entered, with its adopters (AI & Agent Engineering 1).
- **One owning record per fact.** The register owns only what was recommended and who adopted it; it refers to a product's shipped-component record, a shared semantic model and a data asset without owning them (Business Support steward-survey decisions, Data Management & Security 17). For a vulnerability, Vulnerability tracking finds adopters from each team's shipped-component inventory, not from the register (Data Management & Security 6).
- **Retention and legal hold.** The register is a record the Technical Team keeps itself; Records management & retention sets the rules and the holder carries them out, including suspending disposal under a legal hold ([policy](../../../business-support/knowledge-catalog/policies/retention-schedule-and-legal-holds-reach-everything.md), Business Support, draft).

Not settled; each is an open question:

- What counts as a recommendation (Open questions 1).
- When the register is reconciled with what products ship (Open questions 3).
- Who outside the Technical Team may read it (Open questions 4).
- How long an entry is kept (Open questions 6).

## Rules it depends on

- [The Technical Team keeps one register of what it has recommended and who adopted it](../policies/one-register-of-recommendations-and-adoptions.md) (Technical Team, draft; written with this entry).
- [The retention schedule and legal holds reach everything Durion holds](../../../business-support/knowledge-catalog/policies/retention-schedule-and-legal-holds-reach-everything.md) (Business Support, draft). It sets no period.
- No law is stated here. The RAG holds no source on any legal duty to keep a record of the software components a product ships or depends on (see the notes' evidence needed).

## Used by

- `tech:journey/billing-service-sourcing-and-integration`, "Sourcing and integrating the standard billing service", stage 7, Embedding and running of the integration in each product. The specification and contract are written for this journey.
- Its home journey is `tech:journey/recommendation-register-upkeep` (stages 1 and 3). Also, in the graphs: `tech:journey/shared-component-lifecycle` (4), `tech:journey/component-fault-advisory` (2), `tech:journey/recommended-component-watch` (4), `tech:journey/build-or-buy-decision` (6), `tech:journey/design-system-release-and-adoption` (3), `tech:journey/reference-architecture-lifecycle` (5), `tech:journey/innovation-packaging-and-release` (5), `tech:journey/innovation-adoption-by-a-team` (5), `tech:journey/adopter-fault-notification` (3), `tech:journey/pipeline-tooling-development` (6), `tech:journey/pipeline-tooling-adoption` (4), `tech:journey/delivery-tooling-fault-response` (2), `tech:journey/ontology-quality-tool-release` (6), `tech:journey/domain-agent-tooling-release` (5), `tech:journey/mcp-generator-release` (5), `tech:journey/generator-language-validation` (3), `tech:journey/mcp-specification-change-uptake` (4), `tech:journey/generator-fault-correction` (3), `tech:journey/agent-framework-recommendation` (5), `tech:journey/model-integration-provision` (5), `tech:journey/model-change-notice` (2 and 5), `tech:journey/agent-tooling-fault-correction` (3), `tech:journey/off-boarding-automation-revision` (3), `tech:journey/agent-tooling-retirement` (3), `bss:journey/vulnerability-remediation` (2), `bss:journey/open-source-licence-clearance` (4) and `mgmt:journey/standard-retirement` (2).

## Specification

[`../specifications/recommendation-and-adoption-register.feature`](../specifications/recommendation-and-adoption-register.feature)

## Contract

[`../contracts/recommendation-and-adoption-register.md`](../contracts/recommendation-and-adoption-register.md) (draft). Cross-domain contracts: [`mgmt:catalog/contract/workplace-technology-support-to-reusable-frameworks-components-corporate-adoption`](../../../management/knowledge-catalog/contracts/workplace-technology-support-to-reusable-frameworks-components-corporate-adoption.md) for the corporate-adoption row (mgmt4-055; mgmt5-080) and [`pt:catalog/contract/product-engineering-to-reusable-frameworks-components-shipped-components-and-adoptions`](../../../product-team/knowledge-catalog/contracts/product-engineering-to-reusable-frameworks-components-shipped-components-and-adoptions.md) for the widened Product engineering row (pt4-061; pt5-027), both written by the sending side (fifth open register, tech5-033 A, 11 December 2026). No row carries the register out to another team or the retention rules to it.

## Personal data

None. The register names what was recommended and which *teams* adopted it (graph description). It names no person; who in a team reported or confirmed an adoption is not a fact the register is recorded as holding.

## Open questions

1. **What counts as a recommendation.** The decision says "components and packaged innovations"; the graph adds "frameworks". It was decided that the standard billing integration is entered, marked "required by policy" (steward survey, Architecture & Standards 9), and that every released version of an item AI & Agent Engineering releases is entered (Architecture & Standards 10, citing AI & Agent Engineering 1). Whether other releases (reference architectures, a design system, pipeline tooling) are entered per version or only per item is not recorded.
2. **How an adoption comes to be recorded.** Decided (steward survey, Architecture & Standards 9): adoption counts from each product's shipped-component record; no team is asked to report. The graph's contributing description ("confirmation of what it adopted") and the mode reason's "adoption events" are to follow; no context-map row carries the shipped-component records in (Open questions 5). Needs agreement from `tech-ai-agent-engineering` for model dependencies, which Model provider watch reads from the same records.
3. **Reconciliation.** "When reconciliation happens is not decided" (gap, `tech:journey/recommendation-register-upkeep`, stage 2).
4. **Reading from outside the team.** Journeys in Business Support (vulnerability remediation, open-source licence clearance) and Management (retiring a standard) use the register; no context-map row gives either team access.
5. **Links the graph has and the context maps do not:** (adoptions from Product engineering now come in on the widened row "Shipped-component records, read for adoption; component adoptions recorded ... by the adopting team's Product engineer (R-28)", open register 2, pt2-018, and fourth open register, pt4-061; corporate adoptions on the row from Workplace technology & support, mgmt4-055); packaged innovations' adoptions from Packaging & dissemination; the retention and legal-hold rules from Records management & retention; the register out to Business Support and the Management Team.
6. **Retention.** No period is set for the register's entries (the retention policy's own open question 1), and how the team learns of a legal hold is not recorded.
7. **A stale gap in the journey map.** `tech:journey/pipeline-tooling-adoption`, stage 4, says "Two adoption registers exist as candidates"; the graph node `tech:capability/innovation-adoption-register` is now labelled "Innovation adoption reporting" and passes to this register. The gap text has not followed.
8. **Role question, parked:** who holds the Component maintainer role is a role question for the Management domain map's open questions.
9. **Who records an adoption.** Settled (fourth open register, tech4-048 (a) and mgmt4-055 (a), 11 December 2026; closes C37 and C46). The Board's answer R-28 and Architecture & Standards 9 are read together: the adopting team's role records the adoption from its own shipped-component record (the Product engineer in a Product Team), and nothing else is asked of the team. A corporate adoption has no shipped-component record, so the Workplace technology administrator enters it directly, on the row Workplace technology & support to Reusable frameworks & components. Still open: no cross-domain contract is written for that row or for the widened Product engineering row.
