---
id: pt:domain-model/review/feature-delivery
status: draft
owner: Management Team (Governance)
version: 0.1.0
---

# Review notes: Delivering a product feature

Written by `scripts/journey.py apply` from the notes of the agents that took the journey `pt:journey/feature-delivery` through phases 5 to 8 of the [how-to](../../../../guidelines/product-ontology/08-how-to-build.md). Everything here is an agent's report or Proposal, not a decision. Runs: `pt-product-development-1`, `pt-product-ontology-1`, `tech-architecture-standards-1`, `tech-knowledge-engineering-1`.

## For the steward

Only points whose answer would change a journey's stages, a capability's owner or a specification's outcome.

| From | Question | Would change |
| --- | --- | --- |
| `pt-product-development-1` | When must a design be usability-tested before it is built (always, for some kinds of change, or at the team's choice)? | Whether stage 4 of pt:journey/feature-delivery is always passed through, and the outcome of the user-experience-design scenario 'A recorded design goes to Product engineering to be built'. |
| `pt-product-development-1` | Which accessibility requirements bind the product, and may a design with a standing accessibility barrier be built (and who decides)? | The outcome of the accessibility-design scenario 'A barrier found in a design is recorded against it' (whether the design is held), and adds a precondition to feature implementation. |
| `pt-product-development-1` | May production or customer data enter a product-development sandbox, and on what terms (needs Data Management & Security)? | The outcome of the sandbox provisioning scenario and a precondition of issue-sandbox; the outcome of pt:journey/sandbox-lifecycle ('no production data exposed'). |
| `pt-product-ontology-1` | Who approves a change of meaning before the catalog is updated: the Catalog steward alone, or the team by consensus? | The specification outcome of Catalog change control (and Meaning approval) and which role approves; already a gap in pt:journey/meaning-approval, stage 4. |
| `pt-product-ontology-1` | When the validation tooling finds a fault in a catalog update, can the update still be approved? | Specification outcome of Catalog change control (scenario 3 would say the update cannot stand, or that it may with the fault recorded). |
| `tech-architecture-standards-1` | In stage 3 of pt:journey/feature-delivery, does the Technical Team demonstrate a design method on the team's own feature when the team asks (the Design system steward's graph role note names 'demonstration of design methods'), or does it only make methods available? | the specification's outcome (a demonstration scenario) and the stage's roles (Design system steward added) |
| `tech-knowledge-engineering-1` | How does a failed pipeline ontology check bear on a Product Team's release decision (does the team's pipeline stop, or is it a finding for the team to weigh)? | The outcome of stage 6 of pt:journey/feature-delivery and stage 6 of pt:journey/pre-release-ontology-check, and whether pipeline-ontology-checks precedes or is required by release-deployment |
| `tech-knowledge-engineering-1` | Which row carries the pipeline ontology checks to a Product Team: 'pipeline tooling, CI checks' (to DevOps) or 'ontology validation tooling' (to Catalog stewardship & change control)? | Which Product Team subdomain receives the checks, and the stage roles of pt:journey/feature-delivery stage 6 and tech:journey/pipeline-ontology-check-integration stage 3 |

## Hand-overs with no context-map row

