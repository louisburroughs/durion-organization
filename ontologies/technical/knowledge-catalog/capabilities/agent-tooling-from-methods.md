---
id: tech:catalog/capability/agent-tooling-from-methods
status: draft
steward: TBD
version: 0.1.0
graph_nodes: [tech:capability/agent-tooling-from-methods]
sources:
  - ontologies/technical/domain-models/domain-map.md (AI & Agent Engineering, Domain agent methods and Automation & agent tooling; purpose rules "Practices and tooling, not execution" and "Demonstrate, don't police"; scope decision "Production operations"; Decisions from review, "Lab environments" and "How many registers does the Technical Team keep of what it has recommended and who adopted it?")
  - ontologies/technical/domain-models/context-map.md (section 1, "Domain agent methods | Automation & agent tooling | agent tooling"; section 2, AI & Agent Engineering shared kernel; section 3, AI model providers and the anti-corruption-layer rule)
  - ontologies/technical/domain-models/journey-map.md (Turning agent methods into reusable tooling; Releasing a domain agent method)
  - ontologies/technical/knowledge-graph/graph.yaml (candidate capability, mode, roles and journeys; basis "map"; none agreed)
  - guidelines/product-ontology/README.md (rule 5, Established)
  - tech:catalog/policy/tools-development-sandboxes-are-non-production
  - tech:catalog/policy/one-register-of-recommendations-and-adoptions
  - tech:catalog/capability/model-integration
  - tech:catalog/capability/agent-framework-evaluation
  - ontologies/technical/domain-models/decisions-steward-survey.md (AI & Agent Engineering 11)
  - ontologies/technical/domain-models/decisions-steward-survey.md (AI & Agent Engineering 8)
  - ontologies/technical/domain-models/decisions-steward-survey.md (AI & Agent Engineering 1)
  - ontologies/technical/domain-models/decisions-steward-survey.md (AI & Agent Engineering 12)
  - ontologies/technical/domain-models/decisions-steward-survey.md (Experimentation & Innovation 15)
  - ontologies/management/domain-models/reviews/open-register-4/BOARD-ANSWERS.md (R-07, tech4-085)
---

# Agent tooling from methods

Turns the domain agent methods into reusable tooling that teams can run themselves (graph description). It builds the tooling from a published method and has it checked against that method; it runs the tooling for no team, changes no method and decides no meaning in any ontology.

## Where it sits

Subdomain **Automation & agent tooling**, in the Technical Team's **AI & Agent Engineering** domain ("Agent frameworks, automation tools and their integration with models"). The subdomain says where the responsibility sits; it does not act.

- **Domain agent methods** (same domain, shared kernel "Agent, tool, generator, permission mapping"): the context map carries "Domain agent methods | Automation & agent tooling | agent tooling | Agent methods become tooling". The graph records Domain agent methods as the "source of the methods the tooling implements".
- **Same subdomain:** Agent framework evaluation and Model integration (journey stage 2), whose results the tooling is built on.
- **Tools-development sandboxes** (Experimentation & Innovation): the tooling is built and tested there (stage 3). No context-map row runs from that subdomain to Automation & agent tooling (Open questions 5).
- **Generalization & validation** and **Packaging & dissemination** (Experimentation & Innovation): the built tooling goes on to validation beyond the originating team (stage 4) and to packaging and registration (stage 5). No context-map row runs from Automation & agent tooling to either (Open questions 5).
- **External party:** AI model providers ("AI model providers | Automation & agent tooling | models, APIs | Two-way"), reached only through an anti-corruption layer (context map, section 3).

## Roles

Candidates from the graph; none is agreed.

