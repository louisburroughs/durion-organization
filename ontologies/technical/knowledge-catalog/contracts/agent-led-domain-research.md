---
id: tech:catalog/contract/agent-led-domain-research
status: accepted
steward: tech:role/agent-methods-engineer
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: tech:capability/agent-led-domain-research
graph_nodes: [tech:capability/agent-led-domain-research]
sources:
  - tech:catalog/capability/agent-led-domain-research
  - tech:catalog/specification/agent-led-domain-research
  - pt:catalog/policy/evidence-becomes-knowledge-only-through-the-catalog
  - pt:catalog/policy/domain-agents-propose-stewards-decide
  - tech:catalog/policy/product-teams-stay-accountable-for-their-ontologies
  - tech:catalog/contract/domain-agent-methods-to-knowledge-acquisition-practitioner-research-domain-agent-methods
  - tech:catalog/contract/domain-modeling-and-context-mapping-method
  - ontologies/technical/domain-models/domain-map.md
  - ontologies/technical/domain-models/context-map.md
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/technical/domain-models/journey-map.md
  - ontologies/technical/knowledge-graph/graph.yaml
  - guidelines/product-ontology/README.md
  - guidelines/product-ontology/02-lifecycle.md
  - guidelines/product-ontology/03-knowledge-authority.md
  - guidelines/product-ontology/07-domain-agents.md
  - ontologies/technical/domain-models/decisions-steward-survey.md (Knowledge Engineering 11)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (tech-041)
  - ontologies/management/domain-models/reviews/open-register-2/confirm-apply/ROUND-2-OUTCOME.md (Q-055, Q-120)
---

# Agent-led domain research: capability contract

Promises every Product Team that applies it that the research method makes each external fact a domain agent gathers a cited finding kept as evidence, drawn only from the agent's allowed sources, with any point that binds the product sourced from a regulator, the law or a standards body and named by jurisdiction; and that a version of the method reaches teams only once the Agent methods engineer has approved it, binds no team and researches nothing for any team. Written for `tech:journey/ontology-method-development`, stage 4. The names "drafted research method version" and "approved research method" are *Proposed*.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The knowledge-engineering method | The domain-first lifecycle the research method follows, including step 4, knowledge acquisition | Ontology engineering methods (context-map row "knowledge-engineering method") | no | always |
| A revised ontology engineering method | That a method was drafted or revised in stage 3 of this journey and the research method is to be aligned with it | Ontology engineering methods, as an agreed "method revised" message on the existing row "knowledge-engineering method", with no new capability (decisions-steward-survey, Knowledge Engineering 11) | no | to align a version in this journey |
| *Proposed.* The need for a new or revised method | That domain agents need a new or revised way to research | A Product Team, Knowledge Engineering or the Technical Team's own experiments (`tech:journey/domain-agent-method-release`, trigger). Open: no context-map row carries a Product Team's need into Domain agent methods | no | to draft a new version outside this journey |
| The approval or the decline | The Agent methods engineer's finding that a drafted version keeps findings cited, allowed and apart from policy, or does not | Agent methods engineer (`tech:role/agent-methods-engineer`); Ontology methodologist contributing on fit with the lifecycle | no | always, before a version is available |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| A drafted research method version, awaiting approval | How domain agents are to gather, cite and keep evidence, as drafted with AI | Agent methods engineer | no |
| The approved research method | The version a Product Team may apply to its own ontology work | Knowledge acquisition & practitioner research (Product Team), by the "domain agent methods" row; Automation & agent tooling (same domain, "agent tooling" row) | no |
| That no version stands | That a drafted version was declined | Agent methods engineer | no |

## Preconditions

1. To draft a version: the knowledge-engineering method it follows is available from Ontology engineering methods (context-map row "knowledge-engineering method"; this journey, stage 3 before stage 4).
2. To approve or decline: a drafted version exists (specification, fourth scenario, Given).
3. For a Product Team to rely on the method: the Agent methods engineer has approved the version (fourth and fifth scenarios; graph mode reason).
4. To align a version with a revised ontology engineering method in this journey: the "method revised" message has reached Domain agent methods on the row "knowledge-engineering method" (Knowledge Engineering 11).
5. To approve: the version's trial in a tools-development sandbox (stage 4 of `tech:journey/domain-agent-method-release`) has run (open-register tech-041; guarantee 6; scenario "A version of the research method is not approved before its trial has run").

## Guarantees

