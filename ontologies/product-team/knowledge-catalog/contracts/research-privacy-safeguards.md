---
id: pt:catalog/contract/research-privacy-safeguards
status: accepted
steward: pt:role/practitioner-researcher
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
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
  - ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (bss2-014)
  - ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (tech2-049)
  - ontologies/management/domain-models/reviews/open-register-3/FINAL-SET.md (P-12, P-52)
  - ontologies/management/domain-models/reviews/open-register-3/CONFIRMATIONS-3.md (K-20)
  - ontologies/management/domain-models/reviews/open-register-4/FINAL-SET.md (pt4-065)
  - ontologies/management/domain-models/reviews/open-register-4/BOARD-ANSWERS.md (C-03, P-42)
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
| The retention period for research records | How long each kind of research record is kept | Records management & retention (Business Support Team). The periods are stated in its schedule entry "Research records" (`bss:catalog/capability/retention-schedule-management`), draft policy content, cited in guarantee 4 (third open register, P-12, P-52 and K-20; fourth open register, C-03; fifth open register, pt5-064). They travel on the two-way row with Knowledge acquisition & practitioner research (fifth open register, pt5-065; open question 5) | no | before records are disposed of |
| A legal hold on research records | That a hold covers the records | Records management & retention, on the two-way row for the retention schedule and legal holds for research records (fifth open register, pt5-065); no cross-domain contract is written for it yet | no | when one is placed |
| The research records | What practitioners said and were observed doing, and who took part | Held in Knowledge acquisition & practitioner research, in the team's restricted research store (Data Management & Security 18; held there, open register bss-061 and open register 2 bss2-014). Usability and research session material is not held here: it sits in the product research repository, held by Product design & UX (guarantee 12) | yes | when records are kept or disposed of |
| The data classification | How sensitive each kind of personal data is | Data governance & stewardship (Business Support Team; `bss:capability/data-classification`). *Proposed:* No context-map row named for it here | no | when personal data is kept |
| The practitioner's consent | That the practitioner agreed to take part and to be recorded | External party: domain practitioners; recorded here, as part of the safeguards (Product Ontology 5). Written or electronic, with a separate yes for recording and for an AI agent taking part (guarantee 14; P-60) | yes | always, before any session |
| A practitioner's withdrawal | That a practitioner no longer takes part | External party: domain practitioners, or the Practitioner researcher who received it; recorded here (open register 2, tech2-049) | yes | when a practitioner withdraws |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The safeguards applied to the research | Which published requirements the research applies, and how the team meets them (what is collected, how it is kept), recorded before the research method is chosen (Product Ontology 5) | Practitioner researcher; Practitioner interviews and observation | no |
| The consent record | That a practitioner's written or electronic consent to take part has been recorded, and whether they gave a separate yes to recording and to an AI agent taking part | Practitioner interviews and observation (same subdomain) | yes |
| The withdrawal record | That a practitioner has withdrawn, and from when; nothing more is recorded from them | Practitioner interviews and observation (same subdomain) | yes |
| The new-use consent record | That a practitioner gave fresh, separate consent to a stated new use of research material, with a reference to the Consensus facilitator's record of the team's consensus on that use (P-42; fifth open register, pt5-058, Proposal) | Knowledge acquisition & practitioner research (same subdomain) | yes |
| A question about a requirement | What the team wants to know, or what help it asks for | Privacy & data protection (the "Required" of the cross-domain contract) | no |
| Research records kept or disposed of | That a record has been kept for its period, or disposed of when its period has passed | Held in Knowledge acquisition & practitioner research. The report that research records were kept or disposed of goes back to Records management & retention on the two-way row settled in the fifth open register (pt5-065); no cross-domain contract or event is named for it yet (open question 5) | yes |

## Preconditions

1. The privacy requirements applied are published and approved by the Privacy officer (`bss:capability/privacy-requirements-publication`; scenarios "The published privacy requirements are applied to the team's practitioner research" and "A requirement that is not approved is not applied as a requirement").
2. Before records are kept or disposed of, they are held in Knowledge acquisition & practitioner research (scenario "Research records are kept by the retention schedule, not by a period of the team's own").
3. Before records are disposed of, Records management & retention has set the period for their kind, the period has passed, and no legal hold covers them (`bss:catalog/policy/retention-schedule-and-legal-holds-reach-everything`, points 1 and 2; scenario "Research records under a legal hold are not disposed of").

## Guarantees

