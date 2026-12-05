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
---

# Recommendation and adoption register

Keeps the Technical Team's one register of what it has recommended, covering components, frameworks and packaged innovations, and of which teams adopted each one.

## Where it sits

Subdomain **Reusable frameworks & components**, in the Technical Team's **Architecture & Standards** domain. The subdomain says where the responsibility sits; it does not act.

The graph relates the capability to:

- **Component sourcing (build or buy)**, same domain ("source of the sourcing recommendations to register"); context-map row "Component sourcing (build or buy) | Reusable frameworks & components | sourced or built components".
- **Packaging & dissemination**, in Experimentation & Innovation ("source of the packaged innovations recommended there and their adoptions, for the one register"); context-map row "Packaging & dissemination | Reusable frameworks & components | reusable components". The row carries components; no row carries adoption reports (Open questions 5).
- the Product Team's **Product engineering** ("recording of the components its own product ships; confirmation of what it adopted"). The only context-map row between the two runs out to the team ("frameworks, standard billing integration"); nothing is recorded as coming back (Open questions 5).
- the **Shared semantic model registry**, in Knowledge Engineering ("shared semantic models kept as a separate record, governed by the team that built each model").
- Business Support's **Records management & retention** ("setting of the retention and legal-hold rules the register follows"). No context-map row carries those rules to the Technical Team (Open questions 5).

## Roles

Candidates from the graph; none is agreed.

- **Accountable:** Component maintainer (`tech:role/component-maintainer`).
- **Contributing:** Sourcing analyst (`tech:role/sourcing-analyst`): "Sourcing recommendations for entry in the register".
- **Named with it in journeys:** Innovation disseminator (`tech:role/innovation-disseminator`), for packaged innovations and their adoptions; Product engineer (`pt:role/product-engineer`) and Delivery engineer (`pt:role/delivery-engineer`), on the adopting side.

## How it is done

Candidate, from the graph: mode **deterministic**; provider **in-house**. Reason given there: "A register of recommendations and adopters is record keeping that a system can update from recommendation and adoption events."

## Starts when

- The Technical Team recommends a component, a framework or a packaged innovation, or changes or withdraws a recommendation (`tech:journey/recommendation-register-upkeep`, stage 1; `tech:journey/recommended-component-watch`, stage 4; `tech:journey/build-or-buy-decision`, stage 6).
- A team's adoption of something recommended is reported or confirmed: here, a product embedding the standard billing integration (`tech:journey/billing-service-sourcing-and-integration`, stage 7; `tech:journey/shared-component-lifecycle`, stage 4).
- The teams that adopted something must be identified, for example to warn them of a fault (`tech:journey/component-fault-advisory`, stage 2).
- The retention and legal-hold rules are applied to the register (`tech:journey/recommendation-register-upkeep`, stage 3).

## Ends when

The register shows the recommendation, or the adoption against the recommendation it belongs to; or the teams recorded as having adopted an item have been given to whoever asked.

## Exceptions

Settled by a recorded decision or a catalog rule:

- **One register.** No second register of recommendations or adoptions is kept ([policy](../policies/one-register-of-recommendations-and-adoptions.md), point 1).
- **Shared semantic models are not entered.** They stay a separate record in the Shared semantic model registry (same policy, point 2).
- **Not the record of what a product ships.** Each Product Team records its own product's third-party and open-source components (same policy, point 3).
- **A recommendation is not a requirement.** "Adoption is driven by demonstrated value. Only standards approved by the Management Team's Standards subdomain are binding" (Technical domain map, purpose). Recording a recommendation or an adoption asks nothing of a team.
- **Retention and legal hold.** The register is a record the Technical Team keeps itself; Records management & retention sets the rules and the holder carries them out, including suspending disposal under a legal hold ([policy](../../../business-support/knowledge-catalog/policies/retention-schedule-and-legal-holds-reach-everything.md), Business Support, draft).

Not settled; each is an open question:

- What counts as a recommendation (Open questions 1).
- How an adoption comes to be recorded (Open questions 2).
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

[`../contracts/recommendation-and-adoption-register.md`](../contracts/recommendation-and-adoption-register.md) (draft). No cross-domain contract is written: no context-map row carries an adoption into the register, the register out to another team, or the retention rules to it.

## Personal data

None. The register names what was recommended and which *teams* adopted it (graph description). It names no person; who in a team reported or confirmed an adoption is not a fact the register is recorded as holding.

## Open questions

1. **What counts as a recommendation.** The decision says "components and packaged innovations"; the graph adds "frameworks". Journeys that release reference architectures, a design system, generators and the Technical Team's own pipeline and agent tooling also use the register. Whether each release of a maintained component is an entry, or only the component, is not recorded either.
2. **How an adoption comes to be recorded.** The graph names the adopting team's "confirmation of what it adopted"; the mode reason has a system update "from recommendation and adoption events"; the register-upkeep journey reconciles with products' shipped-component records. Which of these makes an adoption count, and whether a team is ever asked to report, is not recorded. For the standard billing integration every product embeds it, yet no source says the embedding is reported.
3. **Reconciliation.** "When reconciliation happens is not decided" (gap, `tech:journey/recommendation-register-upkeep`, stage 2).
4. **Reading from outside the team.** Journeys in Business Support (vulnerability remediation, open-source licence clearance) and Management (retiring a standard) use the register; no context-map row gives either team access.
5. **Links the graph has and the context maps do not:** adoptions from Product engineering into the register; packaged innovations' adoptions from Packaging & dissemination; the retention and legal-hold rules from Records management & retention; the register out to Business Support and the Management Team.
6. **Retention.** No period is set for the register's entries (the retention policy's own open question 1), and how the team learns of a legal hold is not recorded.
7. **A stale gap in the journey map.** `tech:journey/pipeline-tooling-adoption`, stage 4, says "Two adoption registers exist as candidates"; the graph node `tech:capability/innovation-adoption-register` is now labelled "Innovation adoption reporting" and passes to this register. The gap text has not followed.
8. **Role question, parked:** who holds the Component maintainer role is a role question for the Management domain map's open questions.
