---
id: tech:catalog/capability/component-inventory-tooling
status: draft
steward: TBD
version: 0.1.0
graph_nodes: [tech:capability/component-inventory-tooling]
sources:
  - "ontologies/technical/domain-models/domain-map.md (Delivery Practices & Tooling, CI/CD practices & pipeline tooling; Scope decisions, \"DevOps, CI/CD & reliability\" and \"Production operations\"; Decisions from review, \"Who records the third-party and open-source components products ship?\")"
  - "ontologies/technical/domain-models/context-map.md (Product Teams: CI/CD practices & pipeline tooling, \"pipeline tooling, CI checks\", Out to the team; Domain coupling: Delivery Practices & Tooling to Product Teams, open host service, \"Tooling the teams run themselves\")"
  - "ontologies/product-team/domain-models/context-map.md (Technical Team: DevOps, \"pipeline tooling, CI checks\", Into the Product Team)"
  - "ontologies/product-team/domain-models/journey-map.md (Keeping shipped components and dependencies current, stage 1)"
  - "ontologies/technical/knowledge-graph/graph.yaml (candidate capability, basis \"proposal\"; owner role and relations; none agreed)"
  - pt:catalog/policy/team-records-the-components-its-product-ships
  - tech:catalog/policy/one-register-of-recommendations-and-adoptions
  - pt:catalog/contract/shipped-component-inventory
  - tech:catalog/contract/ci-cd-practices-pipeline-tooling-to-devops-pipeline-tooling-ci-checks
  - ontologies/technical/domain-models/decisions-steward-survey.md (Delivery Practices & Tooling 4)
  - ontologies/technical/domain-models/decisions-steward-survey.md (Delivery Practices & Tooling other 8)
  - ontologies/management/domain-models/reviews/open-register-3/FINAL-SET.md (pt3-047)
---

# Component inventory tooling

Pipeline tooling with which a Product Team records the third-party and open-source components and versions each release of its product ships. The tooling is supplied from the Technical Team; the record it produces is the Product Team's own shipped component inventory.

The graph marks this capability `basis: proposal`: it was proposed by the domain agent. Its nearest recorded basis is the decision, in the Technical, Product Team and Management domain maps, that each Product Team records the components its product ships "using tooling the Technical Team provides".

## Where it sits

Subdomain **CI/CD practices & pipeline tooling**, in the Technical Team's **Delivery Practices & Tooling** domain. The subdomain says where the responsibility sits; it does not act. Product Teams build, deploy and run their own products; the Technical Team provides practices and tooling only (Technical domain map, Scope decisions, "DevOps, CI/CD & reliability").

The graph relates the capability to:

- The Product Team's **DevOps** ("running of the tooling in the team's pipeline and keeping of its product's component record"). The context-map row "pipeline tooling, CI checks" carries pipeline tooling from this subdomain to DevOps, in both teams' maps. The inventory itself sits in the Product Team's **Product engineering** (`pt:capability/shipped-component-inventory`); DevOps uses it in the pipeline, and this subdomain supplies the tooling (decision, Delivery Practices & Tooling other 8).
- Business Support's **Security operations & incident response** ("use of the component records to tell teams what needs fixing"). The records reach it from the Product Team's Product engineering, on the drawn row "Dependency-watch findings and shipped-component inventory" (Open questions 3).
- The Technical Team's **Reusable frameworks & components** ("the one register of what the Technical Team has recommended and who adopted it, used alongside the component records"). The records reach it from the Product Team's Product engineering, on the drawn row "Shipped-component records, read for adoption" (Open questions 3).

The coupling from Delivery Practices & Tooling to the Product Teams is an **open host service**: "Tooling the teams run themselves" (Technical context map, Domain coupling).

## Roles

Candidates from the graph; none is agreed.

- **Accountable:** Pipeline tooling engineer (`tech:role/pipeline-tooling-engineer`).
- **Contributing:** none recorded in the graph.
- **Beside it in the journey** (`pt:journey/component-and-dependency-upkeep`, stage 1): Product engineer (`pt:role/product-engineer`) and Delivery engineer (`pt:role/delivery-engineer`), who run the build that generates the inventory.

## How it is done

Candidate, from the graph: mode **deterministic**; provider **in-house**. Reason given there: "Listing the components and versions a release ships is generated from build manifests by code, with no judgement on each release." Which build manifests are read, and what an entry holds beyond component and version, are not recorded (Open questions 1).

## Starts when

- In `pt:journey/component-and-dependency-upkeep`, stage 1, "Recording of shipped components": a new release, advisory or withdrawal of a component the product ships, or the team's own review of its dependencies (journey trigger); the team builds its product with the tooling.
- Before any team can use it: a release of the tooling has been made available to the Product Teams on the row "pipeline tooling, CI checks" (a release is versioned with Semantic Versioning and approved by a Pipeline tooling engineer other than its builder; decision, Delivery Practices & Tooling 4).