1. The research applies the published requirements as they are, and the team decides for itself how to meet them (scenario "The published privacy requirements are applied to the team's practitioner research").
2. A draft requirement is never applied as a requirement of the research (scenario "A requirement that is not approved is not applied as a requirement").
3. A request for an explanation or help is never a request for approval: the research is neither approved nor refused through it (scenario "Asking for help with a requirement is not asking for approval").
4. Research records are kept for the periods Records management & retention's schedule entry "Research records" sets (`bss:catalog/capability/retention-schedule-management`; it states P-12, P-52 as K-20 reads it, and C-03, for both the restricted research store and the product research repository). They are cited here and not set here; the team states no period of its own (scenarios "Research records are kept by the retention schedule, not by a period of the team's own" and "The restricted research store applies the periods of the retention schedule"; third open register, P-12, P-52, K-20; fourth open register, pt4-065 and C-03; fifth open register, pt5-064 option A, 11 December 2026). All periods are draft policy content, recorded as needing evidence; a legal hold still stops disposal (guarantee 5).
5. Research records under a legal hold are never disposed of until the hold is lifted (scenario "Research records under a legal hold are not disposed of").
6. *Proposed.* No AI agent obtains consent or decides what to collect without a person: the capability is AI-assisted (graph mode and mode reason; candidate). No scenario.
7. The safeguards are recorded before the research method is chosen and before anyone is recruited (scenario "The safeguards come before the research method is chosen"; Product Ontology 5).
8. No practitioner is recorded until the practitioner's consent has been recorded as part of the safeguards (scenario "Consent is recorded as part of the safeguards before anyone is recorded"; Product Ontology 5).
9. The Technical Team's safeguards are offered for adoption: they bind the team only where Standards has approved them or where they carry Business Support's privacy policy; otherwise the team decides whether to adopt them, and the published privacy requirements apply either way (scenario "The Technical Team's safeguards bind only where Standards approves them or they carry the privacy policy"; Knowledge Engineering 1).
10. Personal data from the research is kept in the team's own restricted store, under the retention schedule, at the sensitivity Business Support's data classification gives it (scenario "Research personal data is kept in the team's own restricted store"; Data Management & Security 18).
11. A privacy referral of the research to Privacy & data protection runs alongside the research and does not stop it (scenario "A privacy referral runs alongside the research and does not stop it"; Data Management & Security 18).
12. Two restricted stores, each with one named holder under the retention schedule, are named here once: the **restricted research store**, for practitioner-research personal data, held in Knowledge acquisition & practitioner research (`pt:subdomain/knowledge-acquisition-practitioner-research`); and the **product research repository**, for usability and research session material, held by Product design & UX (`pt:subdomain/product-design-ux`). They are not the same store (scenario "Practitioner research data and usability session material are kept in two stores, each with its holder"; decided 10 December 2026, open register 2, bss2-014; open register bss-061; Conflict 24). Who holds each is a role question, parked.
13. A practitioner may withdraw at any time. The withdrawal is recorded here, and nothing more is recorded from that practitioner after it; what happens to records already made follows Business Support's privacy policy and is not decided here (scenario "A withdrawal is recorded and nothing more is recorded from the practitioner"; decided 10 December 2026, open register 2, tech2-049). In a pilot of a research method hosted by the team, `tech:capability/research-method-piloting` records a pilot with too few practitioners, or one weakened by a withdrawal, as "pilot incomplete" and keeps only de-identified findings already made; that record is the Technical Team's.
14. Consent is recorded here only in written or electronic form, given before any session, and it states what the research is for, what is recorded, who may see it, how long it is kept, and that it can be withdrawn. A separate yes is recorded for recording and for an AI agent taking part; without it, that part does not happen (scenario "Consent is written, with a separate yes for recording and for an AI agent"; third open register, P-60, pt3-065, 10 December 2026, `status: draft`). The separate yes for recording and what the consent must say rest on `pt:rag/research-note-research-participants-consent-and-payments`, findings 2 and 4; the written-or-electronic form and the separate yes for an AI agent are recorded as needing evidence. The consent record is kept in the restricted research store under the pseudonymous research id (Product Ontology 4).
15. Nobody uses research material beyond the safeguards applied to it unless the participant has given fresh, separate consent for the new use and the team has agreed by consensus, recorded by the Consensus facilitator (scenario "Research material is not used beyond the safeguards without fresh consent and the team's consensus"; fourth open register, P-42, The Board, 11 December 2026; draft policy content). For practitioner research the fresh consent is recorded here, by the capability that recorded the first consent, with a reference to the consensus record (fifth open register, pt5-058, Proposal). How non-customers are approached for customer discovery research is held in Customer feedback & discovery (`customer-discovery-research`), not here.

