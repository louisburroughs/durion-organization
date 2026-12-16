---
id: tech:catalog/contract/ai-assisted-interview-method
status: accepted
steward: tech:role/practitioner-research-methodologist
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: tech:capability/ai-assisted-interview-method
graph_nodes: [tech:capability/ai-assisted-interview-method]
sources:
  - tech:catalog/capability/ai-assisted-interview-method
  - tech:catalog/specification/ai-assisted-interview-method
  - tech:catalog/capability/practitioner-research-safeguards
  - tech:catalog/contract/practitioner-research-safeguards
  - tech:catalog/contract/practitioner-research-methods-to-knowledge-acquisition-practitioner-research-practitioner-research-methods
  - tech:catalog/contract/practitioner-research-methods-to-domain-agent-methods-interview-observation-agents
  - tech:catalog/policy/practitioner-research-safeguards-consent-minimal-data-access-retention
  - tech:catalog/policy/product-teams-stay-accountable-for-their-ontologies
  - pt:catalog/policy/evidence-becomes-knowledge-only-through-the-catalog
  - pt:catalog/capability/practitioner-interviews-and-observation
  - ontologies/technical/domain-models/domain-map.md
  - ontologies/technical/domain-models/context-map.md
  - ontologies/technical/domain-models/journey-map.md
  - guidelines/product-ontology/04-practitioner-research.md
  - mgmt:rag/organizational-operating-model
---

# AI-assisted interview method: capability contract

Promises every Product Team that runs practitioner research, and Domain agent methods, a method for structured, AI-assisted interviews of domain practitioners, set by a person holding the Practitioner research methodologist role, that directs interviews past screens to the business behind the work, treats findings as evidence, and carries the practitioner research safeguards; and promises that the method sets no safeguard of its own and approves, stops or runs no team's research and holds no research records. The grouping of inputs and outputs is *Proposed*.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The practitioner research safeguards | What interviews must follow on consent, data, access and retention | Practitioner research methods, same subdomain (`tech:catalog/contract/practitioner-research-safeguards`, guarantee 1) | no | for the method to be offered |
| The interview practice the guidelines record | Knowledge needs as the starting point; probing for goal, value, decisions, inputs, outcomes, exceptions and constraints; comparing what is said with what is done; findings as evidence | Product-ontology guidelines, guide 4 (*Established*) | no | always |
| The agent side of the method | What the method must say for interview agents built on it | Agent methods engineer (`tech:role/agent-methods-engineer`), contributing role in the graph; Domain agent methods (row "interview & observation agents") | no | when agents take part |
| *Proposed.* What a method pilot showed | How a drafted method worked with domain practitioners | Domain practitioners, through an anti-corruption layer ("method pilots", Technical context map, section 3). Piloting sits in *Research method piloting* (`tech:capability/research-method-piloting`; contract [`research-method-piloting.md`](research-method-piloting.md)), which holds the pilot result in Practitioner research methods | no (findings only) | open |
| The methodologist's setting | That a person holding the Practitioner research methodologist role has set the method | Practitioner research methodologist (`tech:role/practitioner-research-methodologist`) | no | for the method to stand |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The AI-assisted interview method | How structured, AI-assisted interviews of practitioners are run, with interview guides and the safeguards it carries | Knowledge acquisition & practitioner research, Product Team (existing cross-domain contract, row "practitioner research methods"); Domain agent methods (cross-domain contract, row "interview & observation agents") | no |
| *Proposed.* A drafted revision | An interview method or guide drafted or revised with AI help, not yet set | Practitioner research methodologist; held in Practitioner research methods | no |

## Preconditions

1. For the method to be offered: the practitioner research safeguards have been set ("A new Product Team sets up its practitioner research with the method the methodologist has set", Given; `tech:catalog/contract/practitioner-research-safeguards`, guarantee 1).
2. *Proposed.* For the method, or a revision, to stand or be offered: a person holding the Practitioner research methodologist role has set it ("An interview guide drafted with AI help is not the method until the methodologist sets it"; graph mode reason).
3. For the method to be read: it has been set (guarantee 1).

## Guarantees

1. The method the Practitioner research methodologist has set is available to Product Teams with the practitioner research methods, and to Domain agent methods, and states the practitioner research safeguards it carries ("A new Product Team sets up its practitioner research with the method the methodologist has set").
2. The method asks that interviews follow the knowledge needs found in the team's domain model, capabilities and specifications; that the interviewer probes for the goal, value, decisions, inputs, outcomes, exceptions and constraints behind each task; and that what practitioners say is compared with what they are observed to do ("The method directs interviews past screens to the business behind the work"; guide 4, *Established*).
3. The method treats findings as evidence recorded in the team's RAG, which becomes approved knowledge only after human stewards and practitioners validate the interpretations through the team's catalog ("Interview findings are evidence until the catalog accepts them"; guide 4, *Established*; `pt:catalog/policy/evidence-becomes-knowledge-only-through-the-catalog`).
4. *Proposed.* A method or guide drafted or revised with AI help is not offered as the method until the methodologist has set it; the method set before still stands ("An interview guide drafted with AI help is not the method until the methodologist sets it"). Rests on the graph's candidate mode.
5. The method sets no safeguard, privacy requirement, retention period or jurisdiction of its own; the Technical Team approves, stops or runs nothing of a team's research, obtains no consent and holds no research records ("The method runs no team's research and holds no research records"; guide 4; Technical context map, design principles 1 and 2; `tech:catalog/policy/product-teams-stay-accountable-for-their-ontologies`).
6. The method holds no personal data (entry, Personal data).

