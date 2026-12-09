---
id: pt:catalog/contract/research-privacy-safeguards
status: draft
steward: TBD
version: 0.1.0
supersedes:
contract_kind: capability
capability: pt:capability/research-privacy-safeguards
graph_nodes: [pt:capability/research-privacy-safeguards]
sources:
  - pt:catalog/capability/research-privacy-safeguards
  - pt:catalog/specification/research-privacy-safeguards
  - bss:catalog/policy/privacy-requirements-published-once-for-every-team
  - bss:catalog/policy/retention-schedule-and-legal-holds-reach-everything
  - bss:catalog/contract/privacy-data-protection-to-knowledge-acquisition-practitioner-research-privacy-requirements
  - ontologies/product-team/knowledge-graph/graph.yaml
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/product-team/domain-models/journey-map.md
  - ontologies/business-support/domain-models/journey-map.md
  - guidelines/product-ontology/04-practitioner-research.md
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Product Ontology 5)
  - ontologies/technical/domain-models/decisions-steward-survey.md (Knowledge Engineering 1)
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Data Management & Security 18)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (pt-010)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (bss-061)
---

# Research privacy safeguards: capability contract

Promises the team, and Business Support's Privacy & data protection and Records management & retention, that the team's practitioner research applies the published privacy requirements as they are, keeps research records by the retention schedule and never disposes of records under a legal hold; and that asking for help is never treated as asking for approval. It sits in **Knowledge acquisition & practitioner research** (Product Team, Product Ontology). Written for `bss:journey/privacy-requirements-lifecycle`, stage 5. It states no law. The grouping of inputs and outputs, and the name "research records", are *Proposed*.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The published privacy requirements | The requirements every team must meet, each with the jurisdiction of the law behind it | Privacy & data protection (Business Support Team), through [`privacy-data-protection-to-knowledge-acquisition-practitioner-research-privacy-requirements`](../../../business-support/knowledge-catalog/contracts/privacy-data-protection-to-knowledge-acquisition-practitioner-research-privacy-requirements.md) | no | always |
| An explanation of a requirement, or help to meet it | Which requirements bear on the research, and the help offered | Privacy & data protection, through the same contract | no | when the team asks |
| The planned research | What the team means to collect from practitioners, and how (interviews, observation) | Knowledge acquisition & practitioner research (Practitioner interviews and observation, `pt:capability/practitioner-interviews-and-observation`) | no | always |
| The safeguards practitioner research must follow | The safeguards set by the Technical Team | Practitioner research methods (Technical Team; `tech:capability/practitioner-research-safeguards`), on the "practitioner research methods" row. They are offered for adoption and bind the team only where Standards approves them or where they carry Business Support's privacy policy (Knowledge Engineering 1; guarantee 9) | no | where they bind, always; otherwise when the team adopts them |
| The retention period for research records | How long each kind of research record is kept | Records management & retention (Business Support Team). Open: no context-map row carries it, and no period is set (open questions 3 and 5) | no | before records are disposed of |
| A legal hold on research records | That a hold covers the records | Records management & retention. Open: no row carries it (open question 5) | no | when one is placed |
| The research records | What practitioners said and were observed doing, and who took part | Held in Knowledge acquisition & practitioner research, in the team's own restricted store (Data Management & Security 18) | yes | when records are kept or disposed of |
| The data classification | How sensitive each kind of personal data is | Data governance & stewardship (Business Support Team; `bss:capability/data-classification`). No context-map row named for it here | no | when personal data is kept |
| The practitioner's consent | That the practitioner agreed to take part and to be recorded | External party: domain practitioners; recorded here, as part of the safeguards (Product Ontology 5). Open: in what form it is obtained (open question 1) | yes | always, before a practitioner is recorded |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The safeguards applied to the research | Which published requirements the research applies, and how the team meets them (what is collected, how it is kept), recorded before the research method is chosen (Product Ontology 5) | Practitioner researcher; Practitioner interviews and observation | no |
| The consent record | That a practitioner's consent to take part and to be recorded has been recorded | Practitioner interviews and observation (same subdomain) | yes |
| A question about a requirement | What the team wants to know, or what help it asks for | Privacy & data protection (the "Required" of the cross-domain contract) | no |
| Research records kept or disposed of | That a record has been kept for its period, or disposed of when its period has passed | Held in Knowledge acquisition & practitioner research. Open: whether Records management & retention is told (open question 5) | yes |

