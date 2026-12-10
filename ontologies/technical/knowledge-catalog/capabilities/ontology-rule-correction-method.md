---
id: tech:catalog/capability/ontology-rule-correction-method
status: draft
steward: TBD
version: 0.1.0
graph_nodes: [tech:capability/ontology-rule-correction-method]
sources:
  - ontologies/technical/knowledge-graph/graph.yaml (candidate capability, its mode, secondary mode and mode reason, accountable and contributing roles, and its relations to pt:subdomain/catalog-stewardship-change-control, tech:subdomain/domain-agent-methods and tech:subdomain/ontology-quality-validation-tooling; none agreed)
  - ontologies/technical/domain-models/domain-map.md (Knowledge Engineering, "Each Product Team remains accountable for its own ontology"; Ontology engineering methods; Ontology quality & validation tooling; Decisions from review "Who approves technical standards?" and "Where does the method for checking that an ontology rule is right, not only consistent, come from?")
  - ontologies/technical/domain-models/context-map.md (section 1, "quality criteria" and "knowledge-engineering method"; section 2, "Knowledge Engineering → Product Teams, Open host service"; section 4, "Ontology engineering methods | ontology methods, coaching | Out to the team")
  - ontologies/product-team/domain-models/context-map.md (Technical Team, "Domain modeling & context mapping | ontology methods, coaching | Into the Product Team")
  - ontologies/product-team/domain-models/journey-map.md (Correcting a wrong catalog entry, stages 2, 3, 5, 7 and 8 with their gaps)
  - ontologies/technical/domain-models/journey-map.md (Handling a faulty or withdrawn shared model, stage 4; Learning from a rule found wrong, stages 1 to 4 with their gaps)
  - guidelines/product-ontology/03-knowledge-authority.md (Change control, Established)
  - guidelines/product-ontology/08-how-to-build.md (step 21, "Keep it current")
  - tech:catalog/policy/product-teams-stay-accountable-for-their-ontologies
  - pt:catalog/capability/catalog-error-correction
  - pt:catalog/contract/catalog-version-history
  - pt:catalog/capability/change-impact-tracing
  - tech:catalog/capability/knowledge-graph-and-catalog-method
  - ontologies/management/domain-models/decisions-steward-survey.md (Shared Operations other 20)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Product Ontology 12)
  - ontologies/management/domain-models/reviews/survey-knock-on/conflicts/OUTCOME.md (conflict 18)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (pt-007)
  - ontologies/management/domain-models/reviews/open-register-2/confirm-apply/ROUND-3-OUTCOME.md (Q-126, confirmed in BOARD-ANSWERS.md)
  - ontologies/management/domain-models/reviews/open-register-3/FINAL-SET.md (tech3-036)
  - tech:catalog/contract/ontology-engineering-methods-to-catalog-stewardship-change-control-rule-correction-method
---

# Ontology rule correction method

Provides the method for correcting a catalog or graph entry found to be wrong after acceptance and tracing what was built on it (graph description, meaning unchanged).

This is a candidate capability (`props.status: candidate`, `basis: proposal` in the graph). Nothing in this entry is agreed until its steward approves it.

## Where it sits

Subdomain **Ontology engineering methods**, in the Technical Team's **Knowledge Engineering** domain (`tech:subdomain/ontology-engineering-methods`): "The domain-first lifecycle: strategic domain modeling, decomposition and context mapping, the knowledge graph and the authoritative catalog" (Technical domain map). Knowledge Engineering supplies "methods and tooling for building product ontologies. Each Product Team remains accountable for its own ontology." The subdomain says where the responsibility sits; it does not act.

It is the correction half of a pair. The method for **checking that a rule is right** is a different capability, in **Ontology quality & validation tooling** (`tech:capability/rule-correctness-review-method`), and the review itself sits in the Product Team's **Catalog stewardship & change control** (Technical domain map, Decisions from review, "Where does the method for checking that an ontology rule is right ... come from?"). The graph names this subdomain as "source of the method for checking that a rule is right, the means of finding the rules to correct". Inside Knowledge Engineering the subdomains share a model (shared kernel, Technical context map, section 2).

