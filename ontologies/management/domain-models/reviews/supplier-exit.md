---
id: mgmt:domain-model/review/supplier-exit
status: draft
owner: Management Team (Governance)
version: 0.1.0
---

# Review notes: Exiting or replacing a critical vendor

Written by `scripts/journey.py apply` from the notes of the agents that took the journey `mgmt:journey/supplier-exit` through phases 5 to 8 of the [how-to](../../../../guidelines/product-ontology/08-how-to-build.md). Everything here is an agent's report or Proposal, not a decision. Runs: `mgmt-risk-compliance-1`, `mgmt-shared-operations-1`.

## For the steward

Only points whose answer would change a journey's stages, a capability's owner or a specification's outcome.

| From | Question | Would change |
| --- | --- | --- |
| `mgmt-risk-compliance-1` | Who approves the corporate continuity plan (recorded gap, Keeping the corporate continuity plan ready, stage 3)? The tool design names the Continuity and emergency coordinator until it is set. | A capability's approver and the specification's approval scenarios; possibly the journey's stage 3 roles |
| `mgmt-risk-compliance-1` | In Exiting or replacing a critical vendor, stage 2, is the continuity plan revised for each critical vendor's assessed risk, or only checked against it? | The specification's outcome for the supplier-exit scenario and whether stage 2 ends with an approved revision |
| `mgmt-shared-operations-1` | Who declares a change mandatory: the Management Team by consensus, or the CEO or the CTO (journey mandatory-cross-team-change stage 2 gap; domain map open question 6)? | The specification's outcome for declaration and the owner of the publish operation; possibly a consensus stage in the journey. |
| `mgmt-shared-operations-1` | What happens when a team will miss the fixed date: cover, an exception through Standards, escalation, or risk registered (journey stage 6 gap)? | The stages of mandatory-cross-team-change (stage 6) and a specification outcome for late teams. |
| `mgmt-shared-operations-1` | In a vendor exit, is the mandatory change declared on the accepted exit plan or only after the decision to exit, whose owner is not set (supplier-exit stage 4 gap)? | Whether supplier-exit stage 5 requires stage 4's decision (a requires edge) and the specification's precondition. |

## Hand-overs with no context-map row

| From | From | To | What |
| --- | --- | --- | --- |
| `mgmt-risk-compliance-1` | mgmt:subdomain/procurement | mgmt:subdomain/enterprise-risk | The accepted supplier risk assessment and exit plan of a vendor the corporation or every product depends on (supplier-exit stages 1 to 2) |
| `mgmt-risk-compliance-1` | mgmt:subdomain/standards | mgmt:subdomain/enterprise-risk | The approved product backup and recovery requirements the plan relies on |
| `mgmt-risk-compliance-1` | mgmt:subdomain/workplace-technology-support | mgmt:subdomain/enterprise-risk | The emergency access arrangements the plan relies on |
| `mgmt-risk-compliance-1` | Product Teams | mgmt:subdomain/enterprise-risk | A product's recovery results (pt:journey/backup-and-recovery-assurance, stage 8) |
| `mgmt-risk-compliance-1` | mgmt:subdomain/enterprise-risk | Product Teams | The corporate continuity plan, from which pt:journey/backup-and-recovery-assurance 'comes from' |
| `mgmt-risk-compliance-1` | mgmt:subdomain/enterprise-risk | mgmt:subdomain/brand-corporate-communications | The continuity plan when in use (graph: coordination of outside communication); the existing row carries declared emergencies only |
| `mgmt-shared-operations-1` | mgmt:subdomain/shared-services-management | tech:subdomain/technology-portability-migration-methods | The declared mandatory change and its fixed date, which the Technical Team plans its method and tooling work to (Technical glossary, 'Fixed date'); the existing rows run only into Shared services management. |
| `mgmt-shared-operations-1` | mgmt:subdomain/shared-services-management | mgmt:subdomain/enterprise-risk | The late teams of a mandatory change, whose risk is registered (journey mandatory-cross-team-change stage 6, outcome). |
| `mgmt-shared-operations-1` | mgmt:subdomain/shared-services-management | mgmt:subdomain/standards | Late teams for exception and non-conformance handling (same journey, stage 6); inside Shared Operations, but no subdomain link is listed in section 1 of the Management context map. |
| `mgmt-shared-operations-1` | tech:subdomain/technology-portability-migration-methods | pt:subdomain/project-management | The method (and from CI/CD practices & pipeline tooling, the tooling) for a mandatory change, which the Product Team graph relates to its planning directly; no row carries it to the Product Teams, and none from Shared services management onward. |