## Preconditions

1. The privacy requirements applied are published and approved by the Privacy officer (`bss:capability/privacy-requirements-publication`; scenarios "The published privacy requirements are applied to the team's practitioner research" and "A requirement that is not approved is not applied as a requirement").
2. Before records are kept or disposed of, they are held in Knowledge acquisition & practitioner research (scenario "Research records are kept by the retention schedule, not by a period of the team's own").
3. Before records are disposed of, Records management & retention has set the period for their kind, the period has passed, and no legal hold covers them (`bss:catalog/policy/retention-schedule-and-legal-holds-reach-everything`, points 1 and 2; scenario "Research records under a legal hold are not disposed of").

## Guarantees

1. The research applies the published requirements as they are, and the team decides for itself how to meet them (scenario "The published privacy requirements are applied to the team's practitioner research").
2. A draft requirement is never applied as a requirement of the research (scenario "A requirement that is not approved is not applied as a requirement").
3. A request for an explanation or help is never a request for approval: the research is neither approved nor refused through it (scenario "Asking for help with a requirement is not asking for approval").
4. Research records are kept for the period Records management & retention sets for their kind; the team sets no period of its own (scenario "Research records are kept by the retention schedule, not by a period of the team's own").
5. Research records under a legal hold are never disposed of until the hold is lifted (scenario "Research records under a legal hold are not disposed of").
6. No AI agent obtains consent or decides what to collect without a person: the capability is AI-assisted (graph mode and mode reason; candidate). No scenario.
7. The safeguards are recorded before the research method is chosen and before anyone is recruited (scenario "The safeguards come before the research method is chosen"; Product Ontology 5).
8. No practitioner is recorded until the practitioner's consent has been recorded as part of the safeguards (scenario "Consent is recorded as part of the safeguards before anyone is recorded"; Product Ontology 5).
9. The Technical Team's safeguards are offered for adoption: they bind the team only where Standards has approved them or where they carry Business Support's privacy policy; otherwise the team decides whether to adopt them, and the published privacy requirements apply either way (scenario "The Technical Team's safeguards bind only where Standards approves them or they carry the privacy policy"; Knowledge Engineering 1).
10. Personal data from the research is kept in the team's own restricted store, under the retention schedule, at the sensitivity Business Support's data classification gives it (scenario "Research personal data is kept in the team's own restricted store"; Data Management & Security 18).
11. A privacy referral of the research to Privacy & data protection runs alongside the research and does not stop it (scenario "A privacy referral runs alongside the research and does not stop it"; Data Management & Security 18).

## Error behaviour

Codes marked *new* are reported in the run's notes for the team's `errors.md`; Business Support codes are passed on from the cross-domain contract.

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| The research relies on a requirement that is not approved | `bss.not-ready.privacy-requirements-not-approved` (passed on) | The draft is not applied (guarantee 2) | Use what is published; wait for approval |
| The research raises a matter no published requirement covers | `bss.not-found.no-privacy-requirement-published` (passed on) | Nothing is assumed to be required or allowed | Raise the need with the Privacy officer |
| The team asks Privacy & data protection to check, approve or refuse its research | `bss.declined.privacy-publication-is-not-a-check` (passed on) | Nothing is approved or refused (guarantee 3) | Decide within the requirements, or ask for a data protection impact check |
| A requirement depends on a US state or Canadian province that is not recorded | `bss.undecided.privacy-jurisdictions-in-scope` (passed on) | Nothing is assumed about the jurisdiction | Stop and raise the open question (open question 2) |
| Research records asked for are not held | `pt.not-found.research-records-not-found` (*new*) | Nothing is kept or disposed of | Check which records are meant |
| Disposal of research records is asked for and a legal hold covers them | `pt.declined.research-records-under-legal-hold` (*new*) | The records are kept (guarantee 5) | Wait for Records management & retention to lift the hold |
| Disposal of research records is asked for and no period is set for their kind | `pt.undecided.research-records-retention-period` (*new*) | Nothing is disposed of on an assumed period | Stop and raise the open question with Records management & retention (open question 3) |
| Disposal is asked for before the period set has passed | `pt.not-ready.research-records-retention-period-not-passed` (*new*) | The records are kept (guarantee 4) | Wait until the period has passed |
| A practitioner is to be recorded and the form in which consent is obtained is not defined | `pt.undecided.practitioner-consent-recording` | Nothing is recorded on an assumed consent | Stop and raise the open question (open question 1); where consent is recorded is decided (guarantee 8) |
| A practitioner is to be recorded and no consent has been recorded | `pt.not-ready.practitioner-consent-not-recorded` | The practitioner is not recorded (guarantee 8) | Record the consent first |

