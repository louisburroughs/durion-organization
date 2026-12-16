---
id: tech:catalog/contract/practitioner-observation-method
status: accepted
steward: tech:role/practitioner-research-methodologist
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: tech:capability/practitioner-observation-method
graph_nodes: [tech:capability/practitioner-observation-method]
sources:
  - tech:catalog/capability/practitioner-observation-method
  - tech:catalog/specification/practitioner-observation-method
  - tech:catalog/policy/practitioner-research-safeguards-consent-minimal-data-access-retention
  - tech:catalog/policy/product-teams-stay-accountable-for-their-ontologies
  - pt:catalog/policy/evidence-becomes-knowledge-only-through-the-catalog
  - tech:catalog/contract/practitioner-research-safeguards
  - tech:catalog/contract/practitioner-research-methods-to-knowledge-acquisition-practitioner-research-practitioner-research-methods
  - tech:catalog/contract/practitioner-research-methods-to-domain-agent-methods-interview-observation-agents
  - pt:catalog/contract/practitioner-interviews-and-observation
  - ontologies/technical/domain-models/domain-map.md
  - ontologies/technical/domain-models/context-map.md
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/product-team/domain-models/journey-map.md
  - ontologies/technical/domain-models/journey-map.md
  - guidelines/product-ontology/04-practitioner-research.md
---

# Practitioner observation method: capability contract

Promises Product Teams, and Domain agent methods, an approved method for observing domain practitioners at work and turning observations into evidence for the domain model, carrying the practitioner research safeguards and offered for teams to adopt by choice; and promises that the method observes nobody, approves or stops no team's research, holds no research records and makes no finding a rule. The grouping of inputs and outputs, and the name "observation method revision", are *Proposed*.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| A need for a new or revised method | What the current observation method does not cover, or a change in the safeguards it must match | Practitioner research methodologist (`tech:role/practitioner-research-methodologist`); `tech:journey/practitioner-research-method-release`, trigger; `tech:journey/practitioner-safeguard-update`, stage 3 | no | for a revision |
| The practitioner research safeguards | What observation must follow, as set | Practitioner research methods, same subdomain (`tech:catalog/contract/practitioner-research-safeguards`, guarantee 1) | no | always, for a version to be offered |
| The fit of observation evidence into the domain-model lifecycle | How evidence from observation is to reach the modeling lifecycle | Ontology methodologist (`tech:role/ontology-methodologist`), contributing role in the graph; Ontology engineering methods, same domain (row "practitioner evidence") | no | for a revision |
| The agent side of the method | What the method must say for observation agents built on it | Agent methods engineer (`tech:role/agent-methods-engineer`), contributing role in the graph | no | when agents take part |
| An observation method revision | The drafted change to the method, with what it changes and why | An AI agent, drafting in a session a person is driving (graph mode reason) | no | for a revision |
| The methodologist's approval or decline | Whether the revision stands | Practitioner research methodologist | no | for a revision |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The approved observation method | How practitioners are observed at work and how observations become evidence, with its version and the safeguards it carries | Knowledge acquisition & practitioner research, Product Team (cross-domain contract, row "practitioner research methods"); Practitioner researcher (`pt:role/practitioner-researcher`) | no |
| The observation method for agents | The approved method, as Domain agent methods builds observation agents on it | Domain agent methods (cross-domain contract, row "interview & observation agents") | no |
| What the method says about evidence | How observations become evidence for the domain model | Ontology engineering methods, same domain (row "practitioner evidence") | no |
| That a revision does not stand | The methodologist's decline | Practitioner research methodologist | no |

## Preconditions

1. For a revision to be drafted: a need for a new or revised method is named (`tech:journey/practitioner-research-method-release`, trigger and stage 1; `tech:journey/practitioner-safeguard-update`, stage 3).
2. For a revision to stand: a person holding the Practitioner research methodologist role has approved it (scenario "A version drafted with AI help is not the method until the methodologist approves it"; graph mode reason).
3. For a version to be offered: the practitioner research safeguards it carries have been set (scenario "An approved observation method is there ...", second Given; `tech:catalog/contract/practitioner-research-safeguards`, precondition 2 and guarantee 1). *Proposed* reading of the method-release journey (safeguards at stage 2, offer at stage 5).
4. For the method to be read: a version has been approved (guarantee 1).