1. Under the method, every external fact a domain agent gathers is cited with its source, a useful document becomes a RAG candidate with provenance and licence, and the finding is evidence that becomes knowledge only when a human steward approves it into the catalog ("Evidence a domain agent gathers is cited and kept as evidence, not policy"; rule 2; guide 7, Research, Proposed; Product Team policy, statements 1 to 3).
2. Under the method, a domain agent researches only from the allow-list of sources kept for it; a source not on the list is not used ("A domain agent researches only from the sources allowed for its domain"; guide 7, Research, Proposed).
3. Under the method, a point that would bind the product is sourced from a regulator, the law itself or a standards body in preference to a practitioner site, names its jurisdiction, US first and then where Canada differs, and is never presented as universal ("A point that binds the product is sourced from a regulator, the law or a standards body and names its jurisdiction"; guide 7, Research and Jurisdiction, Proposed; rule 18, Proposed; rule 6).
4. A version of the method is available to Product Teams only once the Agent methods engineer has approved it; a declined version does not stand, and a version approved earlier is unchanged ("A version of the research method does not reach Product Teams until the Agent methods engineer approves it"; graph mode reason).
5. The approved method binds no team: each team applies it by choice; the Technical Team runs no domain agent for a team, puts nothing into any team's RAG or catalog and decides no meaning ("The approved research method binds no team and researches no team's domain for it"; Technical domain map, purpose; Technical policy, statements 1 to 3).

6. No version is approved before its trial in a tools-development sandbox has run; a version approved earlier is unchanged. The trial is the check; no separate test is defined for the research method, and no version is described as having passed one (open-register tech-041: "no test is invented for research and rule proposal"; "A version of the research method is not approved before its trial has run").

Not promised, because nothing recorded supports it: what a revision obliges the method to change (entry, open question 1); that a version is tested in a defined way beyond its sandbox trial, or tried on a defined domain (entry, open question 2).

## Error behaviour

`tech.not-ready.knowledge-engineering-method-not-available` and `tech.not-ready.domain-agent-method-not-published` exist (`tech.undecided.ontology-method-to-agent-methods-handoff-not-defined` is retired, open register 2, confirmation 16: Knowledge Engineering 11); the other codes are new with this contract and are proposed in the notes. No scenario covers the `undecided` rows; they stop and raise the open question.

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| A version is to be drafted and the knowledge-engineering method it follows is not available | `tech.not-ready.knowledge-engineering-method-not-available` | Nothing is drafted on an assumed lifecycle (precondition 1) | Has Ontology engineering methods supply the method, then tries again |
| A version is to be aligned with a revised ontology engineering method, and no "method revised" message has arrived on the row "knowledge-engineering method" | `tech.not-ready.knowledge-engineering-method-not-available` | Nothing is aligned on an assumed revision; the approved version stands (precondition 4) | Waits for the "method revised" message from Ontology engineering methods |
| *Proposed.* A version is to be approved, declined or read and none exists | `tech.not-found.domain-research-method-not-found` | Nothing is changed or returned | Checks which version is meant, or has one drafted |
| A drafted version is to be relied on, or passed to a team, before the Agent methods engineer has approved it | `tech.not-ready.domain-research-method-not-approved` | It goes nowhere (guarantee 4) | Puts the drafted version to the Agent methods engineer |
| A version is to be approved before its trial in a tools-development sandbox has run | `tech.not-ready.method-version-not-trialled` (new, second confirmation cycle, Q-120) | It is not approved; a version approved earlier is unchanged (precondition 5; guarantee 6) | Has the version trialled in a tools-development sandbox, then puts it to the Agent methods engineer |
| The Agent methods engineer finds a drafted version does not keep findings cited, allowed or apart from policy | `tech.declined.domain-research-method-not-accepted` | The version does not stand; a version approved earlier is unchanged (guarantee 4) | Changes the draft and proposes it again |
| A team asks for the method and no version has been published to Product Teams | `tech.not-ready.domain-agent-method-not-published` | Nothing is given in its place | Waits for, or asks for, a published version |
| *Proposed.* A version is to be tried on a Product Team's domain, and nothing records whether that is done or on what consent | `tech.undecided.domain-research-method-trial-domain-not-defined` | No team's domain is used on an assumption | Stops and raises the open question (entry, open question 2) |
| The capability is asked to research a team's domain for it, put a finding into a team's RAG or catalog, decide meaning, run a domain agent for a team, or require a team to apply the method | `tech.declined.outside-agent-led-domain-research` | None of it is done here (guarantee 5) | The team's agents research and its stewards decide (Knowledge acquisition & practitioner research, Catalog stewardship & change control); Standards for anything binding |

