---
id: tech:catalog/contract/practitioner-research-safeguards
status: accepted
steward: tech:role/practitioner-research-methodologist
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: tech:capability/practitioner-research-safeguards
graph_nodes: [tech:capability/practitioner-research-safeguards]
sources:
  - tech:catalog/capability/practitioner-research-safeguards
  - tech:catalog/specification/practitioner-research-safeguards
  - tech:catalog/policy/practitioner-research-safeguards-consent-minimal-data-access-retention
  - tech:catalog/contract/practitioner-research-methods-to-knowledge-acquisition-practitioner-research-practitioner-research-methods
  - bss:catalog/policy/privacy-requirements-published-once-for-every-team
  - bss:catalog/policy/retention-schedule-and-legal-holds-reach-everything
  - bss:catalog/contract/privacy-requirements-publication
  - pt:catalog/capability/research-privacy-safeguards
  - ontologies/technical/domain-models/domain-map.md
  - ontologies/technical/domain-models/context-map.md
  - ontologies/business-support/domain-models/context-map.md
  - ontologies/business-support/domain-models/journey-map.md
  - ontologies/technical/domain-models/journey-map.md
  - guidelines/product-ontology/04-practitioner-research.md
  - ontologies/technical/domain-models/decisions-steward-survey.md (Knowledge Engineering 1)
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Data Management & Security 18)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Product Ontology 4)
---

# Practitioner research safeguards: capability contract

Promises every Product Team that runs practitioner research a set of safeguards, set by a person holding the Practitioner research methodologist role, that follow Business Support's published privacy requirements and retention rules and come with the practitioner research methods; and promises that the safeguards add no privacy requirement or retention period of their own, approve or stop no team's research and hold no research records. The grouping of inputs and outputs is *Proposed*.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The published privacy requirements | The privacy requirements every team must meet, each with the jurisdiction of the law behind it | Privacy & data protection, Business Support (`bss:catalog/contract/privacy-requirements-publication`, guarantee 1: published "for every team, including the Technical Team"). *Proposed:* Open: no context-map row carries them to the Technical Team (entry, open question 4) | no | always |
| The retention schedule and legal holds | How long research recordings and transcripts are kept, and any hold | Records management & retention, Business Support (graph relation). *Proposed:* Open: no context-map row to the Technical Team; draft periods are set as policy content (P-12, C-03) but not yet in the published retention schedule (entry, open questions 3 and 4) | no | for the retention safeguard |
| *Proposed.* Notice of a changed privacy or retention rule, or a reported change in law | That a rule the safeguards follow has changed | Open: Privacy & data protection or Records management & retention (`tech:journey/practitioner-safeguard-update`, stage 1); no context-map row (entry, open question 4) | no | when a rule changes |
| The agent side of the safeguards | What the safeguards must say for agents that take part in interviews and observation | Agent methods engineer (`tech:role/agent-methods-engineer`), contributing role in the graph; Domain agent methods, same team (row "interview & observation agents") | no | when agents take part |
| The methodologist's setting | That a person holding the Practitioner research methodologist role has set the safeguards | Practitioner research methodologist (`tech:role/practitioner-research-methodologist`) | no | for safeguards to stand |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The practitioner research safeguards | What practitioner interviews and observation must follow, each with the published privacy requirements and retention rules it follows | Knowledge acquisition & practitioner research, Product Team (cross-domain contract, row "practitioner research methods"); Domain agent methods, same team | no |
| A drafted revision | Safeguards drafted or revised with AI help, not yet set | Practitioner research methodologist; held in Practitioner research methods | no |
| *Proposed.* A comparison with the published rules | Where the current safeguards differ from the published privacy requirements and retention rules | Practitioner research methodologist | no |

## Preconditions

1. For safeguards to be drafted or set: privacy requirements that bear on practitioner research have been published ("Safeguards set by the Practitioner research methodologist come with the practitioner research methods", Given; `bss:catalog/contract/privacy-requirements-publication`, guarantee 1). Open today: no privacy requirement is written yet (that contract, open question 3).
2. For a safeguard to stand or be offered: a person holding the Practitioner research methodologist role has set it ("A safeguard drafted with AI help is not a safeguard until the methodologist sets it"; graph mode reason).
3. *Proposed.* For a revision after a changed rule: the change is known to Practitioner research methods. Open: no context-map row carries it (entry, open question 4).
4. For the safeguards to be read: they have been set (guarantee 1).

