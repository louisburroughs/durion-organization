---
id: pt:catalog/contract/practitioner-interviews-and-observation
status: accepted
steward: pt:role/practitioner-researcher
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: pt:capability/practitioner-interviews-and-observation
graph_nodes: [pt:capability/practitioner-interviews-and-observation]
sources:
  - pt:catalog/capability/practitioner-interviews-and-observation
  - pt:catalog/specification/practitioner-interviews-and-observation
  - pt:catalog/policy/evidence-becomes-knowledge-only-through-the-catalog
  - pt:catalog/contract/research-privacy-safeguards
  - tech:catalog/policy/practitioner-research-safeguards-consent-minimal-data-access-retention
  - bss:catalog/policy/privacy-requirements-published-once-for-every-team
  - bss:catalog/policy/retention-schedule-and-legal-holds-reach-everything
  - ontologies/product-team/knowledge-graph/graph.yaml
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/product-team/domain-models/journey-map.md
  - guidelines/product-ontology/04-practitioner-research.md
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Product Ontology 4)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Product Ontology 5)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Product Ontology 6)
  - ontologies/technical/domain-models/decisions-steward-survey.md (Knowledge Engineering 1)
  - ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (tech2-049)
---

# Practitioner interviews and observation: capability contract

Promises the team, Catalog stewardship & change control and the practitioners who take part that interviews and observation start only on a framed research question and recorded safeguards, are led by a person, yield findings that are evidence and never rules, and pass on no practitioner's personal details. It sits in **Knowledge acquisition & practitioner research** (Product Team, Product Ontology). Written for `pt:journey/existing-product-ontology-build`, stage 14. It states no law. The grouping of inputs and outputs is *Proposed*.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The research question | What the model cannot yet answer, drawn from an open modeling choice or an unsupported rule | Domain modeler (`pt:role/domain-modeler`), Domain modeling & context mapping | no | always |
| The safeguards applied to the research | Which published privacy requirements the research applies and how the team meets them | Research privacy safeguards (`pt:capability/research-privacy-safeguards`, output of the same name) | no | always, before practitioners are recruited or recorded |
| The research methods and interview-agent tooling | How to interview and observe practitioners, and the tooling for agent-led interviews, each in a piloted version (Product Ontology 6) | Practitioner research methods and Domain agent methods (Technical Team), rows "practitioner research methods" and "domain agent methods". Adopted by demonstrated value; not a condition | no | when the team adopts them |
| The practitioners' accounts and observed work | What practitioners say about their work and what they are observed doing | External party: domain practitioners (context map, "interviews, observation", two-way), through an anti-corruption layer | yes | always |
| The practitioner's consent record | That a practitioner's consent to take part and to be recorded has been recorded | Research privacy safeguards (same subdomain; Product Ontology 5). Written or electronic consent, with a separate yes for recording and for an AI agent taking part (guarantee 11; P-60) | yes | always, before any session |
| Recruitment of practitioners | Who is invited to take part, and any incentive offered | This capability (Product Ontology 5), also in a pilot of a Technical Team research method the team hosts (open register 2, tech2-049). Incentive: none by default; where offered, a small fixed thank-you, the same for all (guarantee 12; P-60) | yes | always |
| The withdrawal record | That a practitioner has withdrawn; nothing more is recorded from them | Research privacy safeguards (same subdomain; open register 2, tech2-049) | yes | when a practitioner withdraws |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The research records | Recordings, transcripts and notes of the sessions, and who took part | Held in Knowledge acquisition & practitioner research, under Research privacy safeguards | yes |
| The findings | The goal, value, decisions, inputs, outcomes, exceptions and constraints behind the work, with their provenance (a pseudonymous research record, Product Ontology 4) and with no practitioner's personal details | Practitioner researcher; Catalog stewardship & change control as evidence (row "evidence", inside one domain), through Evidence handoff (`pt:capability/evidence-handoff`) | no |
| Differences to investigate | Where what practitioners say differs from what they are observed doing | Practitioner researcher; Domain modeler | no |
| Candidate interpretations | Candidate concepts, rules, capabilities and exceptions drawn from the findings, not yet validated | Domain modeler; Catalog stewardship & change control as evidence | no |