## Rules enforced

- `bss:catalog/policy/privacy-requirements-published-once-for-every-team`: guarantees 1 to 3 (points 4 and 5: accepted as they are, with an explanation and help).
- `bss:catalog/policy/retention-schedule-and-legal-holds-reach-everything`: precondition 3, guarantees 4 and 5.
- Guide 4, Safeguards (*Proposed*, not ratified): shown only as open question 1; no guarantee rests on it.
- Knowledge Engineering 1 (Technical Team, steward survey): guarantee 9. Data Management & Security 18 (Business Support Team, steward survey): guarantees 10 and 11.

## Related capabilities

Edges within `bss:journey/privacy-requirements-lifecycle` only. Proposed; not in a graph.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| `pt:capability/research-privacy-safeguards` | requires | `bss:capability/privacy-requirements-publication` | Precondition 1: only published, approved requirements are applied (stage 4 publishes; graph description "Apply the privacy requirements") |
| `bss:capability/retention-schedule-management` | precedes | `pt:capability/research-privacy-safeguards` | Stage 3 before stage 5. Not `requires`: no period is set, and no row carries the schedule to the team |
| `pt:capability/research-privacy-safeguards` | parallel_with | `tech:capability/practitioner-research-safeguards` | Both at stage 5 with no order given; the Technical Team's safeguards bind only as guarantee 9 states |
| `pt:capability/research-privacy-safeguards` | parallel_with | `pt:capability/secure-coding` | Both at stage 5 with no order given |

## Links

- Capability entry: [`../capabilities/research-privacy-safeguards.md`](../capabilities/research-privacy-safeguards.md)
- Specification: [`../specifications/research-privacy-safeguards.feature`](../specifications/research-privacy-safeguards.feature)
- Rules: [`privacy-requirements-published-once-for-every-team`](../../../business-support/knowledge-catalog/policies/privacy-requirements-published-once-for-every-team.md); [`retention-schedule-and-legal-holds-reach-everything`](../../../business-support/knowledge-catalog/policies/retention-schedule-and-legal-holds-reach-everything.md)
- Decisions: Product Team domain map, Decisions from review, "How far do legal holds and the retention schedule reach?"; steward survey, Product Ontology 5 (`ontologies/product-team/domain-models/decisions-steward-survey.md`).
- Cross-domain contracts it relies on: [`privacy-data-protection-to-knowledge-acquisition-practitioner-research-privacy-requirements`](../../../business-support/knowledge-catalog/contracts/privacy-data-protection-to-knowledge-acquisition-practitioner-research-privacy-requirements.md) (owned by Business Support). None for the retention schedule or legal holds: no row exists.

## Open questions

1. Where consent is recorded is decided (here, before the method choice; Product Ontology 5; guarantees 7 and 8). In what form it is obtained, and under which law, is still open.
2. Which US states' (and whether Canadian) privacy law applies to practitioner research; nothing in the RAG covers it (entry, open question 2).
3. No retention period is set for research records, so guarantee 4 cannot yet be carried out by a period.
4. Settled (Knowledge Engineering 1): the Technical Team's safeguards are offered for adoption and bind only where Standards approves them or where they carry Business Support's privacy policy (guarantee 9). Which of them carry the privacy policy is not listed.
5. No context-map row carries the retention schedule or a legal hold to Knowledge acquisition & practitioner research, or reports a disposal back (entry, open question 5).
6. Whether "the safeguards applied to the research" should be recorded as evidence alongside the research's provenance for Evidence handoff is not recorded.
7. *Partly decided 9 December 2026 (open register bss-061, pt-010):* the team's restricted store sits in Knowledge acquisition & practitioner research and has a named holder under the retention schedule; the research repository has no catalog entry of its own and is described once, in the entry of this capability. Still open: whether the restricted store is the research repository that usability session material may sit in, with restricted access and its own retention (Product Development 15).