| From | From | To | What |
| --- | --- | --- | --- |
| `pt-product-development-1` | pt:subdomain/customer-feedback-discovery | pt:subdomain/product-design-ux | Discovery findings and customer needs and signals as design and usability-testing input (graph relation 'source of customer needs and signals'; discovery journey stage 5) |
| `pt-product-development-1` | pt:subdomain/product-design-ux | pt:subdomain/customer-feedback-discovery | Usability findings that reveal a customer need (not stated by any source; asked as a question) |
| `pt-product-development-1` | external party: the product's users | pt:subdomain/product-design-ux | Participation in usability sessions; no external-party row connects users or customers to Product design & UX |
| `pt-product-development-1` | pt:subdomain/product-design-ux | pt:subdomain/catalog-stewardship-change-control | Behaviour a design needs that the approved catalog and contracts do not describe |
| `pt-product-development-1` | bss:subdomain/privacy-data-protection | pt:subdomain/product-design-ux | Privacy requirements for usability sessions (the row lands in Knowledge acquisition & practitioner research only) |
| `pt-product-development-1` | external party: cloud and technology providers | pt:subdomain/sre | Hosting for sandboxes (the external-party row lands in DevOps only) |
| `pt-product-ontology-1` | pt:subdomain/project-management | pt:subdomain/catalog-stewardship-change-control | Planned work whose behaviour the catalog must describe before it is built (pt:journey/feature-delivery, stage 1 to stage 2). |
| `pt-product-ontology-1` | pt:subdomain/catalog-stewardship-change-control | pt:subdomain/product-engineering | Whether the catalog is ready for a piece of planned work; and back, planned work needing behaviour the catalog does not describe (also pt:catalog/contract/feature-implementation open question 7). |
| `pt-product-ontology-1` | pt:subdomain/product-engineering | pt:subdomain/contracts-mcp-tool-catalog | The product's implementation metadata from which the API documentation is generated. |
| `pt-product-ontology-1` | tech:subdomain/api-documentation-contract-tooling | pt:subdomain/contracts-mcp-tool-catalog | API documentation and contract tooling (graph relation of pt:capability/api-documentation; the context map carries only 'MCP generators' into this subdomain). |
| `pt-product-ontology-1` | tech:subdomain/specification-contract-methods | pt:subdomain/contracts-mcp-tool-catalog | Specification and contract templates (graph relation of pt:capability/contract-definition; the context-map row lands them in Catalog stewardship & change control). |
| `tech-architecture-standards-1` | pt:subdomain/product-design-ux | tech:subdomain/design-systems-ux-practices | A team's request for a design method to be demonstrated on its own feature, and lessons from using a method; the row 'design methods & systems' runs one way, into the Product Team. |
| `tech-knowledge-engineering-1` | tech:subdomain/ontology-quality-validation-tooling or tech:subdomain/ci-cd-practices-pipeline-tooling | pt:subdomain/product-engineering | The pipeline ontology checks run by the Product engineer in pt:journey/feature-delivery stage 6; the rows reach DevOps ('pipeline tooling, CI checks') and Catalog stewardship & change control ('ontology validation tooling'), not Product engineering, where the Product engineer works |

## Evidence still needed

| From | Point | Jurisdiction | Kind of source |
| --- | --- | --- | --- |
| `pt-product-development-1` | Which accessibility requirements apply to a software product sold to businesses (for example whether public-accommodation accessibility law reaches a web or software product, federal procurement accessibility requirements if the product is sold to a federal agency, and state accessibility law) | US federal and the states of the customers (not listed) | Regulator or statute text (for example US Department of Justice, US Access Board) and state law |
| `pt-product-development-1` | Where Canada differs on accessibility of a product sold there (federal accessibility law for federally regulated customers; provincial accessibility law) | Canada federal and provinces (not listed) | Government of Canada and provincial statute or regulator pages |
| `pt-product-development-1` | Consent and notice needed to record a usability session with a participant (audio, video, screen), and how long the material may be kept | US federal and the states of the participants (not listed); Canada federal private-sector privacy law and provinces | Statute text and privacy regulator guidance |

## Access review of earlier tool designs (Proposals)

None reported.

## Cross-team conflicts

