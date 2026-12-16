---
id: tech:catalog/contract/research-method-piloting
status: accepted
steward: tech:role/practitioner-research-methodologist
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: tech:capability/research-method-piloting
graph_nodes: [tech:capability/research-method-piloting]
sources:
  - tech:catalog/capability/research-method-piloting
  - tech:catalog/specification/research-method-piloting
  - tech:catalog/policy/practitioner-research-safeguards-consent-minimal-data-access-retention
  - tech:catalog/contract/practitioner-research-safeguards
  - tech:catalog/capability/adoption-documentation
  - bss:catalog/policy/privacy-requirements-published-once-for-every-team
  - bss:catalog/policy/retention-schedule-and-legal-holds-reach-everything
  - ontologies/technical/domain-models/domain-map.md
  - ontologies/technical/domain-models/context-map.md
  - ontologies/technical/domain-models/journey-map.md
  - guidelines/product-ontology/04-practitioner-research.md
  - ontologies/technical/domain-models/decisions-steward-survey.md (Knowledge Engineering 7 and 8)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (tech-055)
  - ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (tech2-048)
  - ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (tech2-049)
---

# Research method piloting: capability contract

Promises the Practitioner research methodologist, and through stage 5 the Product Teams that will later take the method up, that a new interview or observation method is tried with domain practitioners, inside a willing Product Team's research and under the set safeguards, before it is offered, and that the result is the methodologist's own judgement of how the method worked against success criteria written before the pilot started, holding no practitioner's personal details; and promises that piloting offers nothing, sets no rule, holds no research records and runs, approves or stops no Product Team's research. The grouping of inputs and outputs is *Proposed*.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The method to pilot | A designed interview or observation method, and for agent-run sessions its adaptation for agents | Practitioner research methods (stage 1, AI-assisted interview method or Practitioner observation method); Domain agent methods for the agent side (stage 3; row "interview & observation agents") | no | always |
| The practitioner research safeguards | The safeguards set by the methodologist | Practitioner research methods (`tech:catalog/contract/practitioner-research-safeguards`, guarantee 1) | no | always |
| A willing Product Team's research | That a Product Team has agreed to run the pilot inside its own practitioner research | The piloting Product Team's Knowledge acquisition & practitioner research (Knowledge Engineering 7). A pilot is an open invitation sent on the existing two-way row to Knowledge acquisition & practitioner research, with the method description, the success criteria written beforehand and what is kept as de-identified findings; the team accepts or declines by its own consensus, recorded as its decision, with no gate and no obligation (decided 9 December 2026, `FINAL-SET.md` tech-055). The decision is reached in `pt:capability/consensus-decision-making` and recorded in `pt:capability/team-decision-record`, from which piloting reads the accept or decline (open-register-2 tech2-048) | no | always |
| The success criteria | What the pilot must show for the method to be offered, written before the pilot starts | Practitioner research methodologist (Knowledge Engineering 8) | no | always |
| Practitioners' agreement and consent | That the practitioners taking part agreed and gave informed consent and authorization before recording | External party: domain practitioners (Technical context map, section 3, "method pilots"), in the piloting Product Team's research. The hosting Product Team recruits them in `pt:capability/practitioner-interviews-and-observation` after the safeguards and consent are recorded in `pt:capability/research-privacy-safeguards`, and records a withdrawal there; Practitioner research methods recruits nobody (open-register-2 tech2-049). *Proposed:* Open: how consent is obtained and recorded (entry, open question 3) | yes; held by the piloting Product Team (Knowledge Engineering 7) | always |
| Observations on how the method worked | What the methodologist and, for agent-run sessions, the Agent methods engineer saw of the method in use, without practitioners' personal details | Practitioner research methodologist; Agent methods engineer (`tech:role/agent-methods-engineer`, contributing) | no | always |
| The methodologist's judgement | That a person holding the Practitioner research methodologist role has judged how the method worked | Practitioner research methodologist (`tech:role/practitioner-research-methodologist`) | no | for a pilot result |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| Whether a pilot may be planned | That a designed method exists and its safeguards are set (preconditions 1 and 2) | Practitioner research methodologist | no |
| Observations on how the method worked | As recorded, without practitioners' personal details | Held in Practitioner research methods | no |
| A drafted assessment | How the method seems to have worked, drafted with AI help; not a result | Practitioner research methodologist | no |
| The pilot result | The methodologist's judgement of how the method worked with domain practitioners, against the success criteria, as de-identified findings about the method | Held in Practitioner research methods (Knowledge Engineering 7 and 8); *Proposed:* Open: how it reaches Adoption documentation at stage 5 (entry, open question 5) | no |
| The pilot's research records | Recordings, transcripts and consent of the practitioners who took part | Held by the piloting Product Team, which carries out the retention rule; not by the Technical Team (Knowledge Engineering 7) | yes |

