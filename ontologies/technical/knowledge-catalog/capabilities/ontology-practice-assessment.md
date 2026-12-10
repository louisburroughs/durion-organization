---
id: tech:catalog/capability/ontology-practice-assessment
status: draft
steward: TBD
version: 0.1.0
graph_nodes: [tech:capability/ontology-practice-assessment]
sources:
  - ontologies/technical/knowledge-graph/graph.yaml (candidate capability, its mode, secondary mode, mode reason, accountable and contributing roles, and its relations to tech:subdomain/ontology-quality-validation-tooling and pt:subdomain/domain-modeling-context-mapping; none agreed)
  - ontologies/technical/domain-models/domain-map.md (Knowledge Engineering, "Each Product Team remains accountable for its own ontology"; Ontology engineering methods; Ontology quality & validation tooling; purpose, "Practices and tooling, not execution" and "Demonstrate, don't police"; Decisions from review "Who approves technical standards?")
  - ontologies/technical/domain-models/context-map.md (section 1, row "quality criteria"; section 2, Knowledge Engineering shared kernel and "Knowledge Engineering → Product Teams, Open host service"; section 4, "Ontology engineering methods | ontology methods, coaching | Out to the team")
  - ontologies/technical/domain-models/journey-map.md (Developing an ontology engineering method, stage 1; Assessing the ontology practice across products, stages 1 to 4 and the gap at stage 1; Revising the product-ontology guidelines, stage 1; Coaching a Product Team on its ontology, stage 5; Learning from a rule found wrong, stage 2 and its gap)
  - tech:catalog/policy/product-teams-stay-accountable-for-their-ontologies
  - tech:catalog/capability/ontology-coverage-measurement
  - tech:catalog/capability/ontology-consistency-checking
  - tech:catalog/capability/ontology-method-coaching
  - tech:catalog/capability/tooling-needs-gathering
  - tech:catalog/capability/knowledge-graph-and-catalog-method
  - ontologies/technical/domain-models/decisions-steward-survey.md (Knowledge Engineering 9; Experimentation & Innovation 9)
  - ontologies/management/domain-models/reviews/open-register-2/CONFIRMATIONS.md (point 16)
---

# Ontology practice assessment

Assesses how well the ontology engineering methods are working across products and where the knowledge practice itself has gaps, as input to revising the methods (graph description).

## Where it sits

Subdomain **Ontology engineering methods**, in the Technical Team's **Knowledge Engineering** domain: "The domain-first lifecycle: strategic domain modeling, decomposition and context mapping, the knowledge graph and the authoritative catalog" (Technical domain map). Knowledge Engineering supplies "methods and tooling for building product ontologies. Each Product Team remains accountable for its own ontology." The subdomain says where the responsibility sits; it does not act.

The graph relates the capability to two subdomains:

- **Ontology quality & validation tooling** (same domain): "source of coverage, freshness and consistency measurements". Inside Knowledge Engineering the subdomains share a model (Technical context map, section 2, shared kernel), so measurements made in the Technical Team's own work reach the assessment without a cross-domain contract.
- **Domain modeling & context mapping** (Product Team): "reports on the working of the methods on the Product Team's own product". The only context-map row between the two runs one way, "ontology methods, coaching | Out to the team" (Technical context map, section 4). A team's quality results and its experience with the methods come back instead on the row "ontology validation tooling" (Ontology quality & validation tooling and Catalog stewardship & change control), and only when the team chooses to share them (decided 7 December 2026, Technical survey decisions, Knowledge Engineering 9); from Ontology quality & validation tooling they reach the assessment inside Knowledge Engineering's shared kernel.

## Roles

Candidates from the graph; none is agreed.

