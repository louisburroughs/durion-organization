---
id: pt:domain-model/review/product-transfer
status: draft
owner: Management Team (Governance)
version: 0.1.0
---

# Review notes: Transferring a product to successors or another team

Written by `scripts/journey.py apply` from the notes of the agents that took the journey `pt:journey/product-transfer` through phases 5 to 8 of the [how-to](../../../../guidelines/product-ontology/08-how-to-build.md). Everything here is an agent's report or Proposal, not a decision. Runs: `pt-product-development-1`, `pt-product-evolution-1`, `pt-product-ontology-1`.

## For the steward

Only points whose answer would change a journey's stages, a capability's owner or a specification's outcome.

| From | Question | Would change |
| --- | --- | --- |
| `pt-product-development-1` | During a product transfer, who answers for the product out of hours between the transfer decision and the receiving team's members taking on on-call duty, and can the handover be confirmed before they have? | Adds a scenario to the on-call specification; may make Product handover (stage 7) require On-call and operating procedures; may add a stage or a condition to stage 7. |
| `pt-product-development-1` | During a product transfer, when is the handing-over members' production access removed, do both teams hold access for a time, and which team's Delivery engineer approves the receiving members' access requests? | The production infrastructure specification's transfer scenario and contract precondition 2 and guarantee 4. |
| `pt-product-development-1` | Stage 3 of Transferring a product names the Access administrator (Business Support Team) but no Business Support capability. Should Access provisioning and Access revocation be capabilities of the stage? | The journey's stage 3 (two capabilities added) and the edges from Production infrastructure operation (triggers, in place of an unrecorded hand-over). |
| `pt-product-development-1` | What happens when no member agrees to take on on-call duty, and is the on-call arrangement a collective decision of the team (by consensus) or an agreement among the members concerned only? | The on-call specification's first two scenarios and contract precondition 1; whether Consensus decision-making is used at the stage. |
| `pt-product-evolution-1` | At stage 1 of pt:journey/product-transfer, is the plan of the transfer (what passes, in what order, by when) held in Product continuity planning or in Product handover? | Which capability the stage uses and the last scenario of the specification; possibly a requires edge between the two instead of parallel_with. |
| `pt-product-evolution-1` | Does a continuity plan stand on the members' consensus every time it is updated, or is the Continuity steward's agreement enough between reviews? | Precondition 1 and the first two scenarios; whether Consensus decision-making is a stage wherever the plan is updated (four journeys update it with no consensus stage). |
| `pt-product-ontology-1` | What do Approved knowledge publishing and Catalog version history do at stage 2 of pt:journey/product-transfer? The graph gives publishing three audiences inside the team (support, marketing, customer education), not a receiving team; the ontology itself passes by Product handover. Does the published language go to the receivers, is it only brought up to date before the handover, or does publishing not belong in the stage? | The journey's stage 2 (which capabilities it uses) and whether the publishing specification gains a transfer scenario |
| `pt-product-ontology-1` | Which moment is a version of approved meaning 'in force' from: approval, publication or the release of the behaviour in the product? | The outcome of the specification scenarios 'An approved version is recorded in the history' and 'The version in force at a given time is established', and the answer to any records request about what the product's rules were at a time |
| `pt-product-ontology-1` | On a product transfer, does the whole catalog version history pass to the receiving team, and who holds it and carries out retention and legal holds afterwards (including history under a hold at the time)? | Whether Catalog version history gains a hand-over outcome in its specification, and where the capability's responsibility sits after a transfer |
| `pt-product-ontology-1` | Must an approved entry's version be recorded before it is published in every journey (as pt:journey/meaning-approval orders it), or only there? | Precondition 2 of the publishing contract, the first publishing scenario, and the proposed edge 'approved-knowledge-publishing requires catalog-version-history' |

## Hand-overs with no context-map row

