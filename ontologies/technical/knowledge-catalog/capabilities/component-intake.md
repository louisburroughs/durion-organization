---
id: tech:catalog/capability/component-intake
status: accepted
steward: tech:role/component-maintainer
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [tech:capability/component-intake]
sources:
  - ontologies/technical/domain-models/domain-map.md (Architecture & Standards; Reusable frameworks & components; purpose rules "Practices and tooling, not execution" and "Demonstrate, don't police"; scope decision "Production operations")
  - ontologies/technical/domain-models/context-map.md (subdomain links "Component sourcing (build or buy) | Reusable frameworks & components | sourced or built components" and "Packaging & dissemination | Reusable frameworks & components | reusable components"; domain coupling "Experimentation & Innovation → Architecture & Standards", customer–supplier)
  - ontologies/technical/domain-models/journey-map.md (Deciding to build or buy a technical component; Shared component from intake to retirement; Packaging and releasing a validated innovation)
  - ontologies/business-support/domain-models/journey-map.md (Licence clearance of a third-party or open-source component)
  - ontologies/technical/knowledge-graph/graph.yaml (capability, roles and journeys)
  - tech:catalog/policy/tools-development-sandboxes-are-non-production
  - tech:catalog/capability/build-or-buy-evaluation
  - tech:catalog/capability/component-maintenance-and-release
  - ontologies/technical/domain-models/decisions-steward-survey.md (Architecture & Standards 8)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (tech-044)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (tech-045)
---

# Component intake

Takes packaged innovations and sourced or built components into the maintained reusable set. Taking a component in means Reusable frameworks & components accepts the lasting duty to maintain it; intake releases nothing, runs nothing in production and obliges no team to adopt the component.

## Where it sits

Subdomain **Reusable frameworks & components**, in the Technical Team's **Architecture & Standards** domain. The subdomain says where the responsibility sits; it does not act.

What is taken in arrives on two rows of the Technical context map, both inside the Technical Team:

- "Component sourcing (build or buy) | Reusable frameworks & components | sourced or built components | Bought or built components join the reusable set" (same domain; graph: "source of sourced or built components").
- "Packaging & dissemination | Reusable frameworks & components | reusable components | Packaged assets become maintained components" (Experimentation & Innovation to Architecture & Standards, customer–supplier: "Packaged components join the reusable frameworks"; graph: "source of packaged reusable components").

## Roles

- **Accountable:** Component maintainer (`tech:role/component-maintainer`), who "accepts the lasting duty to maintain whatever is taken in" (graph mode reason).
- **Contributing:** Sourcing analyst (`tech:role/sourcing-analyst`): "Hand-over of sourced or built components".
- **Named in journey stages beside it:** Innovation disseminator (`tech:role/innovation-disseminator`), in `tech:journey/shared-component-lifecycle`, stage 1, for packaged innovations.

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate, from the graph: mode **AI-led and human-approved**; provider **in-house**. Reason given there: "AI can check a candidate against intake criteria; a role accepts the lasting duty to maintain whatever is taken in."

## Starts when

- A sourced or built component is handed over from Component sourcing (build or buy) after a build-or-buy outcome (`tech:journey/build-or-buy-decision`, stage 6, "Intake into the reusable set"). It may be taken in only with a licence record and a standing build-or-buy outcome (steward survey, Architecture & Standards 8).
- A packaged innovation is ready for the reusable set (`tech:journey/shared-component-lifecycle`, trigger and stage 1; `tech:journey/innovation-packaging-and-release`, stage 4, "Take-on into the maintained component set").
- A build-or-buy outcome is withdrawn: pending intake of that component stops, and a review of components already in the set starts, without automatic removal (steward survey, Architecture & Standards 8).

It was decided that intake leaves stage 1 of `bss:journey/open-source-licence-clearance`: intake is not a request for licence advice; Build-or-buy evaluation makes that request (steward survey, Architecture & Standards 8).

## Ends when

The Component maintainer has accepted the candidate, which is then in the maintained reusable set with its maintenance sitting in Reusable frameworks & components; or has declined it, and it is not in the set. Releasing it is Component maintenance and release's work; registering a recommendation is the Recommendation and adoption register's.

## Exceptions

Settled by the graph (candidate) or a recorded decision:

