---
id: pt:catalog/contract/practitioner-interviews-and-observation
status: draft
steward: TBD
version: 0.1.0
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
---

# Practitioner interviews and observation: capability contract

Promises the team, Catalog stewardship & change control and the practitioners who take part that interviews and observation start only on a framed research question and recorded safeguards, are led by a person, yield findings that are evidence and never rules, and pass on no practitioner's personal details. It sits in **Knowledge acquisition & practitioner research** (Product Team, Product Ontology). Written for `pt:journey/existing-product-ontology-build`, stage 14. It states no law. The grouping of inputs and outputs is *Proposed*.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The research question | What the model cannot yet answer, drawn from an open modeling choice or an unsupported rule | Domain modeler (`pt:role/domain-modeler`), Domain modeling & context mapping | no | always |
| The safeguards applied to the research | Which published privacy requirements the research applies and how the team meets them | Research privacy safeguards (`pt:capability/research-privacy-safeguards`, output of the same name) | no | always, before practitioners are recruited or recorded |
| The research methods and interview-agent tooling | How to interview and observe practitioners, and the tooling for agent-led interviews | Practitioner research methods and Domain agent methods (Technical Team), rows "practitioner research methods" and "domain agent methods". Adopted by demonstrated value; not a condition | no | when the team adopts them |
| The practitioners' accounts and observed work | What practitioners say about their work and what they are observed doing | External party: domain practitioners (context map, "interviews, observation", two-way), through an anti-corruption layer | yes | always |
| The practitioner's consent | That a practitioner agreed to take part and to be recorded | Open: how it is obtained and recorded is not defined (open question 1) | yes | open |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The research records | Recordings, transcripts and notes of the sessions, and who took part | Held in Knowledge acquisition & practitioner research, under Research privacy safeguards | yes |
| The findings | The goal, value, decisions, inputs, outcomes, exceptions and constraints behind the work, with their provenance and with no practitioner's personal details | Practitioner researcher; Catalog stewardship & change control as evidence (row "evidence", inside one domain), through Evidence handoff (`pt:capability/evidence-handoff`) | no |
| Differences to investigate | Where what practitioners say differs from what they are observed doing | Practitioner researcher; Domain modeler | no |
| Candidate interpretations | Candidate concepts, rules, capabilities and exceptions drawn from the findings, not yet validated | Domain modeler; Catalog stewardship & change control as evidence | no |

## Preconditions

1. A research question has been framed from an open modeling choice (`pt:journey/practitioner-research-round`, stage 1; scenario "Interviews and observation answer a research question with findings held as evidence", first Given).
2. The safeguards applied to the research have been recorded (`pt:capability/research-privacy-safeguards`, output "The safeguards applied to the research"; same scenario, second Given).

## Guarantees

1. Findings are recorded as evidence with provenance, and no finding is treated as a rule of the product (scenario "Interviews and observation answer a research question with findings held as evidence"; `pt:catalog/policy/evidence-becomes-knowledge-only-through-the-catalog`).
2. A difference between what practitioners say and what they do is recorded for investigation, and current software is not taken to define the process (scenario "A difference between what practitioners say and what they do is investigated"; guide 4, *Established*).
3. Interpretations go forward as evidence only until stewards and practitioners validate them (scenario "Interpretations are not approved knowledge until stewards and practitioners validate them"; guide 4, *Established*).
4. A person leads the research relationship; AI helps run, transcribe and analyse sessions and never leads them alone (scenario "A person leads the research relationship"; graph mode reason).
5. Findings passed on carry no practitioner's personal details, and the research records stay in Knowledge acquisition & practitioner research (scenario "Findings leave the research without practitioners' personal details"; `tech:catalog/policy/practitioner-research-safeguards-consent-minimal-data-access-retention`, point 5, *Proposed* safeguard).

## Error behaviour