## Rules enforced

- [`pt:catalog/policy/evidence-becomes-knowledge-only-through-the-catalog`](../../../product-team/knowledge-catalog/policies/evidence-becomes-knowledge-only-through-the-catalog.md), statements 1 to 3: guarantee 1.
- [`pt:catalog/policy/domain-agents-propose-stewards-decide`](../../../product-team/knowledge-catalog/policies/domain-agents-propose-stewards-decide.md), statements 2 and 3: guarantees 1 and 3.
- [`tech:catalog/policy/product-teams-stay-accountable-for-their-ontologies`](../policies/product-teams-stay-accountable-for-their-ontologies.md), statements 1 to 3: guarantee 5.
- Product ontology guidelines, rules 2 and 6 (Established); guide 7, "Research" and "Jurisdiction", and rule 18 (Proposed): guarantees 1 to 3. No catalog entry; the guide 7 points are stated as Proposed.
- Guarantee 4 rests on the accepted specification, fourth scenario.

## Related capabilities

Edges to other capabilities of `tech:journey/ontology-method-development` only. Report only; proposed.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| Domain modeling and context mapping method (`tech:capability/domain-modeling-and-context-mapping-method`) | precedes | Agent-led domain research | Stage 3 before stage 4; row "knowledge-engineering method", which carries the "method revised" message (Knowledge Engineering 11). Kept as `precedes`: whether alignment `requires` the message is for the graph to decide |
| Knowledge graph and catalog method (`tech:capability/knowledge-graph-and-catalog-method`) | precedes | Agent-led domain research | Stage 3 before stage 4; same row. Not `requires`, for the same reason |
| Agent-led domain research | parallel_with | Rule proposal for stewards (`tech:capability/rule-proposal-for-stewards`) | Both in stage 4, with no order given; both align the agent methods with the revised method |
| Agent-led domain research | precedes | Cross-context validation (`tech:capability/cross-context-validation`) | Stage 4 before stage 5; mere order |

## Links

- Capability entry: [`../capabilities/agent-led-domain-research.md`](../capabilities/agent-led-domain-research.md)
- Specification: [`../specifications/agent-led-domain-research.feature`](../specifications/agent-led-domain-research.feature)
- Rules: [`evidence-becomes-knowledge-only-through-the-catalog`](../../../product-team/knowledge-catalog/policies/evidence-becomes-knowledge-only-through-the-catalog.md); [`domain-agents-propose-stewards-decide`](../../../product-team/knowledge-catalog/policies/domain-agents-propose-stewards-decide.md); [`product-teams-stay-accountable-for-their-ontologies`](../policies/product-teams-stay-accountable-for-their-ontologies.md); [guidelines, rules 2, 5 and 6](../../../../guidelines/product-ontology/README.md#the-rules-on-one-page)
- Decisions: Technical domain map, purpose ("Practices and tooling, not execution"; "Demonstrate, don't police").
- Cross-domain contracts it relies on: [`domain-agent-methods-to-knowledge-acquisition-practitioner-research-domain-agent-methods.md`](domain-agent-methods-to-knowledge-acquisition-practitioner-research-domain-agent-methods.md) (draft; names this capability as a source and its approved method as exposed, since the second confirmation cycle, Q-055). None is written for the row "knowledge-engineering method"; Knowledge Engineering owns that side.

## Open questions

1. Decided: a revised ontology engineering method reaches Domain agent methods as an agreed "method revised" message on the existing row "knowledge-engineering method", with no new capability (Knowledge Engineering 11; entry, open question 1).
2. Decided: the trial in a tools-development sandbox is the check, no separate test is invented, and no version is approved before its trial has run (open-register tech-041; second confirmation cycle, Q-120; precondition 5). Still open on the entry's side: anything beyond that trial (entry, open question 2).
3. Decided: the Agent methods engineer approves a version once its trial has run (AI & Agent Engineering 10; precondition 5).
4. Whether and on what consent a version is tried on a Product Team's domain (entry, open question 2).
5. Whether the method covers practitioner evidence, and so the practitioner research safeguards (entry, open question 3).
6. No context-map row carries a Product Team's need for a method into Domain agent methods; the third input is open.
