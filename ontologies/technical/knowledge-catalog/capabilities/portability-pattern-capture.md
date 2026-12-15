---
id: tech:catalog/capability/portability-pattern-capture
status: accepted
steward: tech:role/portability-method-steward
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [tech:capability/portability-pattern-capture]
sources:
  - ontologies/technical/knowledge-graph/graph.yaml (capability, its mode, mode reason and roles; relation to tech:subdomain/reference-architectures-patterns)
  - ontologies/technical/domain-models/domain-map.md (Experimentation & Innovation, Technology portability & migration methods; Architecture & Standards; purpose "Demonstrate, don't police"; Decisions from review "Who approves technical standards?")
  - ontologies/technical/domain-models/context-map.md (section 1, "Technology portability & migration methods | Reference architectures & patterns | portability patterns"; section 2, "Experimentation & Innovation → Architecture & Standards, Customer–supplier"; design principle 3)
  - ontologies/technical/domain-models/journey-map.md (Supplying the method for a mandatory cross-team change, stage 9 and outcome; Developing a technology migration method, stage 5; Supporting a Product Team's technology transfer, stage 6)
  - tech:catalog/policy/one-register-of-recommendations-and-adoptions
  - tech:catalog/capability/technology-transfer-experiments
  - tech:catalog/capability/technology-transfer-support
  - tech:catalog/capability/migration-method-development
  - ontologies/technical/domain-models/decisions-steward-survey.md (Experimentation & Innovation 9)
  - ontologies/technical/domain-models/decisions-steward-survey.md (Experimentation & Innovation 10)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (tech-053)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (tech-054)
  - ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (tech2-041)
  - ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (tech2-042)
---

# Portability pattern capture

Recording the lessons of technology transfers as portability patterns that reference architectures can use (graph description).

## Where it sits

Subdomain **Technology portability & migration methods**, in the Technical Team's **Experimentation & Innovation** domain: "Ways to transfer applications between technologies without losing their ontology. Also the method for a mandatory change that every team must make by a fixed date" (Technical domain map). The subdomain says where the responsibility sits; it does not act.

What leaves the domain is recorded in the Technical context map, section 1: "Technology portability & migration methods | Reference architectures & patterns | portability patterns" ("Portability lessons shape reference architectures"). Reference architectures & patterns sits in another domain, **Architecture & Standards**; between domains "only agreed messages cross" (design principle 4), and the coupling from Experimentation & Innovation to Architecture & Standards is **customer–supplier** (section 2). The graph relates the capability to Reference architectures & patterns ("destination of portability patterns"). A cross-domain contract for the row is written with this entry.

The lessons come from capabilities of the same subdomain: **Technology transfer experiments** (judged trials) and **Technology transfer support** (the record of support given to a team).

## Roles

- **Accountable:** Portability method steward (`tech:role/portability-method-steward`).
- **Contributing:** Innovation disseminator (`tech:role/innovation-disseminator`): "Documentation of the patterns for other teams".
- Named with it in `tech:journey/migration-method-development`, stage 5: the Reference architect (`tech:role/reference-architect`, Architecture & Standards), with Pattern catalog curation.

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate, from the graph: mode **AI-led and human-approved**; provider **in-house**. Reason given there: "AI can draft patterns from transfer records; a role holder approves each before reference architectures rely on it." A drafted pattern is not a portability pattern until a person holding the Portability method steward role has approved it.

## Starts when

- In `tech:journey/mandatory-change-method-supply`, stage 9, "Capture of lessons": the journey's outcome says "lessons are captured once the change closes", after tracking to the date (stage 8). What closes a change is not recorded (Open questions 3).
- In `tech:journey/migration-method-development`, stage 5: a method has been tried (stage 3) and checked (stage 4).
- In `tech:journey/product-technology-transfer-support`, stage 6: a Product Team's transfer has been supported and checked.

In each, there are transfer records to draw lessons from.

## Ends when

*Proposed* boundary, drawn from the candidate journeys and not from a decision: the Portability method steward has approved or declined the drafted pattern; an approved pattern is available to Reference architectures & patterns with the transfer records it draws on. Whether and how reference architectures use it is Reference architectures & patterns' own work (Pattern catalog curation, `tech:journey/migration-method-development`, stage 5); documenting it for other teams sits in Adoption documentation (stage 6).

## Exceptions

Settled by a recorded decision, a domain or context map or a catalog rule:

- **A person approves.** A pattern drafted with AI is available to nobody until the Portability method steward has approved it (graph mode reason; candidate).
- **A pattern shapes; it does not bind.** The row says portability lessons "shape" reference architectures; reference architectures are Architecture & Standards' work, and only standards approved by the Management Team's Standards subdomain bind (Technical domain map, purpose and Decisions from review "Who approves technical standards?"). Capturing a pattern changes no reference architecture and proposes no standard.
- **A pattern is not a recommendation.** Recommendations and adoptions are recorded only in the one register ([policy](../policies/one-register-of-recommendations-and-adoptions.md)).
- **What a pattern passes before the pattern catalog.** A portability pattern enters the pattern catalog only once it has been generalized beyond one team (through Generalization & validation) and used in at least one product (steward survey decision, Experimentation & Innovation 10; needs agreement from `tech-architecture-standards`). An approved pattern that has not passed both stays with this subdomain and is not offered for the catalog.
- **"Ontology check missing".** The measure of "without losing its ontology" is decided: a product's catalog and graph from before the transfer (Experimentation & Innovation 9). Until that measure is in use for the transfers a pattern draws on, a pattern may be catalogued only marked "ontology check missing" (Experimentation & Innovation 10).
- **This capability runs no ontology check.** Where a catalog exists, the check is run in Ontology consistency checking and Ontology coverage measurement (Knowledge Engineering), as at stage 4 of `tech:journey/migration-method-development`; this capability only reads the result (open register 2, FINAL-SET tech2-041). Which role runs the check is a role question (parked).
- **Generalization of a pattern.** Innovation generalization (`tech:capability/innovation-generalization`, Generalization & validation) generalizes a portability pattern out of one team's terms; the existing edge `portability-pattern-capture` `requires` `innovation-generalization` carries it (open register 2, FINAL-SET tech2-042).

Not settled; each is an open question:

- What closes a mandatory change for the capture of its lessons (Open questions 3).
- How ontology check results reach this subdomain (Open questions 4).

## Rules it depends on

- [One register of recommendations and adoptions](../policies/one-register-of-recommendations-and-adoptions.md) (Technical Team, draft).
- "Only standards approved by the Management Team's Standards subdomain are binding" (Technical domain map, purpose and Decisions from review). Recorded; no Technical catalog entry.
- "Tight inside, loose between. Subdomains inside one domain share a model. Between domains, only agreed messages cross" (Technical context map, design principle 4). Recorded; no catalog entry.
- No law is stated here.

## Used by

- `tech:journey/mandatory-change-method-supply`, "Supplying the method for a mandatory cross-team change", stage 9, Capture of lessons. The specification and contract are written for this journey.
- Also, in the graphs: `tech:journey/migration-method-development` (stage 5), `tech:journey/product-technology-transfer-support` (stage 6) and `tech:journey/reference-architecture-lifecycle` (stage 1, with Pattern catalog curation).

## Specification

[`../specifications/portability-pattern-capture.feature`](../specifications/portability-pattern-capture.feature)

## Contract

[`../contracts/portability-pattern-capture.md`](../contracts/portability-pattern-capture.md) (draft), and the cross-domain contract for the row "portability patterns", written with this entry: [`../contracts/technology-portability-migration-methods-to-reference-architectures-patterns-portability-patterns.md`](../contracts/technology-portability-migration-methods-to-reference-architectures-patterns-portability-patterns.md) (draft).

## Personal data

None. A portability pattern describes how applications move between technologies; it names no person. The transfer records it draws on name a team, not a member.

## Open questions

1. **Preserving the ontology.** The measure is decided (Experimentation & Innovation 9): a product's catalog and graph from before the transfer, with ontology coverage stating domain coverage and guide 6 completeness. **Settled** (open register, tech-053): the measure applies only to a product's catalog and graph before the transfer. A trial or pattern on a sample application has no product catalog, so its result is marked "ontology check missing" and is not shown as preserving the ontology (code `tech.not-ready.ontology-check-missing`, proposed).
2. **Generalizing out of a team's terms. Settled** (Experimentation & Innovation 10): a pattern enters the pattern catalog only once generalized beyond one team and used in at least one product. **Which capability generalizes a pattern is settled** (open register 2, FINAL-SET tech2-042): Innovation generalization (`tech:capability/innovation-generalization`), through the existing edge `portability-pattern-capture` `requires` `innovation-generalization`; no new edge. **What counts as "used in a product" is settled** (open register, tech-054): the adopting team's own record of the shipped component, read in the one register in Reusable frameworks & components through `tech:capability/innovation-adoption-register`; a Product Team's architecture decision record in `pt:capability/architecture-and-framework-selection`, once the team has chosen to share it (tech-051), may be an optional supplementary source, never the only record.
3. **When a mandatory change closes.** The journey's outcome captures lessons "once the change closes"; no capability or decision says what closes a change (all teams done, the fixed date passed, or Shared services management's word), and no context-map row tells this subdomain. Capture is therefore not tied to a closure here. Needs agreement from `mgmt-shared-operations`.
4. **Ontology check results.** The check that an ontology survived a transfer is run in Ontology consistency checking and Ontology coverage measurement (Knowledge Engineering; `tech:journey/migration-method-development`, stage 4), and this capability only reads the result (settled, open register 2, FINAL-SET tech2-041; which role runs it is parked). Still open: no context-map row carries their results here (existing code `tech.undecided.migration-method-input-not-agreed`). Needs agreement from `tech-knowledge-engineering`.
5. **What comes back.** The row runs one way; whether Reference architectures & patterns tells this subdomain which patterns it has used is not recorded. Needs agreement from `tech-architecture-standards`.
6. **Role question, parked:** who holds the Portability method steward role belongs in the Management domain map's open questions.
