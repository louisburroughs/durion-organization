---
id: tech:catalog/contract/ontology-rule-correction-method
status: accepted
steward: tech:role/ontology-methodologist
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: tech:capability/ontology-rule-correction-method
graph_nodes: [tech:capability/ontology-rule-correction-method]
sources:
  - tech:catalog/capability/ontology-rule-correction-method
  - tech:catalog/specification/ontology-rule-correction-method
  - tech:catalog/policy/product-teams-stay-accountable-for-their-ontologies
  - pt:catalog/contract/catalog-version-history
  - pt:catalog/capability/catalog-error-correction
  - pt:catalog/capability/change-impact-tracing
  - ontologies/technical/domain-models/domain-map.md
  - ontologies/technical/domain-models/context-map.md
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/product-team/domain-models/journey-map.md
  - ontologies/technical/domain-models/journey-map.md
  - guidelines/product-ontology/03-knowledge-authority.md
  - guidelines/product-ontology/08-how-to-build.md
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (pt-007)
  - ontologies/management/domain-models/reviews/open-register-2/confirm-apply/ROUND-3-OUTCOME.md (Q-126, confirmed in BOARD-ANSWERS.md)
  - ontologies/management/domain-models/reviews/open-register-3/FINAL-SET.md (tech3-036)
  - tech:catalog/contract/ontology-engineering-methods-to-catalog-stewardship-change-control-rule-correction-method
---

# Ontology rule correction method: capability contract

Promises Product Teams an approved method for correcting an accepted catalog or graph entry found wrong and tracing what was built on it, offered for them to adopt by choice; and promises that the method itself confirms, approves, corrects or requires nothing in a team's ontology. It sits in **Ontology engineering methods** (Technical Team, Knowledge Engineering). Written for `pt:journey/catalog-error-correction`, stage 5 (moved from stage 2, `FINAL-SET.md` pt-007). The outline of what the method covers is *Proposed* (entry, "What the method covers").

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| A method gap or a case for revision | What the current correction method does not cover, and where that was found | Ontology methodologist (`tech:role/ontology-methodologist`); from practice assessment (`tech:journey/wrong-rule-lesson-feedback`, stage 2) or a team's stated need | no | for a revision |
| A case a team has chosen to share | A rule found wrong that the method did not help catch, as far as the team chooses to show it | Catalog stewardship & change control (Product Team), only by the team's choice. *Proposed:* Open: no route is defined (entry, open question 5) | *Proposed:* Open: the team's evidence may hold personal data; whether any of it may come with the case is not defined | *Proposed:* Open |
| The rule correctness review method | How a team checks that a rule is right, which the correction method follows from | Ontology quality & validation tooling, same domain (`tech:capability/rule-correctness-review-method`; Ontology quality toolsmith, `tech:role/ontology-quality-toolsmith`) | no | for a revision |
| A drafted method revision | The proposed change to the method, with what it changes and why | An AI agent, drafting for the Ontology methodologist | no | for a revision |
| The Ontology methodologist's approval or decline | Whether the revision stands | Ontology methodologist | no | for a revision |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The approved correction method | How to correct an accepted catalog or graph entry found wrong and trace what was built on it, with its version | Catalog stewardship & change control, Product Team (cross-domain contract for "The method for correcting a wrong catalog entry"; event `tech:event/ontology-rule-correction-method/method-version-approved`): Catalog steward (`pt:role/catalog-steward`), Practitioner researcher (`pt:role/practitioner-researcher`) and Domain modeler (`pt:role/domain-modeler`) | no |
| *Proposed.* The correction method for agents | What domain agents need to pick up a corrected rule | Domain agent methods, Technical Team (row "knowledge-engineering method"). Open: the alignment needs agreement from `tech-ai-agent-engineering` (open question 5) | no |
| That a revision is declined | The drafted revision does not stand; the last approved version stays the method | Ontology methodologist | no |

## Preconditions