Not promised, because nothing recorded supports it: how or when consent is obtained in an interview (entry, open question 1); which jurisdictions' law the method meets (open question 2); what attributed evidence names (open question 3); that teams or Domain agent methods are told when the method changes (open questions 4 and 6).

## Error behaviour

Codes marked (existing) are in a team's `contracts/errors.md`; the others are new and are reported in the run notes.

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| *Proposed.* The method is to be offered and no practitioner research safeguards have been set | `tech.not-found.research-safeguards-not-found` (existing) | Nothing is offered as the method (precondition 1) | Waits for the safeguards from Practitioner research safeguards |
| *Proposed.* A drafted method or guide is to be offered or read as the method and the methodologist has not set it | `tech.not-ready.interview-method-not-set` | Nothing is offered; the method set before stands (guarantee 4) | Puts the draft to the Practitioner research methodologist |
| *Proposed.* The method is asked for and none has been set | `tech.not-found.interview-method-not-found` | Nothing is given as the method; no draft is given in its place | Waits for, or asks for, the method |
| The method is asked to set a safeguard, privacy requirement or retention period, to approve, stop or run a team's interviews, to obtain consent, or to hold research records | `tech.declined.outside-ai-assisted-interview-method` | Nothing of it is done (guarantee 5) | Practitioner research safeguards for safeguards; Business Support for requirements and periods; the Product Team runs its research and holds its records |
| *Proposed.* The method is to say how or when consent is obtained or recorded in an interview | `tech.undecided.consent-recording-not-defined` (existing) | The method carries the safeguard's request for consent and says no more | Stops and raises the open question (entry, open question 1) |
| *Proposed.* The method depends on a US state or Canadian province that is not recorded | `bss.undecided.privacy-jurisdictions-in-scope` (existing, Business Support) | No jurisdiction is chosen (guarantee 5) | Stops and raises the open question (entry, open question 2) |
| *Proposed.* Product Teams or Domain agent methods are to be told that the method changed | `tech.undecided.interview-method-change-notice-not-defined` | The set method is available to read; no notice is sent on an assumption | Stops and raises the open question (entry, open questions 4 and 6) |

## Rules enforced

- `tech:catalog/policy/practitioner-research-safeguards-consent-minimal-data-access-retention`: precondition 1 and guarantees 1 and 5 (carried, not set here).
- `tech:catalog/policy/product-teams-stay-accountable-for-their-ontologies`: guarantee 5.
- `pt:catalog/policy/evidence-becomes-knowledge-only-through-the-catalog`: guarantee 3.
- Context-map design rules ("never routine approval gates"; no catalog entry): guarantee 5.

## Related capabilities

Edges to other capabilities of `tech:journey/new-product-ontology-start` only. Report only; proposed.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| `tech:capability/ai-assisted-interview-method` | requires | `tech:capability/practitioner-research-safeguards` | Precondition 1 holds only because Practitioner research safeguards has set the safeguards (its guarantee 1); the method carries them and sets none (guarantee 5). Both at stage 5 |
| `tech:capability/ai-assisted-interview-method` | precedes | `pt:capability/practitioner-interviews-and-observation` | The team's interviews are run with the method (graph relation "interviews run with the method"; guide 4). Not `requires`: on an open host service a team may run research without taking the method up. Both at stage 5 |

## Links

- Capability entry: [`../capabilities/ai-assisted-interview-method.md`](../capabilities/ai-assisted-interview-method.md)
- Specification: [`../specifications/ai-assisted-interview-method.feature`](../specifications/ai-assisted-interview-method.feature)
- Rules: [`practitioner-research-safeguards-consent-minimal-data-access-retention`](../policies/practitioner-research-safeguards-consent-minimal-data-access-retention.md); [`product-teams-stay-accountable-for-their-ontologies`](../policies/product-teams-stay-accountable-for-their-ontologies.md); [`evidence-becomes-knowledge-only-through-the-catalog`](../../../product-team/knowledge-catalog/policies/evidence-becomes-knowledge-only-through-the-catalog.md)
- Decisions: Technical domain map, Knowledge Engineering (Practitioner research methods); guide 4, last paragraph.
- Cross-domain contracts it relies on: [`practitioner-research-methods-to-knowledge-acquisition-practitioner-research-practitioner-research-methods`](practitioner-research-methods-to-knowledge-acquisition-practitioner-research-practitioner-research-methods.md) (existing; its "interview and observation methods" row is marked open until this contract existed); [`practitioner-research-methods-to-domain-agent-methods-interview-observation-agents`](practitioner-research-methods-to-domain-agent-methods-interview-observation-agents.md) (draft, written in this run).

## Open questions

1. How and when consent is obtained and recorded in an interview (entry, open question 1).
2. Which jurisdictions' law applies (entry, open question 2); no source in the RAG.
3. What attributed evidence names (entry, open question 3).
4. How teams and Domain agent methods learn of a changed method (entry, open questions 4 and 6).
5. What a method pilot feeds back, and through which capability (fourth input): *Research method piloting* has a contract ([`research-method-piloting.md`](research-method-piloting.md)); how its result reaches this method is still open (its open question 5).
6. Guarantee 4 rests on the candidate mode and a @proposed scenario; guarantees 2, 3 and 5 rest on the accepted entry, specification and policies.