## Evidence still needed

| From | Point | Jurisdiction | Kind of source |
| --- | --- | --- | --- |
| `mgmt-risk-compliance-1` | Whether any law or regulator requires the corporation to keep a business continuity plan of a given form (for example as a condition of handling customers' personal or payment data) | US federal and the states involved (not listed); Delaware for the entity; Canada federal and provincial | statute, regulator guidance; ISO 22301 summary from iso.org for the standard's requirements |
| `mgmt-risk-compliance-1` | Whether insurers commonly require a continuity plan as a condition of cover | US (state insurance regulation); Canada | NAIC or insurer guidance |

## Access review of earlier tool designs (Proposals)

None reported.

## Cross-team conflicts

| From | Conflict |
| --- | --- |
| `mgmt-shared-operations-1` | Scope of a mandatory change: the Management domain map decision ('a change that every Product Team must make') and graph description say every Product Team; the Management and Technical context-map rows for the method and tooling and the Technical glossary entry 'Mandatory cross-team change' (ontologies/technical/knowledge-catalog/glossary.md) say every team. Would change a specification's outcome (who receives the change) only if Business Support and the Technical Team are bound; park in the Management domain map until then. |

## Found while applying the notes

Nothing.

## Parked

| From | Point | Park in |
| --- | --- | --- |
| `mgmt-risk-compliance-1` | What the corporate continuity plan must hold and how often it is reviewed | ontologies/management/domain-models/domain-map.md (Open questions) |
| `mgmt-risk-compliance-1` | Context-map rows for supplier risk (Procurement), backup and recovery requirements (Standards), emergency access (Workplace technology & support) and recovery results (Product Teams) into Enterprise risk, and the plan out to the teams | ontologies/management/domain-models/domain-map.md (Open questions) |
| `mgmt-risk-compliance-1` | Whether key-person facts given to the plan name people or roles only | ontologies/management/domain-models/domain-map.md (Open questions) |
| `mgmt-shared-operations-1` | Whether a mandatory change binds every Product Team only (decision wording) or every team, including Business Support and the Technical Team (method and tooling rows say 'every team'). | ontologies/management/domain-models/domain-map.md |
| `mgmt-shared-operations-1` | How the declared change reaches the Technical Team, and the method and tooling reach the Product Teams: no context-map rows. | ontologies/management/domain-models/domain-map.md |
| `mgmt-shared-operations-1` | How a fixed date is chosen and whether it may be moved once published. | ontologies/management/domain-models/domain-map.md |
| `mgmt-shared-operations-1` | What a team's progress consists of, how often it is reported and what shows the change done; needs agreement from pt-management (Project management) and tech-delivery-practices-tooling (the tooling that shows it done). | ontologies/product-team/domain-models/domain-map.md |
| `mgmt-shared-operations-1` | The context-map design rule lists the only constraints a team must accept as they are (approved standards, Business Support's security and privacy policies, legal and financial obligations); a mandatory change forced by a shared vendor's change or exit is none of these by name. | ontologies/management/domain-models/domain-map.md |
| `mgmt-shared-operations-1` | The Management context map row names 'Product Teams' with no subdomain; the cross-domain contract uses the Product Team map's Project management. | ontologies/management/domain-models/domain-map.md |

## Checks at the last apply

- `validate_graphs`: passed
- `generate_agents --check`: passed
- `generate_capability_maps --check`: passed
- `validate_catalog`: FAILED
- `generate_catalog_index --check`: passed
- `validate_tools`: FAILED
- `generate_tools --check`: passed