1. For a revision to stand: the Ontology methodologist has approved it (scenario "An approved correction method is available to Product Teams"; graph mode reason).
2. For a revision to be drafted: a method gap or case for revision is named (`tech:journey/wrong-rule-lesson-feedback`, stage 3; `tech:journey/ontology-method-development`, stage 1).
3. For a revision to draw on a team's case: the team has chosen to share it (scenario "A team's case reaches the method only by the team's choice"; `tech:journey/wrong-rule-lesson-feedback`, stage 2, gap). How it is shared is Open (open question 4).
4. *Proposed.* For the method to say from which moment the wrong version was in force: that moment is defined. Open (`pt:catalog/contract/catalog-version-history`, open question 2).

## Guarantees

1. Only an approved method version is offered to Product Teams; a drafted revision is never shown as the method (scenarios "An approved correction method is available to Product Teams" and "A drafted revision is not offered until it is approved").
2. *Proposed.* The approved method has a team correct an entry found wrong by a new version, keeping the wrong version in the history, and trace through its knowledge graph what was built on the entry before specifications, contracts, code and tool metadata follow (scenario "The method has a wrong entry corrected by a new version and its impact traced"; guide 3, Change control, Established; guide 8, step 21; `pt:catalog/contract/catalog-version-history`, guarantee 3).
3. The method confirms, approves, writes or changes nothing in a team's ontology; the team does that in its own catalog stewardship (scenario "The method corrects nothing in a team's catalog"; `tech:catalog/policy/product-teams-stay-accountable-for-their-ontologies`, points 1 and 2).
4. Following the method is required of no team; it binds teams only once Standards has approved it as a guideline (scenario "An approved correction method ...", last Then; Technical domain map, purpose and Decisions from review; policy, point 3).
5. Nothing of a team's case reaches the Technical Team, and no revision is drafted from it, unless the team has chosen to share it (scenario "A team's case reaches the method only by the team's choice").

Not promised, because nothing recorded supports it: any time to approve a revision; a notice to a team of a new version other than the method event `tech:event/ontology-rule-correction-method/method-version-approved` on its own row (settled, Q-126 and tech3-036); a step for telling customers given a wrong answer; when a catalog error counts as product risk.

## Error behaviour

Codes marked (existing) are in a team's `contracts/errors.md`; the others are new and are reported in the run notes.

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| The correction method is asked for and no version has been approved | `tech.not-ready.rule-correction-method-not-approved` | Nothing is offered as the method (guarantee 1) | Waits for, or asks the Ontology methodologist for, an approved version; corrects with guide 3's change control meanwhile |
| *Proposed.* A revision to approve, decline or read is not found | `tech.not-found.rule-correction-method-revision-not-found` | Nothing changes | Names the revision |
| The Ontology methodologist declines a revision | `tech.declined.rule-correction-method-revision-not-accepted` | The revision does not stand; the last approved version stays the method | Redrafts or drops the revision |
| The method is asked to confirm an error, approve or write a correction, trace or notify in a team's ontology, or to require a team to follow it | `tech.declined.outside-ontology-rule-correction-method` | Nothing in the team's ontology is changed, approved or required (guarantees 3 and 4) | The team acts in its own catalog stewardship; whether a rule is right goes to the rule correctness review method |
| *Proposed.* A revision is to draw on a team's case the team has not shared, or no route for a shared case is defined | `tech.undecided.correction-case-sharing-not-defined` | Nothing of the case is used (guarantee 5) | Stops and raises the open question; the team keeps its case |
| *Proposed.* The method is to include a step for telling customers given a wrong answer | `tech.undecided.wrong-answer-customer-notice-not-decided` | No such step is drafted | Stops and raises the open question (open question 3) |
| *Proposed.* The method is to say which graph types tracing follows in a product graph | `tech.undecided.product-graph-schema-not-agreed` (existing) | No type is stated on an assumption | Stops and raises the open question |
## Rules enforced

