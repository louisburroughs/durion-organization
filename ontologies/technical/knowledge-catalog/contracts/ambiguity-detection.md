---
id: tech:catalog/contract/ambiguity-detection
status: accepted
steward: tech:role/agent-methods-engineer
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: tech:capability/ambiguity-detection
graph_nodes: [tech:capability/ambiguity-detection]
sources:
  - tech:catalog/capability/ambiguity-detection
  - tech:catalog/specification/ambiguity-detection
  - pt:catalog/policy/domain-agents-propose-stewards-decide
  - pt:catalog/policy/evidence-becomes-knowledge-only-through-the-catalog
  - tech:catalog/contract/domain-modeling-and-context-mapping-method
  - tech:catalog/contract/rule-proposal-for-stewards
  - tech:catalog/contract/domain-agent-methods-to-knowledge-acquisition-practitioner-research-domain-agent-methods
  - ontologies/technical/domain-models/domain-map.md
  - ontologies/technical/domain-models/context-map.md
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/technical/domain-models/journey-map.md
  - ontologies/technical/knowledge-graph/graph.yaml
  - guidelines/product-ontology/README.md
  - guidelines/product-ontology/02-lifecycle.md
  - guidelines/product-ontology/07-domain-agents.md
  - ontologies/technical/domain-models/decisions-steward-survey.md (AI & Agent Engineering 10)
  - tech:catalog/contract/ambiguity-criteria-writing
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (tech-040)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (tech-041)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (tech-071)
  - ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (tech2-002)
  - ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (tech2-025)
  - ontologies/management/domain-models/reviews/open-register-3/FINAL-SET.md (P-84, tech3-067)
  - ontologies/management/domain-models/reviews/open-register-4/BOARD-ANSWERS.md (P-26, tech4-078)
---

# Ambiguity detection: capability contract

Promises every Product Team that applies it, and the stewards who resolve what it raises, that the ambiguity-detection method makes a domain agent raise each ambiguous or conflicting term or rule it finds as an open question, report a contradiction between agents or maps as a cross-team conflict without a winner, and put to the steward only what changes the model; and that a version of the method reaches teams only once the Agent methods engineer has approved it, binds no team and runs nothing for any team. Written for `tech:journey/domain-agent-method-release`, stage 3. The names "drafted ambiguity-detection method version" and "approved ambiguity-detection method" are *Proposed*.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The knowledge-engineering method | The domain-first lifecycle and the domain modeling and context mapping method the detection follows | Ontology engineering methods (context-map row "knowledge-engineering method"; `tech:catalog/contract/domain-modeling-and-context-mapping-method`, outputs; journey stage 2) | no | always |
| The criteria for ambiguous or conflicting terms and rules | What makes a term or rule ambiguous or conflicting | Ontology methodologist (`tech:role/ontology-methodologist`, graph relation), who writes them first (AI & Agent Engineering 10). The kinds the criteria cover are set by P-84 (third open register, 10 December 2026): a term with two meanings, an undefined term, a rule without an actor, condition or limit, a contradiction, "where" written as "who", and an unnamed jurisdiction. The written criteria themselves are still the Ontology methodologist's | no | always, before a version is designed |
| The trial and missed-ambiguity test results | That a designed version passed a trial and a missed-ambiguity test in Domain agent methods (AI & Agent Engineering 10). The test is run on seeded passages; a version passes if it finds every seeded case of three of the kinds (a contradiction; a rule without an actor, condition or limit; an unnamed jurisdiction: P-26, fourth open register) and at least 80% of the rest (P-84) | Domain agent methods | no | before a version is approved |
| *Proposed.* The need for a new or revised method | That domain agents need a new or revised way to find ambiguities | A Product Team, Knowledge Engineering or the Technical Team's own experiments (journey trigger and stage 1). Open: no context-map row carries a Product Team's need into Domain agent methods | no | to draft a new version |
| The approval or the decline | The Agent methods engineer's finding that a drafted version raises ambiguities as open questions and leaves meaning to stewards, or does not | Agent methods engineer (`tech:role/agent-methods-engineer`) | no | always, before a version is available |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| A drafted ambiguity-detection method version, awaiting approval | How domain agents are to find and report ambiguous or conflicting terms and rules, as drafted with AI | Agent methods engineer | no |
| The approved ambiguity-detection method | The version a Product Team may apply to its own ontology work | Knowledge acquisition & practitioner research (Product Team), by the "domain agent methods" row; Automation & agent tooling (same domain, "agent tooling" row) | no |
| That no version stands | That a drafted version was declined | Agent methods engineer | no |