The graph relates the capability to:

- **Catalog stewardship & change control** (Product Team): "application of the method to correct the product's own catalog". Decided 10 December 2026 (third open register, tech3-036): a row of its own, "The method for correcting a wrong catalog entry", carries the method there, with the cross-domain contract [`ontology-engineering-methods-to-catalog-stewardship-change-control-rule-correction-method`](../contracts/ontology-engineering-methods-to-catalog-stewardship-change-control-rule-correction-method.md); the row "ontology methods, coaching" to **Domain modeling & context mapping** is not widened (open question 1).
- **Domain agent methods** (Technical Team, AI & Agent Engineering): "alignment of agents' pick-up of a corrected rule". Row "Ontology engineering methods | Domain agent methods | knowledge-engineering method" (Technical context map, section 1); coupling is a partnership (section 2).

The coupling with Product Teams is an **open host service**: "Methods, templates and coaching. Each team stays accountable for its own ontology" (Technical context map, section 2).

## Roles

Candidates from the graph; none is agreed.

- **Accountable:** Ontology methodologist (`tech:role/ontology-methodologist`).
- **Contributing:** Ontology quality toolsmith (`tech:role/ontology-quality-toolsmith`), "Link to the rule-correctness review method and the tooling that finds rules to correct"; Agent methods engineer (`tech:role/agent-methods-engineer`), "Alignment of agents' pick-up of a corrected rule".
- Named with it at stage 2 of `pt:journey/catalog-error-correction` (Confirmation against evidence): the Catalog steward (`pt:role/catalog-steward`), Practitioner researcher (`pt:role/practitioner-researcher`) and Domain modeler (`pt:role/domain-modeler`), Product Team, who apply the method to their own catalog.

## How it is done

Candidate, from the graph: mode **AI-led and human-approved**, secondary **deterministic**; provider **in-house**. Reason given there: "Tracing what was built on an entry is mechanical and AI can draft the method; a role holder approves it." So an AI agent may draft a **method revision** (term in the Technical glossary); it stands, and is offered to Product Teams, only once a person holding the Ontology methodologist role has approved it. The mechanical tracing is something the method describes and a Product Team carries out on its own catalog (Change impact tracing, `pt:capability/change-impact-tracing`); the Technical Team runs nothing on a team's ontology.

## What the method covers

*Proposed* outline, drawn from Established guidance and the Product Team's written capabilities, not from a decision:

1. Confirm the error against evidence, with the rule correctness review method (`pt:journey/catalog-error-correction`, stage 2; Technical domain map, Decisions from review).
2. Establish when the wrong version was in force, from the catalog history (`pt:journey/catalog-error-correction`, stage 3; `pt:catalog/contract/catalog-version-history`).
3. Correct by a new version and keep the wrong one: "Retire, don't delete" (guide 8, step 21, point 3); the wrong version stays in the history (`pt:catalog/contract/catalog-version-history`, guarantee 3).
4. Trace what was built on the entry through the knowledge graph, then update specifications, contracts, tests, code and tool metadata (guide 3, Change control, steps 4 and 5, Established).

## Starts when

- In `pt:journey/catalog-error-correction` (stage 5, "Correction of the entry", decided 9 December 2026, `FINAL-SET.md` pt-007; earlier stage 2, "Confirmation against evidence"): a rule review, incident, support question or customer dispute has shown that an approved catalog entry may be wrong (journey trigger and stage 1), and the Product Team is offered the method after its rule correctness review (`pt:capability/rule-correctness-review`); using it is optional. Written for this journey.
- In the Technical Team's own journeys: a governing team has found a shared model faulty and each adopting team corrects its catalog (`tech:journey/shared-model-fault-or-withdrawal`, stage 4); or a Product Team's catalog steward has found an accepted rule wrong that the method did not catch, and the methods are to be revised (`tech:journey/wrong-rule-lesson-feedback`, stages 1 and 3).