## Ends when

The components and versions the build ships have been listed for the Product Team, which records them as its shipped component inventory (`pt:catalog/contract/shipped-component-inventory`, guarantee 1). Watching the inventory is Dependency watch tooling's work (stage 2); keeping the record is the Product Team's.

## Exceptions

Settled by a recorded decision, a domain or context map, a catalog rule or the graph (candidate):

- **The record is the team's own.** The Technical Team supplies the tooling; it keeps no record of what a product ships (`pt:catalog/policy/team-records-the-components-its-product-ships`, points 1 and 2).
- **The register is not the inventory.** The Technical Team's register of recommendations and adoptions is not the record of what a product ships (`tech:catalog/policy/one-register-of-recommendations-and-adoptions`, point 3).
- **Nothing runs in production from the Technical Team.** The tooling runs in the Product Team's own pipeline (Technical domain map, Scope decisions, "Production operations" and "DevOps, CI/CD & reliability").
- **No judgement per release.** The list is generated by code (graph mode reason).
- **No tooling available, no new inventory.** If the tooling is not available to the team, no inventory is generated and the last one stands (`pt:catalog/contract/shipped-component-inventory`, error behaviour).

Not settled; each is an open question:

- Which build manifests are read and what an entry holds (Open questions 1).
- A build whose manifests cannot be read (Open questions 5).

## Rules it depends on

- [The team records the components its product ships, with the Technical Team's tooling](../../../product-team/knowledge-catalog/policies/team-records-the-components-its-product-ships.md) (Product Team, draft).
- [One register of recommendations and adoptions](../policies/one-register-of-recommendations-and-adoptions.md) (Technical Team, draft), point 3.
- Technical domain map, scope decisions "DevOps, CI/CD & reliability" and "Production operations"; Technical context map, open host service: recorded; no catalog entry.
- No law is stated. Whether any law (US federal, the states involved, or Canada) or a customer contract requires a product to keep or disclose a list of the software components it ships has no source in the RAG.

## Used by

- `pt:journey/component-and-dependency-upkeep`, "Keeping shipped components and dependencies current", stage 1, Recording of shipped components. The specification and contract are written for this journey.
- Also, in the graphs, not taken through phase 5 here: `tech:journey/component-inventory-and-dependency-watch` (stage 1), `tech:journey/component-fault-advisory` (stage 2), `tech:journey/recommendation-register-upkeep` (stage 2).

## Specification

[`../specifications/component-inventory-tooling.feature`](../specifications/component-inventory-tooling.feature)

## Contract

[`../contracts/component-inventory-tooling.md`](../contracts/component-inventory-tooling.md) (draft). The tooling reaches the Product Teams on the row covered by [`../contracts/ci-cd-practices-pipeline-tooling-to-devops-pipeline-tooling-ci-checks.md`](../contracts/ci-cd-practices-pipeline-tooling-to-devops-pipeline-tooling-ci-checks.md), which so far lists only the dependency watch tooling (its open question 1).

## Personal data

None is needed. The list names a product, components and versions.

## Open questions

1. **Sources and contents.** Which build manifests the tooling reads, and what an inventory entry holds beyond component and version (for instance licence), are not recorded (also `pt:catalog/contract/shipped-component-inventory`, open question 4).
2. *Closed* (Delivery Practices & Tooling 4): a release is made available directly on the row "pipeline tooling, CI checks", versioned with Semantic Versioning, once a Pipeline tooling engineer other than its builder approves it.
3. *Closed* (third open register, pt3-047; fourth open register, W row pt4-021): both links are drawn, from the Product Team's Product engineering, which keeps the inventory: "Dependency-watch findings and shipped-component inventory" to Business Support, and "Shipped-component records, read for adoption" to the Technical Team. `pt.undecided.shipped-component-inventory-handover-not-agreed` is no longer cited here.
4. *Closed* (Delivery Practices & Tooling other 8): the inventory sits in Product engineering; DevOps uses it in the pipeline. The Technical graph's relation from this capability to DevOps ("running of the tooling in the team's pipeline and keeping of its product's component record") still names the keeping of the record and is to be reworded.
5. **Unreadable build.** What the team is told when a build's manifests cannot be read.
6. **Must a team use this tooling?** The decision says teams record "using tooling the Technical Team provides"; whether that binds a team to this tooling, or to any tooling from the Technical Team, is not recorded.
7. **Role question, parked:** who holds the Pipeline tooling engineer role belongs in the Management domain map's open questions.