| From | From | To | What |
| --- | --- | --- | --- |
| `pt-product-development-1` | pt:subdomain/sre | pt:subdomain/responsibilities-tmlus | The record of who has taken on on-call duty (graph edge only; crosses Product Development to the team's Management domain) |
| `pt-product-development-1` | pt:subdomain/sre | pt:subdomain/product-succession-continuity | The approved runbooks, as the product's running procedures for a handover (Product handover contract input; no row) |
| `pt-product-development-1` | pt:subdomain/product-succession-continuity | pt:subdomain/sre | That the Management Team has decided a transfer, so that operation and on-call pass to the receiving team |
| `pt-product-development-1` | pt:subdomain/product-succession-continuity | pt:subdomain/devops | That the Management Team has decided a transfer and who the receiving team is, so that access can be asked for |
| `pt-product-development-1` | pt:subdomain/devops | pt:subdomain/devops (receiving team) | Running production and its provider accounts passing from one Product Team to another; the generic model has no row between two Product Teams |
| `pt-product-evolution-1` | pt:subdomain/sre | pt:subdomain/product-succession-continuity | Operational continuity input to the continuity plan |
| `pt-product-evolution-1` | pt:subdomain/purchasing-outside-services | pt:subdomain/product-succession-continuity | Continuity of the team's vendor arrangements |
| `pt-product-evolution-1` | pt:subdomain/responsibilities-tmlus | pt:subdomain/product-succession-continuity | The cover plan in a member's long absence, for the check of its effect on continuity |
| `pt-product-evolution-1` | pt:subdomain/product-succession-continuity | pt:subdomain/project-management | The plan of a decided action or of a handover, to be planned into work |
| `pt-product-evolution-1` | pt:subdomain/product-succession-continuity | pt:subdomain/consensus-decisions-escalation | The proposed continuity plan for the members' agreement, and the agreement back |
| `pt-product-evolution-1` | mgmt:subdomain/product-portfolio-management | pt:subdomain/product-succession-continuity | The decision on a transfer, a split or a succession (the existing row ends in New product & ontology proposals) |
| `pt-product-evolution-1` | pt:subdomain/product-succession-continuity | mgmt:subdomain/product-portfolio-management | The report that the team cannot run its product (mgmt:journey/product-cover-arrangement, stage 1) |
| `pt-product-ontology-1` | pt:subdomain/catalog-stewardship-change-control | pt:subdomain/product-succession-continuity | Whether the catalog version history is complete for a handover, and the published language or the history itself for a receiving team or successors (pt:journey/product-transfer, stage 2) |
| `pt-product-ontology-1` | bss:subdomain/records-management-retention | pt:subdomain/catalog-stewardship-change-control | The retention schedule's rule for catalog history, and notice that a legal hold covers it or is lifted (graph edge of pt:capability/catalog-version-history; no context-map row) |
| `pt-product-ontology-1` | pt:subdomain/customer-support | pt:subdomain/catalog-stewardship-change-control | A report that approved meaning is wrong or missing in the published language (also from Marketing and Customer onboarding & education) |

## Evidence still needed

| From | Point | Jurisdiction | Kind of source |
| --- | --- | --- | --- |
| `pt-product-development-1` | How time on call outside working hours is treated for pay and working-time purposes. | US federal and the states involved (not listed); Canada federal and provincial | Labour regulator guidance (US Department of Labor; Canadian federal and provincial employment standards) |
| `pt-product-development-1` | Whether a transfer of a product between Durion teams changes who may hold access to customer data in production, under customer contracts or privacy law. | US federal and the states involved (not listed); Canada federal and provincial | Privacy regulator sources; the customer contracts; Business Support's privacy requirements once written |
| `pt-product-evolution-1` | What an employer may record and keep about an employee's stated intentions and personal circumstances, and who may see it | US federal and state (states not listed); Canada federal and provincial | Privacy or employment regulator guidance |
| `pt-product-ontology-1` | What must be preserved, and for how long, when the history of a product's rules is relevant to a customer dispute or covered by a legal hold | US federal and the states involved (not listed); Canada federal and provinces where it differs | Rules of civil procedure and regulator or court guidance on preservation of records; Durion's retention schedule once written |
| `pt-product-ontology-1` | Whether recording a named person as the approver of a catalog version, and passing that history to another team or keeping it after the person leaves, is subject to employee-privacy rules | US states involved (not listed); Canada federal and provincial privacy law | Regulator guidance on employee personal information |
| `pt-product-ontology-1` | Who owns the curated catalog and its history when a product is transferred between Durion teams or to successors, and what an explicit publication decision must respect (rights and licences of third-party reference material) | US (Delaware for the entity; federal copyright and trade-secret law); Canada where it differs | Corporate documents and IP policy (not in the RAG); statute or regulator guidance on copyright and trade secrets |

## Access review of earlier tool designs (Proposals)

None reported.

## Cross-team conflicts

| From | Conflict |
| --- | --- |
| `pt-product-development-1` | Where granting access sits: the Management context map says 'staff access to any company system sits in Workplace technology & support' (ontologies/management/domain-models/context-map.md), while the Business Support domain map puts granting, reviewing and revoking access across Durion in Identity & access management (ontologies/business-support/domain-models/domain-map.md; already recorded in bss:catalog/policy/access-follows-access-policy, open question 2). The production infrastructure files follow the graph edge and the 'DevOps / access requests' row (Identity & access management). Its answer would change which subdomain receives the access request in the contract's Outputs and one error code, not the journey's stages or the specification's outcome on the Product Team side. |
| `pt-product-development-1` | pt:catalog/contract/product-handover holds that only the ontology, knowledge and running procedures pass by a handover and leaves production access undecided (pt.undecided.product-handover-scope), while pt:journey/product-transfer stage 3 places the transfer of access in Production infrastructure operation. Same team, two domain agents (pt-product-evolution and pt-product-development); the files here are written so that access passes only by access requests, which is consistent with both, but the scope question stays open. |
| `pt-product-ontology-1` | Product ontology guidelines rule 15 (Established) makes the curated catalog proprietary by default, subject to explicit publication decisions; the Product Team context map has Marketing and Customer onboarding & education take the approved catalog into material that reaches customers. Neither says where an explicit publication decision sits. The Management Team's draft policy mgmt:catalog/policy/disclosure-gate-for-what-leaves-the-company may bear on it (needs agreement from mgmt-strategy-governance and pt-go-to-market). Would change a specification's outcome only if a gate is decided; otherwise park in the Management domain map. |
| `pt-product-ontology-1` | Retention and legal holds for catalog history: the graph relates pt:capability/catalog-version-history to bss:subdomain/records-management-retention, and the decision 'whoever holds the record carries them out' applies, but neither team's context map has a row carrying the schedule or a hold to Catalog stewardship & change control (the Business Support policy's own open question 2). No contradiction of rules; a missing link on both sides (needs agreement from the Business Support agent for Records management & retention). Changes no stage, owner or outcome; park in the Business Support domain map. |

