---
id: bss:domain-model/review/privacy-requirements-lifecycle
status: draft
owner: Management Team (Governance)
version: 0.1.0
---

# Review notes: Setting and maintaining privacy requirements

Written by `scripts/journey.py apply` from the notes of the agents that took the journey `bss:journey/privacy-requirements-lifecycle` through phases 5 to 8 of the [how-to](../../../../guidelines/product-ontology/08-how-to-build.md). Everything here is an agent's report or Proposal, not a decision. Runs: `pt-product-ontology-1`, `tech-knowledge-engineering-1`.

## For the steward

Only points whose answer would change a journey's stages, a capability's owner or a specification's outcome.

| From | Question | Would change |
| --- | --- | --- |
| `pt-product-ontology-1` | How is a practitioner's consent obtained and recorded, and where is that record held? | Specification outcome: a scenario and a precondition before any practitioner is recorded (pt:journey/practitioner-research-round stage 3 gap). |
| `pt-product-ontology-1` | Do the safeguards the Technical Team sets (tech:capability/practitioner-research-safeguards) bind a Product Team's practitioner research, or are they offered for adoption by demonstrated value? | Specification outcome of this capability (whether the safeguards are applied as given) and the edge with the Technical Team's capability (requires instead of parallel_with). |
| `tech-knowledge-engineering-1` | How is a practitioner's informed consent obtained and recorded, and is it part of the Technical Team's safeguards or of the Product Team's research practice? | a specification's outcome (the consent scenario can only ask for consent today) and possibly which capability owns consent recording |

## Hand-overs with no context-map row

| From | From | To | What |
| --- | --- | --- | --- |
| `pt-product-ontology-1` | bss:subdomain/records-management-retention | pt:subdomain/knowledge-acquisition-practitioner-research | The retention period for research records and any legal hold on them (graph relation exists: 'the retention and legal-hold rules the team carries out for the research records it holds'). |
| `pt-product-ontology-1` | pt:subdomain/knowledge-acquisition-practitioner-research | bss:subdomain/records-management-retention | That research records have been kept or disposed of (evidence of disposal). |
| `pt-product-ontology-1` | tech:subdomain/practitioner-research-methods | pt:subdomain/knowledge-acquisition-practitioner-research | The safeguards practitioner research must follow, as distinct from the methods: whether the existing row 'practitioner research methods' carries them is not stated. |
| `tech-knowledge-engineering-1` | bss:subdomain/privacy-data-protection | tech:subdomain/practitioner-research-methods | Privacy requirements and changes to them, which the safeguards follow (graph relation 'the privacy policy applied by the safeguards'; tech:journey/practitioner-safeguard-update stage 1) |
| `tech-knowledge-engineering-1` | bss:subdomain/records-management-retention | tech:subdomain/practitioner-research-methods | The retention schedule and legal holds for research recordings and transcripts, and changes to them (graph relation; tech:journey/practitioner-safeguard-update stage 1) |

## Evidence still needed