## Preconditions

1. A research question has been framed from an open modeling choice (`pt:journey/practitioner-research-round`, stage 1; scenario "Interviews and observation answer a research question with findings held as evidence", first Given).
2. The safeguards applied to the research have been recorded, before the method is chosen and before anyone is recruited (`pt:capability/research-privacy-safeguards`, output "The safeguards applied to the research"; same scenario, second Given; Product Ontology 5).
3. Before any session, and before a practitioner is recorded: the practitioner's written or electronic consent has been recorded in Research privacy safeguards, with a separate yes for recording and for an AI agent taking part (scenario "Practitioners are recruited here, after the safeguards and with consent recorded"; Product Ontology 5; P-60).
4. Before an AI-run session is held: a person from the team is present (scenario "An AI-run session always has a person present"; Product Ontology 6).

## Guarantees

1. Findings are recorded as evidence with provenance, and no finding is treated as a rule of the product (scenario "Interviews and observation answer a research question with findings held as evidence"; `pt:catalog/policy/evidence-becomes-knowledge-only-through-the-catalog`).
2. A difference between what practitioners say and what they do is recorded for investigation, and current software is not taken to define the process (scenario "A difference between what practitioners say and what they do is investigated"; guide 4, *Established*).
3. Interpretations go forward as evidence only until stewards and practitioners validate them (scenario "Interpretations are not approved knowledge until stewards and practitioners validate them"; guide 4, *Established*).
4. A person leads the research relationship; AI helps run, transcribe and analyse sessions and never leads them alone (scenario "A person leads the research relationship"; graph mode reason).
5. Findings passed on carry no practitioner's personal details, and the research records stay in Knowledge acquisition & practitioner research (scenario "Findings leave the research without practitioners' personal details"; `tech:catalog/policy/practitioner-research-safeguards-consent-minimal-data-access-retention`, point 5, *Proposed* safeguard).
6. Findings are attributed to a pseudonymous research record in the RAG; the practitioner's name stays in the restricted research store (scenario "Findings are attributed to a pseudonymous research record"; Product Ontology 4).
7. Recruitment, and any incentive, is part of this capability and comes after the safeguards are recorded (scenario "Practitioners are recruited here, after the safeguards and with consent recorded"; Product Ontology 5).
8. No AI-run session is held without a person from the team present (scenario "An AI-run session always has a person present"; Product Ontology 6).
9. Only a piloted method version is used; a round finishes on the version it chose unless the safeguards change, and the team is told of a new version either way (scenarios "Only a piloted method version is used", "A round finishes on the method version it chose" and "A change of safeguards moves the round to a new version"; Product Ontology 6).
10. In a pilot of a Technical Team research method that the team hosts, the team recruits its practitioners here, after the safeguards and consent are recorded in Research privacy safeguards; Practitioner research methods recruits nobody. Once a practitioner's withdrawal is recorded in Research privacy safeguards, no further session is recorded with them (scenario "Nothing more is recorded from a practitioner who has withdrawn"; open register 2, tech2-049). A pilot with too few practitioners, or one weakened by a withdrawal, is recorded as "pilot incomplete" by `tech:capability/research-method-piloting`, not here.
11. No session is held until the practitioner has given written or electronic consent, recorded in Research privacy safeguards, saying what the research is for, what is recorded, who may see it, how long it is kept and that consent can be withdrawn. Recording, and an AI agent taking part, each need a separate yes; without it, that part does not happen (scenario "A session needs written consent, with a separate yes for recording and for an AI agent"; third open register, P-60, pt3-065, 10 December 2026, `status: draft`).
12. No incentive is offered by default. Where the team offers one, it is a small fixed thank-you, the same for everyone in the round (scenario "An incentive is a small fixed thank-you, the same for all"; P-60, `status: draft`). P-60 gives no amount.

## Error behaviour