## Found while applying the notes

Nothing.

## Parked

| From | Point | Park in |
| --- | --- | --- |
| `pt-product-development-1` | The terms of on-call (hours, response, rotation) and how it is compensated or balanced; the journey map already records the compensation gap as a people and pay question outside the domain. | ontologies/management/domain-models/domain-map.md |
| `pt-product-development-1` | Whether on-call duty must be a commitment in a member's TMLU. | ontologies/product-team/domain-models/domain-map.md |
| `pt-product-development-1` | What the members on call are given to reach Business Support's security operations out of hours. Needs agreement from bss-data-management-security. | ontologies/business-support/domain-models/domain-map.md |
| `pt-product-development-1` | Whether a runbook approved in the handing-over team must be approved again by the receiving team's Site reliability engineer, and what a runbook must contain. | ontologies/product-team/domain-models/domain-map.md |
| `pt-product-development-1` | Which changes to production need the role's approval when infrastructure runs itself (automatic adjustment); same point as capacity-and-cost-planning open question 6. | ontologies/product-team/domain-models/domain-map.md |
| `pt-product-development-1` | Whether provider accounts and arrangements pass with a transferred product through Production infrastructure operation, Team vendor management or Product handover. Needs agreement from pt-finance and pt-product-evolution. | ontologies/product-team/domain-models/domain-map.md |
| `pt-product-development-1` | The rows 'DevOps / access requests' (Identity & access management) and 'Cloud & technology providers / DevOps / hosting, services' have no cross-domain contract; the first exposes Business Support's service and is theirs to write. | ontologies/business-support/domain-models/domain-map.md |
| `pt-product-development-1` | On-call and operating procedures has basis 'proposal': no domain map names on-call or runbooks, so the capability rests on the graph's candidate description and mode reason alone. | ontologies/product-team/domain-models/domain-map.md |
| `pt-product-development-1` | Whether a transfer of operation is 'delivery risk' to report from DevOps to the Management Team. | ontologies/product-team/domain-models/domain-map.md |
| `pt-product-development-1` | Who in the team may see who is on call and the drafted access requests (personal data); the flags are not reviewed by Data Management & Security. | ontologies/business-support/domain-models/domain-map.md |
| `pt-product-evolution-1` | What a continuity plan holds, how often it is updated, and what 'successful' means. | ontologies/product-team/domain-models/domain-map.md |
| `pt-product-evolution-1` | What may be recorded of members' own intentions and circumstances, who may see it and for how long. | ontologies/product-team/domain-models/domain-map.md |
| `pt-product-evolution-1` | No context-map row carries the plan's inputs (SRE, Purchasing & outside services, Responsibilities & TMLUs) or its outputs (Project management, the Management Team). | ontologies/product-team/domain-models/domain-map.md |
| `pt-product-evolution-1` | Who plans, and who reports to the Management Team, when most members have left. | ontologies/management/domain-models/domain-map.md |
| `pt-product-evolution-1` | Who holds the Continuity steward role. | ontologies/management/domain-models/domain-map.md |
| `pt-product-evolution-1` | Whether a dependency on a single vendor or provider is covered by the continuity plan or by key dependency tracking. | ontologies/product-team/domain-models/domain-map.md |
| `pt-product-ontology-1` | Who approves meaning (the Catalog steward alone or the team by consensus), and so whether the history records a role, the team or a person as approver; a gap on stage 4 of pt:journey/meaning-approval | ontologies/product-team/domain-models/domain-map.md |
| `pt-product-ontology-1` | No retention period is recorded for catalog history, and whether the history of approved meaning is ever disposed of | ontologies/business-support/domain-models/domain-map.md |
| `pt-product-ontology-1` | Who makes an explicit decision to publish catalog content outside the team (guidelines rule 15; the operating model lists publication boundaries among decisions to ratify), and whether marketing material and customer guides need one | ontologies/management/domain-models/domain-map.md |
| `pt-product-ontology-1` | Whether the tie between contract, API documentation, permissions and MCP catalog versions and the catalog version is recorded in Catalog stewardship & change control or in Contracts & MCP tool catalog | ontologies/product-team/domain-models/domain-map.md |
| `pt-product-ontology-1` | Whether the evidence behind an approved version is part of the history, and what personal data from practitioner research that would bring | ontologies/product-team/domain-models/domain-map.md |
| `pt-product-ontology-1` | What becomes of answers, marketing material and guides already written from an entry that is later corrected or retired | ontologies/product-team/domain-models/domain-map.md |
| `pt-product-ontology-1` | The Support specialist has no graph edge to Approved knowledge publishing although the context map carries 'grounded answers' to Customer support and the journey map names the role; the tool design lists the role as a caller | ontologies/product-team/domain-models/domain-map.md |
| `pt-product-ontology-1` | Whether the product's own AI agent reads the published language unattended when it answers customers | ontologies/product-team/domain-models/domain-map.md |
| `pt-product-ontology-1` | Who holds the Catalog steward, Contract and tool curator and Continuity steward roles (role questions) | ontologies/management/domain-models/domain-map.md |
| `pt-product-ontology-1` | The three cross-domain contracts expose 'the published language' under rows the context map words as 'grounded answers', 'accurate positioning' and 'approved knowledge'; whether Catalog stewardship & change control also checks answers or marketing material for accuracy is not recorded | ontologies/product-team/domain-models/domain-map.md |
| `pt-product-ontology-1` | The three events of Approved knowledge publishing have no consuming side: the receiving capabilities (Ontology-grounded answering, Marketing materials production, User guide and help content authoring) have no tool design, so validate_tools.py will warn | ontologies/product-team/domain-models/domain-map.md |

## Checks at the last apply

- `validate_graphs`: passed
- `generate_agents --check`: passed
- `generate_capability_maps --check`: passed
- `validate_catalog`: FAILED
- `generate_catalog_index --check`: passed
- `validate_tools`: FAILED
- `generate_tools --check`: passed
