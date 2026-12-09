---
id: tech:catalog/capability/rule-correctness-review-method
status: draft
steward: TBD
version: 0.1.0
graph_nodes: [tech:capability/rule-correctness-review-method]
sources:
  - ontologies/technical/knowledge-graph/graph.yaml (candidate capability, its description, mode and mode reason, accountable and contributing roles, and its relations to pt:subdomain/catalog-stewardship-change-control and tech:subdomain/ontology-engineering-methods; none agreed)
  - ontologies/technical/domain-models/domain-map.md (Knowledge Engineering; Ontology quality & validation tooling, "Also the method for checking that a rule is right"; purpose, "Demonstrate, don't police"; Decisions from review "Who approves technical standards?" and "Where does the method for checking that an ontology rule is right, not only consistent, come from?")
  - ontologies/technical/domain-models/context-map.md (section 2, "Knowledge Engineering → Product Teams, Open host service"; section 4, "Ontology quality & validation tooling | The method for checking that a rule is right | Out to the team")
  - ontologies/product-team/domain-models/domain-map.md (Catalog stewardship & change control; Decisions from review, the same question)
  - ontologies/product-team/domain-models/context-map.md (Technical Team, "Catalog stewardship & change control | The method for checking that a rule is right | Into the Product Team")
  - ontologies/product-team/domain-models/journey-map.md (Reviewing that approved rules are right in practice, trigger, outcome and stages 1 to 4 with the stage 1 gap)
  - ontologies/technical/domain-models/journey-map.md (Learning from a rule found wrong, stages 1 and 3)
  - guidelines/product-ontology/06-quality.md (Measures; "AI-generated work stays subject to human accountability"; Proposed)
  - tech:catalog/policy/product-teams-stay-accountable-for-their-ontologies
  - pt:catalog/capability/rule-correctness-review
  - pt:catalog/contract/rule-correctness-review
  - pt:catalog/policy/domain-agents-propose-stewards-decide
  - pt:catalog/policy/evidence-becomes-knowledge-only-through-the-catalog
  - tech:catalog/capability/ontology-rule-correction-method
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Product Ontology 12)
  - ontologies/management/domain-models/decisions-steward-survey.md (Shared Operations other 20)
  - ontologies/management/domain-models/reviews/survey-knock-on/conflicts/OUTCOME.md (conflict 18)
---

# Rule correctness review method

Provides the method a catalog steward uses to check that an ontology rule is right, not only consistent with the rest of the ontology (graph description, meaning unchanged).

This is a candidate capability (`props.status: candidate`, `basis: map` in the graph). Nothing in this entry is agreed until its steward approves it.

## Where it sits

Subdomain **Ontology quality & validation tooling**, in the Technical Team's **Knowledge Engineering** domain (`tech:subdomain/ontology-quality-validation-tooling`): "Tooling that measures product ontologies' coverage, freshness and consistency. Also the method for checking that a rule is right" (Technical domain map). Knowledge Engineering supplies "methods and tooling for building product ontologies. Each Product Team remains accountable for its own ontology." The subdomain says where the responsibility sits; it does not act.

Recorded decision (Technical and Product Team domain maps, Decisions from review, "Where does the method for checking that an ontology rule is right, not only consistent, come from?"): "The method is supplied from the Technical Team's **Ontology quality & validation tooling**. The review itself sits in the Product Team's **Catalog stewardship & change control**." So this capability supplies the method; it reviews no rule. The review is `pt:capability/rule-correctness-review`.

The graph relates the capability to:

- **Catalog stewardship & change control** (Product Team): "the review done by the product's catalog steward with the method". The context maps carry it: "Ontology quality & validation tooling | The method for checking that a rule is right | Out to the team" (Technical context map, section 4) and "Catalog stewardship & change control | The method for checking that a rule is right | Into the Product Team" (Product Team context map). The coupling is an **open host service**: "Methods, templates and coaching. Each team stays accountable for its own ontology" (Technical context map, section 2). The cross-domain contract for this row is written with this entry.
- **Ontology engineering methods** (Technical Team, same domain): "source of the correction method used when the review finds a rule wrong" (`tech:capability/ontology-rule-correction-method`). Inside Knowledge Engineering the subdomains share a model.

## Roles

Candidates from the graph; none is agreed.

