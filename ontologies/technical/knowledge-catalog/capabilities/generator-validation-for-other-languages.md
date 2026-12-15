---
id: tech:catalog/capability/generator-validation-for-other-languages
status: accepted
steward: tech:role/mcp-generator-maintainer
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [tech:capability/generator-validation-for-other-languages]
sources:
  - ontologies/technical/domain-models/domain-map.md (AI & Agent Engineering, MCP tool generation, "validation of generators for other languages"; purpose rules "Practices and tooling, not execution" and "Demonstrate, don't police"; scope decision "Production operations")
  - ontologies/technical/domain-models/context-map.md (section 2, AI & Agent Engineering shared kernel "Agent, tool, generator, permission mapping"; section 3, Specification bodies; section 4, "MCP tool generation | MCP generators | Out to the team")
  - ontologies/technical/domain-models/journey-map.md (Taking up a change to the MCP specification, stage 3; Validating a generator written in another language)
  - ontologies/technical/knowledge-graph/graph.yaml (capability, mode, mode reason, owner and journeys)
  - 'mgmt:rag/organizational-operating-model (section on language independence: "The Technical Team can validate portable generators and mappings")'
  - guidelines/product-ontology/05-contracts-and-tools.md (Language independence, Proposed)
  - tech:catalog/policy/tools-development-sandboxes-are-non-production
  - tech:catalog/capability/mcp-tool-catalog-generation
  - tech:catalog/capability/mcp-specification-tracking
  - ontologies/technical/domain-models/decisions-steward-survey.md (AI & Agent Engineering 4)
---

# Generator validation for other languages

Checks that generators written for other languages produce an equivalent MCP tool catalog (graph description). It compares and records a finding; it writes no reference generator, runs no generator for a product and requires no team to use a generator, whatever the finding.

## Where it sits

Subdomain **MCP tool generation**, in the Technical Team's **AI & Agent Engineering** domain ("Portable generators that turn OpenAPI and `permissions.yaml` into the MCP tool catalog, and validation of generators for other languages", Technical domain map). The subdomain says where the responsibility sits; it does not act.

- **Same subdomain, shared model** ("Agent, tool, generator, permission mapping"; Technical context map, section 2): *MCP tool catalog generation* writes and releases the reference generators this capability compares with; *MCP specification tracking* records a change to the MCP specification and assesses its effect on the generators.
- **Outside the domain:** the graph relates the capability to no subdomain outside its own (capability map, "Spans": none). No context-map row carries a finding from MCP tool generation to the Recommendation and adoption register (Reusable frameworks & components) or a difference report to a generator's authors in a Product Team (Open questions 4).
- **External party:** none directly. The MCP specification reaches MCP tool generation from Specification bodies OpenAPI · MCP · OKF through the anti-corruption layer (Technical context map, section 3), by way of MCP specification tracking.

## Roles

- **Accountable:** MCP generator maintainer (`tech:role/mcp-generator-maintainer`).
- **Contributing:** none recorded in the graph.
- **Named in this journey's stage 3** (`tech:journey/mcp-specification-change-uptake`, "Update and validation of the generators"): the MCP generator maintainer.

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate, from the graph: mode **deterministic**, with **AI-led and human-approved** as a secondary mode; provider **in-house**. Reason given there: "Equivalence of two catalogs is a programmable comparison; AI-written test suites and unexplained differences need a role holder's approval." This entry takes the accountable role, the MCP generator maintainer, as that role holder.

## Starts when

- In `tech:journey/mcp-specification-change-uptake`, stage 3, "Update and validation of the generators", after MCP specification tracking has assessed the change's effect on the generators (stage 2), alongside MCP tool catalog generation, which updates the reference generators. After a change to the MCP specification, every MCP generator in another language is marked not yet validated (decisions-steward-survey, AI & Agent Engineering 4) until it is validated again.
- In `tech:journey/generator-language-validation`, stages 2 and 4: "A Product Team or the Technical Team offers a generator in another language" (trigger), after intake of the generator and its origin (stage 1).

## Ends when

A finding is recorded for the generator in another language: that its MCP tool catalog is equivalent to the reference generators' catalog from the same inputs, or that it is not, with the differences found ("The generator is recorded as equivalent and recommended, or the differences are reported to its authors", outcome of `tech:journey/generator-language-validation`). Recommending it and telling adopting teams are not here (stage 4 of this journey: Component adoption support and the Recommendation and adoption register).

## Exceptions

Settled by a domain or context map, the graph (candidate), the operating model, a guideline or a catalog rule:

