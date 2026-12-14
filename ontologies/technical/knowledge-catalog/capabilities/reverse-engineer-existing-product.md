---
id: tech:catalog/capability/reverse-engineer-existing-product
status: draft
steward: TBD
version: 0.1.0
graph_nodes: [tech:capability/reverse-engineer-existing-product]
sources:
  - ontologies/technical/knowledge-graph/graph.yaml (candidate capability, its mode, mode reason, accountable and contributing roles, and its relations to pt:subdomain/knowledge-acquisition-practitioner-research, pt:subdomain/domain-modeling-context-mapping, pt:subdomain/product-engineering, tech:subdomain/specification-contract-methods and tech:subdomain/ontology-quality-validation-tooling; none agreed)
  - ontologies/technical/domain-models/domain-map.md (Decisions from review "Is there a method for building an ontology from a product that already exists (its code, decision records, stories and business-rule documents)?"; Knowledge Engineering; purpose, "Practices and tooling, not execution")
  - ontologies/technical/domain-models/context-map.md (design principles 1 and 2; section 2, open host service; section 4, "Ontology engineering methods | ontology methods, coaching | Out to the team")
  - ontologies/product-team/domain-models/context-map.md (Technical Team, "Domain modeling & context mapping | ontology methods, coaching | Into the Product Team")
  - ontologies/product-team/domain-models/journey-map.md (Building the ontology of an existing product, stages 5, 7, 8, 12 and 13, and the gap at stage 13)
  - ontologies/technical/domain-models/journey-map.md (Developing an ontology engineering method, stage 3)
  - guidelines/product-ontology/README.md (rules 2, 5, 6, 10 and 11)
  - guidelines/product-ontology/08-how-to-build.md (step 3, inventory columns and currency; step 16, separating business meaning from technical choice)
  - tech:rag/research-note-positivity-ontology-repository-reverse-engineering (what reverse engineering Positivity's ontology repository, `durion`, found; evidence only)
  - tech:catalog/policy/product-teams-stay-accountable-for-their-ontologies
  - tech:catalog/policy/tools-development-sandboxes-are-non-production
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Product Ontology 17)
  - ontologies/management/domain-models/reviews/open-register-2/confirm-apply/ROUND-3-OUTCOME.md (Q-126, confirmed in BOARD-ANSWERS.md)
  - ontologies/management/domain-models/reviews/open-register-3/FINAL-SET.md (P-69, tech3-052)
  - ontologies/management/domain-models/reviews/open-register-4/BOARD-ANSWERS.md (C-05)
---

# Reverse engineer existing product

Maintains the method and tooling for turning an existing product's code, decision records, stories and business-rule documents into ontology drafts that the Product Team reviews and agrees (graph description).

## Where it sits

Subdomain **Ontology engineering methods**, in the Technical Team's **Knowledge Engineering** domain. Recorded decision (Technical domain map, Decisions from review): "**Yes, a new Technical Team capability, *Reverse engineer existing product***, in **Ontology engineering methods**: the method and tooling for turning an existing product's artifacts into ontology drafts. Product Teams use it when they inventory and model an existing product (the Workshop case for Positivity), through the existing ontology-methods link." The subdomain says where the responsibility sits; it does not act.

The "existing ontology-methods link" is the row "Ontology engineering methods | ontology methods, coaching | Out to the team" (Technical context map, section 4), received in the Product Team's **Domain modeling & context mapping**. The graph also relates the capability to the Product Team's **Knowledge acquisition & practitioner research** ("Inventory of the existing product's artifacts as evidence") and **Product engineering** ("Source of the existing code, decision records, stories and business-rule documents"), which that row does not reach (open question 3). Inside Knowledge Engineering (shared kernel) it draws on **Specification & contract methods** ("Conversion of recovered stories and decision records into capabilities and decision records") and **Ontology quality & validation tooling** ("Checking of recovered rules against the running product").

## Roles

Candidates from the graph; none is agreed.

- **Accountable:** Ontology methodologist (`tech:role/ontology-methodologist`).
- **Contributing:** Specification practice coach (`tech:role/specification-practice-coach`): "Method for recovering capabilities and specifications from stories and decision records"; Practitioner research methodologist (`tech:role/practitioner-research-methodologist`): "Treatment of existing artifacts as evidence alongside practitioner research"; Ontology quality toolsmith (`tech:role/ontology-quality-toolsmith`): "Tooling for checking recovered rules and drafts for consistency".
- Named with it in `pt:journey/existing-product-ontology-build`: the Domain modeler (`pt:role/domain-modeler`), Product engineer (`pt:role/product-engineer`), Practitioner researcher (`pt:role/practitioner-researcher`), Catalog steward (`pt:role/catalog-steward`) and Contract and tool curator (`pt:role/contract-and-tool-curator`), Product Team, who review and agree the drafts.