## Preconditions

1. To draft a version: the knowledge-engineering method it follows is available from Ontology engineering methods (context-map row "knowledge-engineering method"; journey stage 2 before stage 3).
2. To approve or decline: a drafted version exists (specification, fourth scenario, Given). To approve: it has passed a trial and a missed-ambiguity test in Domain agent methods ("A method version is approved only after it passes a trial and a missed-ambiguity test"; AI & Agent Engineering 10).
3. For a Product Team to rely on the method: the Agent methods engineer has approved the version (fourth and fifth scenarios; graph mode reason).
4. To draft a version: the Ontology methodologist has written the ambiguity criteria ("No method version is designed before the Ontology methodologist has written the ambiguity criteria"; AI & Agent Engineering 10).

## Guarantees

1. Under the method, every ambiguous or conflicting term or rule a domain agent finds is raised as an open question that names its item and offers a few options with a recommendation; the agent chooses no meaning, and the point is resolved only by a human steward ("An ambiguous or conflicting term or rule a domain agent finds is raised as an open question, not resolved"; rule 5; guide 2, step 6; guide 7, "Asking the steward", Proposed; Product Team policy `domain-agents-propose-stewards-decide`, statements 1 and 2).
2. Under the method, a contradiction between agents or between maps is reported as a cross-team conflict for a human to resolve; no winner is picked, and the report says what the answer would change ("A contradiction between agents or maps is reported as a cross-team conflict without a winner"; rule 17 and guide 7, Proposed).
3. Under the method, an open question goes to the steward only where its answer would change a journey's stages, a capability's owner or a specification's outcome; the rest is parked in the owning domain map ("Only an ambiguity that changes the model goes to the steward now"; guide 7, Proposed).
4. Under the method, no gap is filled with a plausible meaning or rule; where nothing supports one, the point stays open (rule 6; guide 7, "Who may invent"; no scenario of its own).
5. A version of the method is available to Product Teams only once the Agent methods engineer has approved it; a declined version does not stand, and a version approved earlier is unchanged ("A version of the method does not reach Product Teams until the Agent methods engineer approves it"; graph mode reason).
6. The approved method binds no team: each team applies it by choice; the Technical Team runs no domain agent for a team and resolves no ambiguity in any team's ontology ("The approved method binds no team and resolves no ambiguity for it"; Technical domain map, purpose).
7. No version is designed before the Ontology methodologist's criteria are written, and none is approved before it has passed a trial and a missed-ambiguity test in Domain agent methods (last two scenarios; AI & Agent Engineering 10).
8. Under the method, a domain agent flags as an ambiguity at least these six kinds: a term with two meanings, an undefined term, a rule without an actor, condition or limit, a contradiction, "where" written as "who", and an unnamed jurisdiction; the missed-ambiguity test is run on seeded passages and a version passes only if it finds every seeded case of three of the kinds and at least 80% of the other seeded cases (P-84, third open register, 10 December 2026; scenarios "A domain agent flags the six kinds of ambiguity" and "The missed-ambiguity test is run on seeded passages"). The three kinds that must always be found are a contradiction, a rule without an actor, condition or limit, and an unnamed jurisdiction, the three most likely to turn into a wrong binding rule or a legal mistake if missed; the other three kinds count towards the 80% (P-26, The Board, fourth open register, 11 December 2026, tech4-078; scenario "Every seeded contradiction, actorless rule and unnamed jurisdiction must be found").

## Error behaviour

