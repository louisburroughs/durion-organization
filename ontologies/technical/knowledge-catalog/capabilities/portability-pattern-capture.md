---
id: tech:catalog/capability/portability-pattern-capture
status: draft
steward: TBD
version: 0.1.0
graph_nodes: [tech:capability/portability-pattern-capture]
sources:
  - ontologies/technical/knowledge-graph/graph.yaml (candidate capability, its mode, mode reason and roles; relation to tech:subdomain/reference-architectures-patterns; none agreed)
  - ontologies/technical/domain-models/domain-map.md (Experimentation & Innovation, Technology portability & migration methods; Architecture & Standards; purpose "Demonstrate, don't police"; Decisions from review "Who approves technical standards?")
  - ontologies/technical/domain-models/context-map.md (section 1, "Technology portability & migration methods | Reference architectures & patterns | portability patterns"; section 2, "Experimentation & Innovation → Architecture & Standards, Customer–supplier"; design principle 3)
  - ontologies/technical/domain-models/journey-map.md (Supplying the method for a mandatory cross-team change, stage 9 and outcome; Developing a technology migration method, stage 5; Supporting a Product Team's technology transfer, stage 6)
  - tech:catalog/policy/one-register-of-recommendations-and-adoptions
  - tech:catalog/capability/technology-transfer-experiments
  - tech:catalog/capability/technology-transfer-support
  - tech:catalog/capability/migration-method-development
---

# Portability pattern capture

Recording the lessons of technology transfers as portability patterns that reference architectures can use (graph description).

## Where it sits

Subdomain **Technology portability & migration methods**, in the Technical Team's **Experimentation & Innovation** domain: "Ways to transfer applications between technologies without losing their ontology. Also the method for a mandatory change that every team must make by a fixed date" (Technical domain map). The subdomain says where the responsibility sits; it does not act.

What leaves the domain is recorded in the Technical context map, section 1: "Technology portability & migration methods | Reference architectures & patterns | portability patterns" ("Portability lessons shape reference architectures"). Reference architectures & patterns sits in another domain, **Architecture & Standards**; between domains "only agreed messages cross" (design principle 4), and the coupling from Experimentation & Innovation to Architecture & Standards is **customer–supplier** (section 2). The graph relates the capability to Reference architectures & patterns ("destination of portability patterns"). A cross-domain contract for the row is written with this entry.

The lessons come from capabilities of the same subdomain: **Technology transfer experiments** (judged trials) and **Technology transfer support** (the record of support given to a team).

## Roles

Candidates from the graph; none is agreed.

- **Accountable:** Portability method steward (`tech:role/portability-method-steward`).
- **Contributing:** Innovation disseminator (`tech:role/innovation-disseminator`): "Documentation of the patterns for other teams".
- Named with it in `tech:journey/migration-method-development`, stage 5: the Reference architect (`tech:role/reference-architect`, Architecture & Standards), with Pattern catalog curation.

## How it is done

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

Not settled; each is an open question:

- Whether a pattern can be shown as preserving the ontology (Open questions 1).
- Whether a pattern drawn from one team's transfer must first be generalized out of that team's terms (Open questions 2).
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

1. **Preserving the ontology.** "What 'without losing its ontology' is measured against is not defined" (gap, `tech:journey/migration-method-development`, stage 4). No pattern is shown as preserving the ontology until it is (existing code `tech.undecided.ontology-preservation-measure-not-defined`).
2. **Generalizing out of a team's terms.** Design principle 3 says an innovation from a Product Team "arrives in that team's terms" and is translated into a general, reusable asset "so no product's internal model leaks into what other teams reuse". Whether lessons drawn from one team's transfer count as such an innovation, and must pass through Generalization & validation before a pattern is approved, is not recorded.
3. **When a mandatory change closes.** The journey's outcome captures lessons "once the change closes"; no capability or decision says what closes a change (all teams done, the fixed date passed, or Shared services management's word), and no context-map row tells this subdomain. Capture is therefore not tied to a closure here. Needs agreement from `mgmt-shared-operations`.
4. **Ontology check results.** The check that an ontology survived a transfer sits in Ontology consistency checking and Ontology coverage measurement (Knowledge Engineering; `tech:journey/migration-method-development`, stage 4); no context-map row carries their results here (existing code `tech.undecided.migration-method-input-not-agreed`). Needs agreement from `tech-knowledge-engineering`.
5. **What comes back.** The row runs one way; whether Reference architectures & patterns tells this subdomain which patterns it has used is not recorded. Needs agreement from `tech-architecture-standards`.
6. **Role question, parked:** who holds the Portability method steward role belongs in the Management domain map's open questions.