## Guarantees

1. Safeguards the Practitioner research methodologist has set come with the practitioner research methods offered to Product Teams, each stating the published privacy requirements and retention rules it follows ("Safeguards set by the Practitioner research methodologist come with the practitioner research methods").
2. A safeguard drafted or revised with AI help is not offered as a safeguard until the methodologist has set it; the safeguards set before still stand ("A safeguard drafted with AI help is not a safeguard until the methodologist sets it"). Rests on the graph's candidate mode.
3. The safeguards ask for informed consent and authorization before recording, only the sensitive data the knowledge needs, restricted access to recordings and transcripts, retention for the period Records management & retention sets with deletion when it ends, and personal details kept out of the knowledge catalog and the knowledge graph ("The safeguards ask for consent, minimal data, restricted access and defined retention"; `tech:catalog/policy/practitioner-research-safeguards-consent-minimal-data-access-retention`, points 1 to 5).
4. The safeguards add no privacy requirement and set no retention period of their own, and choose no US state or Canadian province ("The safeguards set no retention period of their own"; policy, point 6; Business Support policies).
5. The Technical Team approves or stops nothing of a team's research, obtains no consent from practitioners and holds no team's research records; the team holds them and carries out the retention rule ("The safeguards approve no team's research and hold no research records"; policy, point 7; retention policy, point 2; Technical context map, design principles 1 and 2).
6. The safeguards hold no personal data (entry, Personal data).
7. The safeguards are offered for adoption; they bind a Product Team only where Standards approves them or where they carry Business Support's privacy policy ("The safeguards are offered for adoption and bind only where approved or carrying privacy policy"; decided 7 December 2026, Knowledge Engineering 1).
8. The safeguards state that the team doing the research records consent and keeps the personal data in its own restricted store under the retention schedule, with sensitivity following Business Support's data classification, and that a privacy referral to Privacy & data protection runs alongside the research without stopping it (policy, point 9; decided 7 December 2026, Data Management & Security 18).
9. The safeguards state that practitioner evidence is attributed to a pseudonymous research record in the RAG, with names kept in the team's restricted research store (policy, point 10; decided 7 December 2026, Product Ontology 4).

Not promised, because nothing recorded supports it: in what form consent is recorded (entry, open question 1); which jurisdictions' law the safeguards meet (open question 2); that teams are told when a safeguard changes (open question 5); that the safeguards meet any law.

## Error behaviour

Codes marked (existing) are in a team's `contracts/errors.md`; the others are new and are reported in the run notes.

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| A safeguard is to be drafted or set for a matter no published privacy requirement covers | `bss.not-found.no-privacy-requirement-published` (existing, Business Support) | No safeguard is set as carrying out a requirement that does not exist | Raises the need with the Privacy officer (Privacy & data protection) |
| *Proposed.* A safeguard is to state a retention period and none is published for research recordings and transcripts | `bss.not-found.no-retention-period-published` (existing, Business Support) | No period is stated; the safeguard leaves the period to Records management & retention (guarantee 4) | Asks Records management & retention for a period |
| *Proposed.* A safeguard depends on a US state or Canadian province that is not recorded | `bss.undecided.privacy-jurisdictions-in-scope` (existing, Business Support) | No jurisdiction is chosen (guarantee 4) | Stops and raises the open question (entry, open question 2) |
| A drafted safeguard is to be offered or read as a safeguard and the methodologist has not set it | `tech.not-ready.research-safeguards-not-set` | Nothing is offered; the safeguards set before stand (guarantee 2) | Puts the draft to the Practitioner research methodologist |
| *Proposed.* The safeguards are asked for and none has been set | `tech.not-found.research-safeguards-not-found` | Nothing is given as the safeguards; no draft is given in their place | Waits for, or asks for, the safeguards |
| The safeguards are asked to set a privacy requirement or a retention period, to approve or stop a team's research, to obtain a practitioner's consent, or to hold or dispose of research records | `tech.declined.outside-practitioner-research-safeguards` | Nothing of it is done (guarantees 4 and 5) | Privacy & data protection for requirements; Records management & retention for periods; the Product Team runs its research, obtains consent and holds its records |
| *Proposed.* A safeguard is to say how consent is obtained or recorded | `tech.undecided.consent-recording-not-defined` | The safeguard asks for consent and says no more | Stops and raises the open question (entry, open question 1) |
| *Proposed.* A changed privacy or retention rule is to reach Practitioner research methods by a link no context-map row carries | `tech.undecided.privacy-rule-change-route-not-agreed` | Nothing is taken in on an assumed link; the published requirements can still be read | Stops and raises the open question (entry, open question 4) |
| *Proposed.* Product Teams are to be told that a safeguard changed | `tech.undecided.safeguard-change-notice-not-defined` | The set safeguards are available to read; no notice is sent on an assumption | Stops and raises the open question (entry, open question 5) |

