---
id: mgmt:domain-model/review/obligation-adoption
status: draft
owner: Management Team (Governance)
version: 0.1.0
---

# Review notes: Adopting a new or changed legal obligation

Written by `scripts/journey.py apply` from the notes of the agents that took the journey `mgmt:journey/obligation-adoption` through phases 5 to 8 of the [how-to](../../../../guidelines/product-ontology/08-how-to-build.md). Everything here is an agent's report or Proposal, not a decision. Runs: `mgmt-shared-operations-1`, `pt-management-1`.

## For the steward

Only points whose answer would change a journey's stages, a capability's owner or a specification's outcome.

| From | Question | Would change |
| --- | --- | --- |
| `mgmt-shared-operations-1` | Does Regulatory requirements translation start before the obligation is published in versioned form (obligation-adoption puts translation at stage 4 and publication at stage 5) or only after it (graph description 'requirements published in Compliance', regulatory-requirement-to-standard trigger 'Compliance publishes', and the register contract passing Regulatory requirements to Standards on approval)? | The order of stages 4 and 5 of mgmt:journey/obligation-adoption, and translation's precondition 1. |
| `mgmt-shared-operations-1` | Does Standards draft a working standard itself, or ask the Technical Team to propose it (gap in mgmt:journey/regulatory-requirement-to-standard stage 3)? If the Technical Team proposes, does approval sit in Technical standards approval instead of here? | Where the approval of a working standard sits (this capability or mgmt:capability/technical-standards-approval), and the stages of mgmt:journey/regulatory-requirement-to-standard. |
| `pt-management-1` | Can a Product Team ask for a later date or an exception to a mandatory change, and where (Shared services management, Standards, or nowhere)? | The outcome of a pt:catalog/specification/mandatory-change-planning scenario and possibly a stage in mgmt:journey/mandatory-cross-team-change and pt:journey/mandatory-change-delivery. |

## Hand-overs with no context-map row

| From | From | To | What |
| --- | --- | --- | --- |
| `mgmt-shared-operations-1` | bss:subdomain/privacy-data-protection | mgmt:subdomain/standards | Privacy requirements translated into working standards (bss:journey/privacy-requirements-lifecycle, stage 2) |
| `mgmt-shared-operations-1` | bss:subdomain/regulatory-compliance-advisory | mgmt:subdomain/standards | Legal obligations and marketing-rule changes for translation (bss:journey/legal-obligation-tracking, stage 3; bss:journey/marketing-rule-change-update, stage 1) |
| `pt-management-1` | tech:subdomain/technology-portability-migration-methods and tech:subdomain/ci-cd-practices-pipeline-tooling | pt:subdomain/project-management | The method and the tooling for a mandatory change (graph relations of pt:capability/mandatory-change-planning; no Product Team context-map row carries them; already open question 4 of the Management cross-domain contract) |

## Evidence still needed

None reported.

## Access review of earlier tool designs (Proposals)

None reported.

## Cross-team conflicts

| From | Conflict |
| --- | --- |
| `mgmt-shared-operations-1` | mgmt:journey/obligation-adoption (translation at stage 4, publication at stage 5) against mgmt:catalog/contract/obligations-register-publication (Regulatory requirements pass to Standards only when a version is approved and published) and the graph description of mgmt:capability/regulatory-requirements-translation. Both Management Team; Shared Operations vs Risk & Compliance (mgmt-risk-compliance). Not resolved. |
| `pt-management-1` | The Technical glossary's 'Mandatory cross-team change' says every team; the Management decision and the Product Team row say every Product Team (already open question 1 of mgmt:catalog/contract/shared-services-management-to-project-management-mandatory-cross-team-changes-and-their-dates). Changes none of a journey's stages, an owner or a specification outcome for this capability; park in the Management domain map's open questions. |

## Found while applying the notes

Nothing.

## Parked

| From | Point | Park in |
| --- | --- | --- |
| `mgmt-shared-operations-1` | Whether the CTO's agreement is a condition of approving a working standard (graph names the CTO as contributing only). | ontologies/management/domain-models/domain-map.md (open question 7, roles) |
| `mgmt-shared-operations-1` | Boundary between a working standard made from a privacy requirement and Business Support's published privacy requirements: which a team applies, and whether a privacy requirement is a Management-approved standard. | ontologies/management/domain-models/domain-map.md |
| `mgmt-shared-operations-1` | Whether working standards travel to the Technical Team by the 'Technical standards' row or need their own. | ontologies/management/domain-models/domain-map.md |
| `mgmt-shared-operations-1` | How an approved working standard is revised when the obligation under it changes (shared with standards publication's version and transition rules). | ontologies/management/domain-models/domain-map.md |
| `mgmt-shared-operations-1` | Compliance to Standards ('Regulatory requirements') has a context-map row and no cross-domain contract; Compliance owns what is exposed, so it is Compliance's (mgmt-risk-compliance) to write. | ontologies/management/domain-models/domain-map.md |
| `mgmt-shared-operations-1` | Policy obligations-published-once point 2 says other domains 'do not translate' obligations; the context map row says 'Rules become working standards'. Read here as: Standards makes working standards from the obligation without changing it. The wording should be reconciled. | ontologies/management/domain-models/domain-map.md |
| `pt-management-1` | What a team's progress on a mandatory change consists of, how often it is reported and what shows the change done; pt-management can offer a draft only once the Management side says what it needs to track. | ontologies/product-team/domain-models/domain-map.md |
| `pt-management-1` | How the members approve a plan (shared with Work planning). | ontologies/product-team/domain-models/domain-map.md |
| `pt-management-1` | What follows a missed fixed date (already open on the Management side). | ontologies/management/domain-models/domain-map.md |
| `pt-management-1` | Whether a mandatory change enters the roadmap first (Roadmap item handoff, pt:journey/external-change-into-roadmap) or is planned directly in Project management; the journeys differ. | ontologies/product-team/domain-models/domain-map.md |
| `pt-management-1` | Who holds the Work coordinator and Team governance liaison roles. Role question. | ontologies/management/domain-models/domain-map.md |

## Checks at the last apply

- `validate_graphs`: passed
- `generate_agents --check`: passed
- `generate_capability_maps --check`: passed
- `validate_catalog`: FAILED
- `generate_catalog_index --check`: passed
- `validate_tools`: FAILED
- `generate_tools --check`: passed