## Error behaviour

Codes marked *new* are reported in the run's notes for the team's `errors.md`; Business Support codes are passed on from the cross-domain contract.

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| The research relies on a requirement that is not approved | `bss.not-ready.privacy-requirements-not-approved` (passed on) | The draft is not applied (guarantee 2) | Use what is published; wait for approval |
| The research raises a matter no published requirement covers | `bss.not-found.no-privacy-requirement-published` (passed on) | Nothing is assumed to be required or allowed | Raise the need with the Privacy officer |
| The team asks Privacy & data protection to check, approve or refuse its research | `bss.declined.privacy-publication-is-not-a-check` (passed on) | Nothing is approved or refused (guarantee 3) | Decide within the requirements, or ask for a data protection impact check |
| *Proposed.* A requirement depends on a US state or Canadian province that is not recorded | `bss.undecided.privacy-jurisdictions-in-scope` (passed on) | Nothing is assumed about the jurisdiction | Stop and raise the open question (open question 2) |
| *Proposed.* Research records asked for are not held | `pt.not-found.research-records-not-found` (*new*) | Nothing is kept or disposed of | Check which records are meant |
| Disposal of research records is asked for and a legal hold covers them | `pt.declined.research-records-under-legal-hold` (*new*) | The records are kept (guarantee 5) | Wait for Records management & retention to lift the hold |
| *Proposed.* Disposal of research records is asked for and the records are of a kind neither P-12 nor P-52 covers | `pt.undecided.research-records-retention-period` (narrowed, fourth open register, pt4-065) | Nothing is disposed of on an assumed period | Stop and raise the open question with Records management & retention (open question 3) |
| Disposal is asked for before the period set has passed | `pt.not-ready.research-records-retention-period-not-passed` (*new*) | The records are kept (guarantee 4) | Wait until the period has passed |
| A practitioner is to be recorded, or a session held, and no written or electronic consent, or no separate yes for recording or for an AI agent, has been recorded | `pt.not-ready.practitioner-consent-not-recorded` (meaning to be widened) | The practitioner is not recorded, or that part does not happen (guarantees 8 and 14) | Record the consent first |
| Research material is to be used beyond the safeguards applied to it, and the participant's fresh, separate consent for that use or the team's consensus is not recorded | `pt.not-permitted.research-use-beyond-safeguards` (*new*, Proposal; fourth open register, P-42) | The material is not used for the new purpose (guarantee 15) | Record the participant's fresh consent and take the use to the team's consensus |
| Anything more is to be recorded from a practitioner whose withdrawal has been recorded | `pt.not-permitted.practitioner-withdrawn` (*new*) | Nothing more is recorded from the practitioner (guarantee 13) | Stop; records already made are handled under Business Support's privacy policy |

## Rules enforced

- `bss:catalog/policy/privacy-requirements-published-once-for-every-team`: guarantees 1 to 3 (points 4 and 5: accepted as they are, with an explanation and help).
- `bss:catalog/policy/retention-schedule-and-legal-holds-reach-everything`: precondition 3, guarantees 4 and 5.
- Guide 4, Safeguards (*Proposed*, not ratified): no guarantee rests on it alone.
- The Board's policy answer P-60 (third open register, 10 December 2026; draft): guarantee 14. Evidence in part: `pt:rag/research-note-research-participants-consent-and-payments`, findings 2 and 4; the form and the separate yes for an AI agent still need evidence.
- Knowledge Engineering 1 (Technical Team, steward survey): guarantee 9. Data Management & Security 18 (Business Support Team, steward survey): guarantees 10 and 11.
- Open register 2, bss2-014 (with open register bss-061 and Conflict 24): guarantee 12. Open register 2, tech2-049: guarantee 13.
- The Board's policy answers P-12 and P-52 (third open register, 10 December 2026), K-20 (third open register confirmations) and C-03 (fourth open register, 11 December 2026): guarantee 4, cited, not set here. Draft policy content, recorded as needing evidence. They are stated in Records management & retention's schedule entry "Research records" (`bss:catalog/capability/retention-schedule-management`), cited here by id; no Product Team policy entry states them (fifth open register, pt5-064, option A).
- The Board's policy answer P-42 (fourth open register, 11 December 2026; draft): guarantee 15.

## Related capabilities