## Ends when

*Proposed* boundary, drawn from the graph description and the journeys, not from a decision: an approved version of the method is available to Product Teams, saying how to correct an accepted catalog or graph entry found wrong and how to trace what was built on it. Applying it (confirming the error, approving the corrected meaning, writing the new version, tracing the impact, telling what relies on the entry) is not this capability: it sits in the Product Team's Catalog stewardship & change control (`pt:capability/rule-correctness-review`, `pt:capability/catalog-error-correction`, `pt:capability/catalog-version-history`, `pt:capability/change-impact-tracing`).

## Exceptions

Settled by a domain map, a context map, a recorded decision, the guidelines or a catalog rule:

- **The method corrects nothing itself.** The Technical Team does not change a product's ontology; the team confirms, approves and corrects ([policy](../policies/product-teams-stay-accountable-for-their-ontologies.md), points 1 and 2; graph relation "application of the method to correct the product's own catalog").
- **A revision stands only when approved.** An AI-drafted revision is not offered until the Ontology methodologist has approved it (graph mode reason).
- **The method is not binding.** "Only standards approved by the Management Team's Standards subdomain are binding" (Technical domain map, purpose and Decisions from review). A team adopts the method because it helps (open host service; policy, point 3).
- **Checking that a rule is right is not this method.** It comes from Ontology quality & validation tooling (Decisions from review).
- **Review at confirmation, then this method offered.** A Product Team correcting a catalog error uses the rule correctness review method at confirmation (required) and is offered this method for the correction and tracing; the Product Team stays accountable for its catalog (decided 7 December 2026, Management survey decisions, Shared Operations other 20). This method is offered coaching, optional, and not a blocking check: a team may correct without it and record that it did (decided 7 December 2026, Product Team survey decisions, Product Ontology 12; confirmed 9 December 2026, conflict 18). It is marked optional on the Product Team's journey (`props.optional: true`); no Product Team catalog file changes. Decided 9 December 2026 (`FINAL-SET.md` pt-007): in `pt:journey/catalog-error-correction` the optional `uses` edge to this capability moves from stage 2 to stage 5 ("Correction of the entry"), keeping `props.optional: true`, with no new node; stage 2 keeps the required review capability. The method is coaching during the correction, so stage 5 fits.
- **A team's case is shared only by its choice.** "Whether the team shares the case is the Product Team's choice" (`tech:journey/wrong-rule-lesson-feedback`, stage 2, gap). No revision is drafted from a case the team has not shared.

Not settled; each is an open question:

- What "since when" means (2).
- Whether and how customers given a wrong answer are told (3).
- How a shared case reaches the Technical Team (5).

## Rules it depends on