- **Accountable:** Ontology quality toolsmith (`tech:role/ontology-quality-toolsmith`).
- **Contributing:** Ontology methodologist (`tech:role/ontology-methodologist`), "Correction method used when a review finds a rule wrong"; Agent methods engineer (`tech:role/agent-methods-engineer`), "Consistency with how domain agents propose rules for stewards".
- Named with it at stage 3 of `pt:journey/rule-correctness-review` (Review against the method): the Catalog steward (`pt:role/catalog-steward`), Practitioner researcher (`pt:role/practitioner-researcher`) and Domain modeler (`pt:role/domain-modeler`), Product Team, who apply the method to their own rules.

## How it is done

Candidate, from the graph: mode **AI-assisted**; provider **in-house**. Reason given there: "Whether a rule is right, not merely consistent, rests on human domain judgement, so the method is designed by a person with AI help." So AI may help draft the method or a revision of it, in a session a person is driving; a version is the method only once a person holding the Ontology quality toolsmith role has set it. The Technical Team runs nothing on a team's ontology ([policy](../policies/product-teams-stay-accountable-for-their-ontologies.md), point 2).

## What the method covers

*Proposed* outline, drawn from the Product Team's written review and the journey, not from a decision:

1. Start from an approved rule and a stated reason: a due review, or a flag from coverage or freshness measures (`pt:journey/rule-correctness-review`, trigger and stage 1; `pt:catalog/contract/rule-correctness-review`, preconditions 1 and 2). The method carries the criteria by which a team picks rules for review (decided 7 December 2026, Product Ontology 12); what the criteria say is not yet written.
2. Weigh the rule against practitioner evidence and real cases, each with its provenance; consistency with the rest of the catalog is never enough on its own (graph description; `pt:catalog/contract/rule-correctness-review`, guarantee 3).
3. AI may gather and compare the evidence; a person judges (`pt:catalog/policy/domain-agents-propose-stewards-decide`, point 2; guide 6, "AI-generated work stays subject to human accountability", Proposed).
4. End with one of the review's outcomes: confirmed, passed to Catalog error correction, or passed to remodeling (`pt:journey/rule-correctness-review`, outcome; names *Proposed* in the Product Team's entry). A rule found wrong is corrected with the correction method from Ontology engineering methods, not with this one.

## Starts when

- In `pt:journey/rule-correctness-review` (stage 3, "Review against the method"): a Product Team reviews an approved rule because a review is due or the rule is flagged by coverage or freshness measures, and takes up the method alongside its rule correctness review (`pt:capability/rule-correctness-review`, same stage). Written for this journey.
- A revision of the method is needed: in the Technical Team's journey `tech:journey/wrong-rule-lesson-feedback`, a Product Team's catalog steward has found an accepted rule wrong that the method did not catch (stage 1), and the review and correction methods are revised (stage 3). Read for its stages only.

## Ends when

*Proposed* boundary, drawn from the graph description and the decision above: a version of the method, set by the Ontology quality toolsmith, is available to Product Teams, saying how a catalog steward checks that a rule is right in practice. Applying it (gathering evidence, judging, recording the outcome, correcting a wrong rule) is not this capability: it sits in the Product Team's Product Ontology domain (`pt:capability/rule-correctness-review`, `pt:capability/practitioner-interviews-and-observation`, `pt:capability/catalog-error-correction`, `pt:capability/catalog-version-history`, `pt:capability/model-decision-record`).

## Exceptions

Settled by a domain map, a context map, a recorded decision, the guidelines or a catalog rule:

- **The method judges no rule.** The review and its judgement sit in Catalog stewardship & change control (Decisions from review); the Technical Team confirms, corrects or changes nothing in a team's ontology ([policy](../policies/product-teams-stay-accountable-for-their-ontologies.md), points 1 and 2).
- **A version stands only when a person has set it.** AI helps draft; the Ontology quality toolsmith sets the method (graph mode reason).
- **The method is not binding.** "Only standards approved by the Management Team's Standards subdomain are binding" (Technical domain map, purpose and Decisions from review "Who approves technical standards?"). The row is an open host service, never an approval gate (policy, point 3).
- **Consistent is not right.** The method never lets a rule pass on consistency alone (graph description, "not only consistent"); the consistency checks are a different capability (`tech:capability/ontology-consistency-checking`).
- **Correcting is not this method.** A rule found wrong is corrected with the method from Ontology engineering methods (graph relation; `tech:capability/ontology-rule-correction-method`).
- **A team's case is shared only by its choice.** Whether the team shares a case is the Product Team's choice (`tech:journey/wrong-rule-lesson-feedback`, stage 2, gap).
- **It governs a review, and a team may review without it.** The method governs a rule review in Catalog stewardship & change control; the team picks rules by the method's criteria, and may review without the method, recording that it did (decided 7 December 2026, Product Team survey decisions, Product Ontology 12).
- **It is the method at confirmation when a team corrects a catalog error.** A Product Team correcting a catalog error uses this method at confirmation (stage 2 of `pt:journey/catalog-error-correction`), and is then offered the ontology rule correction method (optional coaching, not a blocking check) for the correction and tracing; this review method is the required one; the Product Team stays accountable for its catalog (decided 7 December 2026, Management survey decisions, Shared Operations other 20; confirmed 9 December 2026, conflict 18).