## Preconditions

1. For a pilot: a designed interview or observation method exists (journey stage 1, and stage 3 for agent-run sessions; first scenario).
2. For a pilot: the practitioner research safeguards have been set by the methodologist ("No pilot is held before the safeguards are set"; `tech:catalog/contract/practitioner-research-safeguards`, guarantees 1 and 2).
3. For anything to be recorded in a session: the practitioners taking part have given informed consent and authorization ("A designed method is piloted with domain practitioners under the set safeguards"; policy, point 1). *Proposed:* Open: how consent is obtained and recorded.
4. For a pilot result: a person holding the Practitioner research methodologist role has judged how the method worked ("An assessment drafted with AI help is not a pilot result until the methodologist judges it"; graph mode reason).
5. For a pilot result to be read: it has been recorded (guarantee 2).
6. For a pilot: success criteria for it have been written before it starts ("A pilot does not start without success criteria written first"; Knowledge Engineering 8).
7. For a pilot: a Product Team has agreed to run it inside its own practitioner research ("A pilot runs inside a willing Product Team's research, which holds the records"; Knowledge Engineering 7).

## Guarantees

1. A pilot is held only on a designed method and only under safeguards the methodologist has set; with them not set, no session with practitioners is held ("No pilot is held before the safeguards are set").
2. The pilot result is the methodologist's judgement; a drafted assessment is never given as the result ("An assessment drafted with AI help is not a pilot result until the methodologist judges it"). Rests on the graph's candidate mode.
3. The pilot result and the observations name no practitioner and hold none of their personal details ("The pilot result holds no practitioner's personal details"; policy, point 5; guide 4).
4. Piloting sets no privacy requirement or retention period and chooses no US state or Canadian province (entry, Exceptions; policy, point 6). No scenario of its own.
5. Piloting offers nothing to Product Teams, and runs, approves or stops no Product Team's research; the offer is made at stage 5 ("Piloting offers nothing to Product Teams and runs none of their research"; guide 4; Technical context map, design principle 2).
6. The pilot's recordings, transcripts and consent are held by the piloting Product Team; Practitioner research methods keeps only de-identified findings about the method ("A pilot runs inside a willing Product Team's research, which holds the records"; Knowledge Engineering 7).
7. The pilot result is the methodologist's judgement against the success criteria written before the pilot started, recorded in Practitioner research methods as passed or not passed ("A pilot is judged against criteria written before it starts"; Knowledge Engineering 8).
8. No new interview or observation method is passed on for its offer at stage 5 without a recorded pilot result that passed ("A method is not offered without a pilot that passed"; Knowledge Engineering 8).
9. Practitioner research methods recruits no practitioner and handles no withdrawal: the hosting Product Team does both in its own research (`pt:capability/practitioner-interviews-and-observation`, `pt:capability/research-privacy-safeguards`), and nothing more is recorded from a practitioner who withdraws. A pilot with too few practitioners, or one weakened by a withdrawal, is recorded as "pilot incomplete", a finding against its success criteria and never a result about the method, and only de-identified findings already made are kept (open-register-2 tech2-049).

Not promised, because nothing recorded supports it: how many practitioners take part (open question 3); what happens to records already made when a practitioner withdraws, which follows Business Support's privacy policy, and any incentive rules (policy content, open); how long the piloting team keeps the records (open question 7); that the pilot meets any law.

## Error behaviour