| From | Point | Jurisdiction | Kind of source |
| --- | --- | --- | --- |
| `pt-product-ontology-1` | Whether, and on what terms, consent is required to interview, observe or record a practitioner, and what must be recorded about it. | US federal and the states where practitioners are (not recorded); Canada (federal and provincial) second | Federal and state privacy and recording-consent statutes or regulators' guidance; Office of the Privacy Commissioner of Canada guidance |
| `pt-product-ontology-1` | Which privacy laws apply to personal data collected in practitioner research (interview notes, recordings, transcripts), including any right of the practitioner to see or delete it. | US federal and states involved (not recorded); Canada | Regulator guidance (FTC, state attorneys general or privacy agencies; OPC Canada) |
| `pt-product-ontology-1` | Any legal minimum or maximum period for keeping research recordings and transcripts. | US federal and states involved; Canada | Statutes or regulator guidance on retention of personal information |
| `tech-knowledge-engineering-1` | Consent needed to record an interview or observation with a practitioner (one-party or all-party consent to recording), and whether it differs by the state where the practitioner is. | US federal and the states where practitioners are (not recorded) | Federal statute on interception of communications and the state recording-consent statutes, from official government sources |
| `tech-knowledge-engineering-1` | Whether state comprehensive privacy laws apply to personal data collected from practitioners (who may be customers' staff), and what notice, consent, access and deletion rights follow. | US states where practitioners are (not recorded); Delaware for the entity | State privacy statutes and regulator guidance |
| `tech-knowledge-engineering-1` | Consent for collecting, using and keeping personal information from practitioners interviewed in Canada, and retention and disposal of recordings and transcripts. | Canada federal (PIPEDA) and provinces with their own private-sector privacy law, where practitioners are | Office of the Privacy Commissioner of Canada guidance; provincial privacy commissioners |
| `tech-knowledge-engineering-1` | Consent to record a private communication in Canada. | Canada federal | Federal statute (Criminal Code) from the Justice Laws website |
| `tech-knowledge-engineering-1` | Whether any law requires a named accountable person for safeguards on consent and confidentiality (graph mode reason: 'a named person may be required by law'). | US federal and states; Canada federal and provinces | Privacy statutes and regulator guidance on accountability (for Canada, PIPEDA's accountability principle) |
| `tech-knowledge-engineering-1` | Beyond the US and Canada (for example the EU or the UK), interviews of practitioners there would bring further privacy law; noted only. | EU, UK (background) | Not researched |

## Access review of earlier tool designs (Proposals)

None reported.

## Cross-team conflicts

| From | Conflict |
| --- | --- |
| `pt-product-ontology-1` | Guide 4 says the safeguards 'follow Business Support's privacy and records policies' and that the Technical Team owns the research methods, while the Technical graph gives tech:capability/practitioner-research-safeguards the setting of the safeguards; the Technical Team 'demonstrates rather than polices' (CLAUDE.md). Who sets binding research safeguards (Business Support's requirements, Technical Team safeguards, or the team itself) is not reconciled. Reported, not resolved; needs agreement from tech-knowledge-engineering and bss-data-management-security. |
| `tech-knowledge-engineering-1` | None found. Note for pt-product-ontology: pt:catalog/capability/research-privacy-safeguards open question 4 asks whether the Technical Team's safeguards bind; this run reads the answer from the Technical context map, design principle 2 (only Business Support's privacy policies and Standards-approved standards bind), so a safeguard binds as far as it carries a published requirement or retention rule. Not a contradiction; needs agreement from pt-product-ontology. |

## Found while applying the notes

Nothing.

## Parked

| From | Point | Park in |
| --- | --- | --- |
| `pt-product-ontology-1` | No retention period is set for research records; disposal cannot be carried out on a period. | ontologies/business-support/domain-models/domain-map.md (Records management & retention) |
| `pt-product-ontology-1` | Which US states and whether Canada apply to practitioner research privacy. | ontologies/business-support/domain-models/domain-map.md |
| `pt-product-ontology-1` | The privacy requirements row lands only in Knowledge acquisition & practitioner research while stage 5 also names the Product engineer (Business Support cross-domain contract, open question 1). | ontologies/product-team/domain-models/domain-map.md |
| `pt-product-ontology-1` | Whether Research privacy safeguards also covers customer discovery research (pt.undecided.customer-research-privacy-safeguards). | ontologies/product-team/domain-models/domain-map.md |
| `pt-product-ontology-1` | Other journeys using the capability (practitioner research round, ontology records request, research participant data request, three Technical Team journeys) were not examined. | ontologies/product-team/domain-models/domain-map.md |
| `tech-knowledge-engineering-1` | No context-map row carries privacy requirements or the retention schedule from Business Support to the Technical Team; the graph relates the capability to both subdomains. | ontologies/business-support/domain-models/domain-map.md |
| `tech-knowledge-engineering-1` | No capability notifies Product Teams of a changed safeguard, and no record says which teams use which research method (gap, tech:journey/practitioner-safeguard-update stage 4). | ontologies/technical/domain-models/domain-map.md |
| `tech-knowledge-engineering-1` | Retention period for practitioner research recordings and transcripts not set. | ontologies/business-support/domain-models/domain-map.md |
| `tech-knowledge-engineering-1` | How far a practitioner research safeguard binds a Product Team beyond the Business Support policy it carries out; guidelines rule 13 is Proposed and binds only once Standards approves it. | ontologies/technical/domain-models/domain-map.md |
| `tech-knowledge-engineering-1` | Role question: who holds the Practitioner research methodologist role. | ontologies/management/domain-models/domain-map.md |

## Checks at the last apply

- `validate_graphs`: passed
- `generate_agents --check`: passed
- `generate_capability_maps --check`: passed
- `validate_catalog`: FAILED
- `generate_catalog_index --check`: passed
- `validate_tools`: FAILED
- `generate_tools --check`: passed