## Guarantees

1. Only an approved version, with the safeguards it carries, is available to Product Teams and to Domain agent methods; a team's Practitioner researcher can choose it when choosing a research method (scenario "An approved observation method is there for a team choosing how to answer its research question").
2. A version drafted with AI help is never offered as the method; the version approved before stands (scenario "A version drafted with AI help is not the method until the methodologist approves it").
3. The method has observed work compared with what practitioners say, differences recorded for investigation, current software not taken to define the future process, and observation taken past screens and clicks to the goal, decisions, inputs, outcomes, exceptions and constraints (scenario "The method has observed work compared with what practitioners say"; guide 4, *Established*).
4. Under the method, findings are recorded as evidence with provenance and are no rule until stewards and practitioners have validated the interpretation and the catalog has approved it; the method asks that no practitioner's personal details go into the knowledge catalog or the knowledge graph (scenario "Observations become evidence, not rules ..."; `pt:catalog/policy/evidence-becomes-knowledge-only-through-the-catalog`; guide 4, *Established*; `tech:catalog/policy/practitioner-research-safeguards-consent-minimal-data-access-retention`, point 5); evidence is attributed to a pseudonymous research record, and practitioners' names stay in the team's restricted research store (policy, point 10).
5. The Technical Team observes no team's practitioners, approves or stops nothing of a team's research and holds no research records; using the method is the team's choice (scenario "The method runs no team's research and holds no research records"; `tech:catalog/policy/product-teams-stay-accountable-for-their-ontologies`, points 1 to 3; guide 4, last paragraph).
6. The method holds no personal data (entry, Personal data).
7. A new observation method is offered only after it has been piloted against success criteria written before the pilot starts (entry, Exceptions; Knowledge Engineering 8).

Not promised, because nothing recorded supports it: in what form consent to be observed is recorded (policy, open question 1); the team doing the research records it (policy, point 9); that teams are told of a new version (open question 4); that the method meets any law (open question 5); any time to approve a revision.

## Error behaviour

Codes marked (existing) are in a team's `contracts/errors.md`; the others are new and are reported in the run notes.

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| The method is asked for and no version has been approved | `tech.not-ready.observation-method-not-approved` | Nothing is offered as the method; no draft is given in its place (guarantees 1 and 2) | Waits for, or asks the Practitioner research methodologist for, an approved version |
| A version is to be offered and the safeguards it carries have not been set | `tech.not-ready.research-safeguards-not-set` (existing) | Nothing is offered (precondition 3) | Has the safeguards set in Practitioner research safeguards |
| *Proposed.* A revision to approve, decline or read is not found | `tech.not-found.observation-method-revision-not-found` | Nothing changes | Names the revision, or has one drafted |
| The Practitioner research methodologist declines a revision | `tech.declined.observation-method-revision-not-accepted` | The revision does not stand; the version approved before stays the method | Redrafts or drops the revision |
| The method is asked to observe a team's practitioners, approve or stop a team's research, hold or dispose of research records, choose the research method for a team, or make a finding a rule | `tech.declined.outside-practitioner-observation-method` | Nothing of it is done (guarantees 4 and 5) | The Product Team runs and chooses its research and holds its records; meaning goes through the team's catalog |
| *Proposed.* The method is to say how consent to be observed is obtained or recorded | `tech.undecided.consent-recording-not-defined` (existing) | The method asks for consent and says no more | Stops and raises the open question (entry, open question 1) |
| *Proposed.* The method depends on a US state or Canadian province that is not recorded | `bss.undecided.privacy-jurisdictions-in-scope` (existing, Business Support) | No jurisdiction is chosen | Stops and raises the open question (entry, open question 5) |
| *Proposed.* Product Teams are to be told of a new version of a research method | `tech.undecided.research-method-change-notice-not-defined` | The approved version can be read; no notice is sent on an assumption | Stops and raises the open question (entry, open question 4) |