Codes marked (existing) are in a team's `contracts/errors.md`; the others are new and are reported in the run notes.

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| A pilot is asked for and no designed method exists to pilot | `tech.not-found.research-method-to-pilot-not-found` | No pilot is planned or held | Designs the method first (stage 1) |
| A pilot is planned and the safeguards are drafted but not set | `tech.not-ready.research-safeguards-not-set` (existing) | No session with practitioners is held (guarantee 1) | Puts the draft to the Practitioner research methodologist |
| *Proposed.* A session is to record a practitioner and how consent is obtained or recorded is not defined | `tech.undecided.consent-recording-not-defined` (existing) | Nothing is recorded on an assumed form of consent | Stops and raises the open question |
| A pilot's recordings, transcripts or consent are to be kept in Practitioner research methods | `tech.declined.outside-research-method-piloting` | Nothing of them is kept here; no record goes into the result (guarantee 6) | The piloting Product Team keeps them under the retention rule |
| *Proposed.* A pilot's records are to be kept for a period and none is published | `bss.not-found.no-retention-period-published` (existing, Business Support) | No period is stated by the pilot (guarantee 4) | Asks Records management & retention for a period |
| *Proposed.* The pilot depends on a US state or Canadian province that is not recorded | `bss.undecided.privacy-jurisdictions-in-scope` (existing, Business Support) | No jurisdiction is chosen (guarantee 4) | Stops and raises the open question |
| Practitioner research methods is asked to find practitioners for a pilot or to handle a withdrawal | `tech.declined.outside-research-method-piloting` | Nobody is approached from here (guarantee 9) | The hosting Product Team recruits in its own research and records any withdrawal there |
| *Proposed.* Too few practitioners take part, or one withdraws | `tech.undecided.pilot-participation-shortfall-or-withdrawal` (reworded, open-register-2 tech2-049) | The pilot is recorded as "pilot incomplete", a finding against its success criteria, never as a result about the method; only de-identified findings already made are kept (guarantee 9) | Reads the pilot as incomplete; the method is not offered on it (guarantee 8) |
| A pilot is to start and no success criteria were written for it beforehand | `tech.not-ready.pilot-success-criteria-not-written` | No pilot starts (precondition 6) | The Practitioner research methodologist writes the criteria first |
| A method is to be passed on for its offer with no recorded pilot result that passed | `tech.not-found.pilot-result-not-found` (existing) | Nothing is passed on (guarantee 8) | Pilots the method, or revises it and pilots again |
| A drafted assessment is to be given or read as the pilot result | `tech.not-ready.pilot-assessment-not-made` | No result is given (guarantee 2) | Puts the draft to the Practitioner research methodologist |
| The pilot result is asked for and none is recorded | `tech.not-found.pilot-result-not-found` | Nothing is given as the result | Waits for, or asks for, the pilot |
| The pilot result or observations would carry a practitioner's personal details | `tech.not-permitted.practitioner-details-in-pilot-report` | The details are not recorded in the result (guarantee 3) | Removes the details and records again |
| *Proposed.* The pilot result is to be passed to Adoption documentation by a link no context-map row carries | `tech.undecided.pilot-results-handover-not-agreed` | Nothing crosses on an assumed link; the result can still be read in Practitioner research methods | Stops and raises the open question (entry, open question 5) |
| Piloting is asked to offer the method to Product Teams, to run, approve or stop a team's research, to hold a pilot's research records, or to set a privacy requirement or retention period | `tech.declined.outside-research-method-piloting` | Nothing of it is done (guarantees 4 to 6) | Stage 5 for the offer; the Product Team runs its research; Business Support for requirements and periods |

## Rules enforced

- `tech:catalog/policy/practitioner-research-safeguards-consent-minimal-data-access-retention`: points 1 (precondition 3), 5 (guarantee 3), 6 (guarantee 4) and 7 (guarantee 5).
- `bss:catalog/policy/privacy-requirements-published-once-for-every-team`: guarantee 4.
- `bss:catalog/policy/retention-schedule-and-legal-holds-reach-everything`: the retention error; whoever holds the pilot's records carries out the period (point 2), which is the piloting Product Team (guarantee 6).
- Context-map design rules ("never routine approval gates"; external parties through an anti-corruption layer; no catalog entry): guarantee 5 and the "method pilots" input.

## Related capabilities

