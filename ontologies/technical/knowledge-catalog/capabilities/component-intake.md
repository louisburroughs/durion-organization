---
id: tech:catalog/capability/component-intake
status: draft
steward: TBD
version: 0.1.0
graph_nodes: [tech:capability/component-intake]
sources:
  - ontologies/technical/domain-models/domain-map.md (Architecture & Standards; Reusable frameworks & components; purpose rules "Practices and tooling, not execution" and "Demonstrate, don't police"; scope decision "Production operations")
  - ontologies/technical/domain-models/context-map.md (subdomain links "Component sourcing (build or buy) | Reusable frameworks & components | sourced or built components" and "Packaging & dissemination | Reusable frameworks & components | reusable components"; domain coupling "Experimentation & Innovation → Architecture & Standards", customer–supplier)
  - ontologies/technical/domain-models/journey-map.md (Deciding to build or buy a technical component; Shared component from intake to retirement; Packaging and releasing a validated innovation)
  - ontologies/business-support/domain-models/journey-map.md (Licence clearance of a third-party or open-source component)
  - ontologies/technical/knowledge-graph/graph.yaml (candidate capability, roles and journeys; none agreed)
  - tech:catalog/policy/tools-development-sandboxes-are-non-production
  - tech:catalog/capability/build-or-buy-evaluation
  - tech:catalog/capability/component-maintenance-and-release
---

# Component intake

Takes packaged innovations and sourced or built components into the maintained reusable set. Taking a component in means Reusable frameworks & components accepts the lasting duty to maintain it; intake releases nothing, runs nothing in production and obliges no team to adopt the component.

## Where it sits

Subdomain **Reusable frameworks & components**, in the Technical Team's **Architecture & Standards** domain. The subdomain says where the responsibility sits; it does not act.

What is taken in arrives on two rows of the Technical context map, both inside the Technical Team:

- "Component sourcing (build or buy) | Reusable frameworks & components | sourced or built components | Bought or built components join the reusable set" (same domain; graph: "source of sourced or built components").
- "Packaging & dissemination | Reusable frameworks & components | reusable components | Packaged assets become maintained components" (Experimentation & Innovation to Architecture & Standards, customer–supplier: "Packaged components join the reusable frameworks"; graph: "source of packaged reusable components").

## Roles

Candidates from the graph; none is agreed.

- **Accountable:** Component maintainer (`tech:role/component-maintainer`), who "accepts the lasting duty to maintain whatever is taken in" (graph mode reason).
- **Contributing:** Sourcing analyst (`tech:role/sourcing-analyst`): "Hand-over of sourced or built components".
- **Named in journey stages beside it:** Innovation disseminator (`tech:role/innovation-disseminator`), in `tech:journey/shared-component-lifecycle`, stage 1, for packaged innovations.

## How it is done

Candidate, from the graph: mode **AI-led and human-approved**; provider **in-house**. Reason given there: "AI can check a candidate against intake criteria; a role accepts the lasting duty to maintain whatever is taken in."

## Starts when

- A sourced or built component is handed over from Component sourcing (build or buy) after a build-or-buy outcome (`tech:journey/build-or-buy-decision`, stage 6, "Intake into the reusable set").
- A packaged innovation is ready for the reusable set (`tech:journey/shared-component-lifecycle`, trigger and stage 1; `tech:journey/innovation-packaging-and-release`, stage 4, "Take-on into the maintained component set").
- `bss:journey/open-source-licence-clearance` also uses it, in stage 1 ("Request for licence advice"). What it does there is not recorded (Open questions 4).

## Ends when

The Component maintainer has accepted the candidate, which is then in the maintained reusable set with its maintenance sitting in Reusable frameworks & components; or has declined it, and it is not in the set. Releasing it is Component maintenance and release's work; registering a recommendation is the Recommendation and adoption register's.

## Exceptions

Settled by the graph (candidate) or a recorded decision:

- **A check prepared with AI is not an intake.** Only the Component maintainer's acceptance takes a component in (graph mode reason).
- **Provided, not run.** The Technical Team "runs nothing in production" (Technical domain map, purpose; scope decision "Production operations": "None"; [policy](../policies/tools-development-sandboxes-are-non-production.md), point 1). Taking a component in puts it in no product.
- **Intake binds no team.** "Adoption is driven by demonstrated value. Only standards approved by the Management Team's Standards subdomain are binding" (Technical domain map, purpose, "Demonstrate, don't police").
- **Intake is not a release.** A component in the set is released by [Component maintenance and release](component-maintenance-and-release.md), whose contract needs the component to be in the maintained reusable set first (`tech.not-found.component-not-in-reusable-set`).

Not settled; each is an open question:

- What the intake criteria are (Open questions 1).
- Whether a licence record must exist before a sourced component is taken in (Open questions 2).
- What happens to a declined candidate (Open questions 3).

## Rules it depends on

- [The tools-development sandboxes are non-production](../policies/tools-development-sandboxes-are-non-production.md) (Technical Team, draft), point 1: the Technical Team runs nothing in production.
- Technical domain map, purpose: "Practices and tooling, not execution" and "Demonstrate, don't police". Recorded; no catalog entry.
- Approved standards and Business Support's security and privacy policies are constraints the Technical Team accepts as they are (repository context-map rule; Technical context map, "Technical standards | security policies | Into the Technical Team"). Which of them a candidate must meet to be taken in is not recorded (Open questions 1).
- No law is stated here. The RAG holds no source on duties that attach to taking a third-party or open-source component into a set others embed (see the notes' evidence needed).

## Used by

- `tech:journey/build-or-buy-decision`, "Deciding to build or buy a technical component", stage 6, Intake into the reusable set. The specification and contract are written for this journey.
- Also, in the graphs: `tech:journey/shared-component-lifecycle` (stage 1), `tech:journey/innovation-packaging-and-release` (stage 4) and `bss:journey/open-source-licence-clearance` (stage 1).

## Specification

[`../specifications/component-intake.feature`](../specifications/component-intake.feature)

## Contract

[`../contracts/component-intake.md`](../contracts/component-intake.md) (draft). No cross-domain contract is written here: the row from Component sourcing is inside the domain, and on the row from Packaging & dissemination this capability is the receiving side, not the owner of what is exposed.

## Personal data

None. A component is software; nothing about a person is needed to take it in.

## Open questions

1. **Intake criteria.** The mode reason names "intake criteria"; none is recorded (Technical glossary, "Maintained reusable set": "What the intake criteria are is not recorded"). Conformance to approved standards and security policies, licence clearance, and the effort to maintain the component are possible conditions, none of them recorded.
2. **Licence basis before intake.** The journey's outcome is "The component is sourced or built, its licence basis recorded, and it is available in the reusable set", with the licence record at stage 5 and intake at stage 6. No source makes the licence record a condition of intake.
3. **A declined candidate.** Whether a declined sourced component goes back to Component sourcing, or a declined packaged innovation back to Packaging & dissemination, is not recorded.
4. **Use from Business Support's journey.** `bss:journey/open-source-licence-clearance` puts this capability in stage 1, "Request for licence advice", beside a Product Team's shipped-component inventory. No context-map row carries anything between Reusable frameworks & components and Business Support's Legal domain, and intake is not a request for advice.
5. **Whether intake makes a recommendation.** In `tech:journey/build-or-buy-decision` intake and the register are in the same stage; in `tech:journey/innovation-packaging-and-release` take-on comes before recording in the register. Whether every component taken in is thereby recommended is not recorded.
6. **Role question, parked:** who holds the Component maintainer role is a role question for the Management domain map's open questions.