- **Accountable:** Ontology methodologist (`tech:role/ontology-methodologist`).
- **Contributing:** Ontology quality toolsmith (`tech:role/ontology-quality-toolsmith`): "Coverage, freshness and consistency measurements as assessment input".
- Named with it in the journeys: the Innovation disseminator (`tech:role/innovation-disseminator`) and the Innovation liaison (Product Team) at stage 1 of *Developing an ontology engineering method*; the Agent methods engineer (`tech:role/agent-methods-engineer`) at stage 2 of *Learning from a rule found wrong*.

## How it is done

Candidate, from the graph: mode **AI-led and human-approved**, with **deterministic** as a secondary mode; provider **in-house**. Reason given there: "Tooling gathers the measurements and AI drafts the assessment; a role holder judges which gaps justify changing the methods." So the inputs are gathered by plain tooling, an AI agent drafts a **practice assessment** (*Proposed* name), and it stands, and is used as input to revising the methods, only once a person holding the Ontology methodologist role has approved it.

## Starts when

- In `tech:journey/ontology-method-development` (stage 1, "Identification of the method gap"): a gap in the ontology methods is to be found, alongside Tooling needs gathering and Product Team innovation intake (journey trigger).
- In `tech:journey/ontology-practice-assessment` (stage 3, "Assessment of the practice"): a review point in the Technical Team's work plan is reached (journey trigger) and the quality measurements and teams' experience have been gathered (stages 1 and 2).
- In other journeys: lessons from a coaching engagement are to be captured for the methods (`tech:journey/ontology-coaching-engagement`, stage 5); a rule a Product Team found wrong is analysed for why the methods missed it (`tech:journey/wrong-rule-lesson-feedback`, stage 2); a case for changing the guidelines or a specification template is collected (`tech:journey/product-ontology-guideline-revision`, stage 1; `tech:journey/specification-method-release`, stage 1).

## Ends when

*Proposed* boundary, drawn from the graph description and the journeys, not from a decision: an approved practice assessment states where the methods are working, where they or the practice have gaps, and which gaps the Ontology methodologist judges justify changing the methods; it is available as input to revising the methods (`tech:journey/ontology-method-development`, stage 3) and, where a finding should become a rule, to revising the product-ontology guidelines (`tech:journey/product-ontology-guideline-revision`, trigger). Drafting the revision is not this capability (`tech:capability/knowledge-graph-and-catalog-method`, `tech:capability/domain-modeling-and-context-mapping-method`), nor is putting changes on the team's plan (`tech:capability/team-work-planning`, `tech:journey/ontology-practice-assessment`, stage 4).

## Exceptions

Settled by a domain map, a context map, the graph or a catalog rule:

- **A drafted assessment is not the assessment.** It stands only once the Ontology methodologist has approved it (graph mode reason); a declined draft starts no method change.
- **It changes, approves and requires nothing in a team's ontology.** [Policy](../policies/product-teams-stay-accountable-for-their-ontologies.md), points 1 to 3: each Product Team remains accountable for its own ontology, and a measurement or finding binds a team only where a standard approved in Standards says so.
- **A finding that should bind every team goes to the guidelines.** Only standards approved by the Management Team's Standards subdomain are binding (Technical domain map, purpose and Decisions from review); practice assessment findings are one trigger of *Revising the product-ontology guidelines* (Technical journey map).
- **It is about the methods, not the team.** The graph description assesses how the methods are working and where the practice has gaps; the glossary's *Method lesson* is "about the method, not the team".
- **A team's results only by its choice.** A Product Team's ontology quality results and method experience feed the assessment only when the team chooses to share them, on the row "ontology validation tooling" (Knowledge Engineering 9). Without them, the assessment rests on the Technical Team's own measurements and on what teams have shared.

Not settled; each is an open question:

- Which quality criteria the measurements are read against (Open questions 2). What coverage states is settled: domain coverage and guide 6 completeness (Experimentation & Innovation 9).
- What a method lesson may hold of a team's ontology (Open questions 3).
- How inputs from, and findings to, other Technical Team domains travel (Open questions 4).

## Rules it depends on

