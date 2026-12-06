---
id: tech:domain-model/review/shared-vendor-reselection
status: draft
owner: Management Team (Governance)
version: 0.1.0
---

# Review notes: Reselecting the vendor for a shared component

Written by `scripts/journey.py apply` from the notes of the agents that took the journey `tech:journey/shared-vendor-reselection` through phases 5 to 8 of the [how-to](../../../../guidelines/product-ontology/08-how-to-build.md). Everything here is an agent's report or Proposal, not a decision. Runs: `pt-product-development-1`, `tech-architecture-standards-1`, `tech-delivery-practices-tooling-1`, `tech-experimentation-innovation-1`.

## For the steward

Only points whose answer would change a journey's stages, a capability's owner or a specification's outcome.

| From | Question | Would change |
| --- | --- | --- |
| `pt-product-development-1` | Who approves a release for deployment, and how does the team agree a release carrying higher risk (consensus or a delegated call)? Release deployment deploys only an approved release. | The outcome of the Release deployment specification (who gives the approval in its Given steps) and precondition 1 of its contract |
| `tech-architecture-standards-1` | Is the decision that the vendor of a shared component must be replaced taken from the watch's finding, from Supplier risk and exit planning, or elsewhere, and by which role? | The outcome of stage 1 of tech:journey/shared-vendor-reselection and whether the watch triggers or only precedes Shared vendor selection (a specification outcome) |
| `tech-architecture-standards-1` | Which role approves a changed recommendation, and is that approval in Recommended component watch or in Build-or-buy evaluation? | The specification outcome 'A changed recommendation does not stand on the watch alone' and the operations of one of the two capabilities |
| `tech-architecture-standards-1` | Does the watch cover a vendor failing or no longer meeting requirements, or only vulnerabilities, licence changes and end of support? | The journey's stage 1 (whether the watch belongs in it for every trigger) and the watch's specification |
| `tech-delivery-practices-tooling-1` | Must a Product Team use the mandatory change tooling, or may it make and show the change another way? The graph's mode reason says the tooling is approved 'before every team must use it'; the Technical context map says 'Demonstrate, don't police' and binding constraints are only approved standards, Business Support's security and privacy policies, and legal and financial obligations. | The specification's outcome (whether a team that does not use the tooling has met the change) and the journey stages of pt:journey/mandatory-change-implementation (stage 3) |
| `tech-delivery-practices-tooling-1` | What counts as evidence that a team has made a mandatory change, and how does it reach Shared services management? | The specification's outcome (a scenario for showing the change done) and the stages of tech:journey/mandatory-change-tooling-supply (stage 3 gap) and mgmt:journey/mandatory-cross-team-change (stage 5) |
| `tech-experimentation-innovation-1` | Must every team follow the method the Technical Team supplies for a mandatory change, or only make the declared change by its fixed date in its own way? The graph's mode reason says 'a method every team must follow'; the context-map rule lists only approved standards, Business Support's security and privacy policies, and legal and financial obligations as constraints a team must accept. | a specification's outcome: whether cross-team-migration-method can promise a binding method, and Mandatory cross-team change coordination's guarantees |

## Hand-overs with no context-map row

