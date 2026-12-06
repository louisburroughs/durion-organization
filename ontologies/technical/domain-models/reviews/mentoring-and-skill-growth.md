---
id: tech:domain-model/review/mentoring-and-skill-growth
status: draft
owner: Management Team (Governance)
version: 0.1.0
---

# Review notes: Growing a member's skills through mentoring and experiments

Written by `scripts/journey.py apply` from the notes of the agents that took the journey `tech:journey/mentoring-and-skill-growth` through phases 5 to 8 of the [how-to](../../../../guidelines/product-ontology/08-how-to-build.md). Everything here is an agent's report or Proposal, not a decision. Runs: `tech-talent-development-1`.

## For the steward

Only points whose answer would change a journey's stages, a capability's owner or a specification's outcome.

| From | Question | Would change |
| --- | --- | --- |
| `tech-talent-development-1` | Must the Technology researcher who owns an experiment (and the member) agree before a member joins it as a learning experiment, or is the Mentor's choice enough? | The outcome of the first scenario of tech:catalog/specification/experiment-based-learning, and possibly a stage-1 condition of tech:journey/mentoring-and-skill-growth. |
| `tech-talent-development-1` | Who approves an adjustment to a member's learning approach: the Talent pathway steward (graph contributing edge 'Adjustment of mentoring approach and mentor matching'), the Capability assessor (accountable), or nobody beyond Development planning's and Mentor matching's own agreements? | The outcome of the third scenario of tech:catalog/specification/learning-effectiveness-review and the approver in the tool design. |

## Hand-overs with no context-map row

None reported.

## Evidence still needed

| From | Point | Jurisdiction | Kind of source |
| --- | --- | --- | --- |
| `tech-talent-development-1` | Whether any law gives employees access to, or limits the keeping of, records of their development, progress findings and mentors' evidence of growth (personnel-file access and retention). | US federal and the states where members work (not listed); Canada federal and provincial | Statutes or regulator guidance on employee access to personnel records and on employee privacy |
| `tech-talent-development-1` | Whether any law bears on assigning employees to learning work or on recording their participation in experiments (for example time recorded as training). | US federal (wage and hour) and the states involved (not listed); Canada federal and provincial | Regulator guidance on training time and employee records |

## Access review of earlier tool designs (Proposals)

None reported.

## Cross-team conflicts

| From | Conflict |
| --- | --- |
| `tech-talent-development-1` | Direction of the coaching link differs between the two maps: the Technical context map has 'Mentoring & skill growth / coaching / Into the Technical Team', the Business Support context map has 'Team & individual coaching / coaching / Two-way' (ontologies/technical/domain-models/context-map.md, ontologies/business-support/domain-models/context-map.md). Affects stage 3 of tech:journey/mentoring-and-skill-growth only as wording; changes no stage, owner or specification outcome. Park in the Technical domain map's open questions; consult bss-coaching-advice. |
| `tech-talent-development-1` | bss:catalog/policy/coaching-content-stays-behind-confidentiality-wall draws the wall towards Product Teams and the Management Team; its open question 2 asks whether it reads the same towards the Technical Team. The learning effectiveness review assumes it does (guarantee 5). Changes no stage or owner; would change scenario 5 of the review only if the wall were narrower. Park in the Business Support domain map's open questions. |

## Found while applying the notes

Nothing.

## Parked

| From | Point | Park in |
| --- | --- | --- |
| `tech-talent-development-1` | What happens when no experiment fits a member's plan (to External training and certification, to Research agenda setting, or a plan revision). | ontologies/technical/domain-models/domain-map.md |
| `tech-talent-development-1` | What happens when an experiment ends or is set aside while a member is learning on it. | ontologies/technical/domain-models/domain-map.md |
| `tech-talent-development-1` | What the Mentor's evidence of growth holds and how often it is given; what counts as showing the planned growth and when a check is due. | ontologies/technical/domain-models/domain-map.md |
| `tech-talent-development-1` | Whether a periodic Capability assessment and the learning effectiveness review are one check or two in stage 4. | ontologies/technical/domain-models/domain-map.md |
| `tech-talent-development-1` | Whether time on a learning experiment is a TMLU commitment of the member or the Mentor. | ontologies/technical/domain-models/domain-map.md |
| `tech-talent-development-1` | Whether a member is named in an experiment's records, and who may read learning records and progress findings, for how long. | ontologies/technical/domain-models/domain-map.md |
| `tech-talent-development-1` | What may be recorded of confidential conversations about stalled growth; what follows a disputed progress finding. | ontologies/technical/domain-models/domain-map.md |
| `tech-talent-development-1` | Whether a progress finding itself passes to Readiness review, or only the Mentor's evidence by the row 'readiness'. | ontologies/technical/domain-models/domain-map.md |
| `tech-talent-development-1` | The 'learning through experiments' row runs both ways; whether Technology research & experiments should own a second cross-domain contract for the experiments it offers members, or the one written here (named from Mentoring & skill growth, with the row's direction kept in front matter) covers both halves. | ontologies/technical/domain-models/domain-map.md |
| `tech-talent-development-1` | Role question: no role exists in any graph for the member in development, so the member's agreement and part cannot be tied to a role. | ontologies/management/domain-models/domain-map.md |
| `tech-talent-development-1` | No contributing role edges exist for tech:capability/experiment-based-learning, although the journey names the Technology researcher (stage 1) and the Sandbox steward (stage 2). | ontologies/technical/domain-models/domain-map.md |

## Checks at the last apply

- `validate_graphs`: passed
- `generate_agents --check`: passed
- `generate_capability_maps --check`: passed
- `validate_catalog`: FAILED
- `generate_catalog_index --check`: passed
- `validate_tools`: FAILED
- `generate_tools --check`: passed
