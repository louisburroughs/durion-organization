---
id: tech:catalog/contract/rule-proposal-for-stewards
status: draft
steward: TBD
version: 0.1.0
supersedes:
contract_kind: capability
capability: tech:capability/rule-proposal-for-stewards
graph_nodes: [tech:capability/rule-proposal-for-stewards]
sources:
  - tech:catalog/capability/rule-proposal-for-stewards
  - tech:catalog/specification/rule-proposal-for-stewards
  - pt:catalog/policy/evidence-becomes-knowledge-only-through-the-catalog
  - tech:catalog/contract/agent-tooling-from-methods
  - ontologies/technical/domain-models/domain-map.md
  - ontologies/technical/domain-models/context-map.md
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/technical/domain-models/journey-map.md
  - ontologies/product-team/domain-models/journey-map.md
  - ontologies/technical/knowledge-graph/graph.yaml
  - guidelines/product-ontology/README.md
  - guidelines/product-ontology/03-knowledge-authority.md
  - guidelines/product-ontology/07-domain-agents.md
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (tech-041)
  - ontologies/management/domain-models/reviews/open-register-2/CONFIRMATIONS.md (point 16)
---

# Rule proposal for stewards: capability contract

Promises every Product Team that applies it, and the stewards who decide its proposals, that the rule-proposal method makes each candidate rule a domain agent drafts a labelled, classified proposal with its basis, puts an unsourced external constraint or invariant forward only as an open question, and leaves every decision of meaning to human stewards; and that a version of the method reaches teams only once the Agent methods engineer has approved it, binds no team and runs nothing for any team. Written for `pt:journey/existing-product-ontology-build`, stage 13. The names "drafted rule-proposal method version" and "approved rule-proposal method" are *Proposed*.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The knowledge-engineering method | The domain-first lifecycle, including the four kinds of rule a proposal is classified into | Ontology engineering methods (context-map row "knowledge-engineering method"; `tech:journey/domain-agent-method-release`, stage 2) | no | always |
| The need for a new or revised method | That domain agents need a new or revised way to propose rules | A Product Team, Knowledge Engineering or the Technical Team's own experiments (`tech:journey/domain-agent-method-release`, trigger and stage 1). Open: no context-map row carries a Product Team's need into Domain agent methods | no | to draft a new version |
| The approval or the decline | The Agent methods engineer's finding that a drafted version keeps proposals labelled and leaves meaning to stewards, or does not | Agent methods engineer (`tech:role/agent-methods-engineer`); Ontology methodologist contributing on fit with the lifecycle | no | always, before a version is available |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| A drafted rule-proposal method version, awaiting approval | How proposals are to be written, labelled and classified, as drafted with AI | Agent methods engineer | no |
| The approved rule-proposal method | The version a Product Team may apply to its own ontology work | Knowledge acquisition & practitioner research (Product Team), by the "domain agent methods" row; Automation & agent tooling (same domain, "agent tooling" row) | no |
| That no version stands | That a drafted version was declined | Agent methods engineer | no |

## Preconditions

1. To draft a version: the knowledge-engineering method it follows is available from Ontology engineering methods (context-map row "knowledge-engineering method"; `tech:journey/domain-agent-method-release`, stage 2 before stage 3).
2. To approve or decline: a drafted version exists (specification, fourth scenario, Given).
3. For a Product Team to rely on the method: the Agent methods engineer has approved the version (fourth and fifth scenarios; graph mode reason).

## Guarantees

1. Under the method, every candidate rule a domain agent drafts is labelled as a proposal, kept apart from facts and cited evidence, and states what it builds on and what must be decided to adopt it ("A candidate rule a domain agent drafts is a labelled proposal with its kind and its basis"; guide 7, Proposed).
2. Under the method, every candidate rule is classified as one of the four kinds; an external constraint or invariant is put forward only with a cited source the team holds, an external constraint with its jurisdiction; otherwise the point is an open question ("An external constraint or invariant with no cited source stays an open question"; guide 3, Established; rule 6).
3. Under the method, a proposal, including a rule drawn from an existing product, becomes meaning only when a human steward approves it into the team's catalog; no agent approves, and no rule enters a catalog because an agent proposed it ("A rule found in an existing product stays a proposal until a human steward decides it"; rule 5; Product Team policy, statements 2 and 3; Technical domain map, Decisions from review).
4. A version of the method is available to Product Teams only once the Agent methods engineer has approved it; a declined version does not stand, and a version approved earlier is unchanged ("A version of the method does not reach Product Teams until the Agent methods engineer approves it"; graph mode reason).
5. The approved method binds no team: each team applies it by choice; the Technical Team runs no domain agent for a team, decides no meaning and approves no rule in any team's catalog ("The approved method binds no team and decides no meaning"; Technical domain map, purpose).
6. Under the method, an agent puts a point to the steward only where the answer would change a journey's stages, a capability's owner or a specification's outcome, and parks the rest in the owning domain map (guide 7, "Asking the steward", Proposed; no scenario of its own).
7. Whether a version keeps proposals labelled and leaves decisions to stewards is checked through its trial in a tools-development sandbox (stage 4 of `tech:journey/domain-agent-method-release`) and the Agent methods engineer's approval; no separate test is defined for it, and no version is described as having passed one (open-register tech-041: "no test is invented for research and rule proposal"). No scenario states it.

## Error behaviour