| From | Conflict |
| --- | --- |
| `pt-product-ontology-1` | The Product Team graph relates pt:capability/contract-definition to tech:subdomain/specification-contract-methods ('source of specification and contract templates'), while both context maps' row 'specification & contract templates' lands in Catalog stewardship & change control, not Contracts & MCP tool catalog (ontologies/product-team/domain-models/context-map.md, Technical Team section). Reported, not resolved; needs agreement from tech-knowledge-engineering. Changes no journey stage, owner or specification outcome; park in ontologies/product-team/domain-models/domain-map.md open questions. |
| `pt-product-ontology-1` | The Product Team graph relates pt:capability/api-documentation to tech:subdomain/api-documentation-contract-tooling ('source of API documentation and contract tooling'), and no context-map row carries that tooling into a Product Team subdomain (the only row into Contracts & MCP tool catalog is 'MCP generators'). Reported, not resolved; needs agreement from tech-ai-agent-engineering or the Technical Team agent that owns API documentation & contract tooling. Changes none of a journey's stages, a capability's owner or a specification's outcome; park in ontologies/product-team/domain-models/domain-map.md open questions. |
| `tech-architecture-standards-1` | None found with pt-product-development: the Product Team domain map (Product design & UX, 'using the Technical Team's design methods where they help') and the Technical domain map agree that each team designs its own product. |
| `tech-knowledge-engineering-1` | This run reuses three codes first proposed in batch b14/8's notes for Ontology coverage measurement (tech.not-ready.measurement-sandbox-not-available, tech.not-found.ontology-to-measure-not-found, tech.undecided.coverage-meaning-not-agreed); apply both batches' error notes together or validate_catalog.py will fail. |
| `tech-knowledge-engineering-1` | The graph gives Pipeline ontology checks and Ontology check integration overlapping descriptions (both 'package' ontology checks to run in pipelines), in two domains; reported, not resolved (parked). |
| `tech-knowledge-engineering-1` | pt:catalog/contract/automated-testing relies on ci-cd-practices-pipeline-tooling-to-devops-pipeline-tooling-ci-checks, while the Product Team journey names the Product engineer (Product engineering) as running the checks; no row reaches Product engineering with ontology checks. |

## Found while applying the notes

- shared term not in a glossary (tech-knowledge-engineering-1): Ontology validation tooling (tech)

## Parked

| From | Point | Park in |
| --- | --- | --- |
| `pt-product-development-1` | Retiring sandboxes nobody asks to remove, and their cost: which capability (SRE or Team budget & P&L). | ontologies/product-team/domain-models/domain-map.md |
| `pt-product-development-1` | What the sandbox template and limits hold, and how a change to them is agreed. | ontologies/product-team/domain-models/domain-map.md |
| `pt-product-development-1` | Whether a Technical Team validation may use a willing Product Team's sandbox. | ontologies/technical/domain-models/domain-map.md |
| `pt-product-development-1` | Context-map rows missing: Customer feedback & discovery to Product design & UX; users as an external party of Product design & UX; privacy requirements into Product design & UX; cloud providers into SRE; Product design & UX to Catalog stewardship & change control. | ontologies/product-team/domain-models/domain-map.md |
| `pt-product-development-1` | Who may take part in usability sessions and how they are recruited; privacy safeguards and retention of session material. | ontologies/product-team/domain-models/domain-map.md |
| `pt-product-development-1` | pt:journey/help-content-update stage 4 uses Accessibility design for help content, outside its description. | ontologies/product-team/domain-models/domain-map.md |
| `pt-product-development-1` | Whether a design must use the product's own design system; whether larger design changes need the team's consensus. | ontologies/product-team/domain-models/domain-map.md |
| `pt-product-development-1` | Whether the row 'Product design & UX / design methods & systems' carries accessibility practice (the Technical domain map places it in the same subdomain). | ontologies/technical/domain-models/domain-map.md |
| `pt-product-development-1` | No Product Team capability keeps a sandbox apart from production; the Technical Team's Non-production isolation covers only its own sandboxes. | ontologies/product-team/domain-models/domain-map.md |
| `pt-product-ontology-1` | Whether the team must use the Technical Team's contract template and error scheme. | ontologies/technical/domain-models/domain-map.md |
| `pt-product-ontology-1` | Whether missing or stale API documentation is rejected in the pipeline (guidelines rule 14, Proposed). | ontologies/technical/domain-models/domain-map.md |
| `pt-product-ontology-1` | Which source wins for API documentation when implementation metadata and the contract differ. | ontologies/product-team/domain-models/domain-map.md |
| `pt-product-ontology-1` | Whether a contract that binds another domain needs more than the Contract and tool curator's approval. | ontologies/product-team/domain-models/domain-map.md |
| `pt-product-ontology-1` | Where the line falls between a change of meaning and an ordinary implementation fix, and who decides it. | ontologies/product-team/domain-models/domain-map.md |
| `pt-product-ontology-1` | The MCP catalog crosses on the row 'contracts, MCP catalog' and MCP catalog generation has no contract or tool design. | ontologies/product-team/domain-models/domain-map.md |
| `pt-product-ontology-1` | Whether API documentation travels on the row 'contracts, MCP catalog' or is Product engineering's own output. | ontologies/product-team/domain-models/domain-map.md |
| `tech-architecture-standards-1` | What a design method is and which methods are offered; nothing is recorded. | ontologies/technical/domain-models/domain-map.md |
| `tech-architecture-standards-1` | Whether offered design methods and teams' adoption of them belong in the one register of recommendations (tech:catalog/policy/one-register-of-recommendations-and-adoptions, 'Not settled by this rule'). | ontologies/technical/domain-models/domain-map.md |
| `tech-architecture-standards-1` | Which Business Support privacy requirements a design method involving research or testing with users must carry. Needs agreement from bss-data-management-security. | ontologies/technical/domain-models/domain-map.md |
| `tech-architecture-standards-1` | The line between design methods, design systems and accessibility practice in the one subdomain; the cross-domain contract holds only design methods until Design system maintenance and Accessibility practice guidance are written. | ontologies/technical/domain-models/domain-map.md |
| `tech-architecture-standards-1` | The Technical context map's domain coupling table records no pattern for Architecture & Standards to Product Teams (design methods, reference architectures, frameworks). | ontologies/technical/domain-models/domain-map.md |
| `tech-architecture-standards-1` | How a superseded design method is withdrawn. | ontologies/technical/domain-models/domain-map.md |
| `tech-architecture-standards-1` | The rule 'only approved standards bind teams' is recorded in the Technical and Management domain maps but has no catalog policy; which team's catalog should hold it (Management Standards approves; Technical proposes) is not decided. | ontologies/management/domain-models/domain-map.md |
| `tech-knowledge-engineering-1` | The line between Pipeline ontology checks (packaging measurements as checks, deterministic) and Ontology check integration (packaging checks as pipeline steps, AI-led and human-approved); needs agreement from tech-delivery-practices-tooling. | ontologies/technical/domain-models/domain-map.md |
| `tech-knowledge-engineering-1` | Whether the Product Team's Automated testing includes the pipeline ontology checks (pt:catalog/contract/automated-testing open question 5); needs agreement from pt-product-development. | ontologies/product-team/domain-models/domain-map.md |
| `tech-knowledge-engineering-1` | How teams running a faulty ontology check are warned: no validation-tooling fault notification capability (tech:journey/ontology-quality-tool-fault stage 3 gap). | ontologies/technical/domain-models/domain-map.md |
| `tech-knowledge-engineering-1` | Whether pipeline ontology check findings come back to the Technical Team, and on whose consent. | ontologies/technical/domain-models/domain-map.md |
| `tech-knowledge-engineering-1` | Which of guide 6's checks (Proposed) are packaged here and at which moment they run. | ontologies/technical/domain-models/domain-map.md |

## Checks at the last apply

- `validate_graphs`: passed
- `generate_agents --check`: passed
- `generate_capability_maps --check`: passed
- `validate_catalog`: FAILED
- `generate_catalog_index --check`: passed
- `validate_tools`: FAILED
- `generate_tools --check`: passed