- [Product Teams stay accountable for their own ontologies; Knowledge Engineering supplies methods and tooling](../policies/product-teams-stay-accountable-for-their-ontologies.md) (Technical Team, draft), points 1 to 3.
- Technical domain map, "Only standards approved by the Management Team's Standards subdomain are binding". Recorded; no catalog entry.
- Context-map design rules (`CLAUDE.md`): interfaces to Product Teams are services, never routine approval gates. Recorded; no catalog entry.
- No law is stated here; none is known to bear on assessing the methods. Whether any rule bears on using a team's results is part of Open questions 1.

## Used by

- `tech:journey/ontology-method-development`, "Developing an ontology engineering method", stage 1, Identification of the method gap. The specification and contract are written for this journey.
- Also, in the graphs: `tech:journey/ontology-practice-assessment` (stage 3), `tech:journey/product-ontology-guideline-revision` (1), `tech:journey/ontology-coaching-engagement` (5), `tech:journey/specification-method-release` (1), `tech:journey/wrong-rule-lesson-feedback` (2), `mgmt:journey/product-ontology-guideline-approval` (1) and `pt:journey/guideline-change-adoption` (2).

## Specification

[`../specifications/ontology-practice-assessment.feature`](../specifications/ontology-practice-assessment.feature)

## Contract

[`../contracts/ontology-practice-assessment.md`](../contracts/ontology-practice-assessment.md) (draft). No cross-domain contract: no context-map row carries anything into or out of this capability across a domain boundary (Open questions 1 and 4).

## Personal data

None intended. The assessment concerns methods and the practice, not members; it names teams, not people. Whether a team's shared results or lessons could carry anything about members is not recorded (Open questions 1 and 3), and nothing of the kind is held in this repository.

## Open questions

1. **Results from Product Teams.** Decided 7 December 2026 (Knowledge Engineering 9): only when the team chooses to share them, on "ontology validation tooling" (Exceptions). Both context maps still show that row one way; the return message is to be added. The graph's relation to Domain modeling & context mapping ("reports on the working of the methods") now has no row of its own; whether it should point to Catalog stewardship & change control is for the graph (review notes). Needs agreement from `pt-product-ontology` on the Product Team side.
2. **What the measurements mean.** Settled for coverage (Experimentation & Innovation 9): a coverage measurement states both domain coverage and guide 6 completeness, so `tech.undecided.coverage-meaning-not-agreed` is no longer raised (open-register-2 `CONFIRMATIONS.md` point 16). Still open: no quality criteria are written (`tech.undecided.consistency-criteria-not-defined`); no finding is read against an assumed criterion.
3. **Method lessons.** What a lesson from coaching may hold of the team's ontology is not agreed (`tech.undecided.coaching-lessons-content-not-agreed`); whether lessons reach the assessment as an input "no rule says how" (`tech:catalog/contract/ontology-method-coaching`, open question 4).
4. **Crossing domains inside the Technical Team.** Stated tooling needs come from Packaging & dissemination (Experimentation & Innovation), and findings go to the team's plan (Project management, Team Management) and the research agenda (Technology research & experiments) in `tech:journey/ontology-practice-assessment`, stage 4. No context-map row carries any of them to or from Ontology engineering methods (new code `tech.undecided.practice-assessment-route-not-agreed`).
5. **When it runs.** The review point "in the Technical Team's work plan" has no set interval or occasion; *Proposed:* it is set in Team work planning. No time limit is stated here.
6. **Root-cause analysis.** *Learning from a rule found wrong*, stage 2: "No capability names this root-cause step; whether the team shares the case is the Product Team's choice." Whether that analysis is part of this capability is not decided.
7. **Retiring a method.** An assessment may find a method superseded; no capability covers retiring it (gap, `tech:journey/ontology-method-development`, stage 8).
8. **Role question, parked:** who holds the Ontology methodologist role belongs in the Management domain map's open questions.