Codes marked *new* are reported in the run's notes for the team's `errors.md`; the others exist there or are passed on.

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| Research is to start and no research question has been framed | `pt.not-ready.practitioner-research-question-not-framed` (*new*) | Nothing is held (precondition 1) | Frame the question with the Domain modeler |
| Practitioners are to be recruited or recorded and the safeguards applied to the research are not recorded | `pt.not-ready.research-safeguards-not-applied` (*new*) | Nobody is recruited or recorded (precondition 2) | Record the safeguards in Research privacy safeguards |
| A practitioner is to be interviewed, observed or recorded and how consent is obtained and recorded is not defined | `pt.undecided.practitioner-consent-recording` | Nothing is recorded on an assumed consent | Stop and raise the open question (open question 1) |
| Practitioners are to be found and recruited and no capability or rule covers it | `pt.undecided.practitioner-recruitment` (*new*) | Nobody is recruited on an assumed route | Stop and raise the open question (open question 2) |
| Too few practitioners take part, or one withdraws | `pt.undecided.practitioner-participation-shortfall-or-withdrawal` (*new*) | What has been gathered stays a research record; nothing more is assumed | Stop and raise the open question (open question 4) |
| A finding or interpretation is to be used as a rule of the product | `pt.not-permitted.research-finding-is-not-a-rule` (*new*) | Nothing is treated as a rule (guarantees 1 and 3) | Take it to the catalog through Evidence handoff and Meaning approval |
| Findings are to be passed on with a practitioner's personal details | `pt.not-permitted.practitioner-details-in-findings` (*new*) | The details stay in the research records (guarantee 5) | Remove them and pass the findings on |
| Research records asked for are not held | `pt.not-found.research-records-not-found` | Nothing is returned | Check which records are meant |
| A requirement depends on a US state or Canadian province that is not recorded | `bss.undecided.privacy-jurisdictions-in-scope` (passed on) | Nothing is assumed about the jurisdiction | Stop and raise the open question (open question 3) |
| The Technical Team's safeguards are to be applied as binding, and whether they bind is not recorded | `pt.undecided.technical-research-safeguards-binding` | The published privacy requirements still apply | Stop and raise the open question (open question 6) |

## Rules enforced

- `pt:catalog/policy/evidence-becomes-knowledge-only-through-the-catalog`: guarantees 1 and 3 and the error `pt.not-permitted.research-finding-is-not-a-rule`.
- `tech:catalog/policy/practitioner-research-safeguards-consent-minimal-data-access-retention` (draft; the safeguards are *Proposed*): guarantee 5; points 1 and 4 shown only as open questions 1 and 5.
- `bss:catalog/policy/privacy-requirements-published-once-for-every-team` and `bss:catalog/policy/retention-schedule-and-legal-holds-reach-everything`: carried through precondition 2 (Research privacy safeguards applies them).

## Related capabilities

Edges within `pt:journey/existing-product-ontology-build` only. Proposed; not in a graph.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| `pt:capability/practitioner-interviews-and-observation` | requires | `pt:capability/research-privacy-safeguards` | Precondition 2: the safeguards applied to the research are its output (`pt:catalog/contract/research-privacy-safeguards`, Outputs) |
| `pt:capability/practitioner-interviews-and-observation` | precedes | `pt:capability/evidence-handoff` | Findings are handed on as evidence after the sessions (order of stages 5 and 6 in `pt:journey/practitioner-research-round`; both at stage 14 here). Order only: Evidence handoff has other sources |
| `pt:capability/practitioner-interviews-and-observation` | parallel_with | `pt:capability/rag-source-curation` | Both at stage 14 with no order given |

## Links

- Capability entry: [`../capabilities/practitioner-interviews-and-observation.md`](../capabilities/practitioner-interviews-and-observation.md)
- Specification: [`../specifications/practitioner-interviews-and-observation.feature`](../specifications/practitioner-interviews-and-observation.feature)
- Rules: [`../policies/evidence-becomes-knowledge-only-through-the-catalog.md`](../policies/evidence-becomes-knowledge-only-through-the-catalog.md); [`practitioner-research-safeguards-consent-minimal-data-access-retention`](../../../technical/knowledge-catalog/policies/practitioner-research-safeguards-consent-minimal-data-access-retention.md)
- Decisions: Product Team domain map, Decisions from review, "How far do legal holds and the retention schedule reach?" (through Research privacy safeguards).
- Cross-domain contracts it relies on: none directly. Privacy requirements arrive through Research privacy safeguards ([`privacy-data-protection-to-knowledge-acquisition-practitioner-research-privacy-requirements`](../../../business-support/knowledge-catalog/contracts/privacy-data-protection-to-knowledge-acquisition-practitioner-research-privacy-requirements.md)). No cross-domain contract exists for the Technical Team's rows "practitioner research methods" and "domain agent methods"; they would be owned by the Technical Team. The external party, domain practitioners, is met through an anti-corruption layer no document describes.

## Open questions

1. How a practitioner's consent is obtained and recorded (journey gap; guide 4, *Proposed*). Would add a precondition before recording.
2. How practitioners are found and recruited, and any incentive (journey gap: no capability).
3. Which US states' (and whether Canadian federal or provincial) law applies to interviewing, observing and recording practitioners; the RAG holds no source.
4. What follows when too few practitioners take part, or one withdraws or asks about their data.
5. What "attributed evidence" names (guide 4, *Established*) when personal details stay out of the catalog (guide 4, *Proposed*).
6. Whether the Technical Team's safeguards bind the team.
7. What the anti-corruption layer with domain practitioners translates (context map rule; nothing describes it).