- **Accountable:** Agent methods engineer (`tech:role/agent-methods-engineer`), whose responsibility includes "turning those methods into tooling teams can run themselves".
- **Contributing:** Agent tooling engineer (`tech:role/agent-tooling-engineer`): "Choice of framework and model integration for the packaged tooling"; and, in stage 1, preparing the selection of the method and showing its use beyond the origin (R-07, The Board, fourth open register, 11 December 2026, tech4-085; draft).
- **Selection of a method for tooling (R-07):** the Agent methods engineer is accountable and approves it; the Agent tooling engineer prepares it.
- **Named in the journey beside it:** Innovation disseminator (`tech:role/innovation-disseminator`) in stage 1; Sandbox steward (`tech:role/sandbox-steward`) in stage 3.

## How it is done

Candidate, from the graph: mode **AI-led and human-approved**; provider **in-house**. Reason given there: "AI builds tooling from the written methods; a role holder checks it still matches the method before teams run it." The graph does not name the role holder; this entry takes the accountable role, the Agent methods engineer (Open questions 4).

## Starts when

"A published domain agent method is in enough use that teams ask for tooling to run it" (`tech:journey/domain-agent-tooling-release`, trigger). A method, or another team's process, is selected once it is used beyond its origin (decisions-steward-survey, AI & Agent Engineering 11). The capability is used twice in the journey:

- stage 1, "Selection of the method to implement", with Tooling needs gathering;
- stage 3, "Building and testing of the tooling in a sandbox", with Sandbox provisioning and Non-production isolation, after the choice of framework and model integration (stage 2).

A published method comes from `tech:journey/domain-agent-method-release` ("Leads to: ... Agent tooling from methods").

## Ends when

The Agent methods engineer has approved the built tooling as still matching the method, and it is available to go on along the full innovation path: validation in use beyond its origin team (at least one product), return for change on failure, reuse readiness, licence check, component intake, adoption documentation and Component adoption support (decisions-steward-survey, AI & Agent Engineering 11); or has declined it, and it does not stand. This capability's approval covers the build and the release; a failed validation or packaging withdraws it (AI & Agent Engineering 8), and the released version is entered in the one register (AI & Agent Engineering 1). Teams adopt by choice (journey outcome).

## Exceptions

Settled by a recorded decision, a domain or context map, the graph (candidate), a guideline or a catalog rule:

- **Only a published method.** The tooling implements a domain agent method that has been published; nothing is built to an unpublished or assumed method (journey trigger and description).
- **Built tooling is not approved tooling.** Nothing goes on to validation, packaging or teams until a role holder has checked it still matches the method (graph mode reason).
- **The tooling keeps the method's division of decisions.** Domain agent methods are about how agents "propose rules, with human stewards deciding meaning" (Technical domain map); "Domain agents propose; human stewards decide meaning" (product ontology guidelines, rule 5, Established). The tooling decides no meaning and approves no rule in any team's catalog.
- **Built and tested only in the Technical Team's tools-development sandboxes; run by no one in the Technical Team in production.** Teams run the tooling themselves ([policy](../policies/tools-development-sandboxes-are-non-production.md); journey description "without the Technical Team running it in production"; graph description).
- **A model only through an anti-corruption layer.** Where the tooling uses a model from an AI model provider, it reaches it through a model integration's anti-corruption layer (context map, section 3; [Model integration](model-integration.md)).
- **It binds no team.** Approved tooling is a candidate recommendation; a recommendation exists only in the one register, and teams adopt by choice ([policy](../policies/one-register-of-recommendations-and-adoptions.md); journey outcome "adopted by choice"; "Demonstrate, don't police").
- **The method itself is not changed here.** Methods are designed in Domain agent methods (`tech:journey/domain-agent-method-release`); the tooling follows them.
- **The full innovation path.** Tooling built from a domain agent method or from another team's process follows the full innovation path from selection to Component adoption support; a failed validation returns it for change (decisions-steward-survey, AI & Agent Engineering 11). Cross-context validation checks, as one of its checks beyond the origin context, that the tooling still leaves meaning to human stewards in other teams' contexts (Experimentation & Innovation 15).
- **A failed validation or packaging withdraws the approval** (decisions-steward-survey, AI & Agent Engineering 8).
- **Only synthetic data in a sandbox.** Only synthetic or made-up data, the Technical Team's own test accounts, public data that relates to no person and Durion's own non-personal artifacts; no customer or personal data (P-78, third open register, 10 December 2026, draft; AI & Agent Engineering 12).
- **Use beyond the origin** means use by at least one Product Team other than the origin team (P-77, third open register, 10 December 2026, draft).

