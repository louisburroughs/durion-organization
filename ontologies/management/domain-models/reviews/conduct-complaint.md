---
id: mgmt:domain-model/review/conduct-complaint
status: draft
owner: Management Team (Governance)
version: 0.1.0
---

# Review notes: Handling a conduct complaint

Written by `scripts/journey.py apply` from the notes of the agents that took the journey `mgmt:journey/conduct-complaint` through phases 5 to 8 of the [how-to](../../../../guidelines/product-ontology/08-how-to-build.md). Everything here is an agent's report or Proposal, not a decision. Runs: `mgmt-human-resources-1`.

## For the steward

Only points whose answer would change a journey's stages, a capability's owner or a specification's outcome.

| From | Question | Would change |
| --- | --- | --- |
| `mgmt-human-resources-1` | Who decides at intake whether a matter is a conduct complaint (investigated in Employment & separation) or a peer disagreement for Business Support's conflict coaching, and is anything passed between them? | The stages of mgmt:journey/conduct-complaint (a branch to conflict coaching after intake or only before it at stage 1), and the outcome of a complaint-intake scenario that is not written for lack of a rule. |
| `mgmt-human-resources-1` | What happens to a conduct or wage complaint raised by someone who is not a current employee (a former employee, an applicant, a contractor)? | The outcome of a complaint-intake scenario (received or not) and possibly which capability receives it. |

## Hand-overs with no context-map row

| From | From | To | What |
| --- | --- | --- | --- |
| `mgmt-human-resources-1` | mgmt:subdomain/employment-separation | bss:subdomain/mediation-conflict-resolution | A matter found to be a peer disagreement rather than a complaint, for conflict coaching (graph edge complaint-intake relates_to; mgmt:journey/conduct-complaint hands_to) |

## Evidence still needed

| From | Point | Jurisdiction | Kind of source |
| --- | --- | --- | --- |
| `mgmt-human-resources-1` | Whether an employer must receive, record or keep a workplace conduct or wage complaint in a given way, and for how long the record is kept | US federal and the states where employees work (not listed); Canada federal and provincial | regulator guidance (EEOC, DOL Wage and Hour Division; Government of Canada, Labour Program) |
| `mgmt-human-resources-1` | Protection against retaliation for raising a discrimination, harassment or wage complaint, and what intake must tell the person | US federal (EEOC-enforced laws, FLSA) and the states involved; Canada federal and provincial | regulator guidance (www.eeoc.gov, www.dol.gov; www.canada.ca) |
| `mgmt-human-resources-1` | Whether employees raising a complaint together is protected concerted activity, which would affect how intake treats a group complaint | US federal (NLRA) | regulator guidance (www.nlrb.gov) |

## Access review of earlier tool designs (Proposals)

None reported.

## Cross-team conflicts

None reported.

## Found while applying the notes

Nothing.

## Parked

| From | Point | Park in |
| --- | --- | --- |
| `mgmt-human-resources-1` | How a complaint passes from intake to investigation: a role question (both capabilities are owned by the candidate Employee relations investigator). | ontologies/management/domain-models/domain-map.md, open question 7 |
| `mgmt-human-resources-1` | What a conduct or wage complaint holds and in what form it is received. | ontologies/management/domain-models/domain-map.md, Open questions |
| `mgmt-human-resources-1` | A person at intake who is named in the complaint; the recorded decision covers investigating only. | ontologies/management/domain-models/domain-map.md, Open questions |
| `mgmt-human-resources-1` | A withdrawn conduct or wage complaint. | ontologies/management/domain-models/domain-map.md, Open questions |
| `mgmt-human-resources-1` | Retention of complaint records and which records rule applies (Business Support's Records management & retention not linked). | ontologies/management/domain-models/domain-map.md, Open questions (item 8 personal-data bullets) |
| `mgmt-human-resources-1` | Where intake learns whether the person complained about is a Management Team member. | ontologies/management/domain-models/domain-map.md, Open questions |

## Checks at the last apply

- `validate_graphs`: passed
- `generate_agents --check`: passed
- `generate_capability_maps --check`: passed
- `validate_catalog`: FAILED
- `generate_catalog_index --check`: passed
- `validate_tools`: FAILED
- `generate_tools --check`: passed