Edges to other capabilities of `tech:journey/practitioner-research-method-release` only. Report only; proposed.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| `tech:capability/research-method-piloting` | requires | `tech:capability/practitioner-research-safeguards` | Precondition 2 holds only because Practitioner research safeguards set them (its guarantees 1 and 2); stage 2, then stage 4 |
| `tech:capability/ai-assisted-interview-method` | precedes | `tech:capability/research-method-piloting` | Stage 1, then stage 4. Not `requires`: a pilot tries either an interview or an observation method, so neither alone is needed for every pilot |
| `tech:capability/practitioner-observation-method` | precedes | `tech:capability/research-method-piloting` | Stage 1, then stage 4; as above |
| `tech:capability/agent-conducted-practitioner-interviews` | precedes | `tech:capability/research-method-piloting` | Stage 3, then stage 4; needed only for agent-run sessions |
| `bss:capability/data-protection-impact-checks` | precedes | `tech:capability/research-method-piloting` | Stage 2, then stage 4. Not `requires`: when a check is required is not decided (entry, open question 6) |
| `tech:capability/research-method-piloting` | precedes | `tech:capability/adoption-documentation` | Stage 4, then stage 5 ("piloted, documented and offered", journey outcome). Not `requires`: no row carries the pilot result there (entry, open question 5) |
| `tech:capability/research-method-piloting` | precedes | `tech:capability/ontology-method-coaching` | Stage 4, then stage 5 |

## Links

- Capability entry: [`../capabilities/research-method-piloting.md`](../capabilities/research-method-piloting.md)
- Specification: [`../specifications/research-method-piloting.feature`](../specifications/research-method-piloting.feature)
- Rules: [`practitioner-research-safeguards-consent-minimal-data-access-retention`](../policies/practitioner-research-safeguards-consent-minimal-data-access-retention.md); [`privacy-requirements-published-once-for-every-team`](../../../business-support/knowledge-catalog/policies/privacy-requirements-published-once-for-every-team.md); [`retention-schedule-and-legal-holds-reach-everything`](../../../business-support/knowledge-catalog/policies/retention-schedule-and-legal-holds-reach-everything.md)
- Decisions: Technical domain map, Knowledge Engineering (Practitioner research methods) and Purpose ("Practices and tooling, not execution"); guide 4, last paragraph.
- Cross-domain contracts it relies on: [`practitioner-research-methods-to-knowledge-acquisition-practitioner-research-practitioner-research-methods`](practitioner-research-methods-to-knowledge-acquisition-practitioner-research-practitioner-research-methods.md), on the two-way row "practitioner research methods", which carries the pilot invitation and the de-identified findings back (tech-055).

## Open questions

1. Settled 7 December 2026 (Knowledge Engineering 7): the piloting Product Team holds the records (guarantee 6). How a willing team is asked and agrees is decided 9 December 2026 (open invitation, accepted or declined by the team's own consensus, no gate; input "A willing Product Team's research"; `FINAL-SET.md` tech-055). Decided 10 December 2026 (open-register-2 `FINAL-SET.md` tech2-048): `pt:capability/team-decision-record` records the decision, reached in `pt:capability/consensus-decision-making`; piloting reads the accept or decline from `team-decision-record`.
2. Settled 7 December 2026 (Knowledge Engineering 8): criteria written before the pilot, the judgement recorded here (guarantees 7 and 8).
3. Decided 10 December 2026 (open-register-2 `FINAL-SET.md` tech2-049): the hosting Product Team finds its practitioners and handles a withdrawal in its own research (`pt:operation/practitioner-interviews-and-observation/record-practitioner-recruitment`, `pt:operation/research-privacy-safeguards/record-practitioner-withdrawal`); too few or a withdrawal gives "pilot incomplete" (guarantee 9). Still open (policy content): what happens to records already made when a practitioner withdraws (Business Support's privacy policy, `bss-data-management-security`), and incentive rules; how consent is obtained and recorded (entry, open question 3).
4. What the anti-corruption layer with domain practitioners translates (entry, open question 4).
5. How the pilot result reaches Adoption documentation (entry, open question 5).
6. Whether a data protection impact check is required before a pilot (entry, open question 6).
7. Jurisdiction and retention period for any pilot records (entry, open question 7); no source in the RAG.
8. The safeguards policy is accepted (round 5a); guideline rule 13 is still *Proposed* in Standards.