Codes marked *new* are reported in the run's notes for the team's `errors.md`; the others exist there or are passed on.

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| Research is to start and no research question has been framed | `pt.not-ready.practitioner-research-question-not-framed` (*new*) | Nothing is held (precondition 1) | Frame the question with the Domain modeler |
| Practitioners are to be recruited or recorded and the safeguards applied to the research are not recorded | `pt.not-ready.research-safeguards-not-applied` (*new*) | Nobody is recruited or recorded (precondition 2) | Record the safeguards in Research privacy safeguards |
| A session is to be held, or a practitioner recorded or joined by an AI agent, and the written consent, or the separate yes for recording or for the AI agent, has not been recorded | `pt.not-ready.practitioner-consent-not-recorded` (meaning to be widened) | No session is held, or that part does not happen (precondition 3; guarantee 11) | Record the consent in Research privacy safeguards |
| An incentive is to be offered that is not a small fixed thank-you, the same for everyone in the round | `pt.not-permitted.practitioner-incentive-outside-rule` (*new*, to be added) | No such incentive is offered (guarantee 12) | Offer none, or the same small fixed thank-you to all |
| An AI-run session is to be held with no person from the team present | `pt.not-permitted.ai-session-without-person` | The session is not held (guarantee 8) | Have a person join the session |
| A method version that has not been piloted is to be used | `pt.not-ready.research-method-version-not-piloted` | It is not used (guarantee 9) | Use a piloted version |
| A session is to be recorded with a practitioner whose withdrawal has been recorded | `pt.not-permitted.practitioner-withdrawn` (*new*) | Nothing more is recorded from the practitioner (guarantee 10) | Stop; records already made are handled under Business Support's privacy policy |
| *Proposed.* Too few practitioners take part in a round that is not a pilot | `pt.undecided.practitioner-participation-shortfall-or-withdrawal` (id kept; now covers only the shortfall outside a pilot, open register 2, tech2-049) | What has been gathered stays a research record; nothing more is assumed | Stop and raise the open question (open question 4) |
| A finding or interpretation is to be used as a rule of the product | `pt.not-permitted.research-finding-is-not-a-rule` (*new*) | Nothing is treated as a rule (guarantees 1 and 3) | Take it to the catalog through Evidence handoff and Meaning approval |
| Findings are to be passed on with a practitioner's personal details | `pt.not-permitted.practitioner-details-in-findings` (*new*) | The details stay in the research records (guarantee 5) | Remove them and pass the findings on |
| *Proposed.* Research records asked for are not held | `pt.not-found.research-records-not-found` | Nothing is returned | Check which records are meant |
| *Proposed.* A requirement depends on a US state or Canadian province that is not recorded | `bss.undecided.privacy-jurisdictions-in-scope` (passed on) | Nothing is assumed about the jurisdiction | Stop and raise the open question (open question 3) |

## Rules enforced

- `pt:catalog/policy/evidence-becomes-knowledge-only-through-the-catalog`: guarantees 1 and 3 and the error `pt.not-permitted.research-finding-is-not-a-rule`.
- `tech:catalog/policy/practitioner-research-safeguards-consent-minimal-data-access-retention` (draft; the safeguards are *Proposed*): guarantee 5; points 1 and 4 shown only as open questions 1 and 5.
- The Board's policy answer P-60 (third open register, 10 December 2026; draft): guarantees 11 and 12. The separate yes for recording and what the consent must say rest on `pt:rag/research-note-research-participants-consent-and-payments`, findings 2 and 4. Still needing evidence: the written-or-electronic form, the separate yes for an AI agent (no source found, finding 8) and the incentive rule.
- `bss:catalog/policy/privacy-requirements-published-once-for-every-team` and `bss:catalog/policy/retention-schedule-and-legal-holds-reach-everything`: carried through precondition 2 (Research privacy safeguards applies them).

## Related capabilities

Edges within `pt:journey/existing-product-ontology-build` only. All three are typed edges in the Product Team graph.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| `pt:capability/practitioner-interviews-and-observation` | requires | `pt:capability/research-privacy-safeguards` | Precondition 2: the safeguards applied to the research are its output (`pt:catalog/contract/research-privacy-safeguards`, Outputs) |
| `pt:capability/practitioner-interviews-and-observation` | precedes | `pt:capability/evidence-handoff` | Findings are handed on as evidence after the sessions (order of stages 5 and 6 in `pt:journey/practitioner-research-round`; both at stage 14 here). Order only: Evidence handoff has other sources |
| `pt:capability/practitioner-interviews-and-observation` | parallel_with | `pt:capability/rag-source-curation` | Both at stage 14 with no order given |