## How it is done

Candidate, from the graph: mode **AI-led and human-approved**; provider **in-house**. Reason given there: "AI produces ontology drafts from code and documents; the method and its outputs need a person's review before a Product Team relies on them." So there are two approval points: a **method revision** (*Proposed* name) stands only once the Ontology methodologist has approved it; and the **ontology drafts** (*Proposed* name) the tooling produces enter the team's working drafts only once a person in the Product Team has reviewed them. That review is the team's own, not a Technical Team gate.

## Starts when

- In `pt:journey/existing-product-ontology-build`: at stage 5 ("Inventory of existing artifacts"), once the bundle is set up (stage 4); and again at stages 7 (domain map), 8 (context map), 12 (capabilities and specifications) and 13 (rules, decision records and state models), each time drafting from the artifacts that bear on that stage.
- For the method itself: when a method gap is drafted into a revision (`tech:journey/ontology-method-development`, stage 3).

## Ends when

*Proposed* boundary, drawn from the graph and the decision, not from a decision on the boundary: for a stage, the drafts the tooling produced have been reviewed by the Product Team, and each is in the team's working drafts or declined. Agreeing the model, approving meaning and marking material current, superseded or historical are not this capability: they sit in the Product Team (Existing knowledge inventory, stage 6; Consensus decision-making, stage 15; Meaning approval, stage 16).

## Exceptions

Settled by a domain map, a context map, a recorded decision, the guidelines or a catalog rule:

- **A draft is not meaning.** The drafts are ones "that the Product Team reviews and agrees" (decision). "The catalog is authoritative; RAG is evidence", "human stewards decide meaning" and "Don't treat a plausible AI-generated rule as an established industry fact" (guidelines rules 2, 5 and 6, Established). A rule recovered from code is a proposal, however long the product has run it.
- **The Product Team runs it and stays accountable.** "Product Teams use it when they inventory and model an existing product" (decision); [policy](../policies/product-teams-stay-accountable-for-their-ontologies.md), points 1 and 2. The tooling changes nothing in the product's ontology or code. The Technical Team runs nothing in production (Technical domain map, purpose); it develops the tooling in its own sandboxes ([policy](../policies/tools-development-sandboxes-are-non-production.md)).
- **Architecture decisions stay ADRs.** "Keep architecture decisions in ADRs, linked to the business decisions they implement" (guidelines rule 10, Established); guide 8, step 16: "Separate business meaning from technical choice." A technical choice found in the artifacts is drafted as a link to its ADR, not as a catalog rule.
- **The method stands only when approved.** An AI-drafted revision is not used until the Ontology methodologist has approved it (graph mode reason; guidelines rule 5).
- **At the team's request, the Technical Team may draft.** At the Product Team's request, the Technical Team may produce drafts from a running product's code and stories, as labelled proposals the team reviews; screen and endpoint stories become evidence, and conflicts between stories and code are listed as gaps for the steward (decided 7 December 2026, Product Team survey decisions, Product Ontology 17). The same terms cover a running product's decision records and business-rule documents: only at the team's request; drafts labelled proposals the team reviews; the documents become evidence; conflicts with the code listed as gaps for the steward (second confirmation cycle, 10 December 2026: open-register-2 `confirm-apply/ROUND-3-OUTCOME.md` Q-126, agreed by `pt-product-ontology`, confirmed by The Board in `BOARD-ANSWERS.md`). Without a request, the Technical Team reads no product's artifacts.
- **Masked first** (The Board, C-05, fourth open register, 11 December 2026, draft). Personal data is masked before any product material is used for reverse engineering. This is a rule of Business Support's privacy policy, cited here and not restated as this capability's own (tech4-064). The masking method is not named. Artifacts whose personal data is not recorded as masked are not drafted from. The Product Team masks inside its own environment in its one hand-over of product material and states it (masked yes, method and version, date, confirming role, masking record id); each draft states that it was drawn from masked artifacts (fifth open register, bss5-041, pt5-059, X16 and pt5-060 A, 11 December 2026, draft).
- **Clean first, no values** (policy content, draft: The Board, P-69 A, third open register, 10 December 2026; stands alongside C-05). Evidence in part: no US federal, California or Canada federal law names a masking method, purpose rules apply, and under PIPEDA removing names or other identifiers does not by itself make data anonymous (`bss:rag/research-note-de-identification-standards`, findings 1 and 6). Needs evidence: no source tests these three measures themselves, and the note's California and purpose-rule findings are carried, not read again. The tooling reads a product's artifacts only inside the Product Team's own environment. Drafts hold structure and wording, never values: a draft may name a kind of data as a concept but never copies a value. Anything that looks like personal data is listed to the team as "found, not copied".

