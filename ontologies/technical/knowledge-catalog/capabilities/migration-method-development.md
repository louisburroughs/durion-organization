---
id: tech:catalog/capability/migration-method-development
status: draft
steward: TBD
version: 0.1.0
graph_nodes: [tech:capability/migration-method-development]
sources:
  - ontologies/technical/knowledge-graph/graph.yaml (candidate capability, its mode and roles; none agreed)
  - ontologies/technical/domain-models/domain-map.md (Experimentation & Innovation, Technology portability & migration methods; purpose "Practices and tooling, not execution" and "Demonstrate, don't police"; Decisions from review "Which Technical Team subdomain supplies the method and tooling ...?" and "Does the Technical Team run a mandatory cross-team change ...?")
  - ontologies/technical/domain-models/context-map.md (section 1, "Technology research & experiments | Technology portability & migration methods | transfer experiments" and "Technology portability & migration methods | Reference architectures & patterns | portability patterns"; section 4, Management Team row "The method for a mandatory change every team must make by a fixed date" and Product Teams row "technology transfer support")
  - ontologies/management/domain-models/journey-map.md (Running a mandatory cross-team change, stage 3)
  - ontologies/technical/domain-models/journey-map.md (Developing a technology migration method, stages 1 to 4; Supporting a Product Team's technology transfer, stage 2; Supplying the method for a mandatory cross-team change, stage 3)
  - ontologies/product-team/domain-models/journey-map.md (Carrying out a mandatory change in the product, stage 3)
  - mgmt:catalog/policy/mandatory-cross-team-change-declared-in-shared-services-management
  - mgmt:catalog/contract/mandatory-cross-team-change-coordination
  - tech:catalog/capability/cross-team-migration-method
  - tech:catalog/policy/tools-development-sandboxes-are-non-production
  - tech:catalog/policy/one-register-of-recommendations-and-adoptions
  - ontologies/technical/domain-models/decisions-steward-survey.md (Experimentation & Innovation 9; open register tech-053)
  - ontologies/management/domain-models/reviews/open-register-2/register-technical.md (tech2-010)
  - ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (tech2-041)
  - ontologies/technical/domain-models/decisions-steward-survey.md (Experimentation & Innovation 8)
  - ontologies/management/domain-models/reviews/open-register-2/confirm-apply/ROUND-2-OUTCOME.md (Q-126, J5)
  - ontologies/management/domain-models/reviews/open-register-2/confirm-apply/BOARD-ANSWERS.md (C-30 item 4)
---

# Migration method development

Developing ways to transfer an application from one technology to another without losing its ontology (graph description).

## Where it sits

Subdomain **Technology portability & migration methods**, in the Technical Team's **Experimentation & Innovation** domain: "Ways to transfer applications between technologies without losing their ontology. Also the method for a mandatory change that every team must make by a fixed date" (Technical domain map). The subdomain says where the responsibility sits; it does not act.

Inside Experimentation & Innovation the subdomains share a model (Technical context map, section 2). The one recorded link into this subdomain is "Technology research & experiments | Technology portability & migration methods | transfer experiments" ("Experiments test moving applications between technologies"); the one out of it inside the team is "portability patterns" to Reference architectures & patterns, which sits with Portability pattern capture, not here.

The same subdomain holds three neighbouring candidate capabilities: **Cross-team migration method** (supplying the method for a declared mandatory change to Shared services management, with a cross-domain contract), **Technology transfer experiments** (trying transfers in a sandbox) and **Technology transfer support** (supporting a Product Team that moves its own application). For a declared mandatory change, Cross-team migration method drafts and supplies the method; this capability keeps portability needs that are not tied to a declared change (open question 1, decided).

## Roles

Candidates from the graph; none is agreed.

- **Accountable:** Portability method steward (`tech:role/portability-method-steward`).
- **Contributing:** Technology researcher (`tech:role/technology-researcher`): "Experimental evidence on which transfer approaches preserve the ontology"; Ontology quality toolsmith (`tech:role/ontology-quality-toolsmith`): "Checks that an application's ontology survives the transfer". The Ontology quality toolsmith sits in Knowledge Engineering, another domain (open question 4).

## How it is done

Candidate, from the graph: mode **AI-assisted**; provider **in-house**. Reason given there: "Designing a method that preserves an ontology across technologies is novel design work; AI helps analyse and draft." A person leads; a draft prepared with AI help is not a method until the Portability method steward has decided it.

## Starts when

- In `tech:journey/migration-method-development` (trigger and stage 2, "Drafting of the method"): a technology a product depends on is likely to change, end or be outgrown, or a gap in portability methods is found.
- In `tech:journey/product-technology-transfer-support` (stage 2, "Matching of a migration method"): a Product Team has decided to move its application to another technology and asks for help.

## Ends when

*Proposed* boundary, drawn from the candidate journeys and not from a decision: the Portability method steward has decided a **migration method** for the stated portability need, recorded with the need it answers and whether it has yet been tried. What follows is not this capability: trying it in a sandbox sits in Technology transfer experiments (`tech:journey/migration-method-development`, stage 3); the check that the ontology survived in Ontology consistency checking and Ontology coverage measurement (stage 4); capture as a portability pattern in Portability pattern capture (stage 5); drafting and supplying the method of a declared mandatory change in Cross-team migration method; supporting a Product Team's own transfer in Technology transfer support.

## Exceptions

Settled by a recorded decision, a domain or context map or a catalog rule:

- **Developing a method does no work in a product and runs nothing in production.** "The Technical Team ... runs nothing in production" (Technical domain map, purpose and scope decision "Production operations"); each Product Team does the work of a mandatory change in its own product ([Management policy](../../../management/knowledge-catalog/policies/mandatory-cross-team-change-declared-in-shared-services-management.md), points 2 and 3); in a Product Team's own transfer "the team carr[ies] out the work" (graph description of Technology transfer support). Anything tried is tried in a tools-development sandbox ([policy](../policies/tools-development-sandboxes-are-non-production.md), point 1). The existing code `tech.declined.running-or-tracking-a-mandatory-change` applies to a mandatory change.
- **A method developed here asks nothing of any team by itself.** "Only standards approved by the Management Team's Standards subdomain are binding" (Technical domain map, purpose); recommendations are recorded only in the one register ([policy](../policies/one-register-of-recommendations-and-adoptions.md)). Supplying a method as the method of a declared mandatory change sits in Cross-team migration method; whether even that method binds a team is that capability's open question 1.
- **It sets no date, selects no vendor and supplies no tooling.** The date is declared in Shared services management (Management contract `mandatory-cross-team-change-coordination`); the replacement vendor is selected in Component sourcing; the tooling comes from CI/CD practices & pipeline tooling (Technical domain map, Decisions from review).
- **A person decides.** A draft prepared with AI help is not a method (graph mode reason; candidate).
- **A method tried only on a sample application is not shown as preserving the ontology.** "Without losing its ontology" is measured against the product's catalog and graph before the transfer (Technical `decisions-steward-survey.md`, Experimentation & Innovation 9); a trial on a sample application has no product catalog, so its result is marked "ontology check missing" (open register tech-053; `tech.not-ready.ontology-check-missing`). Where a catalog exists, the check is run in Ontology consistency checking and Ontology coverage measurement (Knowledge Engineering), not here (open register 2, FINAL-SET tech2-041).
- **The method of a declared mandatory change is not drafted here.** Cross-team migration method drafts and supplies it (`tech:journey/mandatory-change-method-supply`, stage 3); the trial before supply runs through Technology transfer experiments (Experimentation & Innovation 8). A request to draft it here is declined with `tech.declined.outside-migration-method-development` (Q-126; confirmed by The Board on 10 December 2026, with the removal of this capability from stage 4 of `mgmt:journey/mandatory-cross-team-change`, C-30 item 4).
- **A drafted method is not shown as tried.** The method is drafted (stage 2) before transfer experiments try it (stage 3) and before the ontology check (stage 4); the journey's outcome is "a tried migration method" (`tech:journey/migration-method-development`; candidate).

Not settled; each is an open question:

- Which capability drafts the method of a mandatory change (open question 1).
- Whether a method for a mandatory change must be tried before it is supplied (open question 3).
- How the portability need and the ontology checks reach this subdomain (open questions 4 and 5).

## Rules it depends on

- [A mandatory cross-team change is declared and tracked in Shared services management](../../../management/knowledge-catalog/policies/mandatory-cross-team-change-declared-in-shared-services-management.md) (Management Team, draft): points 2 and 3.
- [Tools-development sandboxes are non-production](../policies/tools-development-sandboxes-are-non-production.md) (Technical Team, draft), point 1.
- [One register of recommendations and adoptions](../policies/one-register-of-recommendations-and-adoptions.md) (Technical Team, draft): why a developed method is not a recommendation.
- No law is stated here. Whether a transfer between technologies raises a licence or data point has no source in the RAG.

## Used by

- `mgmt:journey/mandatory-cross-team-change`, "Running a mandatory cross-team change", stage 3, Supply of method and tooling. The specification and contract are written for this journey.
- Also, in the graphs: `tech:journey/migration-method-development` (stage 2), `tech:journey/product-technology-transfer-support` (stage 2) and `pt:journey/mandatory-change-implementation` (stage 3).

## Specification

[`../specifications/migration-method-development.feature`](../specifications/migration-method-development.feature)

## Contract

[`../contracts/migration-method-development.md`](../contracts/migration-method-development.md) (draft). No cross-domain contract: the row that carries a method out of this subdomain to the Management Team ("The method for a mandatory change every team must make by a fixed date") already has one, written for Cross-team migration method.

## Personal data

None. A migration method describes how an application is moved between technologies; it names no person and holds no customer data. Whether transfer experiments may use data from a product is Practical experimentation's open question (sandbox data rules), not this capability's.

## Open questions

1. **Division with Cross-team migration method.** In `mgmt:journey/mandatory-cross-team-change` stage 3 uses both this capability and Cross-team migration method; in `tech:journey/mandatory-change-method-supply` stage 3, "Development and trial of the method", uses Cross-team migration method only, and its tool design drafts the method itself. In `pt:journey/mandatory-change-implementation` stage 3 the Product Team uses this capability, not Cross-team migration method. Whether this capability drafts the method of a mandatory change (and Cross-team migration method supplies it), or Cross-team migration method does both and this capability has no place in that stage, is not recorded. Until it is, a method is not drafted here as the method of a declared mandatory change (`tech.undecided.migration-method-development-for-mandatory-change`).
2. **What "without losing its ontology" means.** Closed: measured against the product's catalog and graph before the transfer (Experimentation & Innovation 9); a method tried only on a sample application is marked "ontology check missing" and raises `tech.not-ready.ontology-check-missing` (open register tech-053; open register 2, tech2-010); the check runs in Ontology consistency checking and Ontology coverage measurement (FINAL-SET tech2-041). The stage 4 gap of `tech:journey/migration-method-development` was removed (open register 2, tech2-010; confirmed by The Board on 10 December 2026, point 12). Which role runs the check is a role question (parked).
3. **Tried before supplied.** Whether a method for a mandatory change must be tried first (Cross-team migration method, open question 6); `mgmt:journey/mandatory-cross-team-change` has no trial stage.
4. **Ontology checks.** The Ontology quality toolsmith contributes checks; no context-map row links Ontology quality & validation tooling (Knowledge Engineering) to this subdomain. Needs agreement from `tech-knowledge-engineering`.
5. **The portability need.** Stage 1 of `tech:journey/migration-method-development` uses Model provider watch (AI & Agent Engineering), Recommended component watch (Architecture & Standards) and Tooling needs gathering (same domain); no context-map row carries a portability need from the first two to this subdomain, and no row carries the declared mandatory change into the Technical Team (Cross-team migration method, open question 3). Needs agreement from `tech-ai-agent-engineering` and `tech-architecture-standards`.
6. **Order against the Product Team's planning.** `mgmt:journey/mandatory-cross-team-change` puts the method (stage 3) before each team's planning (stage 4); `pt:journey/mandatory-change-implementation` puts the team's planning (stages 1 and 2) before its use of the method (stage 3). Needs agreement from `pt-management`.
7. **Role question, parked:** who holds the Portability method steward role belongs in the Management domain map's open questions.
