---
id: tech:domain-model/review/first-tmlu-agreement
status: draft
owner: Management Team (Governance)
version: 0.1.0
---

# Review notes: Agreeing a new member's first TMLU

Written by `scripts/journey.py apply` from the notes of the agents that took the journey `tech:journey/first-tmlu-agreement` through phases 5 to 8 of the [how-to](../../../../guidelines/product-ontology/08-how-to-build.md). Everything here is an agent's report or Proposal, not a decision. Runs: `bss-coaching-mediation-1`, `mgmt-strategy-governance-1`.

## For the steward

Only points whose answer would change a journey's stages, a capability's owner or a specification's outcome.

| From | Question | Would change |
| --- | --- | --- |
| `bss-coaching-mediation-1` | The TMLU procedures are recorded nowhere (no catalog entry, not in the RAG). Until Governance passes them to TMLU facilitation in a form that can be cited, TMLU procedure guidance can explain nothing: every call ends in bss.not-ready.tmlu-procedures-not-received. Will they be written and recorded, and where? | The specification's outcome (only the scenario 'No explanation is given on assumed procedures' can hold today) and stage 2 of tech:journey/first-tmlu-agreement, which uses the capability. |
| `bss-coaching-mediation-1` | Does Business Support's TMLU facilitation (procedure guidance, needs identification, negotiation support) serve the Technical Team? The Technical journey uses all three; no context-map row carries them, and the contracts raise bss.undecided.tmlu-facilitation-for-team-without-link. | Stages 1 and 2 of tech:journey/first-tmlu-agreement and the specifications' outcome for a Technical Team request; a context-map row in both teams' maps. |
| `bss-coaching-mediation-1` | May an explanation of the TMLU procedures reach a team before any person has seen it (the proposed AI-autonomous mode, with the facilitator's review afterwards)? | The specification's outcome and the tool design: under an AI-led, human-approved mode the facilitator would approve each explanation before the team receives it. |
| `mgmt-strategy-governance-1` | What does stage 4 of tech:journey/first-tmlu-agreement ask of TMLU procedure stewardship? The sources support only that the team's record follows the procedures in force and that nothing of a first TMLU passes to Governance (originals are held for termination cases only). | The journey's stage 4 (the capability may not belong in it, or belong in stage 2 beside TMLU procedure guidance) and the outcome of the stewardship specification (whether a first TMLU is registered or checked in Governance). The same holds for pt:journey/tmlu-agreement stage 4. |
| `mgmt-strategy-governance-1` | When does custody of an original TMLU pass from a team to Governance (when a case opens, when termination is decided, or always a duplicate original at agreement), and does the team keep a copy? | The outcome of the stewardship and the teams' TMLU record keeping specifications, and whether recording a first TMLU involves Governance at all. |

## Hand-overs with no context-map row

| From | From | To | What |
| --- | --- | --- | --- |
| `bss-coaching-mediation-1` | tech:subdomain/responsibilities-tmlus | bss:subdomain/tmlu-facilitation | The Technical Team's question about the TMLU procedures, and the explanation back; likewise its request for support in identifying TMLU needs. No row links the two in either team's context map. |
| `bss-coaching-mediation-1` | bss:subdomain/tmlu-facilitation | mgmt:subdomain/governance | A question the TMLU procedures do not answer, and Governance's answer back. The only row carries the procedures into Business Support. |
| `mgmt-strategy-governance-1` | mgmt:subdomain/governance | tech:subdomain/responsibilities-tmlus | The TMLU procedures a recorded TMLU follows (tech:journey/first-tmlu-agreement, stage 4). The only row for the procedures goes to bss:subdomain/tmlu-facilitation. |
| `mgmt-strategy-governance-1` | mgmt:subdomain/governance | pt:subdomain/responsibilities-tmlus and mgmt:subdomain/responsibilities-tmlus | The TMLU procedures, for the Product Teams' and the Management Team's own TMLUs (pt:journey/tmlu-agreement stage 4; mgmt:journey/mgmt-member-tmlu stage 3). No row. |
| `mgmt-strategy-governance-1` | a team's Responsibilities & TMLUs (pt, bss, tech; mgmt if ratified) | mgmt:subdomain/governance | The original TMLU of the member a termination case concerns (mgmt:journey/termination-tmlu-custody, stage 2). No row from any team. |
| `mgmt-strategy-governance-1` | mgmt:subdomain/employment-separation | mgmt:subdomain/governance | That a case that may lead to termination is open and which member it concerns. The row runs from Governance to Employment & separation only. |

## Evidence still needed

| From | Point | Jurisdiction | Kind of source |
| --- | --- | --- | --- |
| `bss-coaching-mediation-1` | Whether the TMLU procedures, or a TMLU, have any effect in employment law, and whether an explanation of them is an employment record | US: Delaware for the entity, federal law and the states where members work (not listed); Canada by province | regulator guidance or statute |
| `bss-coaching-mediation-1` | Any law on AI use in employment matters that would reach an AI-given explanation of TMLU procedures | US federal and the states involved (not listed); Canada | regulator guidance or statute |
| `bss-coaching-mediation-1` | The TMLU procedures themselves: not in a catalog or the RAG | not legal; internal | the Management Team's own document, added to the Management RAG |
| `mgmt-strategy-governance-1` | Whether a TMLU counts as an employment or personnel record, how long it must be kept, and a member's right to see or copy it | US federal and the states involved (not listed; several states have personnel-file access laws); Canada federal and by province | labour regulator guidance (www.dol.gov, state labour departments; Canada: federal Labour Program and provincial employment standards) |
| `mgmt-strategy-governance-1` | What an employer must hold and be able to produce, as an original, when a termination is challenged, and whether a copy suffices as evidence | US federal and the states involved (not listed); Canada by province | regulator guidance or outside counsel's advice; not in the RAG |
| `mgmt-strategy-governance-1` | Privacy rules for moving a confidential personnel document between parts of one employer and for restricting AI access to it | US states involved (not listed); Canada federal (PIPEDA) and provincial privacy law | privacy regulator guidance (priv.gc.ca; state attorneys general) |

## Access review of earlier tool designs (Proposals)

None reported.

## Cross-team conflicts

| From | Conflict |
| --- | --- |
| `bss-coaching-mediation-1` | ontologies/technical/domain-models/journey-map.md has the Technical Team using Business Support's TMLU procedure guidance, needs identification and negotiation support; ontologies/business-support/domain-models/context-map.md and ontologies/technical/domain-models/context-map.md carry no TMLU facilitation row between the two teams. Would change a specification's outcome and the journey's stages; put to the steward above. |
| `bss-coaching-mediation-1` | tech:journey/first-tmlu-agreement puts TMLU procedure stewardship (Management Team) in stage 4, after the stage in which the procedures are explained; the Business Support and Management context maps have the procedures flowing into TMLU facilitation beforehand. Would change a journey's stages only if stewardship is meant as a step of the journey; parked in the Technical domain map. |
| `mgmt-strategy-governance-1` | tech:journey/first-tmlu-agreement (stage 4) and pt:journey/tmlu-agreement (stage 4) use mgmt:capability/tmlu-procedure-stewardship when a TMLU is recorded, while the Management domain map and the Product Team policy say Governance holds originals only for cases that lead to termination and teams keep their own records otherwise. Would change: a journey's stages (see for_steward). |
| `mgmt-strategy-governance-1` | The Technical Team's context map has no row for TMLU procedures (and tech:catalog/contract/tmlu-record-keeping lists them as an input with no row), while the Management and Business Support maps carry them to TMLU facilitation only. Would change: none of stages, owner or outcome; park in the Technical domain map's open questions. |

## Found while applying the notes

Nothing.

## Parked

| From | Point | Park in |
| --- | --- | --- |
| `bss-coaching-mediation-1` | The journey lists mgmt:capability/tmlu-procedure-stewardship in stage 4 (recording of the TMLU), while guidance in stage 2 already requires the procedures it maintains; the requires edge runs against the stage order. | ontologies/technical/domain-models/domain-map.md |
| `bss-coaching-mediation-1` | What makes a case unusual and who says so; the secondary mode (AI-assisted) cannot be expressed in the tool design, so the facilitator's own help has no operation. | ontologies/business-support/domain-models/domain-map.md |
| `bss-coaching-mediation-1` | Whether explanations and the questions behind them are kept, where, for how long, and whose personal data they are. | ontologies/business-support/domain-models/domain-map.md |
| `bss-coaching-mediation-1` | What happens to explanations given, and to TMLUs under negotiation, when the procedures change (bss:journey/tmlu-procedure-change-rollout). | ontologies/business-support/domain-models/domain-map.md |
| `bss-coaching-mediation-1` | How a team's question about the procedures arrives (through Service catalog & service levels or directly). | ontologies/business-support/domain-models/domain-map.md |
| `bss-coaching-mediation-1` | The cross-domain contract for 'TMLU procedures' from Governance to TMLU facilitation is Governance's to write; the cross-domain contract with a Product Team does not list procedure guidance in its Exposed table. | ontologies/management/domain-models/domain-map.md |
| `bss-coaching-mediation-1` | Whether the TMLU procedures are one text for every team ('The same TMLU framework applies to every team', Business Support domain map). | ontologies/management/domain-models/domain-map.md |
| `mgmt-strategy-governance-1` | The content of the TMLU procedures and who decides a change to them (consensus of the Management Team, a role, or ratification by the teams). | ontologies/management/domain-models/domain-map.md |
| `mgmt-strategy-governance-1` | What happens to an original held in Governance after a case, and how long it is kept; the retention schedule sets no recorded period. | ontologies/management/domain-models/domain-map.md |
| `mgmt-strategy-governance-1` | Whether Management Team members have TMLUs (already open question 2); stewardship reuses mgmt.undecided.management-tmlu-not-ratified, whose 'Raised by' should gain mgmt:catalog/contract/tmlu-procedure-stewardship. | ontologies/management/domain-models/domain-map.md |
| `mgmt-strategy-governance-1` | Three teams each have their own undecided code for custody of an original (for example tech.undecided.original-tmlu-custody); mgmt.undecided.original-tmlu-custody-transfer names the same gap from Governance's side. One decision answers them all. | ontologies/management/domain-models/domain-map.md |
| `mgmt-strategy-governance-1` | The capability joins a published rule (the procedures) and the custody of confidential personal records (the originals), with different modes; whether they stay one capability. | ontologies/management/domain-models/domain-map.md |
| `mgmt-strategy-governance-1` | 'No personal data flows back' (Management context map, section 2, Strategy & Governance to Human Resources) is written for capacity requests; the original TMLU carries personal data forward from Governance into Human Resources. | ontologies/management/domain-models/domain-map.md |
| `mgmt-strategy-governance-1` | A policy was written from the domain map (TMLU procedures and originals sit in Governance), giving the agreement the Product Team's policy 'The team keeps its own TMLU records' asked of mgmt-strategy-governance for its point 3. | ontologies/management/domain-models/domain-map.md |

## Checks at the last apply

- `validate_graphs`: passed
- `generate_agents --check`: passed
- `generate_capability_maps --check`: passed
- `validate_catalog`: passed
- `generate_catalog_index --check`: passed
- `validate_tools`: passed
- `generate_tools --check`: passed