- **A check prepared with AI is not an intake.** Only the Component maintainer's acceptance takes a component in (graph mode reason).
- **Provided, not run.** The Technical Team "runs nothing in production" (Technical domain map, purpose; scope decision "Production operations": "None"; [policy](../policies/tools-development-sandboxes-are-non-production.md), point 1). Taking a component in puts it in no product.
- **Intake binds no team.** "Adoption is driven by demonstrated value. Only standards approved by the Management Team's Standards subdomain are binding" (Technical domain map, purpose, "Demonstrate, don't police").
- **Intake is not a release.** A component in the set is released by [Component maintenance and release](component-maintenance-and-release.md), whose contract needs the component to be in the maintained reusable set first (`tech.not-found.component-not-in-reusable-set`).
- **A sourced or built component needs a licence record and a standing outcome.** Without both it is not taken in (steward survey, Architecture & Standards 8). A packaged innovation entering the maintained set needs a licence record too (tech-045, 9 December 2026).
- **A withdrawn outcome removes nothing automatically.** It stops pending intake and starts a review of components already in the set; products embed them, so removing one without review would break adopters (same decision). Build-or-buy evaluation holds that review (tech-044, 9 December 2026).

Not settled; each is an open question:

- What the intake criteria are, beyond the licence record and the standing outcome (Open questions 1).
- What happens to a declined candidate (Open questions 3).

## Rules it depends on

- [The tools-development sandboxes are non-production](../policies/tools-development-sandboxes-are-non-production.md) (Technical Team, draft), point 1: the Technical Team runs nothing in production.
- Technical domain map, purpose: "Practices and tooling, not execution" and "Demonstrate, don't police". Recorded; no catalog entry.
- Approved standards and Business Support's security and privacy policies are constraints the Technical Team accepts as they are (repository context-map rule; Technical context map, Business Support, "Technical standards | security policies; ... | Two-way"). Which of them a candidate must meet to be taken in is not recorded (Open questions 1).
- No law is stated here. The RAG holds no source on duties that attach to taking a third-party or open-source component into a set others embed (see the notes' evidence needed).
- [Engineering principles: architecture](../policies/engineering-principles-architecture.md) (accepted), EP-ARC-08.

## Used by

- `tech:journey/build-or-buy-decision`, "Deciding to build or buy a technical component", stage 6, Intake into the reusable set. The specification and contract are written for this journey.
- Also, in the graphs: `tech:journey/shared-component-lifecycle` (stage 1) and `tech:journey/innovation-packaging-and-release` (stage 4).

## Specification

[`../specifications/component-intake.feature`](../specifications/component-intake.feature)

## Contract

[`../contracts/component-intake.md`](../contracts/component-intake.md) (draft). No cross-domain contract is written here: the row from Component sourcing is inside the domain, and on the row from Packaging & dissemination this capability is the receiving side, not the owner of what is exposed.

## Personal data

None. A component is software; nothing about a person is needed to take it in.

## Open questions

1. **Intake criteria.** The mode reason names "intake criteria". Two are decided for a sourced or built component: a licence record and a standing build-or-buy outcome (steward survey, Architecture & Standards 8). Others (conformance to approved standards and security policies, the effort to maintain the component) are not recorded. Decided (tech-045, 9 December 2026): a packaged innovation entering the maintained set needs a licence record too, in Licence clearance record keeping, like any other component.
2. **Licence basis before intake.** Decided (steward survey, Architecture & Standards 8): intake requires a licence record; the `precedes` edges from Licence clearance record keeping and Build-or-buy evaluation become `requires` (survey knock-on notes). Decided (tech-044, 9 December 2026): Build-or-buy evaluation holds the review of components already in the set after its own outcome is withdrawn; Component advisory and withdrawal stays limited to a fault in a shared component.
3. **A declined candidate.** Whether a declined sourced component goes back to Component sourcing, or a declined packaged innovation back to Packaging & dissemination, is not recorded.
4. **Use from Business Support's journey.** Decided (steward survey, Architecture & Standards 8): intake leaves stage 1 of `bss:journey/open-source-licence-clearance` (graph change listed in the survey knock-on notes; needs agreement from `bss-legal`). Carried into the graph: the stage no longer uses this capability.
5. **Whether intake makes a recommendation.** In `tech:journey/build-or-buy-decision` intake and the register are in the same stage; in `tech:journey/innovation-packaging-and-release` take-on comes before recording in the register. Whether every component taken in is thereby recommended is not recorded.
6. **Role question, parked:** who holds the Component maintainer role is a role question for the Management domain map's open questions.
