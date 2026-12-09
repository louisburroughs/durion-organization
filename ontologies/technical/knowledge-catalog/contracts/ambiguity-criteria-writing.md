---
id: tech:catalog/contract/ambiguity-criteria-writing
status: draft
steward: TBD
version: 0.1.0
supersedes:
contract_kind: capability
capability: tech:capability/ambiguity-criteria-writing
graph_nodes: [tech:capability/ambiguity-criteria-writing]
sources:
  - tech:catalog/capability/ambiguity-criteria-writing
  - tech:catalog/specification/ambiguity-criteria-writing
  - tech:catalog/contract/ambiguity-detection
  - pt:catalog/policy/domain-agents-propose-stewards-decide
  - ontologies/technical/domain-models/domain-map.md
  - ontologies/technical/domain-models/context-map.md
  - ontologies/technical/domain-models/journey-map.md
  - ontologies/technical/knowledge-graph/graph.yaml
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (tech-040)
---

# Ambiguity criteria writing: capability contract

Promises Domain agent methods that the criteria it reads for ambiguous or conflicting terms and rules were written in Ontology engineering methods and approved by the Ontology methodologist, and promises that a draft is never used, that the criteria decide no meaning and that nothing is run for any team. The names "drafted ambiguity criteria" and "approved ambiguity criteria" are *Proposed*, as are the role and the mode.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The knowledge-engineering method | The lifecycle and the domain modeling and context mapping method the criteria follow | Ontology engineering methods | no | always |
| Ambiguities already found | Examples from the open questions domain agents have raised | Domain agent methods (existing "knowledge-engineering method" row, two-way use) | no | conditional |
| The approval or the decline | The Ontology methodologist's finding | Ontology methodologist (`tech:role/ontology-methodologist`) | no | always |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| Drafted ambiguity criteria, awaiting approval | What makes a term or rule ambiguous or conflicting, drafted with AI | Ontology methodologist | no |
| The approved ambiguity criteria | The criteria Domain agent methods designs the detection method against | Domain agent methods (Technical), on the "knowledge-engineering method" row | no |
| That no criteria stand | A declined draft | Ontology methodologist | no |

## Preconditions

1. To draft: the knowledge-engineering method is available from Ontology engineering methods.
2. To approve or decline: drafted criteria exist.
3. To read as approved: the Ontology methodologist has approved them.

## Guarantees

1. Criteria reach Domain agent methods only once the Ontology methodologist has approved them; a declined draft does not stand and criteria approved earlier are unchanged.
2. The criteria decide no meaning: what they find is raised as an open question and resolved by a human steward.
3. No criteria are written on an assumed lifecycle.
4. The capability detects no ambiguity, runs no domain agent and requires no team to use the criteria.

## Error behaviour

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| Criteria are to be drafted and the knowledge-engineering method is not available | `tech.not-ready.knowledge-engineering-method-not-available` | Nothing is drafted (guarantee 3) | Has Ontology engineering methods supply the method |
| Criteria are to be approved, declined or read and none exist | `tech.not-found.ambiguity-criteria-not-found` | Nothing is changed or returned | Checks which criteria are meant, or has them drafted |
| Criteria are read before approval | `tech.not-ready.ambiguity-criteria-not-written` | Nothing is returned as approved (guarantee 1) | Waits for the approval |
| The Ontology methodologist finds a draft decides meaning or is not usable | `tech.declined.ambiguity-criteria-not-accepted` | The draft does not stand (guarantee 1) | Changes the draft and proposes it again |
| The capability is asked to detect an ambiguity, resolve one, run an agent or bind a team | `tech.declined.outside-ambiguity-criteria-writing` | None of it is done here (guarantees 2 and 4) | The team's agents raise the point; its stewards resolve it |

`tech.not-found.ambiguity-criteria-not-found`, `tech.declined.ambiguity-criteria-not-accepted` and `tech.declined.outside-ambiguity-criteria-writing` are new and are listed in the open-register notes for the error vocabulary.

## Rules enforced

- [`pt:catalog/policy/domain-agents-propose-stewards-decide`](../../../product-team/knowledge-catalog/policies/domain-agents-propose-stewards-decide.md): guarantee 2.
- Technical domain map, purpose: guarantee 4. No catalog entry.

## Related capabilities

Report only; proposed.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| Ambiguity detection (`tech:capability/ambiguity-detection`) | requires | Ambiguity criteria writing | Open-register tech-040: the criteria are written first |
| Ambiguity criteria writing | requires | Domain modeling and context mapping method (`tech:capability/domain-modeling-and-context-mapping-method`) | Precondition 1 (proposed) |

## Links

- Capability entry: [`../capabilities/ambiguity-criteria-writing.md`](../capabilities/ambiguity-criteria-writing.md)
- Specification: [`../specifications/ambiguity-criteria-writing.feature`](../specifications/ambiguity-criteria-writing.feature)
- Related contract: [`ambiguity-detection.md`](ambiguity-detection.md)

## Open questions

1. The content of the criteria and the way the missed-ambiguity test is run (policy content, tech-093).
2. Role and mode are Proposals; who holds the role is a role question.
