---
id: tech:catalog/contract/component-inventory-tooling
status: accepted
steward: tech:role/pipeline-tooling-engineer
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: tech:capability/component-inventory-tooling
graph_nodes: [tech:capability/component-inventory-tooling]
sources:
  - tech:catalog/capability/component-inventory-tooling
  - tech:catalog/specification/component-inventory-tooling
  - pt:catalog/policy/team-records-the-components-its-product-ships
  - tech:catalog/policy/one-register-of-recommendations-and-adoptions
  - pt:catalog/contract/shipped-component-inventory
  - tech:catalog/contract/ci-cd-practices-pipeline-tooling-to-devops-pipeline-tooling-ci-checks
  - ontologies/technical/domain-models/domain-map.md
  - ontologies/technical/domain-models/context-map.md
  - ontologies/product-team/domain-models/journey-map.md
  - ontologies/technical/domain-models/decisions-steward-survey.md (Delivery Practices & Tooling 4)
  - ontologies/technical/domain-models/decisions-steward-survey.md (Delivery Practices & Tooling other 8)
  - ontologies/management/domain-models/reviews/open-register-3/FINAL-SET.md (pt3-047)
---

# Component inventory tooling: capability contract

Promises each Product Team that runs the tooling in its own pipeline that every build of its product lists, by code and with no judgement on each release, the third-party and open-source components and versions the release ships, for the team to record as its own shipped component inventory; and promises that the Technical Team keeps no record of what a product ships, runs nothing in production and never puts its register of recommendations and adoptions in the inventory's place. Written for `pt:journey/component-and-dependency-upkeep`, stage 1. The grouping of inputs and outputs is *Proposed*.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The product's build | The build of a release, with the manifests from which components and versions are read | DevOps (Product Team), the pipeline the team operates; Delivery engineer (`pt:role/delivery-engineer`) | no | always |
| *Proposed.* The rules of the listing | Which build manifests are read and what an entry holds beyond component and version | Open (entry, open question 1) | no | Open |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The component inventory tooling | Pipeline tooling a Product Team runs itself to list what each release ships | DevOps (Product Team), on the row "pipeline tooling, CI checks" (cross-domain contract) | no |
| The components a build ships | The third-party and open-source components and versions in the release, as listed from the build | Product engineering (Product Team), recorded there as the shipped component inventory (`pt:catalog/contract/shipped-component-inventory`, Inputs) | no |

## Preconditions

1. A release of the tooling has been made available to the Product Teams, and the team runs it in the pipeline it operates (scenario "The tooling runs in the team's own pipeline and the Technical Team runs nothing in production"; Technical context map, open host service). A release is made available directly on the row "pipeline tooling, CI checks", versioned with Semantic Versioning, once a Pipeline tooling engineer other than its builder approves it (decision, Delivery Practices & Tooling 4).
2. The team builds a release of its product with the tooling (scenario "A build lists the components and versions the release ships", Given and When; `pt:catalog/policy/team-records-the-components-its-product-ships`, point 2).
3. *Proposed.* Which build manifests are read and what an entry holds are set. Open (entry, open question 1).

## Guarantees

1. *Proposed.* Each build run with the tooling lists the third-party and open-source components and versions the release ships, by code, with no judgement on each release (scenario "A build lists the components and versions the release ships"; graph mode reason).
2. The list is handed to the Product Team as its shipped component inventory for that release; the Technical Team keeps no record of what a product ships (scenario "The shipped component inventory stays the Product Team's own record"; `pt:catalog/policy/team-records-the-components-its-product-ships`, points 1 and 2).
3. The tooling runs in the pipeline the team operates; the Technical Team runs nothing in production (scenario "The tooling runs in the team's own pipeline and the Technical Team runs nothing in production"; Technical domain map, Scope decisions "DevOps, CI/CD & reliability" and "Production operations").
4. What a product ships is answered from the team's inventory; the register of recommendations and adoptions is never used in its place (scenario "The register of recommendations does not stand in for the inventory"; `tech:catalog/policy/one-register-of-recommendations-and-adoptions`, point 3).
5. When the tooling is not available to the team, no new inventory is generated and the last one the team recorded stands (scenario "Without the tooling no new inventory is generated"; `pt:catalog/contract/shipped-component-inventory`, error behaviour).

It promises nothing about licence status, about who outside the Product Team may read the inventory, or about what a team is told when a build's manifests cannot be read (entry, open questions 1, 3 and 5).