- **No equivalence without a comparison from the same inputs.** The comparison is of the catalogs two generators produce ("Comparison of catalogs from the same inputs", `tech:journey/generator-language-validation`, stage 2).
- **An AI-written test suite is not used, and an unexplained difference is not settled, without the MCP generator maintainer's approval** (graph mode reason).
- **A generator not found equivalent is not recorded as equivalent; its differences are reported to its authors** (journey outcome). Through what route is Open (Open questions 4).
- **Comparisons run only in the Technical Team's tools-development sandboxes** ([policy](../policies/tools-development-sandboxes-are-non-production.md), statement 1: "its sandboxes are the only environments it runs").
- **Only MCP generators.** It validates only MCP generators written in other languages, not OpenAPI or permissions generation for another technology, which sits with API documentation & contract tooling (decisions-steward-survey, AI & Agent Engineering 4).
- **A specification change resets the finding.** After a change to the MCP specification, a generator in another language is marked not yet validated (decisions-steward-survey, AI & Agent Engineering 4).
- **It binds no team.** A finding is advice; only standards approved by the Management Team's Standards subdomain bind (Technical domain map, "Demonstrate, don't police"). The team runs its own generator and owns its catalog (`pt:capability/mcp-catalog-generation`).
- **Not here:** writing and releasing the reference generators (*MCP tool catalog generation*); tracking the MCP specification (*MCP specification tracking*); recording a recommendation and who adopted it (*Recommendation and adoption register*); telling adopting teams (*Component adoption support*); the licence check of a contributed generator (*Vendor and licence assessment*, with Business Support's open-source licence advice, `tech:journey/generator-language-validation`, stage 3); generating `OpenAPI.yaml` and keeping `permissions.yaml` (API documentation & contract tooling).

Not settled; each is an open question:

- The reference set of inputs and what counts as equivalent (Open questions 3).
- The routes for a finding and a difference report (Open questions 4).

## Rules it depends on

- [Tools-development sandboxes are non-production and are for the Technical Team's tools development](../policies/tools-development-sandboxes-are-non-production.md) (Technical Team, draft).
- Product ontology guidelines, guide 5, "Language independence" (Proposed): other languages may produce "equivalent `OpenAPI.yaml` and `permissions.yaml` artifacts"; "The Technical Team validates portable generators and mappings." No catalog entry; not a binding rule.
- Technical domain map, purpose ("Demonstrate, don't police") and scope decision "Production operations". No catalog entry.
- No law is stated here.

## Used by

- `tech:journey/mcp-specification-change-uptake`, "Taking up a change to the MCP specification", stage 3, Update and validation of the generators. The specification and contract are written for this journey.
- Also, in the graph, not taken through phase 5 here: `tech:journey/generator-language-validation` (stages 2 and 4), its home journey.

## Specification

[`../specifications/generator-validation-for-other-languages.feature`](../specifications/generator-validation-for-other-languages.feature)

## Contract

[`../contracts/generator-validation-for-other-languages.md`](../contracts/generator-validation-for-other-languages.md) (draft). No cross-domain contract: no context-map row carries what this capability hands outside its domain.

## Personal data

None is needed. A comparison reads the descriptions and permission entries in reference inputs and the catalogs generated from them, not the data a product handles. A generator's authors are named by team, not by person.

## Open questions

1. **What "generators for other languages" are.** Decided: only MCP generators written in other languages (decisions-steward-survey, AI & Agent Engineering 4). Whether API documentation & contract tooling validates OpenAPI and permissions generation for another technology is that domain's to record (`tech-delivery-practices-tooling`).
2. **A finding after a specification change.** Decided: the generator is marked not yet validated (decisions-steward-survey, AI & Agent Engineering 4). What stage 4 tells adopting teams about the mark is not recorded.
3. **The reference inputs and the criterion.** "No agreed reference set of OpenAPI and permissions.yaml inputs to compare generators on is recorded" (gap, `tech:journey/generator-language-validation`, stage 2). What counts as equivalent (the same tools, the same descriptions, the same permission on each tool) is not recorded either.
4. **Routes outside the domain.** No context-map row carries a finding from MCP tool generation to the Recommendation and adoption register (Architecture & Standards), or a difference report to a generator's authors in a Product Team. Needs agreement from `tech-architecture-standards` and `pt-product-ontology`.
5. **Whether an equivalent generator goes out on the "MCP generators" row.** The cross-domain contract for that row is written for the reference generators' releases; whether a generator in another language found equivalent is offered on it is not recorded.
6. **The MCP specification itself is not in the RAG.** What the published specification requires of a tool description, and so of an equivalent catalog, is not held as evidence.
7. **Role question, parked:** who holds the MCP generator maintainer role is for the Management domain map's open questions.
