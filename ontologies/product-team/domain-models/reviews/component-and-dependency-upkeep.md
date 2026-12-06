---
id: pt:domain-model/review/component-and-dependency-upkeep
status: draft
owner: Management Team (Governance)
version: 0.1.0
---

# Review notes: Keeping shipped components and dependencies current

Written by `scripts/journey.py apply` from the notes of the agents that took the journey `pt:journey/component-and-dependency-upkeep` through phases 5 to 8 of the [how-to](../../../../guidelines/product-ontology/08-how-to-build.md). Everything here is an agent's report or Proposal, not a decision. Runs: `tech-architecture-standards-1`, `tech-delivery-practices-tooling-1`.

## For the steward

Only points whose answer would change a journey's stages, a capability's owner or a specification's outcome.

| From | Question | Would change |
| --- | --- | --- |
| `tech-architecture-standards-1` | Does Component adoption support help with a third-party or open-source component a product ships that is not in the maintained reusable set (the journey covers 'third-party, open-source and shared components'), or only with shared components? | Whether this capability belongs in stage 3 of pt:journey/component-and-dependency-upkeep for non-shared components, and the outcome of the specification's first and third scenarios |

## Hand-overs with no context-map row

| From | From | To | What |
| --- | --- | --- | --- |
| `tech-architecture-standards-1` | pt:subdomain/product-engineering | tech:subdomain/reusable-frameworks-components | A Product Team's question about embedding, upgrading or replacing a shared component (the row 'frameworks, standard billing integration' runs one way, out to the team) |
| `tech-architecture-standards-1` | tech:subdomain/reusable-frameworks-components | pt:subdomain/product-engineering | Component documentation and upgrade help: a row exists ('frameworks, standard billing integration'), but neither map nor its cross-domain contract says it carries documentation or help; the contract leaves the frameworks half open (its open question 1) |
| `tech-delivery-practices-tooling-1` | tech:subdomain/ci-cd-practices-pipeline-tooling (component records from a team's run of the tooling) | bss:subdomain/security-operations-incident-response | Component records used to tell teams what needs fixing (graph relates_to edge) |
| `tech-delivery-practices-tooling-1` | tech:subdomain/ci-cd-practices-pipeline-tooling | tech:subdomain/reusable-frameworks-components | Component records used alongside the register of recommendations and adoptions (graph relates_to edge); different domains of the Technical Team, no row |

## Evidence still needed

| From | Point | Jurisdiction | Kind of source |
| --- | --- | --- | --- |
| `tech-architecture-standards-1` | Licence terms that attach to documentation of, or help in embedding, a component released for others to embed | US: federal copyright law and the contract law of the states involved (not listed); Canada differs federally and by province | Copyright statute and guidance from the US Copyright Office; Canadian Copyright Act; open-source licence texts |
| `tech-delivery-practices-tooling-1` | Whether any law or customer contract requires a software product to keep or disclose a list of the third-party and open-source components it ships | US federal and the states involved (not listed); Canada federal and provincial | Federal regulator or standards-body guidance on software component lists; customer contract terms |

## Access review of earlier tool designs (Proposals)

None reported.

## Cross-team conflicts

| From | Conflict |
| --- | --- |
| `tech-delivery-practices-tooling-1` | pt tool design ontologies/product-team/tools/operations/shipped-component-inventory.yaml takes 'The inventory tooling' from tech:subdomain/reusable-frameworks-components; the Technical graph places tech:capability/component-inventory-tooling in tech:subdomain/ci-cd-practices-pipeline-tooling and the row 'pipeline tooling, CI checks' carries it to pt:subdomain/devops. Would change none of a journey's stages, an owner or an outcome; park in ontologies/product-team/domain-models/domain-map.md (needs agreement from pt-product-development). |
| `tech-delivery-practices-tooling-1` | Technical graph relates tech:capability/component-inventory-tooling to pt:subdomain/devops for 'keeping of its product's component record'; the Product Team graph places pt:capability/shipped-component-inventory in pt:subdomain/product-engineering. Already raised in ontologies/business-support/domain-models/reviews/open-source-licence-clearance.md; would change the subdomain of the PT capability, not this capability's owner. |

## Found while applying the notes

Nothing.

## Parked

| From | Point | Park in |
| --- | --- | --- |
| `tech-architecture-standards-1` | Which questions AI may answer with no person present ('hard cases' in the mode reason); reuses tech.undecided.routine-adoption-questions-not-defined, whose raised_by would gain this contract. | ontologies/technical/domain-models/domain-map.md |
| `tech-architecture-standards-1` | Division of help between Component adoption support (Reusable frameworks & components) and Adoption support (Packaging & dissemination) for recommended frameworks; already raised in the agent-framework-recommendation review. | ontologies/technical/domain-models/domain-map.md |
| `tech-architecture-standards-1` | Whether, or by when, a team must take a release or act on an advisory (reuses tech.undecided.component-release-notice-and-uptake). | ontologies/technical/domain-models/domain-map.md |
| `tech-architecture-standards-1` | What the Component maintainer's review afterwards covers, and what follows documentation found wrong. | ontologies/technical/domain-models/domain-map.md |
| `tech-architecture-standards-1` | Reused existing codes whose raised_by would gain tech:catalog/contract/component-adoption-support: tech.not-found.no-component-release-published, tech.declined.components-are-provided-not-run, tech.declined.recommendation-is-not-a-requirement, tech.declined.register-is-not-the-shipped-component-record, tech.declined.one-standard-billing-service-only, tech.undecided.component-release-notice-and-uptake, tech.undecided.routine-adoption-questions-not-defined. | ontologies/technical/knowledge-catalog/contracts/errors.md (main session) |
| `tech-architecture-standards-1` | Role question: who holds the Component maintainer role. | ontologies/management/domain-models/domain-map.md |
| `tech-delivery-practices-tooling-1` | The cross-domain contract tech:catalog/contract/ci-cd-practices-pipeline-tooling-to-devops-pipeline-tooling-ci-checks lists only the dependency watch tooling in Exposed; the component inventory tooling (and event tech:event/component-inventory-tooling/inventory-tooling-available) should be added. Not edited in this run, to touch only this capability's files. | ontologies/technical/domain-models/domain-map.md |
| `tech-delivery-practices-tooling-1` | Which build manifests the tooling reads and what an inventory entry holds beyond component and version. | ontologies/technical/domain-models/domain-map.md |
| `tech-delivery-practices-tooling-1` | What makes a release of pipeline tooling available to the teams and which role approves it. | ontologies/technical/domain-models/domain-map.md |
| `tech-delivery-practices-tooling-1` | What a team is told when a build's manifests cannot be read. | ontologies/technical/domain-models/domain-map.md |
| `tech-delivery-practices-tooling-1` | Whether the decision that teams record components 'using tooling the Technical Team provides' binds a team to this particular tooling. | ontologies/management/domain-models/domain-map.md |
| `tech-delivery-practices-tooling-1` | Who holds the Pipeline tooling engineer role. | ontologies/management/domain-models/domain-map.md |
| `tech-delivery-practices-tooling-1` | Realization left not_decided; no Component sourcing proposal made in this pass. | ontologies/technical/domain-models/domain-map.md |

## Checks at the last apply

- `validate_graphs`: passed
- `generate_agents --check`: passed
- `generate_capability_maps --check`: passed
- `validate_catalog`: FAILED
- `generate_catalog_index --check`: passed
- `validate_tools`: FAILED
- `generate_tools --check`: passed