| From | From | To | What |
| --- | --- | --- | --- |
| `pt-product-development-1` | pt:subdomain/devops | pt:subdomain/project-management | Progress of a mandatory cross-team change deployed in the product, for Project management to report back to the Management Team (between Product Development and Management domains of the Product Team) |
| `pt-product-development-1` | mgmt:subdomain/shared-services-management | pt:subdomain/devops | The mandatory change and its date reach DevOps only through Project management; no row carries them to DevOps directly |
| `tech-architecture-standards-1` | bss:subdomain/security-operations-incident-response | tech:subdomain/component-sourcing-build-or-buy | Vulnerability and threat advisories affecting recommended components (graph edge) |
| `tech-architecture-standards-1` | bss:subdomain/intellectual-property-support | tech:subdomain/component-sourcing-build-or-buy | Advice on changed licence terms of a recommended component (graph edge) |
| `tech-architecture-standards-1` | tech:subdomain/component-sourcing-build-or-buy | mgmt:subdomain/procurement | A finding that the vendor of a component every product depends on ends support or changes terms (journey stage 1 pairs the watch with Supplier risk and exit planning) |
| `tech-delivery-practices-tooling-1` | mgmt:subdomain/shared-services-management | tech:subdomain/ci-cd-practices-pipeline-tooling | The declared mandatory change and its fixed date (the tooling's trigger); the only row runs the other way, tooling into Shared services management |
| `tech-delivery-practices-tooling-1` | tech:subdomain/technology-portability-migration-methods | tech:subdomain/ci-cd-practices-pipeline-tooling | The method for the mandatory change, from which the tooling is built (graph relation 'source of the method'); no subdomain-connection row in the Technical context map |
| `tech-delivery-practices-tooling-1` | tech:subdomain/ci-cd-practices-pipeline-tooling | mgmt:subdomain/shared-services-management | Completion evidence that a team has made the change: the row carries the tooling, not the evidence; whether the evidence goes this way, from each team's pipeline, or with progress over the Project management link is open |
| `tech-experimentation-innovation-1` | mgmt:subdomain/shared-services-management | tech:subdomain/technology-portability-migration-methods | The declared mandatory change and its fixed date (the recorded row runs only out of the Technical Team) |
| `tech-experimentation-innovation-1` | tech:subdomain/technology-portability-migration-methods | Product Teams (pt:subdomain/project-management or pt:subdomain/product-engineering; open) | The method for a mandatory change, if the Technical Team publishes it to the teams itself (tech:journey/mandatory-change-method-supply, stage 5) |
| `tech-experimentation-innovation-1` | tech:subdomain/component-sourcing-build-or-buy | tech:subdomain/technology-portability-migration-methods | The selected replacement vendor or component (graph relation; stage 2 to stage 5) |
| `tech-experimentation-innovation-1` | tech:subdomain/ci-cd-practices-pipeline-tooling | tech:subdomain/technology-portability-migration-methods | Matching of the mandatory-change tooling with the method (graph relation 'source of the tooling for the mandatory change') |

## Evidence still needed

| From | Point | Jurisdiction | Kind of source |
| --- | --- | --- | --- |
| `tech-architecture-standards-1` | Whether any law or customer contract requires watching software components for known vulnerabilities, or giving notice of one, for a software company's products | US federal and the states involved (not listed); Canada federal and provincial | Regulator or statute text; government procurement or secure-software guidance |

## Access review of earlier tool designs (Proposals)

None reported.

## Cross-team conflicts

| From | Conflict |
| --- | --- |
| `tech-architecture-standards-1` | None found against mgmt:catalog/capability/supplier-risk-and-exit-planning: it records the reverse-direction gap (no row from Procurement to Component sourcing for replacement vendors); this run records the forward gap (no row from Component sourcing to Procurement for a watch finding). Both stand open; neither is resolved. |
| `tech-delivery-practices-tooling-1` | The graph's mode reason for tech:capability/mandatory-change-tooling ('a role approves it before every team must use it') reads as a binding constraint on Product Teams, which the Technical context map's principle 'Demonstrate, don't police' and the CLAUDE.md design rule on binding constraints do not list; mgmt:catalog/policy/mandatory-cross-team-change-declared-in-shared-services-management records the same tension (open questions). Reported, not resolved; needs agreement from mgmt-shared-operations and pt-product-development. |
| `tech-delivery-practices-tooling-1` | Technical context-map rows say the method and tooling are for a change 'every team' must make; the Management decision and policy say 'every Product Team'. Reported, not resolved. |
| `tech-experimentation-innovation-1` | Management glossary and decision say a mandatory cross-team change binds 'every Product Team' (ontologies/management/knowledge-catalog/glossary.md; ontologies/management/domain-models/domain-map.md), while both context-map rows for the method and the tooling say 'every team' (ontologies/technical/domain-models/context-map.md; ontologies/management/domain-models/context-map.md) and the Technical glossary says 'every team'. Would change none of this journey's stages or owners; park in ontologies/management/domain-models/domain-map.md open questions (already listed as the Management policy's open question). |
| `tech-experimentation-innovation-1` | Graph mode reason of tech:capability/cross-team-migration-method ('A method every team must follow') against the repository context-map rule on the only constraints a team must accept as they are (CLAUDE.md) and the Technical domain map ('Only standards approved by the Management Team's Standards subdomain are binding'). Raised under for_steward. |

## Found while applying the notes

Nothing.

## Parked

| From | Point | Park in |
| --- | --- | --- |
| `pt-product-development-1` | What delivery risk is, and when it is reported to Enterprise risk (gap, pt:journey/production-release stage 7). | ontologies/product-team/domain-models/domain-map.md |
| `pt-product-development-1` | No context-map row links DevOps with Project management for a mandatory change's progress. | ontologies/product-team/domain-models/domain-map.md |
| `pt-product-development-1` | What happens when a team will miss a mandatory change's date, and whether a change forced by a shared vendor's exit is a constraint a team must accept as it is. | ontologies/management/domain-models/domain-map.md |
| `pt-product-development-1` | The state of production after a failed deployment, before Release planning and rollback acts (no entry yet for Release planning and rollback). | ontologies/product-team/domain-models/domain-map.md |
| `pt-product-development-1` | How 'delivery risk' from DevOps differs from 'Product and delivery risk' that Product portfolio management passes to Enterprise risk. | ontologies/management/domain-models/domain-map.md |
| `tech-architecture-standards-1` | What counts as a recommended component (is the vendor's service behind the standard billing service in the register?) | ontologies/technical/domain-models/domain-map.md |
| `tech-architecture-standards-1` | Limits of unattended watching: which sources, what counts as a change worth a review | ontologies/technical/domain-models/domain-map.md |
| `tech-architecture-standards-1` | Through whom vendors' and projects' notices are received, and what follows when they cannot be read | ontologies/technical/domain-models/domain-map.md |
| `tech-architecture-standards-1` | What the review afterwards covers and what follows a missed or false finding | ontologies/technical/domain-models/domain-map.md |
| `tech-architecture-standards-1` | No period for review or for telling adopters | ontologies/technical/domain-models/domain-map.md |
| `tech-architecture-standards-1` | Who holds the Sourcing analyst role | ontologies/management/domain-models/domain-map.md |
| `tech-delivery-practices-tooling-1` | Which role approves the tooling before teams use it: the graph says only 'a role'; the contract assumes the accountable Pipeline tooling engineer. | ontologies/management/domain-models/domain-map.md |
| `tech-delivery-practices-tooling-1` | Whether the tooling reaches the Product Teams directly (row 'pipeline tooling, CI checks' into DevOps) or through Shared services management; no cross-domain contract was written for the general DevOps row because it carries all pipeline tooling and CI checks, beyond this capability. | ontologies/technical/domain-models/domain-map.md |
| `tech-delivery-practices-tooling-1` | Whether the tooling serves every team or every Product Team only (rows say 'every team'; Management decision 'every Product Team'). | ontologies/management/domain-models/domain-map.md |
| `tech-delivery-practices-tooling-1` | What help a stuck team receives from the tooling capability, short of doing the work (gap, tech:journey/mandatory-change-tooling-supply stage 6). | ontologies/technical/domain-models/domain-map.md |
| `tech-delivery-practices-tooling-1` | What follows when the tooling cannot be ready by the fixed date (existing code tech.undecided.fixed-date-cannot-be-met). | ontologies/management/domain-models/domain-map.md |
| `tech-delivery-practices-tooling-1` | Tool design not validated: this run had no shell to run validate_tools.py or validate_catalog.py. | ontologies/technical/domain-models/domain-map.md |
| `tech-experimentation-innovation-1` | Whether 'every team' includes Business Support and the Technical Team, or only the Product Teams | ontologies/management/domain-models/domain-map.md |
| `tech-experimentation-innovation-1` | How the declared change reaches the Technical Team and how the method reaches the teams (no rows) | ontologies/management/domain-models/domain-map.md |
| `tech-experimentation-innovation-1` | Whether the method must be tried (Technology transfer experiments) before it is supplied, as in tech:journey/mandatory-change-method-supply | ontologies/technical/domain-models/domain-map.md |
| `tech-experimentation-innovation-1` | Whether the method waits for the replacement vendor's selection, and how it is matched with the tooling | ontologies/technical/domain-models/domain-map.md |
| `tech-experimentation-innovation-1` | Revision or withdrawal of a supplied method | ontologies/technical/domain-models/domain-map.md |
| `tech-experimentation-innovation-1` | Who holds the Portability method steward role | ontologies/management/domain-models/domain-map.md |

## Checks at the last apply

- `validate_graphs`: passed
- `generate_agents --check`: passed
- `generate_capability_maps --check`: passed
- `validate_catalog`: FAILED
- `generate_catalog_index --check`: passed
- `validate_tools`: FAILED
- `generate_tools --check`: passed