- [Product Teams stay accountable for their own ontologies](../policies/product-teams-stay-accountable-for-their-ontologies.md) (Technical Team, draft, application policy), points 1 to 3.
- [The catalog is updated before the product's behaviour changes](../../../product-team/knowledge-catalog/policies/catalog-updated-before-behavior-changes.md) (Product Team, draft): the order the method describes.
- [Domain agents propose; human stewards decide meaning](../../../product-team/knowledge-catalog/policies/domain-agents-propose-stewards-decide.md) (Product Team, draft): the corrected meaning is the team's steward's to approve.
- Guide 3, Change control (Established), and guide 8, step 21. Recorded in `guidelines/product-ontology/`; no catalog entry.
- No law is stated here. Whether any US federal or state law (states not listed) or Canadian law requires a business to correct or disclose a wrong rule its product applied has no source in the RAG (`pt:catalog/capability/catalog-error-correction`, open question 11).

## Used by

| Journey | Stage |
| --- | --- |
| `pt:journey/catalog-error-correction`, Correcting a wrong catalog entry | 5, Correction of the entry (moved from stage 2, `FINAL-SET.md` pt-007; written for this one) |
| `tech:journey/shared-model-fault-or-withdrawal`, Handling a faulty or withdrawn shared model | 4, Correction in each adopting product |
| `tech:journey/wrong-rule-lesson-feedback`, Learning from a rule found wrong | 1, Review and correction in the product; 3, Revision of the review and correction methods |

Only the first journey was examined in full; the other two were read for their stages and gaps.

## Specification

[`../specifications/ontology-rule-correction-method.feature`](../specifications/ontology-rule-correction-method.feature)

## Contract

[`../contracts/ontology-rule-correction-method.md`](../contracts/ontology-rule-correction-method.md) (draft). The cross-domain contract for the row "The method for correcting a wrong catalog entry": [`../contracts/ontology-engineering-methods-to-catalog-stewardship-change-control-rule-correction-method.md`](../contracts/ontology-engineering-methods-to-catalog-stewardship-change-control-rule-correction-method.md) (draft).

## Personal data

None in the method. The evidence a team uses to confirm an error may hold personal data (an agent's action trail, a customer's question); it stays in the Product Team and never reaches the method (`pt:catalog/capability/catalog-error-correction`, open question 8).

## Open questions

1. **Receiving subdomain.** Settled 10 December 2026 (third open register, tech3-036, agreed by `pt-product-ontology`): Catalog stewardship & change control receives the method on a new row, Technical side "Ontology engineering methods | The method for correcting a wrong catalog entry (approved versions, including revised or withdrawn ones), offered after the team's rule correctness review; using it is optional | Out to the team", Product Team side "Catalog stewardship & change control | The method for correcting a wrong catalog entry | Into the Product Team", with its own cross-domain contract; the existing contract to Domain modeling & context mapping is not widened. Still to do: `context-map-cartographer` draws both rows, and `pt-product-ontology` adds the `consumes` entry for the event.
2. **"Since when."** The method has teams establish when the wrong version was in force, and a version is in force from its release (Product Team Product Evolution 16; `pt:catalog/contract/catalog-version-history`, guarantee 7; open register 2, confirmation 16, so no code is raised for it).
3. **Customers given a wrong answer.** Whether and how they are told is not decided (gap, `pt:journey/catalog-error-correction`, stage 7). The method has no step for it.
4. **Notice of a revised method.** Settled 10 December 2026 (second confirmation cycle, open-register-2 `confirm-apply/ROUND-3-OUTCOME.md` Q-126, confirmed by The Board): a Product Team learns of a revised or withdrawn method from the method events on the existing row "ontology methods, coaching", and the notice binds no team; `tech.undecided.ontology-method-change-notice-not-defined` is no longer cited and retires with no replacement. With open question 1 settled (tech3-036), approving a version emits `tech:event/ontology-rule-correction-method/method-version-approved` on the new row; a withdrawal is a version that withdraws the method.
5. **Shared cases.** No route is defined for a case a team chooses to share (`tech:journey/wrong-rule-lesson-feedback`, stage 2, gap); no capability names the root-cause step.
6. **Agents' pick-up of a corrected rule.** The graph relates the method to Domain agent methods; the alignment is a gap needing agreement from `tech-ai-agent-engineering` (`tech:journey/wrong-rule-lesson-feedback`, stage 4).
7. **Product graph types.** Tracing through a product graph rests on node and edge types not yet agreed (`tech.undecided.product-graph-schema-not-agreed`).
8. **Risk.** When a catalog error counts as product risk to report to Enterprise risk is not stated (gap, `pt:journey/catalog-error-correction`, stage 8); the method says nothing on it.
9. **Role question, parked:** who holds the Ontology methodologist role belongs in the Management domain map's open questions.
