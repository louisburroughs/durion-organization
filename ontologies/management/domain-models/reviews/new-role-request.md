---
id: mgmt:domain-model/review/new-role-request
status: draft
owner: Management Team (Governance)
version: 0.1.0
---

# Review notes: Adding a role a team needs

Written by `scripts/journey.py apply` from the notes of the agents that took the journey `mgmt:journey/new-role-request` through phases 5 to 8 of the [how-to](../../../../guidelines/product-ontology/08-how-to-build.md). Everything here is an agent's report or Proposal, not a decision. Runs: `mgmt-human-resources-1`.

## For the steward

Only points whose answer would change a journey's stages, a capability's owner or a specification's outcome.

| From | Question | Would change |
| --- | --- | --- |
| `mgmt-human-resources-1` | May a team request a role that is not in the published frameworks, and if so who has the last word when the Management Team finds that an existing role fits: the team or the Management Team? | Whether mgmt:journey/new-role-request keeps its stages 1, 2 and 4 at all; the specification of role competency definition (no scenario covers a request or the matching, contract guarantee 5 is open); and what follows mgmt.not-found.role-not-published in every team's vacancy definition. |
| `mgmt-human-resources-1` | Are role competencies part of 'the role and pay frameworks' the Management Team determines and publishes (the graph says so; the domain map and the policy name roles and base pay only), and may a role be published before its competencies are approved? | The specification's outcome ('A team can read what a published role requires'), whether role-and-pay-frameworks requires this capability rather than merely following it, and the Exposed table of the cross-domain contract to People-practice training & materials. |

## Hand-overs with no context-map row

| From | From | To | What |
| --- | --- | --- | --- |
| `mgmt-human-resources-1` | mgmt:subdomain/talent-acquisition | bss:subdomain/candidate-screening-support | The competencies of a published role, used in screening criteria (graph relation; bss:journey/candidate-screening-request stage 2). The Management row to Business Support names 'Role and pay frameworks out' and the Business Support row names People-practice training & materials only. |
| `mgmt-human-resources-1` | mgmt:subdomain/talent-acquisition | tech:subdomain/onboarding-capability-assessment | The competencies of published roles, against which capability is assessed and the technical skills framework is kept (tech:journey/technical-skills-framework-upkeep stages 1 and 5). |
| `mgmt-human-resources-1` | mgmt:subdomain/talent-acquisition | tech:subdomain/advancement-transfer-pathways | The competencies of published roles, against which advancement criteria are defined (graph relation). |
| `mgmt-human-resources-1` | tech:subdomain/onboarding-capability-assessment | mgmt:subdomain/talent-acquisition | The technical skills framework, used when role competencies are defined (mgmt:journey/role-and-pay-framework-publication stage 2). |
| `mgmt-human-resources-1` | pt:subdomain/membership-hiring (and Membership & hiring of the other three teams) | mgmt:subdomain/talent-acquisition | A team's described need for a role that is not published, and the answer back (the role published, or which existing role fits): mgmt:journey/new-role-request stages 1 and 4. |

## Evidence still needed

| From | Point | Jurisdiction | Kind of source |
| --- | --- | --- | --- |
| `mgmt-human-resources-1` | What an employer may lawfully require of a person in a role (job-relatedness of requirements and equal-employment rules on selection criteria), which would bound the content of role competencies. | US federal and the states where people work (not listed); then Canada, federal and provincial | Regulator guidance (EEOC; Canadian Human Rights Commission and provincial equivalents) |
| `mgmt-human-resources-1` | Whether the requirements and duties stated for a role bear on its minimum-pay and overtime classification, so that competencies and pay classification must be set together. | US federal and the states where people work (not listed); then Canada | Regulator guidance (US Department of Labor; Canadian federal and provincial labour standards) |

## Access review of earlier tool designs (Proposals)

None reported.

## Cross-team conflicts

| From | Conflict |
| --- | --- |
| `mgmt-human-resources-1` | The Management graph describes role competencies 'as part of the role frameworks teams hire within', while the Management domain map, mgmt:catalog/policy/published-roles-and-base-pay and the cross-domain contract talent-acquisition-to-people-practice-training-materials-role-and-pay-frameworks name roles and base pay only. Not resolved. |
| `mgmt-human-resources-1` | The Technical journey map (technical-skills-framework-upkeep, stage 5) leaves open whether the Management Team must agree the technical skills framework, while the Technical graph relates that framework to Talent acquisition as 'the role frameworks the skills framework must fit'. Would change a specification's outcome only if agreement is required; otherwise park in the Technical domain map. |

## Found while applying the notes

Nothing.

## Parked

| From | Point | Park in |
| --- | --- | --- |
| `mgmt-human-resources-1` | Whether a team's role description and Business Support's screening criteria must stay within the published competencies (Business Support, Screening criteria definition, open question 2, asks for agreement from mgmt-human-resources). Not decided here; nothing in the new files assumes it. | ontologies/management/domain-models/domain-map.md |
| `mgmt-human-resources-1` | Whether the Management Team must agree the Technical Team's technical skills framework or only be informed, and which prevails where the two differ. | ontologies/technical/domain-models/domain-map.md |
| `mgmt-human-resources-1` | What a competency definition holds (skills, levels, responsibilities, qualifications) is not recorded. | ontologies/management/domain-models/domain-map.md |
| `mgmt-human-resources-1` | Whether approval by the accountable role is enough or the Management Team agrees competencies by consensus, as the publication journey has for the frameworks (stage 5). | ontologies/management/domain-models/domain-map.md |
| `mgmt-human-resources-1` | A change of competencies while a vacancy for the role is open or screening is under way; mgmt.undecided.vacancy-withdrawn-or-changed already covers a framework change during an open vacancy. | ontologies/management/domain-models/domain-map.md |
| `mgmt-human-resources-1` | No edge was reported from the stage 1 capabilities of mgmt:journey/new-role-request (vacancy definition, membership needs assessment, member selection and hiring, staffing needs planning) to role competency definition: the order holds only in this journey, and elsewhere a vacancy is defined for a role already published. | ontologies/management/domain-models/domain-map.md |
| `mgmt-human-resources-1` | The entries of mgmt:capability/role-and-pay-frameworks and its contract were not edited; if competencies are confirmed as part of the frameworks, its outputs and the cross-domain contract's Exposed table need the competencies added. | ontologies/management/domain-models/domain-map.md |
| `mgmt-human-resources-1` | The capability has basis 'proposal': no domain map names role competencies, so no policy was written for it. | ontologies/management/domain-models/domain-map.md |

## Checks at the last apply

- `validate_graphs`: passed
- `generate_agents --check`: passed
- `generate_capability_maps --check`: passed
- `validate_catalog`: FAILED
- `generate_catalog_index --check`: passed
- `validate_tools`: FAILED
- `generate_tools --check`: passed