## Error behaviour

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| The team builds, or asks for the tooling, before a release of it has been made available | `pt.not-ready.component-inventory-tooling-not-available` (existing) | No inventory is generated; the last one stands (guarantee 5) | Asks the Technical Team for the tooling |
| *Proposed.* The listing is to run and it is needed which build manifests are read or what an entry holds | `tech.undecided.component-inventory-sources-not-set` | Nothing is listed on an assumed rule | Stops and raises the open question (entry, open question 1) |
| *Proposed.* A build's manifests cannot be read by the tooling | `tech.not-ready.component-inventory-manifest-not-readable` | No list is produced for that build; the last inventory stands (guarantee 5). Open: what the team is told (entry, open question 5) | Fixes the build, or raises the open question |
| The Technical Team is asked to keep, hold or answer for a product's shipped component inventory | `tech.declined.inventory-is-the-teams-own-record` | No record of what the product ships is kept in the Technical Team (guarantee 2) | The Product Team keeps its own inventory in Product engineering |
| The Technical Team is asked to run the tooling for a team or to run anything in a product | `tech.declined.components-are-provided-not-run` (existing) | Nothing is run in any product or in production (guarantee 3) | The Product Team runs the tooling in its own pipeline |
| The register of recommendations and adoptions is asked to answer for what a product ships | `tech.declined.register-is-not-the-shipped-component-record` (existing) | Nothing is answered from the register (guarantee 4) | Uses the team's shipped component inventory |

## Rules enforced

- [pt:catalog/policy/team-records-the-components-its-product-ships](../../../product-team/knowledge-catalog/policies/team-records-the-components-its-product-ships.md): precondition 2; guarantee 2.
- [tech:catalog/policy/one-register-of-recommendations-and-adoptions](../policies/one-register-of-recommendations-and-adoptions.md): guarantee 4.
- Technical domain map, scope decisions "DevOps, CI/CD & reliability" and "Production operations"; Technical context map, open host service: guarantee 3. Domain-map and context-map statements, not yet catalog rules.

## Related capabilities

Edges to other capabilities of `pt:journey/component-and-dependency-upkeep`. Report only; proposed.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| Shipped component inventory (`pt:capability/shipped-component-inventory`) | requires | Component inventory tooling | Its precondition 1 holds only because the team builds with the Technical Team's inventory tooling (`pt:catalog/contract/shipped-component-inventory`) |
| Component inventory tooling | precedes | Dependency watch tooling (`tech:capability/dependency-watch-tooling`) | Stage 1 before stage 2. Mere order: the watch requires the team's inventory, not the tooling itself |

No edge to Component advisory and withdrawal, Recommended component watch, Component adoption support or the stage 4 capabilities is reported: no source shows the tooling giving them anything directly.

## Links

- Capability entry: [`../capabilities/component-inventory-tooling.md`](../capabilities/component-inventory-tooling.md)
- Specification: [`../specifications/component-inventory-tooling.feature`](../specifications/component-inventory-tooling.feature)
- Rules: [`team-records-the-components-its-product-ships`](../../../product-team/knowledge-catalog/policies/team-records-the-components-its-product-ships.md); [`one-register-of-recommendations-and-adoptions`](../policies/one-register-of-recommendations-and-adoptions.md)
- Decisions: Technical domain map, Decisions from review, "Who records the third-party and open-source components products ship?"; Scope decisions, "DevOps, CI/CD & reliability", "Production operations".
- Cross-domain contracts it relies on: [`ci-cd-practices-pipeline-tooling-to-devops-pipeline-tooling-ci-checks`](ci-cd-practices-pipeline-tooling-to-devops-pipeline-tooling-ci-checks.md) (the row that carries the tooling to DevOps; its Exposed table lists the inventory tooling, third open register, tech3-011).

## Open questions

1. Which build manifests are read and what an entry holds beyond component and version (entry, open question 1): precondition 3.
2. *Closed* (Delivery Practices & Tooling 4): release directly, Semantic Versioning, a second Pipeline tooling engineer approves.
3. *Closed* (third open register, pt3-047; fourth open register, W row pt4-021): the inventory crosses from the Product Team's Product engineering on two drawn rows, "Dependency-watch findings and shipped-component inventory" (out to Business Support) and "Shipped-component records, read for adoption" (out to the Technical Team, Reusable frameworks & components; Product Team context map). Both rows are the Product Team's, not this capability's: the tooling hands the list only to the team. `pt.undecided.shipped-component-inventory-handover-not-agreed` is no longer cited here.
4. *Closed* (Delivery Practices & Tooling other 8): the inventory sits in Product engineering; DevOps uses it in the pipeline; this subdomain supplies the tooling.
5. What the team is told when a build's manifests cannot be read (entry, open question 5).
6. Whether the decision binds a team to this tooling (entry, open question 6).
7. No law is stated. Whether any law or customer contract requires a product to keep or disclose a list of its software components (US: federal and the states involved, not listed; Canada differs federally and by province) has no source in the RAG.