Edges within `bss:journey/privacy-requirements-lifecycle` only. All four are typed edges in the graphs.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| `pt:capability/research-privacy-safeguards` | requires | `bss:capability/privacy-requirements-publication` | Precondition 1: only published, approved requirements are applied (stage 4 publishes; graph description "Apply the privacy requirements") |
| `bss:capability/retention-schedule-management` | precedes | `pt:capability/research-privacy-safeguards` | Stage 3 before stage 5. Order only: the periods are cited from the schedule entry, which travels on the row settled in pt5-065 |
| `pt:capability/research-privacy-safeguards` | parallel_with | `tech:capability/practitioner-research-safeguards` | Both at stage 5 with no order given; the Technical Team's safeguards bind only as guarantee 9 states |
| `pt:capability/research-privacy-safeguards` | parallel_with | `pt:capability/secure-coding` | Both at stage 5 with no order given |

## Links

- Capability entry: [`../capabilities/research-privacy-safeguards.md`](../capabilities/research-privacy-safeguards.md)
- Specification: [`../specifications/research-privacy-safeguards.feature`](../specifications/research-privacy-safeguards.feature)
- Rules: [`privacy-requirements-published-once-for-every-team`](../../../business-support/knowledge-catalog/policies/privacy-requirements-published-once-for-every-team.md); [`retention-schedule-and-legal-holds-reach-everything`](../../../business-support/knowledge-catalog/policies/retention-schedule-and-legal-holds-reach-everything.md)
- Decisions: Product Team domain map, Decisions from review, "How far do legal holds and the retention schedule reach?"; steward survey, Product Ontology 5 (`ontologies/product-team/domain-models/decisions-steward-survey.md`).
- Cross-domain contracts it relies on: [`privacy-data-protection-to-knowledge-acquisition-practitioner-research-privacy-requirements`](../../../business-support/knowledge-catalog/contracts/privacy-data-protection-to-knowledge-acquisition-practitioner-research-privacy-requirements.md) (owned by Business Support). None for the retention schedule and legal holds: the row exists (fifth open register, pt5-065), but no cross-domain contract is written for it.

## Open questions

1. Where consent is recorded is decided (here, before the method choice; Product Ontology 5; guarantees 7 and 8). *Decided* (third open register, P-60, 10 December 2026): in what form it is obtained (guarantee 14); `pt.undecided.practitioner-consent-recording` retires with no replacement. Still open: under which law (state rules on recording a conversation, states not known; Canadian federal and provincial privacy law). The US federal recording rule is checked (`pt:rag/research-note-research-participants-consent-and-payments`, finding 2); P-60 still needs evidence for the form and the separate yes for an AI agent.
2. Which US states' (and whether Canadian) privacy law applies to practitioner research; nothing in the RAG covers it (entry, open question 2).
3. *Decided as draft (fourth open register, pt4-065; The Board, C-03, 11 December 2026):* the periods for the restricted research store are cited in guarantee 4 (P-52 for session recordings and masked notes, P-12 for other raw material, consent records as long as the material plus 12 months). Still open: a record kind neither P-12 nor P-52 covers (`pt.undecided.research-records-retention-period`, narrowed); the evidence behind the periods.
4. Settled (Knowledge Engineering 1): the Technical Team's safeguards are offered for adoption and bind only where Standards approves them or where they carry Business Support's privacy policy (guarantee 9). Which of them carry the privacy policy is not listed.
5. *Settled (fifth open register, pt5-065 and pt5-064, 11 December 2026):* a two-way row between Records management & retention and Knowledge acquisition & practitioner research carries the retention schedule and legal holds for research records, and the report that research records were kept or disposed of comes back on it; the periods are stated in Business Support's retention schedule entry, cited here by id (`bss:catalog/capability/retention-schedule-management`, "Research records"; guarantee 4). Closed. The row has no cross-domain contract or event yet; that is carried in the entry's open question 5.
6. Whether "the safeguards applied to the research" should be recorded as evidence alongside the research's provenance for Evidence handoff is not recorded.
7. *Decided 10 December 2026 (open register 2, bss2-014; with open register bss-061, pt-010 and Conflict 24):* two stores, not one. The restricted research store (practitioner-research personal data) is held in Knowledge acquisition & practitioner research; the product research repository (usability and research session material) is held by Product design & UX; each has one named holder under the retention schedule, and both are named once here (guarantee 12). The repository has no catalog entry of its own. Who holds each store is a role question, parked; retention periods are policy content.
8. *Partly decided 10 December 2026 (open register 2, tech2-049):* a withdrawal is recorded here and nothing more is recorded from the practitioner (guarantee 13). Still open: what happens to records already made (Business Support's privacy policy, policy content). The rule for incentives was decided by P-60 (10 December 2026) and sits in Practitioner interviews and observation (its guarantee 12).