- `tech:catalog/policy/product-teams-stay-accountable-for-their-ontologies` (points 1 to 3): guarantees 3 and 4, and `tech.declined.outside-ontology-rule-correction-method`.
- `pt:catalog/policy/catalog-updated-before-behavior-changes` and guide 3, Change control (Established): guarantee 2, the order the method describes.
- `pt:catalog/policy/domain-agents-propose-stewards-decide`: guarantee 3, the corrected meaning is the team's steward's to approve.
- Technical domain map, "Only standards approved by the Management Team's Standards subdomain are binding" (no catalog entry): guarantee 4.

## Related capabilities

Edges to other capabilities of `pt:journey/catalog-error-correction` only. Report only; proposed.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| `pt:capability/rule-correctness-review` | precedes | `tech:capability/ontology-rule-correction-method` | Review at stage 2, "Confirmation against evidence"; the method is offered at stage 5, "Correction of the entry" (decided 9 December 2026, `FINAL-SET.md` pt-007; earlier both were at stage 2 as `parallel_with`) |
| `tech:capability/ontology-rule-correction-method` | parallel_with | `pt:capability/catalog-error-correction` | Both used at stage 5; the method is optional coaching during the correction. Not `requires`: no precondition of Catalog error correction rests on the method (`pt:catalog/contract/catalog-error-correction`, preconditions 1 to 4). Earlier shown as `precedes` (stage 2, then stage 5) |

## Links

- Capability entry: [`../capabilities/ontology-rule-correction-method.md`](../capabilities/ontology-rule-correction-method.md)
- Specification: [`../specifications/ontology-rule-correction-method.feature`](../specifications/ontology-rule-correction-method.feature)
- Rules: [`product-teams-stay-accountable-for-their-ontologies`](../policies/product-teams-stay-accountable-for-their-ontologies.md); Product Team: [`catalog-updated-before-behavior-changes`](../../../product-team/knowledge-catalog/policies/catalog-updated-before-behavior-changes.md), [`domain-agents-propose-stewards-decide`](../../../product-team/knowledge-catalog/policies/domain-agents-propose-stewards-decide.md)
- Decisions: Technical domain map, Knowledge Engineering; Decisions from review "Who approves technical standards?" and "Where does the method for checking that an ontology rule is right ... come from?"
- Cross-domain contracts it relies on: [`ontology-engineering-methods-to-catalog-stewardship-change-control-rule-correction-method`](ontology-engineering-methods-to-catalog-stewardship-change-control-rule-correction-method.md) (draft; third open register, tech3-036), which carries the method and its event `tech:event/ontology-rule-correction-method/method-version-approved` to Catalog stewardship & change control. The row "ontology methods, coaching" is not widened.

## Open questions

1. **Receiving subdomain.** Settled 10 December 2026 (third open register, tech3-036, agreed by `pt-product-ontology`): a new row Ontology engineering methods → Catalog stewardship & change control, with its own cross-domain contract; the "ontology methods, coaching" contract is not widened. Still to do: the Product Team side adds the `consumes` entry.
2. Which moment a version is in force from, and so what "since when" means (precondition 4).
3. Whether and how customers given a wrong answer are told (gap, `pt:journey/catalog-error-correction`, stage 7).
4. How a case a team chooses to share reaches the Technical Team, and whether any of the team's evidence may come with it (precondition 3).
5. How domain agents pick up a corrected rule: needs agreement from `tech-ai-agent-engineering` (`tech:journey/wrong-rule-lesson-feedback`, stage 4, gap).
6. How a team learns of a new approved version: settled 10 December 2026 (open-register-2 `confirm-apply/ROUND-3-OUTCOME.md` Q-126, confirmed by The Board): a Product Team learns of a revised or withdrawn method from the method events on the existing row "ontology methods, coaching", and the notice binds no team. `tech.undecided.ontology-method-change-notice-not-defined` is no longer cited and retires with no replacement. With open question 1 settled (tech3-036), approval emits `tech:event/ontology-rule-correction-method/method-version-approved` on the new row.
7. Guarantee 2 rests on a *Proposed* outline drawn from Established guidance; the method's content is not agreed.
