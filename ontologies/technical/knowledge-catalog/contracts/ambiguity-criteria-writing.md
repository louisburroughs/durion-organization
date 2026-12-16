---
id: tech:catalog/contract/ambiguity-criteria-writing
status: accepted
steward: tech:role/ontology-methodologist
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: tech:capability/ambiguity-criteria-writing
graph_nodes: [tech:capability/ambiguity-criteria-writing]
sources:
  - tech:catalog/capability/ambiguity-criteria-writing
  - tech:catalog/specification/ambiguity-criteria-writing
  - tech:catalog/capability/ambiguity-detection
  - tech:catalog/contract/ambiguity-detection
  - tech:catalog/policy/product-teams-stay-accountable-for-their-ontologies
  - pt:catalog/policy/domain-agents-propose-stewards-decide
  - ontologies/technical/domain-models/domain-map.md
  - ontologies/technical/domain-models/context-map.md
  - ontologies/technical/domain-models/decisions-steward-survey.md (AI & Agent Engineering 10)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (tech-040)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (tech-041)
---

# Ambiguity criteria writing: capability contract

Proposal (9 December 2026, `FINAL-SET.md` tech-040). Promises Domain agent methods that the criteria it uses to recognize an ambiguous or conflicting term or rule are written from the ontology engineering methods and approved by the Ontology methodologist before the ambiguity-detection method is tested against them; and promises that the criteria decide no meaning, bind no team and run nothing. The grouping of inputs and outputs is *Proposed*; the mode is a Proposal; the roles were accepted in approval round 4a.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The ontology engineering methods | The lifecycle and modeling methods the criteria are drawn from | Ontology engineering methods (Ontology methodologist) | no | always |
| A drafted version of the criteria | Kinds of ambiguity or conflict in terms and rules, each with how to recognize it | An AI agent, drafting for the Ontology methodologist | no | always |
| The Ontology methodologist's approval or decline | Whether the criteria stand | Ontology methodologist | no | always |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The approved ambiguity criteria | The kinds of ambiguity and how each is recognized | Domain agent methods (`tech:capability/ambiguity-detection`), over the row "Ontology engineering methods | Domain agent methods | knowledge-engineering method" | no |
| A drafted version | Criteria drafted by AI, awaiting approval | Ontology methodologist; held in Ontology engineering methods | no |

## Preconditions

1. For criteria to stand: the Ontology methodologist has approved them (scenario "Approved criteria are available to the ambiguity-detection method").
2. For an approval or decline: a drafted version exists.
3. For criteria to be read: an approved version exists (guarantee 1).

## Guarantees

1. Only criteria the Ontology methodologist has approved are available to Domain agent methods; *Proposed:* a drafted or declined version goes nowhere and any earlier approved criteria stand.
2. The criteria decide no meaning: an ambiguity is raised as an open question and stewards resolve it (`pt:catalog/policy/domain-agents-propose-stewards-decide`).
3. No version of `tech:capability/ambiguity-detection` is approved until approved criteria exist (decided 9 December 2026, `FINAL-SET.md` tech-040; AI & Agent Engineering 10).
4. The criteria are used only for the missed-ambiguity test of `ambiguity-detection`; no test is made from them for other domain agent methods (`FINAL-SET.md` tech-041).
5. The criteria change nothing in a team's ontology and bind no team; only a standard approved in Standards binds.
6. The criteria hold no personal data.

Not promised, because nothing recorded supports it: which kinds of ambiguity beyond the six set by P-84 (third open register); how long writing takes.

## Error behaviour

All codes are new and listed in the notes file `apply/tech-knowledge-engineering.md` under Error codes needed.

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| *Proposed:* Criteria are used, or a method version is approved on them, before the Ontology methodologist has approved them | `tech.not-ready.ambiguity-criteria-not-approved` | Nothing uses the criteria (guarantees 1 and 3) | Takes the draft to the Ontology methodologist |
| *Proposed.* Criteria to approve, decline or read are not found | `tech.not-found.ambiguity-criteria-not-found` | Nothing changes | Names the criteria |
| *Proposed.* The Ontology methodologist declines a drafted version | `tech.declined.ambiguity-criteria-draft-not-accepted` | The draft goes nowhere; earlier approved criteria stand (guarantee 1) | Redrafts, or drops it |
| The criteria are asked to resolve an ambiguity, change a team's ontology, or serve as the test of another method | `tech.declined.outside-ambiguity-criteria-writing` | Nothing of that is done (guarantees 2, 4 and 5) | Takes the ambiguity to the team's steward; uses the existing pilot or sandbox trial for another method |

## Rules enforced

- `pt:catalog/policy/domain-agents-propose-stewards-decide`: guarantee 2.
- `tech:catalog/policy/product-teams-stay-accountable-for-their-ontologies` (points 1 to 3): guarantee 5.

## Related capabilities

Report only; proposed. See the graph changes in the notes of 9 December 2026.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| `tech:capability/ambiguity-detection` | requires | `tech:capability/ambiguity-criteria-writing` | The detection method is tested against these criteria and cannot be approved without them (guarantee 3; `FINAL-SET.md` tech-040) |

## Links

- Capability entry: [`../capabilities/ambiguity-criteria-writing.md`](../capabilities/ambiguity-criteria-writing.md)
- Specification: [`../specifications/ambiguity-criteria-writing.feature`](../specifications/ambiguity-criteria-writing.feature)
- Rules: [`product-teams-stay-accountable-for-their-ontologies`](../policies/product-teams-stay-accountable-for-their-ontologies.md)
- Decisions: `FINAL-SET.md` tech-040 and tech-041.
- Cross-domain contracts it relies on: none; it uses the Technical-internal row to Domain agent methods.

## Open questions

1. Kinds of ambiguity beyond the six set by P-84, and whether "two maps that disagree" is one of them (entry, open question 1).
2. Re-checking of open questions after a revision (entry, open question 2).
3. Approver: the Ontology methodologist is accountable and approves (round 4a; decided scenario 1); whether the Agent methods engineer also approves is not recorded.