## Rules enforced

- `tech:catalog/policy/practitioner-research-safeguards-consent-minimal-data-access-retention` (points 1 to 5): precondition 3 and guarantee 4; point 1 shown only as `tech.undecided.consent-recording-not-defined`.
- `tech:catalog/policy/product-teams-stay-accountable-for-their-ontologies` (points 1 to 3): guarantee 5 and `tech.declined.outside-practitioner-observation-method`.
- `pt:catalog/policy/evidence-becomes-knowledge-only-through-the-catalog`: guarantee 4.
- Guide 4, "Probe past the screen" and "From evidence to approved knowledge" (*Established*; no catalog entry): guarantees 3 and 4.
- Context-map design rules ("never routine approval gates"; no catalog entry): guarantee 5.

## Related capabilities

Edges to other capabilities of `pt:journey/practitioner-research-round` only. Report only; proposed.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| `pt:capability/strategic-domain-modeling` | precedes | `tech:capability/practitioner-observation-method` | Journey order: the research question is framed (stage 1) before the method is chosen (stage 2). Not `requires`: the method stands without a research question |
| `tech:capability/practitioner-observation-method` | parallel_with | `tech:capability/agent-conducted-practitioner-interviews` | Both at stage 2, "Choice of research method", with no order given |
| `tech:capability/practitioner-observation-method` | requires | `tech:capability/practitioner-research-safeguards` | Precondition 3: a version is offered only with safeguards that Practitioner research safeguards has set (its guarantee 1). In this journey the team applies the safeguards at stage 3; the Technical safeguards are set before that |
| `tech:capability/practitioner-observation-method` | precedes | `pt:capability/practitioner-interviews-and-observation` | Journey order (stage 2, then stage 5). Not `requires`: the Product Team's contract takes the methods "Adopted by demonstrated value; not a condition" |

## Links

- Capability entry: [`../capabilities/practitioner-observation-method.md`](../capabilities/practitioner-observation-method.md)
- Specification: [`../specifications/practitioner-observation-method.feature`](../specifications/practitioner-observation-method.feature)
- Rules: [`practitioner-research-safeguards-consent-minimal-data-access-retention`](../policies/practitioner-research-safeguards-consent-minimal-data-access-retention.md); [`product-teams-stay-accountable-for-their-ontologies`](../policies/product-teams-stay-accountable-for-their-ontologies.md); [`evidence-becomes-knowledge-only-through-the-catalog`](../../../product-team/knowledge-catalog/policies/evidence-becomes-knowledge-only-through-the-catalog.md)
- Decisions: Technical domain map, Knowledge Engineering (Practitioner research methods); guide 4, last paragraph. No "Decisions from review" row bears on this capability.
- Cross-domain contracts it relies on: [`practitioner-research-methods-to-knowledge-acquisition-practitioner-research-practitioner-research-methods`](practitioner-research-methods-to-knowledge-acquisition-practitioner-research-practitioner-research-methods.md) (draft; its "interview and observation methods" row is still marked open there); [`practitioner-research-methods-to-domain-agent-methods-interview-observation-agents`](practitioner-research-methods-to-domain-agent-methods-interview-observation-agents.md) (draft; written the same day with the AI-assisted interview method and extended in this run to cover the observation method).

## Open questions

1. How consent to be observed is obtained and recorded (entry, open question 1).
2. Settled (policy point 10; Product Ontology 4).
3. Settled 7 December 2026 (Knowledge Engineering 8): a new observation method is piloted before it is offered, against success criteria written before the pilot starts (guarantee 7).
4. How teams learn of a new version (entry, open question 4).
5. Which jurisdictions' law applies (entry, open question 5); no source in the RAG.
6. The safeguards are an accepted catalog policy; guideline rule 13 is still *Proposed* in Standards.
