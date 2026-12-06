---
id: pt:domain-model/review/team-vendor-exit
status: draft
owner: Management Team (Governance)
version: 0.1.0
---

# Review notes: Exiting or replacing a team vendor

Written by `scripts/journey.py apply` from the notes of the agents that took the journey `pt:journey/team-vendor-exit` through phases 5 to 8 of the [how-to](../../../../guidelines/product-ontology/08-how-to-build.md). Everything here is an agent's report or Proposal, not a decision. Runs: `bss-procurement-vendors-1`, `pt-product-development-1`, `tech-ai-agent-engineering-1`.

## For the steward

Only points whose answer would change a journey's stages, a capability's owner or a specification's outcome.

| From | Question | Would change |
| --- | --- | --- |
| `bss-procurement-vendors-1` | Is Vendor dependency advice a capability of Vendor management advice at all (graph basis: proposal; the domain map's wording does not name dependency or exit preparation)? | Whether stage 2 of pt:journey/team-vendor-exit, and five other journeys, keep this capability. |
| `bss-procurement-vendors-1` | Does the capability hand over advice only, or a draft dependency assessment and exit plan the team adopts (the graph's mode reason says AI drafts 'fallback and exit plans'; pt:capability/team-vendor-exit-planning drafts and approves the plan)? | The specification's third scenario and guarantee 4; possibly which capability owns the draft plan. |
| `bss-procurement-vendors-1` | Once a team vendor has already failed or is ending (the trigger of pt:journey/team-vendor-exit), what does this advice cover, and does it or Renewal and exit advice advise on the way out? | The capabilities at stage 2 and new scenarios; also whether an approval before the advice applies in an urgent failure. |
| `bss-procurement-vendors-1` | How does Vendor management advice learn that a vendor is one every product depends on, given no context-map row to the Management Team's Procurement? | Whether precondition 3 can be met; could add a Management capability before this one at stage 2. |
| `pt-product-development-1` | At stage 4 of 'Exiting or replacing a team vendor' (Return of data and closure of the contract), is recovering the team's data from the leaving vendor and moving it to the replacement really Customer environment and data migration? The graph describes that capability as setting up a new customer's environment and migrating the customer's data in. The options: widen the capability's description, name another DevOps capability at the stage, or add a capability for data recovery from a vendor. | The capability used at stage 4 of pt:journey/team-vendor-exit, or the description of pt:capability/customer-environment-and-data-migration; and the specification (no vendor-exit scenario is written). |
| `pt-product-development-1` | How does a failure detected in Reliability monitoring become notice of a team vendor's failure, and where does it go (Purchasing & outside services for Team vendor exit planning, Product succession & continuity for Key dependency tracking)? No context-map row links SRE with either. | A scenario, an output and a triggers edge of pt:capability/reliability-monitoring; whether stage 1 of pt:journey/team-vendor-exit hands over to stage 2. |
| `tech-ai-agent-engineering-1` | Where does the record of which products depend on which AI model sit? No capability keeps it; the recommendation register shows only adopters of an integration. | A specification's outcome (the watch can promise notice only to teams 'known' to depend on a model) and possibly a capability's owner (a new capability, in the Technical Team or in each Product Team). |
| `tech-ai-agent-engineering-1` | For a vendor exit, does the model change notice reach Purchasing & outside services and SRE directly (a new context-map row), or only Product engineering, which passes it on inside the team? | Stage 1 of pt:journey/team-vendor-exit (its roles and whether the Technical capability belongs in that stage at all) and the input of pt:capability/team-vendor-exit-planning. |

## Hand-overs with no context-map row

| From | From | To | What |
| --- | --- | --- | --- |
| `bss-procurement-vendors-1` | bss:subdomain/vendor-management | pt:subdomain/purchasing-outside-services | Vendor dependency advice: the row 'sourcing and vendor advice' names Sourcing & purchasing advice, not Vendor management advice |
| `bss-procurement-vendors-1` | pt:subdomain/purchasing-outside-services | bss:subdomain/vendor-management | The request for advice, the vendor dependency, the kinds of data the vendor holds and the team's vendor exit plan; the only row is one-way, out to the team |
| `bss-procurement-vendors-1` | mgmt:subdomain/procurement | bss:subdomain/vendor-management | Whether a vendor is one every product depends on (held in Procurement) |
| `bss-procurement-vendors-1` | bss:subdomain/vendor-management | bss:subdomain/contract-support | Exit and data-return expectations for the terms of a vendor contract (the row 'vendor contracts' names Sourcing & purchasing advice) |
| `bss-procurement-vendors-1` | open | bss:subdomain/vendor-management | Data-return and exit expectations from the security and privacy policies; the row 'vendor security requirements' from Security policy & risk carries the vendor security requirements, and whether they include these is not recorded |
| `pt-product-development-1` | pt:subdomain/sre | pt:subdomain/purchasing-outside-services | Notice that a detected failure or degradation is a team vendor's (team-vendor-exit, stage 1 to stage 2) |
| `pt-product-development-1` | pt:subdomain/sre | pt:subdomain/product-succession-continuity | Notice of a failing vendor service for Key dependency tracking (team-vendor-exit, stage 1) |
| `pt-product-development-1` | pt:subdomain/product-engineering | pt:subdomain/sre | Instrumentation of the product code (graph role edge only; same domain, so no agreed message is required, but the map row SRE to Product engineering carries only fixes and sandbox environments) |
| `pt-product-development-1` | pt:subdomain/devops | pt:subdomain/purchasing-outside-services | Whatever DevOps returns or moves of the team's data at a vendor exit (team-vendor-exit, stage 4); nothing records it |
| `pt-product-development-1` | pt:subdomain/devops | bss:subdomain/identity-access-management | Access to a new customer's environment (customer-environment-setup, stage 2): the row 'DevOps / access requests / Two-way' exists, but whether a customer's users fall under it is open |
| `tech-ai-agent-engineering-1` | tech:subdomain/automation-agent-tooling | pt:subdomain/purchasing-outside-services | The model change notice, as the start of a vendor exit (pt:journey/team-vendor-exit stage 1; the Product Team's vendor exit planning contract records the same gap) |
| `tech-ai-agent-engineering-1` | tech:subdomain/automation-agent-tooling | pt:subdomain/sre | The model change notice to the Site reliability engineer named in pt:journey/team-vendor-exit stage 1 |
| `tech-ai-agent-engineering-1` | tech:subdomain/automation-agent-tooling | mgmt:subdomain/shared-services-management | A model change or ending that forces every team to change by a fixed date (mgmt:journey/mandatory-cross-team-change stage 1 uses the capability) |
| `tech-ai-agent-engineering-1` | tech:subdomain/automation-agent-tooling | mgmt:subdomain/enterprise-risk | Notice of model changes or endings in mgmt:journey/ai-agent-risk-reporting stage 2 (the decision says the Product Team reports; whether the watch tells Enterprise risk anything is not recorded) |
| `tech-ai-agent-engineering-1` | open: Reusable frameworks & components (Technical Team, Architecture & Standards) | tech:subdomain/automation-agent-tooling | Which teams adopted a model integration, read from the recommendation register to find the teams known to depend on a model |
| `tech-ai-agent-engineering-1` | tech:subdomain/automation-agent-tooling | open: Technology research & experiments and Technology portability & migration methods (Technical Team, Experimentation & Innovation) | A model provider change as a scouting signal and as the start of migration method development (tech:journey/technology-scouting-to-experiment stage 1; tech:journey/migration-method-development stage 1) |
| `tech-ai-agent-engineering-1` | open: Product Team subdomain that knows its product's models | tech:subdomain/automation-agent-tooling | Which models a product depends on, where they are used outside an adopted integration; the notice row is one-way |

## Evidence still needed

| From | Point | Jurisdiction | Kind of source |
| --- | --- | --- | --- |
| `bss-procurement-vendors-1` | What a service provider or processor must do with personal data it holds when its contract ends (return, deletion), and what the contract must say about it. | United States (federal sector laws and the state privacy laws of the states involved, which are not listed); then Canada (federal private-sector privacy law and provincial equivalents) | Statute or regulator guidance |
| `bss-procurement-vendors-1` | Rules on ending or not renewing a commercial service contract (notice, automatic renewal, transition assistance). | United States (the state law governing each contract, not listed; Delaware for the entity); then Canada (provincial) | Statute or regulator guidance; outside counsel's note |
| `bss-procurement-vendors-1` | Any outside standard for supplier concentration, continuity or exit planning that the advice would rest on; the RAG holds none. | none (standard, not law) | Standards body (for example a risk or business-continuity standard) |
| `pt-product-development-1` | What law requires of a customer's data when it is migrated into a product (classification, privacy, security of personal data in transit and at rest). | US federal and the states involved (not listed); Canada federal and provincial | Regulator guidance and statute text on privacy and data security, read with Business Support's privacy and security policies (not written) |
| `pt-product-development-1` | What a customer is owed when a promised service level is missed, and whether measured reliability must be reported to it. | US (contract law of the states involved, not listed); Canada (provincial) | The customer contracts and Business Support legal advice; no regulator source is known to apply |
| `tech-ai-agent-engineering-1` | Whether any law or regulation on AI systems obliges Durion to act on, record or pass on a model provider's change or end of support (nothing is stated in the files) | US federal and the states involved (not listed); Canada federal and provincial; EU in the background (AI Act) if Durion sells there | Regulator or legislature text; NIST AI Risk Management Framework as non-binding guidance |
| `tech-ai-agent-engineering-1` | What notice periods AI model providers commit to for deprecation and end of support (would bear on 'in time to act') | Contractual, not jurisdictional | The providers' published deprecation policies and contract terms, stored in the Technical RAG without naming them in the catalog |

## Access review of earlier tool designs (Proposals)

None reported.

## Cross-team conflicts

| From | Conflict |
| --- | --- |
| `bss-procurement-vendors-1` | The Business Support graph's mode reason for bss:capability/vendor-dependency-advice has AI 'draft fallback and exit plans', while pt:catalog/contract/team-vendor-exit-planning has the vendor dependency assessment and the vendor exit plan drafted and approved in the Product Team. Files: ontologies/business-support/knowledge-graph/graph.yaml, ontologies/product-team/knowledge-catalog/contracts/team-vendor-exit-planning.md. Would change a specification's outcome (advice or draft plan). Needs agreement from pt-finance. |
| `bss-procurement-vendors-1` | mgmt:journey/supplier-exit (stage 1) uses bss:capability/vendor-dependency-advice for a vendor the Management Team holds, while the capability's description is advice to a Product Team and the Management domain map puts supplier risk and exit planning for vendors every product depends on in Procurement. Files: ontologies/management/domain-models/journey-map.md, ontologies/business-support/knowledge-graph/graph.yaml. Would change that journey's stage 1. Needs agreement from mgmt-shared-operations. |
| `pt-product-development-1` | pt:journey/team-vendor-exit stage 4 (ontologies/product-team/domain-models/journey-map.md) uses pt:capability/customer-environment-and-data-migration for 'Return of data and closure of the contract', while the graph node's description (ontologies/product-team/knowledge-graph/graph.yaml) limits it to a new customer's setup. Both are Product Team files; pt-finance's Team vendor exit planning contract may assume DevOps recovers the data. Not resolved here. |
| `tech-ai-agent-engineering-1` | pt:journey/team-vendor-exit stage 1 places the model provider watch's notice with the Site reliability engineer and the Team purchasing coordinator, while both context maps end the notice row in Product engineering (ontologies/technical/domain-models/context-map.md; ontologies/product-team/domain-models/context-map.md). Would change the journey's stage 1; reported, not resolved. |
| `tech-ai-agent-engineering-1` | mgmt:journey/ai-agent-risk-reporting stage 2 names tech:role/model-provider-watcher for 'Notice of model changes or endings' inside a risk-reporting journey, while the decision (three domain maps) gives the report to the Product Team and the watch only the telling of teams. No contradiction if the stage is only the notice to the team; it would be one if the watch is expected to tell Enterprise risk. Changes none of this journey's stages; park in ontologies/management/domain-models/domain-map.md. |

## Found while applying the notes

Nothing.

## Parked

| From | Point | Park in |
| --- | --- | --- |
| `bss-procurement-vendors-1` | What makes a vendor one a product cannot run without, and who determines it (also open on pt:catalog/contract/team-vendor-exit-planning, question 5). | ontologies/product-team/domain-models/domain-map.md |
| `bss-procurement-vendors-1` | Which policy states the data-return and exit expectations the Vendor security liaison contributes. | ontologies/business-support/domain-models/domain-map.md |
| `bss-procurement-vendors-1` | 'Fallback source' (Business Support graph) and 'Second source' (Product Team glossary) name the same thing; one term should stand. | ontologies/business-support/domain-models/domain-map.md |
| `bss-procurement-vendors-1` | Stage 2 of pt:journey/team-vendor-exit names the Sourcing advisor and not the Vendor relationship advisor, who is accountable for this capability. | ontologies/product-team/domain-models/domain-map.md |
| `bss-procurement-vendors-1` | Which teams may ask: mgmt:journey/supplier-exit uses the capability for a Management Team vendor although the description names a Product Team. | ontologies/management/domain-models/domain-map.md |
| `bss-procurement-vendors-1` | What the approval covers and what follows a refusal; whether the advice is recorded, where and for how long; the service level. | ontologies/business-support/domain-models/domain-map.md |
| `bss-procurement-vendors-1` | Whether a vendor can be an individual, and how kinds of personal data a vendor holds are named in advice. | ontologies/business-support/domain-models/domain-map.md |
| `bss-procurement-vendors-1` | Candidate role names are not agreed. | ontologies/management/domain-models/domain-map.md |
| `pt-product-development-1` | The team's own reliability targets: what they are, where they are set and recorded, and how often the Site reliability engineer reviews 'afterwards'. | ontologies/product-team/domain-models/domain-map.md |
| `pt-product-development-1` | Whether measured reliability against a promised service level flows back from SRE to Sales & customer contracts or Customer success & accounts (for service credits). Needs agreement from pt-go-to-market and pt-customer-experience. | ontologies/product-team/domain-models/domain-map.md |
| `pt-product-development-1` | What operational signals contain and whether they can identify a customer or a person; personal-data flags not reviewed by Data Management & Security. | ontologies/business-support/domain-models/domain-map.md |
| `pt-product-development-1` | Where detection (Reliability monitoring) ends and handling (Incident response, Incident intake and reporting) starts. | ontologies/product-team/domain-models/domain-map.md |
| `pt-product-development-1` | Data handling rules for migrated customer data are not linked to the capability (journey gap, customer-environment-setup stage 3). Needs agreement from bss-data-management-security. | ontologies/business-support/domain-models/domain-map.md |
| `pt-product-development-1` | The context-map row 'Customer onboarding & education / DevOps / Data migration and the environment for a new customer's setup' has no cross-domain contract. Not written in this run: existing contracts take the From side as owner (Customer onboarding & education), while the row's text names what DevOps does. Which side owns it should be said; needs agreement from pt-customer-experience. | ontologies/product-team/domain-models/domain-map.md |
| `pt-product-development-1` | The decision on where customer-specific setup sits has no policy entry; it belongs with Customer onboarding & education (pt-customer-experience), so none was written here. | ontologies/product-team/domain-models/domain-map.md |
| `pt-product-development-1` | A failed or partial migration, a declined result and a customer that does not accept: whether the environment and data are kept, redone or removed. | ontologies/product-team/domain-models/domain-map.md |
| `pt-product-development-1` | The line between Customer environment and data migration and Production infrastructure operation, both of which provide a customer's environment (customer-environment-setup, stage 2). | ontologies/product-team/domain-models/domain-map.md |
| `pt-product-development-1` | The row 'SRE / observability practices & tooling / Into the Product Team' has no cross-domain contract; it is the Technical Team's to write. | ontologies/technical/domain-models/domain-map.md |
| `pt-product-development-1` | The tool design's record-reliability-review is a person's review, yet the ai-autonomous mode rule makes every command unattended with approval after the effect; the method has no way to mark a human-only command inside an AI-autonomous capability. | ontologies/technical/domain-models/domain-map.md |
| `tech-ai-agent-engineering-1` | The limits within which the watch gives notice unattended, and when a person is asked first (graph mode reason: 'routine within set limits'). | ontologies/technical/domain-models/domain-map.md |
| `tech-ai-agent-engineering-1` | How soon a team is told ('in time to act') and whether migration guidance is part of the notice or a later step with the Portability method steward. | ontologies/technical/domain-models/domain-map.md |
| `tech-ai-agent-engineering-1` | What the Model provider watcher's review afterwards covers and what follows a missed or false alert. | ontologies/technical/domain-models/domain-map.md |
| `tech-ai-agent-engineering-1` | Who holds an AI model provider's account and contract, and through whom its announcements are received (gap, tech:journey/model-integration-provision stage 3). | ontologies/management/domain-models/domain-map.md |
| `tech-ai-agent-engineering-1` | Whether the watch itself reports model-provider risk to Enterprise risk (open question 10 of tech:catalog/capability/technical-risk-reporting). | ontologies/technical/domain-models/domain-map.md |
| `tech-ai-agent-engineering-1` | Whether a change of model provider is also a team purchase or vendor change (gap, pt:journey/ai-model-change stage 3). | ontologies/product-team/domain-models/domain-map.md |
| `tech-ai-agent-engineering-1` | A new policy was written from the domain-map decision (tech:catalog/policy/model-providers-watched-in-automation-agent-tooling); its statement 2 is the Product Teams' and Management Team's side and has no entry in their catalogs. | ontologies/technical/domain-models/domain-map.md |
| `tech-ai-agent-engineering-1` | The secondary mode (deterministic) of the capability: which part of the watch is plain code is not recorded; the tool design has no operation for it. | ontologies/technical/domain-models/domain-map.md |
| `tech-ai-agent-engineering-1` | Which role in a Product Team receives the notice is a role question (Product engineer in pt:journey/ai-model-change; Site reliability engineer and Team purchasing coordinator in pt:journey/team-vendor-exit). | ontologies/management/domain-models/domain-map.md |

## Checks at the last apply

- `validate_graphs`: passed
- `generate_agents --check`: passed
- `generate_capability_maps --check`: passed
- `validate_catalog`: FAILED
- `generate_catalog_index --check`: passed
- `validate_tools`: FAILED
- `generate_tools --check`: passed