`tech.not-ready.knowledge-engineering-method-not-available` and `tech.not-ready.domain-agent-method-not-published` exist (the first is worded for the rule-proposal method; its use here is proposed in the notes); the other codes are new with this contract and are proposed in the notes. `tech.not-ready.ambiguity-criteria-not-written` (replacing `tech.undecided.ambiguity-criteria-not-defined`) and `tech.not-ready.method-version-not-trialled-and-tested` follow from the steward survey (AI & Agent Engineering 10) and are listed for the error vocabulary in the survey knock-on notes. `tech.not-ready.ambiguity-criteria-not-written` stays narrow: it covers only criteria not yet written; criteria written but not yet approved are refused by Ambiguity criteria writing with `tech.not-ready.ambiguity-criteria-not-approved` (open-register-2 tech2-002: two codes). `tech.undecided.ambiguity-detection-check-not-defined` is no longer raised: P-26 names the three kinds (fourth open register, tech4-078; retirement proposed); a version that misses a seeded case of them is not approved under `tech.not-ready.method-version-not-trialled-and-tested`. No scenario covers the `undecided` rows; they stop and raise the open question.

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| A version is to be drafted and the knowledge-engineering method it follows is not available | `tech.not-ready.knowledge-engineering-method-not-available` | Nothing is drafted on an assumed lifecycle (precondition 1) | Has Ontology engineering methods supply the method, then tries again |
| A version is to be drafted and the Ontology methodologist has not written the criteria for ambiguous or conflicting terms and rules | `tech.not-ready.ambiguity-criteria-not-written` | No version is drafted on invented criteria (guarantee 7) | Asks the Ontology methodologist for the criteria first |
| A version is to be approved and it has not passed both a trial and a missed-ambiguity test | `tech.not-ready.method-version-not-trialled-and-tested` | It is not approved and not available to Product Teams (guarantee 7) | Has the trial and the missed-ambiguity test run in Domain agent methods |
| *Proposed.* A version is to be approved, declined or read and none exists | `tech.not-found.ambiguity-detection-method-not-found` | Nothing is changed or returned | Checks which version is meant, or has one drafted |
| A drafted version is to be relied on, or passed to a team, before the Agent methods engineer has approved it | `tech.not-ready.ambiguity-detection-method-not-approved` | It goes nowhere (guarantee 5) | Puts the drafted version to the Agent methods engineer |
| The Agent methods engineer finds a drafted version lets an agent resolve an ambiguity, pick a winner or fill a gap | `tech.declined.ambiguity-detection-method-not-accepted` | The version does not stand; a version approved earlier is unchanged (guarantee 5) | Changes the draft and proposes it again |
| A team asks for the method and no version has been published to Product Teams | `tech.not-ready.domain-agent-method-not-published` | Nothing is given in its place | Waits for, or asks for, a published version |
| The capability is asked to resolve an ambiguity or a conflict in a team's ontology, decide meaning, run a domain agent for a team, or require a team to apply the method | `tech.declined.outside-ambiguity-detection` | None of it is done here (guarantees 1 and 6) | The team's agents raise the point and its stewards resolve it; Standards for anything binding |

## Rules enforced

- [`pt:catalog/policy/domain-agents-propose-stewards-decide`](../../../product-team/knowledge-catalog/policies/domain-agents-propose-stewards-decide.md), statements 1 and 2: guarantee 1.
- [`pt:catalog/policy/evidence-becomes-knowledge-only-through-the-catalog`](../../../product-team/knowledge-catalog/policies/evidence-becomes-knowledge-only-through-the-catalog.md): guarantee 1 (resolution only by a steward).
- Product ontology guidelines, rules 5 and 6 (Established), guide 2 step 6 (Established): guarantees 1 and 4. No catalog entry.
- Rules 16 and 17 and guide 7 (Proposed): guarantees 1 to 4. No catalog entry; stated as Proposed.
- Technical domain map, purpose ("Practices and tooling, not execution"; "Demonstrate, don't police"): guarantee 6. No catalog entry.
- Guarantee 5 rests on the accepted specification, fourth scenario.