Not settled; each is an open question:

- What happens to approved tooling when its method is revised (Open questions 2).

## Rules it depends on

- [Tools-development sandboxes are non-production and are for the Technical Team's tools development](../policies/tools-development-sandboxes-are-non-production.md) (Technical Team, draft).
- [The Technical Team keeps one register of what it has recommended and who adopted it](../policies/one-register-of-recommendations-and-adoptions.md) (Technical Team, draft).
- Product ontology guidelines, [rule 5](../../../../guidelines/product-ontology/README.md#the-rules-on-one-page) (Established): domain agents propose; human stewards decide meaning. No catalog entry.
- The context-map rule that external parties connect through an anti-corruption layer: recorded in the repository's rules and the Technical context map; no catalog entry.
- No law is stated here.

## Used by

- `tech:journey/domain-agent-tooling-release`, "Turning agent methods into reusable tooling", stages 1 and 3. The specification and contract are written for this journey.
- Also, in the Product Team graph, not taken through phase 5 here: `pt:journey/existing-product-ontology-build` (stage 21) and `pt:journey/initial-ontology-establishment` (stage 18).

## Specification

[`../specifications/agent-tooling-from-methods.feature`](../specifications/agent-tooling-from-methods.feature)

## Contract

[`../contracts/agent-tooling-from-methods.md`](../contracts/agent-tooling-from-methods.md) (draft). No cross-domain contract is written: the only row that carries this capability's input ("agent tooling", from Domain agent methods) lies inside one domain, and no row carries the built tooling out of AI & Agent Engineering.

## Personal data

None is needed to build the tooling. A team that runs the tooling on its own ontology work may handle practitioner evidence; that stays with the team. Only synthetic or made-up data, the Technical Team's own test accounts, public data that relates to no person and Durion's own non-personal artifacts are used for testing in a sandbox (P-78, third open register; AI & Agent Engineering 12; Open questions 3).

## Open questions

1. **Which method, and when.** Decided: a method is selected once it is used beyond its origin (decisions-steward-survey, AI & Agent Engineering 11). Decided (P-77, third open register, tech3-060; draft): at least one Product Team other than the origin team. Decided (R-07, The Board, fourth open register, 11 December 2026, tech4-085; draft): the Agent methods engineer is accountable for the selection and approves it; the Agent tooling engineer contributes, preparing the selection and showing the use beyond the origin. Stage 1 names the Agent methods engineer and the Innovation disseminator; adding the Agent tooling engineer to stage 1 is a graph change listed in the fourth open register's apply notes.
2. **Method revised after tooling is approved.** Whether approved tooling is re-checked, withdrawn or left as it is when its method changes is not recorded.
3. **Test data.** Decided (P-78, third open register, tech3-061; draft): only synthetic or made-up data, the Technical Team's own test accounts, public data that relates to no person and Durion's own non-personal artifacts; no customer or personal data.
4. **Approver.** The graph's mode reason says "a role holder"; this entry takes the accountable role. Decided: this capability approves the build and the release, and a failed validation or packaging withdraws the approval; only tooling the team agrees is a shared component products embed is released through Component maintenance and release (decisions-steward-survey, AI & Agent Engineering 8). Whether the Agent tooling engineer also approves is not recorded.
5. **Links the journey has and the context maps do not:** Tools-development sandboxes to Automation & agent tooling (stage 3), and Automation & agent tooling to Generalization & validation (stage 4) and to Packaging & dissemination (stage 5); all cross a domain boundary inside the Technical Team.
6. **Role question, parked:** who holds the Agent methods engineer role is a role question for the Management domain map's open questions.