## Links

- Capability entry: [`../capabilities/practitioner-interviews-and-observation.md`](../capabilities/practitioner-interviews-and-observation.md)
- Specification: [`../specifications/practitioner-interviews-and-observation.feature`](../specifications/practitioner-interviews-and-observation.feature)
- Rules: [`../policies/evidence-becomes-knowledge-only-through-the-catalog.md`](../policies/evidence-becomes-knowledge-only-through-the-catalog.md); [`practitioner-research-safeguards-consent-minimal-data-access-retention`](../../../technical/knowledge-catalog/policies/practitioner-research-safeguards-consent-minimal-data-access-retention.md)
- Decisions: Product Team domain map, Decisions from review, "How far do legal holds and the retention schedule reach?" (through Research privacy safeguards); steward survey, Product Ontology 4, 5 and 6 (`ontologies/product-team/domain-models/decisions-steward-survey.md`).
- Cross-domain contracts it relies on: none directly. Privacy requirements arrive through Research privacy safeguards ([`privacy-data-protection-to-knowledge-acquisition-practitioner-research-privacy-requirements`](../../../business-support/knowledge-catalog/contracts/privacy-data-protection-to-knowledge-acquisition-practitioner-research-privacy-requirements.md)). The Technical Team's rows are carried by `tech:catalog/contract/practitioner-research-methods-to-knowledge-acquisition-practitioner-research-practitioner-research-methods` and `tech:catalog/contract/domain-agent-methods-to-knowledge-acquisition-practitioner-research-domain-agent-methods`. The external party, domain practitioners, is met through an anti-corruption layer no document describes.

## Open questions

1. Where consent is recorded is decided (Research privacy safeguards; precondition 3; Product Ontology 5). *Decided* (third open register, P-60, 10 December 2026, recommended option accepted by The Board): written or electronic, with a separate yes for recording and for an AI agent (guarantee 11). `pt.undecided.practitioner-consent-recording` retires with no replacement. The US federal rule on recording a conversation is now checked: one party's consent is enough, and the separate yes meets the stricter states too (`pt:rag/research-note-research-participants-consent-and-payments`, finding 2). P-60 still needs evidence for state rules (which states apply is not known, evidence item E-01 parked), Canadian federal privacy law (carried only, finding 5) and provincial privacy law, and the separate yes for an AI agent (finding 8).
2. Recruitment and any incentive sit here (Product Ontology 5; guarantee 7). *Decided* (P-60, 10 December 2026): none by default; where offered, a small fixed thank-you, the same for all (guarantee 12). `pt.undecided.practitioner-recruitment` retires; a breach raises `pt.not-permitted.practitioner-incentive-outside-rule` (to be added). No amount is set, and no tax point is stated: the IRS page read does not confirm a reporting threshold, and which form fits a participant's payment is not checked (`pt:rag/research-note-research-participants-consent-and-payments`, finding 6).
3. Which US states' (and whether Canadian federal or provincial) law applies to interviewing, observing and recording practitioners; the RAG holds no source.
4. *Partly decided 10 December 2026 (open register 2, tech2-049):* a withdrawal is recorded in Research privacy safeguards and nothing more is recorded (guarantee 10); in a hosted pilot, a shortfall or withdrawal is "pilot incomplete" in the Technical Team's Research method piloting. Still open: a shortfall in a round that is not a pilot, what happens to records already made (Business Support's privacy policy, policy content), and a practitioner who asks about their data.
5. *Decided* (Product Ontology 4): a pseudonymous research record (guarantee 6).
6. Settled (Knowledge Engineering 1): the Technical Team's safeguards are offered for adoption and bind the team only where Standards approves them or where they carry Business Support's privacy policy (`pt:catalog/contract/research-privacy-safeguards`, guarantee 9).
7. What the anti-corruption layer with domain practitioners translates (context map rule; nothing describes it).
