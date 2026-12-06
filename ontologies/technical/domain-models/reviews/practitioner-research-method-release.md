---
id: tech:domain-model/review/practitioner-research-method-release
status: draft
owner: Management Team (Governance)
version: 0.1.0
---

# Review notes: Releasing a practitioner research method

Written by `scripts/journey.py apply` from the notes of the agents that took the journey `tech:journey/practitioner-research-method-release` through phases 5 to 8 of the [how-to](../../../../guidelines/product-ontology/08-how-to-build.md). Everything here is an agent's report or Proposal, not a decision. Runs: `tech-knowledge-engineering-1`.

## For the steward

Only points whose answer would change a journey's stages, a capability's owner or a specification's outcome.

| From | Question | Would change |
| --- | --- | --- |
| `tech-knowledge-engineering-1` | Who holds a pilot's research records (recordings, transcripts, consent): does a pilot run inside a willing Product Team's research, with the team holding them (guide 4, policy point 7, Technical glossary 'Research records'), or does the Technical Team hold pilot records itself in Practitioner research methods? | The specification's outcome (what is kept and where after a pilot), and possibly the journey's stage 4 (a Product Team role and capability would join it). |
| `tech-knowledge-engineering-1` | What must a pilot show for the method to be offered to Product Teams at stage 5, or is the methodologist's judgement alone enough? | The specification's outcome (whether a pilot result can be a pass or a revise, and what moves the journey to stage 5). |

## Hand-overs with no context-map row

| From | From | To | What |
| --- | --- | --- | --- |
| `tech-knowledge-engineering-1` | tech:subdomain/practitioner-research-methods | tech:subdomain/packaging-dissemination | The pilot result, for documenting and offering the method at stage 5 (Adoption documentation); no row in the Technical context map section 1, and between domains only agreed messages cross. |
| `tech-knowledge-engineering-1` | tech:subdomain/practitioner-research-methods | bss:subdomain/privacy-data-protection | A planned pilot that collects practitioners' personal data in a new way, if a data protection impact check is needed; no row carries a request for a check from the Technical Team. |

## Evidence still needed

| From | Point | Jurisdiction | Kind of source |
| --- | --- | --- | --- |
| `tech-knowledge-engineering-1` | Whether consent of all parties or of one party is needed to record an interview or observation of a practitioner | US federal and the US states where practitioners are (not recorded) | Federal statute and state wiretap or recording-consent statutes |
| `tech-knowledge-engineering-1` | Consent and privacy rules for recording and keeping interviews of practitioners in Canada | Canada federal and the provinces involved (if practitioners in Canada take part) | Federal private-sector privacy statute and regulator guidance; provincial privacy statutes |
| `tech-knowledge-engineering-1` | Whether research with practitioners outside employment needs any further notice or authorization | US federal and states; Canada | Regulator guidance on collecting personal information for research |

## Access review of earlier tool designs (Proposals)

None reported.

## Cross-team conflicts

| From | Conflict |
| --- | --- |
| `tech-knowledge-engineering-1` | Guide 4 ('The Technical Team owns the research methods and the interview-agent tooling. The Product Team runs the research'), tech:catalog/policy/practitioner-research-safeguards-consent-minimal-data-access-retention point 7 and the Technical glossary ('Research records ... Not held by the Technical Team') against the graph's tech:capability/research-method-piloting and the Technical context map row 'Domain practitioners / Practitioner research methods / method pilots / Two-way', which have the Technical Team piloting with practitioners itself. Touches pt-product-ontology (Knowledge acquisition & practitioner research, ontologies/product-team/domain-models/context-map.md). Would change a specification's outcome and possibly the journey's stage 4; sent to the steward. |

## Found while applying the notes

Nothing.

## Parked

| From | Point | Park in |
| --- | --- | --- |
| `tech-knowledge-engineering-1` | How practitioners are found for a pilot and what follows too few or a withdrawal. | ontologies/technical/domain-models/domain-map.md |
| `tech-knowledge-engineering-1` | What the anti-corruption layer with domain practitioners ('method pilots', Technical context map section 3) translates. | ontologies/technical/domain-models/domain-map.md |
| `tech-knowledge-engineering-1` | No context-map row from Practitioner research methods to Packaging & dissemination for the pilot result. | ontologies/technical/domain-models/domain-map.md |
| `tech-knowledge-engineering-1` | Whether a data protection impact check is required before a pilot (needs agreement from bss-data-management-security). | ontologies/business-support/domain-models/domain-map.md |
| `tech-knowledge-engineering-1` | Retention period for any pilot records; which US states or Canadian provinces apply. | ontologies/business-support/domain-models/domain-map.md |
| `tech-knowledge-engineering-1` | Who holds the Practitioner research methodologist role. | ontologies/management/domain-models/domain-map.md |
| `tech-knowledge-engineering-1` | The interview and observation method capabilities (stage 1) have no contracts, so precondition 1 of piloting rests on the journey map only. | ontologies/technical/domain-models/domain-map.md |

## Checks at the last apply

- `validate_graphs`: passed
- `generate_agents --check`: passed
- `generate_capability_maps --check`: passed
- `validate_catalog`: FAILED
- `generate_catalog_index --check`: passed
- `validate_tools`: FAILED
- `generate_tools --check`: passed