`tech.not-ready.domain-agent-method-not-published` exists; the other codes are new with this contract and are proposed in the notes. No scenario covers the `undecided` rows; they stop and raise the open question.

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| A version is to be drafted and the knowledge-engineering method it follows is not available | `tech.not-ready.knowledge-engineering-method-not-available` | Nothing is drafted on an assumed lifecycle (precondition 1) | Has Ontology engineering methods supply the method, then tries again |
| A version is to be approved, declined or read and none exists | `tech.not-found.rule-proposal-method-not-found` | Nothing is changed or returned | Checks which version is meant, or has one drafted |
| A drafted version is to be relied on, or passed to a team, before the Agent methods engineer has approved it | `tech.not-ready.rule-proposal-method-not-approved` | It goes nowhere (guarantee 4) | Puts the drafted version to the Agent methods engineer |
| The Agent methods engineer finds a drafted version does not keep proposals labelled or leave meaning to stewards | `tech.declined.rule-proposal-method-not-accepted` | The version does not stand; a version approved earlier is unchanged (guarantee 4) | Changes the draft and proposes it again |
| A team asks for the method and no version has been published to Product Teams | `tech.not-ready.domain-agent-method-not-published` | Nothing is given in its place | Waits for, or asks for, a published version |
| The method is to go to Catalog stewardship & change control, which the graph names, and the context maps carry it only to Knowledge acquisition & practitioner research | `tech.undecided.rule-proposal-method-receiver-not-agreed` | Nothing crosses on an assumed link; the row as mapped stands | Stops and raises the open question (entry, open question 3) |
| The capability is asked to draft or classify a team's own rules, decide meaning or approve a rule into a catalog, run a domain agent for a team, or require a team to apply the method | `tech.declined.outside-rule-proposal-for-stewards` | None of it is done here (guarantees 3 and 5) | The team's agents draft and its stewards decide (Rule classification and state modeling, Meaning approval); Standards for anything binding |

## Rules enforced

- [`pt:catalog/policy/evidence-becomes-knowledge-only-through-the-catalog`](../../../product-team/knowledge-catalog/policies/evidence-becomes-knowledge-only-through-the-catalog.md), statements 2 and 3: guarantee 3.
- Product ontology guidelines, rule 5 and rule 6 (Established), guide 3 "Four kinds of rule" and "Human semantic stewardship" (Established): guarantees 2 and 3. No catalog entry.
- Guide 7, "Who may invent" and "Asking the steward" (Proposed), rule 16 (Proposed): guarantees 1 and 6. No catalog entry; stated as Proposed.
- Technical domain map, purpose ("Practices and tooling, not execution"; "Demonstrate, don't police"): guarantee 5. No catalog entry.
- Guarantee 4 rests on the graph's candidate mode and its reason; no rule in a catalog states it.

## Related capabilities

Edges to other capabilities of `pt:journey/existing-product-ontology-build` only. Report only; proposed.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| Rule proposal for stewards | parallel_with | Rule classification and state modeling (`pt:capability/rule-classification-and-state-modeling`) | Both in stage 13; the team classifies its rules and drafts policies "for approval" while applying the method. Not `requires`: a team applies the method by choice (guarantee 5) |
| Rule proposal for stewards | parallel_with | Reverse engineer existing product (`tech:capability/reverse-engineer-existing-product`) | Both in stage 13; rules drawn from the existing product are put to stewards as proposals (guarantee 3) |
| Rule proposal for stewards | precedes | Meaning approval (`pt:capability/meaning-approval`) | Stage 13 before stage 16; proposals become meaning only there (guarantee 3). Also paired in `tech:journey/domain-agent-method-release`, stage 5 |

## Links

- Capability entry: [`../capabilities/rule-proposal-for-stewards.md`](../capabilities/rule-proposal-for-stewards.md)
- Specification: [`../specifications/rule-proposal-for-stewards.feature`](../specifications/rule-proposal-for-stewards.feature)
- Rules: [`evidence-becomes-knowledge-only-through-the-catalog`](../../../product-team/knowledge-catalog/policies/evidence-becomes-knowledge-only-through-the-catalog.md); [guidelines, rules 5 and 6](../../../../guidelines/product-ontology/README.md#the-rules-on-one-page)
- Decisions: Technical domain map, purpose; Decisions from review, "Is there a method for building an ontology from a product that already exists ...?"
- Cross-domain contracts it relies on: [`domain-agent-methods-to-knowledge-acquisition-practitioner-research-domain-agent-methods.md`](domain-agent-methods-to-knowledge-acquisition-practitioner-research-domain-agent-methods.md) (written with this contract).

## Open questions

1. Decided: no separate test; the sandbox trial and the Agent methods engineer's approval are the check (open-register tech-041; guarantee 7). `tech.undecided.proposal-labelling-check-not-defined` is no longer raised (open-register-2 CONFIRMATIONS point 16). Still open: no error code states that a version is not approved before its trial (the Ambiguity detection code `tech.not-ready.method-version-not-trialled-and-tested` names the missed-ambiguity test too, so it does not fit here) (entry, open question 1).
2. Whether a proposal names where the decision behind a rule is recorded (Model decision record or not; entry, open question 2).
3. Which Product Team subdomain receives the method (entry, open question 3).
4. Whether the Agent methods engineer alone approves (entry, open question 4).
5. No context-map row carries a Product Team's need for a method into Domain agent methods; the second input is open.
6. What happens to proposals drafted under a revised version (entry, open question 6).