## Related capabilities

Edges to other capabilities of `tech:journey/domain-agent-method-release` only. Report only; proposed.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| Ambiguity detection | requires | Domain modeling and context mapping method (`tech:capability/domain-modeling-and-context-mapping-method`) | Precondition 1: the method it follows comes from Ontology engineering methods, whose contract names Domain agent methods as a receiver on the "knowledge-engineering method" row; stage 2 before stage 3 |
| Ambiguity detection | requires | Ambiguity criteria writing (`tech:capability/ambiguity-criteria-writing`, candidate; open-register tech-040) | Precondition 4: the criteria are written by this capability before a version is drafted; used at stage 2 of the journey |
| Ambiguity detection | parallel_with | Agent-led domain research (`tech:capability/agent-led-domain-research`) | Both in stage 3, "Design of the research, ambiguity-detection and rule-proposal steps" |
| Ambiguity detection | parallel_with | Rule proposal for stewards (`tech:capability/rule-proposal-for-stewards`) | Both in stage 3; an unsupported point stays an open question under both methods |
| Ambiguity detection | precedes | Practical experimentation (`tech:capability/practical-experimentation`) | Stage 3 before stage 4, "Trial of the method in a tools-development sandbox". The approval itself waits on the trial and the missed-ambiguity test (AI & Agent Engineering 10); the edge is kept as `precedes` because the design precedes the trial |

No edge shows that the approval of a version waits on the missed-ambiguity test (open-register-2 tech2-025: draw no edge). The test (stage 5 of `tech:journey/domain-agent-method-release`) and the approval both belong to this capability, so an edge would point it at itself; the wait is carried by stage order and by guarantee 7 with `tech.not-ready.method-version-not-trialled-and-tested`.

## Links

- Capability entry: [`../capabilities/ambiguity-detection.md`](../capabilities/ambiguity-detection.md)
- Specification: [`../specifications/ambiguity-detection.feature`](../specifications/ambiguity-detection.feature)
- Rules: [`domain-agents-propose-stewards-decide`](../../../product-team/knowledge-catalog/policies/domain-agents-propose-stewards-decide.md); [`evidence-becomes-knowledge-only-through-the-catalog`](../../../product-team/knowledge-catalog/policies/evidence-becomes-knowledge-only-through-the-catalog.md); [guidelines, rules 5 and 6](../../../../guidelines/product-ontology/README.md#the-rules-on-one-page)
- Decisions: Technical domain map, purpose.
- Cross-domain contracts it relies on: [`domain-agent-methods-to-knowledge-acquisition-practitioner-research-domain-agent-methods.md`](domain-agent-methods-to-knowledge-acquisition-practitioner-research-domain-agent-methods.md) (draft; its "research and ambiguity-detection methods" row is still marked open).

## Open questions

1. Decided: the Ontology methodologist writes the criteria first (AI & Agent Engineering 10), in the capability Ambiguity criteria writing (open-register tech-040, closed); the kinds of ambiguity are set by P-84 (third open register, tech3-067; guarantee 8); the written criteria are the Ontology methodologist's (entry, open question 1).
2. Decided: a version must pass a trial and a missed-ambiguity test in Domain agent methods before approval (AI & Agent Engineering 10), and the test applies to this capability only (open-register tech-041); the journey has a stage for it after stage 4 (tech-071). Decided (P-84): seeded passages, every seeded case of three kinds and at least 80% of the rest. Decided (P-26, The Board, fourth open register, 11 December 2026, tech4-078): the three kinds are a contradiction, a rule without an actor, condition or limit, and an unnamed jurisdiction (guarantee 8).
3. No context-map row carries a Product Team's need for a method into Domain agent methods; the third input is open.
4. Decided: the Agent methods engineer approves a version once it has passed a trial and a missed-ambiguity test (AI & Agent Engineering 10).
5. What happens to open questions raised under a revised version (entry, open question 3).
6. Route of publication through Packaging & dissemination (entry, open question 2).