Not settled; each is an open question:

- What the selection criteria say (1).
- Where a review outcome, especially a confirmation, is recorded (2).
- How a team learns of a new version (4).
- How a shared case reaches the Technical Team (5).

## Rules it depends on

- [Product Teams stay accountable for their own ontologies](../policies/product-teams-stay-accountable-for-their-ontologies.md) (Technical Team, draft, application policy), points 1 to 3.
- [Domain agents propose; human stewards decide meaning](../../../product-team/knowledge-catalog/policies/domain-agents-propose-stewards-decide.md) (Product Team, draft): the method leaves the judgement to a person.
- [Evidence becomes approved knowledge only through the catalog](../../../product-team/knowledge-catalog/policies/evidence-becomes-knowledge-only-through-the-catalog.md) (Product Team, draft): evidence weighed by the method does not become a rule through it.
- Technical and Product Team domain maps, Decisions from review: the method from Ontology quality & validation tooling, the review in Catalog stewardship & change control. No catalog entry restates it; no new policy is written here.
- No law is stated. Whether any US federal or state law (states not listed) or Canadian law requires a business to check that rules its product applies are right has no source in the RAG (`pt:catalog/capability/rule-correctness-review`, open question 10).

## Used by

| Journey | Stage |
| --- | --- |
| `pt:journey/rule-correctness-review`, Reviewing that approved rules are right in practice | 3, Review against the method (written for this one) |
| `tech:journey/wrong-rule-lesson-feedback`, Learning from a rule found wrong | 1, Review and correction in the product; 3, Revision of the review and correction methods |

Only the first journey was examined in full; the second was read for its stages and gaps.

## Specification

[`../specifications/rule-correctness-review-method.feature`](../specifications/rule-correctness-review-method.feature)

## Contract

[`../contracts/rule-correctness-review-method.md`](../contracts/rule-correctness-review-method.md) (draft)

Cross-domain: [`../contracts/ontology-quality-validation-tooling-to-catalog-stewardship-change-control-method-for-checking-that-a-rule-is-right.md`](../contracts/ontology-quality-validation-tooling-to-catalog-stewardship-change-control-method-for-checking-that-a-rule-is-right.md) (draft)

## Personal data

None in the method. The evidence a team weighs (a practitioner's account, a customer's question, an incident's details) may hold personal data; it stays in the Product Team and never reaches the method (`pt:catalog/contract/rule-correctness-review`, open question 5).

## Open questions

1. **What the selection criteria say.** Decided 7 December 2026 (Product Ontology 12): the team picks rules for review by the method's criteria. What they weigh (risk, age, use) is not yet written (gap, `pt:journey/rule-correctness-review`, stage 1); until it is, the method states no criterion on an assumption (code `pt.undecided.rule-review-selection-not-defined`, which can retire once the criteria are written).
2. **Where the outcome is recorded.** Stage 4 records it in Catalog version history and Model decision record, but Catalog version history records only approved meaning; where a confirmation is recorded is not defined (`pt:catalog/contract/rule-correctness-review`, open question 3). The method names no place.
3. **Which method at stage 2 of `pt:journey/catalog-error-correction`.** Decided 7 December 2026 (Shared Operations other 20): this method at confirmation, then the ontology rule correction method (Exceptions). The journey's stage 2 still uses the correction method in the graph; the graph change is for the Product Team's steward (needs agreement from `pt-product-ontology`).
4. **Notice of a new version.** How a team learns that the method changed is not defined; no capability covers it.
5. **Shared cases.** No route is defined for a case a team chooses to share (`tech:journey/wrong-rule-lesson-feedback`, stage 2, gap).
6. **Agents' rule proposals.** The graph relates the Agent methods engineer for "consistency with how domain agents propose rules for stewards"; how the two methods are kept consistent is not recorded. Needs agreement from `tech-ai-agent-engineering`.
7. **The outline is Proposed.** The method's content is not agreed.
8. **Role question, parked:** who holds the Ontology quality toolsmith role belongs in the Management domain map's open questions.
