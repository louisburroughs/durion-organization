---
id: tech:catalog/contract/rule-correctness-review-method
status: accepted
steward: tech:role/ontology-quality-toolsmith
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: tech:capability/rule-correctness-review-method
graph_nodes: [tech:capability/rule-correctness-review-method]
sources:
  - tech:catalog/capability/rule-correctness-review-method
  - tech:catalog/specification/rule-correctness-review-method
  - tech:catalog/policy/product-teams-stay-accountable-for-their-ontologies
  - pt:catalog/policy/domain-agents-propose-stewards-decide
  - pt:catalog/policy/evidence-becomes-knowledge-only-through-the-catalog
  - pt:catalog/contract/rule-correctness-review
  - tech:catalog/contract/ontology-rule-correction-method
  - ontologies/technical/domain-models/domain-map.md
  - ontologies/technical/domain-models/context-map.md
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/product-team/domain-models/journey-map.md
  - ontologies/technical/domain-models/journey-map.md
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Product Ontology 12)
  - ontologies/management/domain-models/decisions-steward-survey.md (Shared Operations other 20)
---

# Rule correctness review method: capability contract

Promises Product Teams a method, set by a person, for checking that an approved rule is right in practice and not only consistent, offered for them to adopt by choice; and promises that the method itself judges, confirms, corrects or requires nothing in a team's ontology. It sits in **Ontology quality & validation tooling** (Technical Team, Knowledge Engineering). Written for `pt:journey/rule-correctness-review`, stage 3. The outline of what the method covers is *Proposed* (entry, "What the method covers").

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| A method gap or a case for revision | What the current method does not cover, and where that was found | Ontology quality toolsmith (`tech:role/ontology-quality-toolsmith`); from practice assessment (`tech:journey/wrong-rule-lesson-feedback`, stage 2) or a team's stated need | no | for a revision |
| A case a team has chosen to share | A rule found wrong that the method did not help catch, as far as the team chooses to show it | Catalog stewardship & change control (Product Team), only by the team's choice. *Proposed:* Open: no route is defined (open question 5) | *Proposed:* Open: the team's evidence may hold personal data; whether any of it may come with the case is not defined | *Proposed:* Open |
| The correction method | How a rule found wrong is corrected, which the review method hands on to | Ontology engineering methods, same domain (`tech:capability/ontology-rule-correction-method`; Ontology methodologist, `tech:role/ontology-methodologist`) | no | for a revision |
| *Proposed.* How domain agents propose rules | The agent side the method must stay consistent with | Agent methods engineer (`tech:role/agent-methods-engineer`). Open: needs agreement from `tech-ai-agent-engineering` (open question 6) | no | for a revision |
| A drafted version | The proposed method or change, with what it changes and why | An AI agent, in a session the Ontology quality toolsmith is driving | no | for a revision |
| The Ontology quality toolsmith's setting | Whether the drafted version becomes the method | Ontology quality toolsmith | no | for a revision |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The method for checking that a rule is right | How a catalog steward checks that an approved rule is right in practice, not only consistent, with its version | Catalog stewardship & change control, Product Team (row "The method for checking that a rule is right"): Catalog steward (`pt:role/catalog-steward`), Practitioner researcher (`pt:role/practitioner-researcher`), Domain modeler (`pt:role/domain-modeler`) | no |
| That a drafted version was not set | The draft does not stand; the last set version stays the method | Ontology quality toolsmith | no |

## Preconditions

1. For a version to be offered: the Ontology quality toolsmith has set it (scenarios "A set method is available to Product Teams" and "A draft is not offered as the method"; graph mode reason).
2. For a version to be drafted: a method gap or case for revision is named (`tech:journey/wrong-rule-lesson-feedback`, stage 3).
3. For a revision to draw on a team's case: the team has chosen to share it (scenario "A team's case reaches the method only by the team's choice"; `tech:journey/wrong-rule-lesson-feedback`, stage 2, gap). How it is shared is Open (open question 5).
4. For the method to say how a rule is selected for review: that is set (guarantee 7; P-61). Where an outcome is recorded is the Product Team's: a review entry in the rule's Domain Decision Record (`pt:catalog/contract/rule-correctness-review`, guarantee 10); the method records none.

## Guarantees

1. Only a version the Ontology quality toolsmith has set is offered to Product Teams; a draft is never shown as the method (scenarios "A set method is available to Product Teams" and "A draft is not offered as the method").
2. The method never gives an outcome for a rule on its consistency with the rest of the catalog alone; it has the practitioner evidence and real cases weighed (scenario "The method does not let a rule pass on consistency alone"; graph description; `pt:catalog/contract/rule-correctness-review`, guarantee 3).
3. The method has a person, the Catalog steward, judge whether a rule is right; AI may gather and compare evidence (scenario "The method leaves the judgement with the team"; `pt:catalog/policy/domain-agents-propose-stewards-decide`, point 2).
4. The method judges, confirms, corrects, writes or changes nothing in a team's ontology; the team does that in its own catalog stewardship (scenario "The method leaves the judgement with the team"; `tech:catalog/policy/product-teams-stay-accountable-for-their-ontologies`, points 1 and 2).
5. Following the method is required of no team; it binds a team only once Standards has approved it (scenario "A set method is available to Product Teams", last Then; Technical domain map, purpose and Decisions from review "Who approves technical standards?"; policy, point 3).
6. Nothing of a team's case reaches the Technical Team, and no revision is drafted from it, unless the team has chosen to share it (scenario "A team's case reaches the method only by the team's choice").
7. The method carries the criteria by which a team picks rules for review; a team may review without the method, and records that it did (scenario "A team may review a rule without the method"; decided 7 December 2026, Product Ontology 12). The criteria (P-61, third open register, 10 December 2026; draft): a rule is reviewed when a signal points at it, when it carries high risk (money, legal duties, personal data, customer outcome), or when it is 12 months old. The 12 months is not based on any law or source.
8. When a Product Team corrects a catalog error, the method is the one used at confirmation, and the ontology rule correction method follows for the correction and tracing (scenario "The method is used at confirmation when a team corrects a catalog error"; decided 7 December 2026, Shared Operations other 20).

