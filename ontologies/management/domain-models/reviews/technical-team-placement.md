---
id: mgmt:domain-model/review/technical-team-placement
status: draft
owner: Management Team (Governance)
version: 0.1.0
---

# Review notes: Placing a person in the Technical Team

Written by `scripts/journey.py apply` from the notes of the agents that took the journey `mgmt:journey/technical-team-placement` through phases 5 to 8 of the [how-to](../../../../guidelines/product-ontology/08-how-to-build.md). Everything here is an agent's report or Proposal, not a decision. Runs: `tech-talent-development-1`.

## For the steward

Only points whose answer would change a journey's stages, a capability's owner or a specification's outcome.

| From | Question | Would change |
| --- | --- | --- |
| `tech-talent-development-1` | In 'Placing a person in the Technical Team' (mgmt:journey/technical-team-placement), does Graduate intake belong in stage 1, 'Identification of the person to place', as the graph has it, or after the placement (with onboarding, stage 4), as its description and tech:journey/graduate-intake (stage 3) have it? | The journey's stages: the stage that uses tech:capability/graduate-intake; and the edge 'graduate-intake requires technical-team-placement', which cannot hold if intake comes first. |
| `tech-talent-development-1` | Is graduate hiring driven by the Technical Team's own selection or by Management placement, and does a placed graduate need the team's selection as well? (Same question as the gap in mgmt:journey/technical-team-placement stage 2.) | The specification's outcome: whether a placed graduate is received on the placement alone (first scenario) or only after the team's selection; and the journey's stage 2. |
| `tech-talent-development-1` | What does the external-party row 'Universities & research community to Onboarding & capability assessment: graduate hires' carry: candidates (which would then belong with hiring), a relationship, or facts about a person? | The capability's owner: if the row means sourcing of candidates, that responsibility sits with Talent acquisition or Membership & hiring, not Onboarding & capability assessment; needs agreement from mgmt-human-resources and tech-team-management. |

## Hand-overs with no context-map row

| From | From | To | What |
| --- | --- | --- | --- |
| `tech-talent-development-1` | tech:subdomain/onboarding-capability-assessment (Graduate intake) | External party: universities & research community | Feedback on how graduates fared (tech:journey/graduate-intake, stage 4). The context-map row runs 'Into the Technical Team' only; nothing is carried out. |
| `tech-talent-development-1` | tech:subdomain/membership-hiring (Technical Team) | tech:subdomain/onboarding-capability-assessment | The Technical Team's own selection of, or agreement to, a graduate, if it is needed. Team Management has no recorded links inside the team. |

## Evidence still needed

| From | Point | Jurisdiction | Kind of source |
| --- | --- | --- | --- |
| `tech-talent-development-1` | What an employer and a university or research body may tell each other about a named graduate (the graduate's education record going to the employer; how the graduate fared going back) | US federal (education-records privacy) and the states involved, which are not listed; Canada federal and provincial privacy law | Regulator guidance (US Department of Education for student records; Canadian federal and provincial privacy commissioners). Not on this agent's research allow-list: a candidate for the allow-list or for the research-librarian. |
| `tech-talent-development-1` | Whether any rule bears on taking in graduates who work under a student or post-study work authorisation, beyond what employment eligibility verification already covers | US federal; Canada federal | The Management RAG's employment-eligibility research note covers verification in general; a regulator source on graduates is not in the RAG. |

## Access review of earlier tool designs (Proposals)

None reported.

## Cross-team conflicts

| From | Conflict |
| --- | --- |
| `tech-talent-development-1` | Graduates: the Technical context map (ontologies/technical/domain-models/context-map.md, External parties) brings 'graduate hires' from universities straight into Onboarding & capability assessment; the Management domain map and graph (ontologies/management/domain-models/domain-map.md; the edge tech:capability/graduate-intake relates_to mgmt:subdomain/talent-acquisition, 'hiring of the graduates') put the hiring and placement in Talent acquisition, and the Management context map names no university. Would change a capability's owner (sourcing of graduates) and the placement journey's stages. |
| `tech-talent-development-1` | Placement or own selection: the Technical domain map has the team selecting its own members (Membership & hiring); the Management domain map has Talent acquisition placing new hires in the Technical Team. Already reported for New-hire onboarding and Technical Team placement; it applies to graduate intake unchanged. Would change a journey's stages (mgmt:journey/technical-team-placement stage 2). |

## Found while applying the notes

Nothing.

## Parked

| From | Point | Park in |
| --- | --- | --- |
| `tech-talent-development-1` | What makes a hire a graduate hire, and whether the placement hand-over marks a new hire as one (the placed-people contract carries only 'new hire or developing employee'). | ontologies/technical/domain-models/domain-map.md |
| `tech-talent-development-1` | Whether to tell graduate sources how their graduates fared, and what may be shared without personal data; no capability covers it. | ontologies/technical/domain-models/domain-map.md |
| `tech-talent-development-1` | Where graduate intake ends and New-hire onboarding starts; both are used in stage 3 of tech:journey/graduate-intake, and when onboarding ends is already open. | ontologies/technical/domain-models/domain-map.md |
| `tech-talent-development-1` | 'Entry assessment' (graph edge) and 'Initial assessment' (glossary) are not said to be one thing; the files use the glossary's term. | ontologies/technical/domain-models/domain-map.md |
| `tech-talent-development-1` | What an intake record holds and which steps are deterministic under the secondary mode. | ontologies/technical/domain-models/domain-map.md |
| `tech-talent-development-1` | tech.not-ready.person-not-handed-over, tech.undecided.placement-or-own-selection and tech.withdrawn.person-left-during-onboarding are reused; their 'Raised by' in the Technical errors.md should gain tech:catalog/contract/graduate-intake, and the first and third are worded for onboarding. | ontologies/technical/domain-models/domain-map.md |
| `tech-talent-development-1` | No cross-domain contract exists for the external-party row 'graduate hires'; the Technical Team does not own what an external party exposes, and no anti-corruption layer is described for it. | ontologies/technical/domain-models/domain-map.md |
| `tech-talent-development-1` | Whether a placed graduate counts as a person in development before a development plan exists (mentor capacity). | ontologies/technical/domain-models/domain-map.md |
| `tech-talent-development-1` | Who holds the Onboarding guide role (role question). | ontologies/management/domain-models/domain-map.md |

## Checks at the last apply

- `validate_graphs`: passed
- `generate_agents --check`: passed
- `generate_capability_maps --check`: passed
- `validate_catalog`: FAILED
- `generate_catalog_index --check`: passed
- `validate_tools`: FAILED
- `generate_tools --check`: passed