Not settled; each is an open question:
- The evidence behind the three measures of the personal-data rule above (open question 2).
- Which Product Team subdomains the method reaches (open question 3).
- Whether a decision record drafted at stage 13 holds the decision behind each business rule (open question 4).

## Rules it depends on

- [Product Teams stay accountable for their own ontologies](../policies/product-teams-stay-accountable-for-their-ontologies.md) (Technical Team, draft), points 1 to 3.
- [Tools-development sandboxes are non-production](../policies/tools-development-sandboxes-are-non-production.md) (Technical Team, draft), point 1.
- Guidelines rules 2, 5, 6 and 10 (Established) and 11 (Proposed); guide 8, steps 3 and 16 (guidance, Proposed where marked). No catalog entry.
- No law is stated here. Personal data that may sit in a product's code, stories or documents falls under Business Support's privacy policies; `bss:rag/research-note-de-identification-standards` says no US federal, California or Canada federal law names a masking method and that purpose rules apply (evidence, not policy; see open question 2).

## Used by

- `pt:journey/existing-product-ontology-build`, "Building the ontology of an existing product", stages 5, 7, 8, 12 and 13. The specification and contract are written for this journey.
- Also, in the graphs: `tech:journey/ontology-method-development` (stage 3).

## Specification

[`../specifications/reverse-engineer-existing-product.feature`](../specifications/reverse-engineer-existing-product.feature)

## Contract

[`../contracts/reverse-engineer-existing-product.md`](../contracts/reverse-engineer-existing-product.md) (draft). The method reaches Product Teams through the cross-domain contract for "ontology methods, coaching": [`../contracts/ontology-engineering-methods-to-domain-modeling-context-mapping-ontology-methods-coaching.md`](../contracts/ontology-engineering-methods-to-domain-modeling-context-mapping-ontology-methods-coaching.md) (draft).

## Personal data

None intended in the method or the drafts. The artifacts the tooling reads (code, stories, decision records, business-rule documents) may hold personal data. Their personal data is masked before use (C-05, draft), they are read only inside the Product Team's own environment, drafts carry no values, and anything that still looks like personal data is listed as "found, not copied" (P-69 A, draft; Exceptions). The research note on Positivity's ontology repository (`durion`) lists no personal data among its artifacts, but it is evidence, not a rule.

## Open questions

1. **Who reads the artifacts.** Decided 7 December 2026 (Product Ontology 17): at the team's request, the Technical Team may produce drafts from a running product's code and stories, as labelled proposals the team reviews (Exceptions). Settled 10 December 2026 (second confirmation cycle, Q-126): the same terms cover decision records and business-rule documents (Exceptions). `tech.undecided.reverse-engineering-run-by-technical-team-not-agreed` is no longer cited and retires with no replacement. Product Ontology 3 and 4 are unchanged.
2. **Personal data in artifacts.** Set on 10 December 2026 as policy content, draft (third open register, P-69 A, The Board): read only inside the team's environment, no values in drafts, suspected personal data listed as "found, not copied" (Exceptions). `tech.undecided.artifact-personal-data-handling-not-defined` is no longer cited and can retire. Still open: the decision is marked "needs evidence", now narrowed (evidence review, 11 December 2026). `bss:rag/research-note-de-identification-standards` (finding 6, for tech4-090) found no US federal, California or Canada federal law that names a masking method; California and PIPEDA purpose rules apply; under PIPEDA, removing identifiers alone does not make data anonymous (finding 1, read again). What still needs evidence: a source for the three measures themselves (read only inside the team's environment, no values, "found, not copied"), and a fresh reading of the carried California and PIPEDA purpose findings. `bss-data-management-security` preferred masking before hand-over. Answered on 11 December 2026 (C-05, The Board): personal data is masked before any product material is used for reverse engineering, as a rule of Business Support's privacy policy, and P-69 stands as well (Exceptions). Still open: the masking method (a policy item for Data Management & Security); who masks and how it is recorded; state and provincial law (parked, E-02: US federal and Canada federal only).
3. **Receiving subdomains.** The decision routes the method "through the existing ontology-methods link", which lands in Domain modeling & context mapping; the graph relates the capability also to Knowledge acquisition & practitioner research and Product engineering. Reported as hand-overs without a context-map row. Needs agreement from `pt-product-ontology`.
4. **Decision records at stage 13.** "Whether Model decision record also holds the decision behind each business rule, or only modeling and context-boundary choices, is not stated" (gap, stage 13). The method cannot say where a recovered rule's decision is drafted until it is.
5. **Currency.** Drafts made at stage 5 come before material is marked current, superseded or historical (stage 6). *Proposed:* each draft carries the artifact it came from, so its currency can be added once marked; whether a draft from a stale artifact is dropped or kept as historical is the team's choice in Existing knowledge inventory.
6. **Role question, parked:** who holds the Ontology methodologist role belongs in the Management domain map's open questions.