Not promised, because nothing recorded supports it: any time to set a version; that a team is told of a new version.

## Error behaviour

Codes marked (existing) are in a team's `contracts/errors.md`; the others are new and are reported in the run notes.

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| The method is asked for and no version has been set | `tech.not-ready.rule-correctness-review-method-not-set` | Nothing is offered as the method (guarantee 1) | Waits for, or asks the Ontology quality toolsmith for, a set version |
| *Proposed.* A drafted version to set, decline or read is not found | `tech.not-found.rule-correctness-review-method-draft-not-found` | Nothing changes | Names the draft |
| The Ontology quality toolsmith does not set a drafted version | `tech.declined.rule-correctness-review-method-draft-not-set` | The draft does not stand; the last set version stays the method | Redrafts or drops the draft |
| The method is asked to judge, confirm or correct a rule, record an outcome or change anything in a team's ontology, or to require a team to follow it | `tech.declined.outside-rule-correctness-review-method` | Nothing in the team's ontology is judged, changed or required (guarantees 4 and 5) | The team acts in its own catalog stewardship; a rule found wrong goes to the correction method |
| A version is to let a rule pass on consistency alone | `pt.not-permitted.consistency-is-not-correctness` (existing) | No such step is set (guarantee 2) | Has the evidence and cases weighed |
| *Proposed.* A revision is to draw on a team's case the team has not shared, or no route for a shared case is defined | `tech.undecided.correctness-case-sharing-not-defined` | Nothing of the case is used (guarantee 6) | Stops and raises the open question; the team keeps its case |
| *Proposed.* A team is to be told that the method changed | `tech.undecided.rule-correctness-method-change-notice-not-defined` | Nobody is told on an assumed route | Reads the method again; raises the open question (open question 4) |

## Rules enforced

- `tech:catalog/policy/product-teams-stay-accountable-for-their-ontologies` (points 1 to 3): guarantees 4 and 5, and `tech.declined.outside-rule-correctness-review-method`.
- `pt:catalog/policy/domain-agents-propose-stewards-decide`: guarantee 3.
- `pt:catalog/policy/evidence-becomes-knowledge-only-through-the-catalog`: the method treats evidence as evidence; it makes no rule from it (entry, Rules it depends on).
- Technical domain map, "Only standards approved by the Management Team's Standards subdomain are binding" (no catalog entry): guarantee 5.

## Related capabilities

Edges to other capabilities of `pt:journey/rule-correctness-review` only. Report only; proposed.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| `pt:capability/rule-correctness-review` | requires | `tech:capability/rule-correctness-review-method` | The review's precondition 4, "The Technical Team's method for checking that a rule is right is available", holds only because this capability set and offered it (guarantee 1) |

## Links

- Capability entry: [`../capabilities/rule-correctness-review-method.md`](../capabilities/rule-correctness-review-method.md)
- Specification: [`../specifications/rule-correctness-review-method.feature`](../specifications/rule-correctness-review-method.feature)
- Rules: [`product-teams-stay-accountable-for-their-ontologies`](../policies/product-teams-stay-accountable-for-their-ontologies.md); Product Team: [`domain-agents-propose-stewards-decide`](../../../product-team/knowledge-catalog/policies/domain-agents-propose-stewards-decide.md), [`evidence-becomes-knowledge-only-through-the-catalog`](../../../product-team/knowledge-catalog/policies/evidence-becomes-knowledge-only-through-the-catalog.md)
- Decisions: Technical and Product Team domain maps, Decisions from review "Where does the method for checking that an ontology rule is right, not only consistent, come from?"; Technical domain map, "Who approves technical standards?"
- Cross-domain contracts it relies on: [`ontology-quality-validation-tooling-to-catalog-stewardship-change-control-method-for-checking-that-a-rule-is-right`](ontology-quality-validation-tooling-to-catalog-stewardship-change-control-method-for-checking-that-a-rule-is-right.md), written with this contract. The Product Team's side: [`rule-correctness-review`](../../../product-team/knowledge-catalog/contracts/rule-correctness-review.md).

## Open questions

1. *Closed (P-61, third open register, 10 December 2026):* the selection criteria are written in guarantee 7 (a signal, high risk, or 12 months). `pt.undecided.rule-review-selection-not-defined` is no longer raised here.
2. *Closed (third open register, 10 December 2026; Product Team contract `rule-correctness-review`, guarantee 10):* the outcome is a review entry in the rule's Domain Decision Record, in the Model decision record. The method records none. `pt.undecided.rule-review-outcome-record-not-defined` is no longer raised here.
3. Settled 7 December 2026 (Shared Operations other 20): both, this method at confirmation and then the correction method (guarantee 8). The journey follows it: the review is at stage 2 and the correction method at stage 5 (`FINAL-SET.md` pt-007).
4. How a team learns of a new version: no capability covers notice.
5. How a case a team chooses to share reaches the Technical Team, and whether any of the team's evidence may come with it (precondition 3).
6. How the method stays consistent with how domain agents propose rules: needs agreement from `tech-ai-agent-engineering`.
7. The method's content beyond guarantees 2 and 3 is a *Proposed* outline (entry, open question 7).
