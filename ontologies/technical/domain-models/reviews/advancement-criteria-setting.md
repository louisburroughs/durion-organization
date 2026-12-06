---
id: tech:domain-model/review/advancement-criteria-setting
status: draft
owner: Management Team (Governance)
version: 0.1.0
---

# Review notes: Setting and revising the advancement and transfer criteria

Written by `scripts/journey.py apply` from the notes of the agents that took the journey `tech:journey/advancement-criteria-setting` through phases 5 to 8 of the [how-to](../../../../guidelines/product-ontology/08-how-to-build.md). Everything here is an agent's report or Proposal, not a decision. Runs: `tech-talent-development-1`.

## For the steward

Only points whose answer would change a journey's stages, a capability's owner or a specification's outcome.

| From | Question | Would change |
| --- | --- | --- |
| `tech-talent-development-1` | Do the advancement and transfer criteria need the Management Team's approval, or does the Technical Team's consensus alone make them publishable? | The stages of tech:journey/advancement-criteria-setting (stage 4) and the outcome of the specification's publication scenario; also Readiness review, which cannot give any finding until criteria are published. |
| `tech-talent-development-1` | Is consultation with selecting teams (stage 2) a stage with a capability of its own, or is it dropped? No capability covers it and the selection capabilities placed there select members rather than give views on criteria. | The stages of tech:journey/advancement-criteria-setting (stage 2) and possibly a new capability's owner. |
| `tech-talent-development-1` | What is the check against pay and reward frameworks at stage 3, and which Management capability makes it? Advancement outcome intake receives outcomes, not criteria. | The stages of tech:journey/advancement-criteria-setting (stage 3) and a capability's owner. |

## Hand-overs with no context-map row

| From | From | To | What |
| --- | --- | --- | --- |
| `tech-talent-development-1` | tech:subdomain/advancement-transfer-pathways | pt:subdomain/membership-hiring | The published advancement and transfer criteria (journey outcome: Product Teams can see them); the only row carries 'members available for selection'. |
| `tech-talent-development-1` | tech:subdomain/advancement-transfer-pathways | bss:subdomain/membership-hiring | The published advancement and transfer criteria (journey outcome: Business Support can see them); the only row carries 'members available for selection'. |
| `tech-talent-development-1` | pt:subdomain/membership-hiring | tech:subdomain/advancement-transfer-pathways | What Product Teams look for in a member, for consultation on the criteria (journey stage 2). |
| `tech-talent-development-1` | bss:subdomain/membership-hiring | tech:subdomain/advancement-transfer-pathways | What Business Support looks for in a member, for consultation on the criteria (journey stage 2). |
| `tech-talent-development-1` | tech:subdomain/advancement-transfer-pathways | mgmt:subdomain/talent-retention | Drafted criteria for the check against pay and reward frameworks, and its result back (journey stage 3); the only row carries 'advancement & transfer outcomes'. |
| `tech-talent-development-1` | mgmt:subdomain/talent-acquisition | tech:subdomain/advancement-transfer-pathways | A change in the role frameworks that calls for the criteria to be revised (journey trigger). |

## Evidence still needed

| From | Point | Jurisdiction | Kind of source |
| --- | --- | --- | --- |
| `tech-talent-development-1` | Whether any rule constrains written criteria used for promotion and internal moves between teams (for example equal-employment rules on promotion criteria and their documentation) | US federal, then the US states where members work (not listed); Canada federal and provincial | Regulator guidance (EEOC; Canadian Human Rights Commission and provincial equivalents) |

## Access review of earlier tool designs (Proposals)

None reported.

## Cross-team conflicts

| From | Conflict |
| --- | --- |
| `tech-talent-development-1` | The graph description of tech:capability/advancement-criteria-definition says criteria 'by which a member advances'; the journey tech:journey/advancement-criteria-setting and the Technical glossary ('Published criteria (advancement and transfer)') include transfer. Same team, not cross-team; reported, not resolved. |

## Found while applying the notes

Nothing.

## Parked

| From | Point | Park in |
| --- | --- | --- |
| `tech-talent-development-1` | Where the criteria are published and who may read them (stage 5 gap); a knowledge-catalog entry is proposed in the Technical context map's next steps. | ontologies/technical/domain-models/domain-map.md |
| `tech-talent-development-1` | Whether transfer has criteria of its own, or criteria per receiving team. | ontologies/technical/domain-models/domain-map.md |
| `tech-talent-development-1` | What happens to readiness findings that rest on earlier criteria when new ones are published, and whether earlier versions are kept. | ontologies/technical/domain-models/domain-map.md |
| `tech-talent-development-1` | How a level in the criteria relates to a published role and its base pay. | ontologies/management/domain-models/domain-map.md |
| `tech-talent-development-1` | Who holds the Talent pathway steward role. | ontologies/management/domain-models/domain-map.md |
| `tech-talent-development-1` | Whether a valued specialist career inside the Technical Team is one of the published paths (gap on stage 3 of tech:journey/unselected-ready-member). | ontologies/technical/domain-models/domain-map.md |

## Checks at the last apply

- `validate_graphs`: passed
- `generate_agents --check`: passed
- `generate_capability_maps --check`: passed
- `validate_catalog`: FAILED
- `generate_catalog_index --check`: passed
- `validate_tools`: FAILED
- `generate_tools --check`: passed