## Rules enforced

- `tech:catalog/policy/practitioner-research-safeguards-consent-minimal-data-access-retention`: guarantees 3 to 5.
- `bss:catalog/policy/privacy-requirements-published-once-for-every-team` (points 2 to 4): precondition 1 and guarantee 4.
- `bss:catalog/policy/retention-schedule-and-legal-holds-reach-everything` (points 1 and 2): guarantees 4 and 5.
- Context-map design rules ("never routine approval gates"; no catalog entry): guarantee 5.

## Related capabilities

Edges to other capabilities of `bss:journey/privacy-requirements-lifecycle` only. Report only; proposed.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| `tech:capability/practitioner-research-safeguards` | requires | `bss:capability/privacy-requirements-publication` | Precondition 1 holds only because Privacy requirements publication has published the requirements, for every team including the Technical Team (its guarantee 1); stage 4, then stage 5. No context-map row carries them to the Technical Team (entry, open question 4) |
| `bss:capability/retention-schedule-management` | precedes | `tech:capability/practitioner-research-safeguards` | Journey order (stage 3, then stage 5). Not `requires`: the safeguards stand without a period, leaving it to Records management & retention (guarantee 4) |
| `tech:capability/practitioner-research-safeguards` | parallel_with | `pt:capability/research-privacy-safeguards` | Both at stage 5, "Building of requirements into product practice", with no order given |
| `tech:capability/practitioner-research-safeguards` | parallel_with | `pt:capability/secure-coding` | Both at stage 5, with no order given |

## Links

- Capability entry: [`../capabilities/practitioner-research-safeguards.md`](../capabilities/practitioner-research-safeguards.md)
- Specification: [`../specifications/practitioner-research-safeguards.feature`](../specifications/practitioner-research-safeguards.feature)
- Rules: [`practitioner-research-safeguards-consent-minimal-data-access-retention`](../policies/practitioner-research-safeguards-consent-minimal-data-access-retention.md); [`privacy-requirements-published-once-for-every-team`](../../../business-support/knowledge-catalog/policies/privacy-requirements-published-once-for-every-team.md); [`retention-schedule-and-legal-holds-reach-everything`](../../../business-support/knowledge-catalog/policies/retention-schedule-and-legal-holds-reach-everything.md)
- Decisions: Technical domain map, Knowledge Engineering (Practitioner research methods) and scope decision "Security, identity & compliance" ("The Technical Team applies its policies in standards and tooling"); Business Support domain map, Decisions from review, "How far do legal holds and the retention schedule reach?"
- Cross-domain contracts it relies on: [`practitioner-research-methods-to-knowledge-acquisition-practitioner-research-practitioner-research-methods`](practitioner-research-methods-to-knowledge-acquisition-practitioner-research-practitioner-research-methods.md) (draft, written in this run). None carries privacy requirements or the retention schedule to the Technical Team.

## Open questions

1. In what form consent is recorded (entry, open question 1); who records it is decided (guarantee 8).
2. Which jurisdictions' law applies (entry, open question 2); no source in the RAG.
3. The retention period for research recordings and transcripts (entry, open question 3).
4. How a changed privacy or retention rule reaches Practitioner research methods (entry, open question 4): precondition 3 and the third input are open.
5. How teams learn of a changed safeguard (entry, open question 5).
6. The safeguards policy is accepted (round 5a); guideline rule 13 is still *Proposed* in Standards.
