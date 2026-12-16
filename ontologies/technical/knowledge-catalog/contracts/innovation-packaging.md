---
id: tech:catalog/contract/innovation-packaging
status: accepted
steward: tech:role/innovation-disseminator
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: tech:capability/innovation-packaging
graph_nodes: [tech:capability/innovation-packaging]
sources:
  - tech:catalog/capability/innovation-packaging
  - tech:catalog/specification/innovation-packaging
  - tech:catalog/policy/one-register-of-recommendations-and-adoptions
  - tech:catalog/policy/tools-development-sandboxes-are-non-production
  - tech:catalog/contract/cross-context-validation
  - tech:catalog/contract/packaging-dissemination-to-reusable-frameworks-components-reusable-components
  - tech:catalog/contract/packaging-dissemination-to-product-engineering-packaged-reusable-assets
  - tech:catalog/contract/adoption-documentation
  - tech:catalog/contract/recommendation-and-adoption-register
  - ontologies/technical/domain-models/domain-map.md
  - ontologies/technical/domain-models/context-map.md
  - ontologies/technical/domain-models/journey-map.md
  - ontologies/technical/knowledge-graph/graph.yaml
  - ontologies/technical/domain-models/decisions-steward-survey.md (Experimentation & Innovation 7)
  - ontologies/technical/domain-models/decisions-steward-survey.md (AI & Agent Engineering 11)
  - ontologies/technical/domain-models/decisions-steward-survey.md (Delivery Practices & Tooling 4)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (tech-046)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (tech-045)
  - ontologies/management/domain-models/reviews/open-register-2/confirm-apply/ROUND-2-OUTCOME.md (Q-123)
  - ontologies/management/domain-models/reviews/open-register-3/BOARD-ANSWERS.md (R-47, tech3-070)
---

# Innovation packaging: capability contract

Promises Adoption documentation, Reusable frameworks & components and, through them, the teams, that a packaged innovation exists only for a validated innovation and only once the Innovation disseminator has approved its package; and promises that packaging records nothing in the register, binds no team and runs nothing in a product. Written for `tech:journey/domain-agent-tooling-release`, stage 5. The term "assembled package" and the grouping of inputs and outputs are *Proposed*.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The validated innovation | The item, in this journey the agent tooling, with its approved validation result showing it works beyond its origin | Generalization & validation (row "validated innovations"; Cross-context validation, guarantee 1); Innovation generalizer | no | always |
| A shared model for reuse | A registered shared semantic model to package | Shared semantic model registry (row "shared models for reuse") | no | when the item is a registered shared model; not in this journey |
| The approval | Approved or declined, as fit to release | Innovation disseminator (`tech:role/innovation-disseminator`) | no | before anything is released |
| The approval of a withdrawal | Approved or declined: the withdrawal of a packaged innovation outside the maintained reusable set, which the Innovation disseminator has proposed | Innovation generalizer (`tech:role/innovation-generalizer`), a second check that the fault is real (The Board, R-47, 10 December 2026) | no | before a withdrawal takes effect |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| *Proposed.* The assembled package, awaiting approval | The package as assembled; released to nobody. Open: what it holds (entry, open question 1) | Innovation disseminator | no |
| The packaged innovation | A reusable asset other teams can pick up | Adoption documentation (same subdomain); Reusable frameworks & components (row "reusable components"; [cross-domain contract](packaging-dissemination-to-reusable-frameworks-components-reusable-components.md)). The Product Teams only once its documentation is approved (row "packaged reusable assets") | no |
| *Proposed.* That the package was declined | That the assembled package is not released | Innovation disseminator; whoever assembled it | no |

## Preconditions

1. The item is a validated innovation: the Innovation generalizer has approved a validation result showing it works beyond its origin (`tech:catalog/contract/cross-context-validation`, guarantees 1 and 4; row "validated innovations"; specification, first and third scenarios).
2. A package has been assembled from it (graph mode reason; first and second scenarios). Open: what it holds (entry, open question 1).
3. The Innovation disseminator has approved the package, *Proposed:* before release (graph mode reason; first and second scenarios).

## Guarantees

1. An approved package is a packaged innovation, a reusable asset other teams can pick up, and it passes to Adoption documentation and to Reusable frameworks & components ("An approved package becomes a packaged innovation other teams can pick up"; rows "reusable components" and "packaged reusable assets").
2. *Proposed.* An assembled package that the Innovation disseminator has not approved, or has declined, is not a packaged innovation and reaches no team and no component set ("An assembled package is not released until the Innovation disseminator approves it").
3. No package is assembled for an item without an approved validation result showing it works beyond its origin ("Only a validated innovation is packaged").
4. Packaging records nothing in the recommendation and adoption register; that stays in Reusable frameworks & components ("Packaging records nothing in the register and binds no team"; `tech:catalog/policy/one-register-of-recommendations-and-adoptions`, point 1).
5. A packaged innovation obliges no team to adopt it, and the Technical Team runs it in no product (same scenario; Technical domain map, purpose; `tech:catalog/policy/tools-development-sandboxes-are-non-production`, point 1).
6. Packaging drafts no standard proposal and sends nothing straight to Technical standards; a packaged innovation goes towards a standard proposal only through the pattern catalog in Reference architectures & patterns, once proven in use ("A packaged innovation goes towards a standard only through the pattern catalog"; steward survey decision, Experimentation & Innovation 7).
7. Agent tooling built from a domain agent method or from another team's process follows the full innovation path: besides packaging, it goes through reuse readiness, the licence check, component intake and adoption documentation, and teams are helped to adopt it in Component adoption support, not in Adoption support ("Agent tooling follows the full innovation path"; steward survey decision, AI & Agent Engineering 11).
8. Pipeline tooling is not packaged here: CI/CD practices & pipeline tooling releases it directly to the Product Teams (steward survey decision, Delivery Practices & Tooling 4). No scenario states it.
9. *Proposed:* A packaged innovation outside the maintained reusable set is corrected here only once the Innovation disseminator has approved the correction, before it takes effect ("A packaged innovation outside the maintained reusable set is corrected only on approval"; open register, tech-046). It is withdrawn here only on the Innovation disseminator's proposal and once the Innovation generalizer has approved the withdrawal, before it takes effect; the role that proposes does not approve ("...withdrawn only on approval"; open register, tech-046; The Board, R-47, tech3-070, 10 December 2026).
10. A packaged innovation inside the maintained reusable set is not corrected or withdrawn here; that is `tech:capability/component-advisory-and-withdrawal` ("A packaged innovation in the maintained set is not corrected here"; same decision).
11. A packaged innovation entering the maintained set has a record in `tech:capability/licence-clearance-record-keeping`, like any other component; the obligation does not depend on advice (open register, tech-045, Option A). Kept by that capability, not here.

Not promised, because nothing recorded supports it: what a package holds (entry, open question 1); where packaging falls in the full innovation path relative to reuse readiness and the licence check, which the decision lists without placing packaging (open questions 2 and 5); that a packaged innovation other than agent tooling is taken into the maintained component set (open question 3); that the register holds the Technical Team's own tooling (open question 4); an announcement to the teams (open question 6).

## Error behaviour

`tech.declined.components-are-provided-not-run` and `tech.undecided.what-counts-as-a-recommendation` exist; the other codes are new and are reported in the run notes for `errors.md`.

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| Packaging is asked for an item with no approved validation result showing it works beyond its origin | `tech.not-ready.innovation-not-validated` | No package is assembled (guarantee 3) | Has the item validated through Cross-context validation first |
| *Proposed.* A package is to be approved or declined and none has been assembled | `tech.not-ready.package-not-assembled` | Nothing is approved or released | Has the package assembled first |
| *Proposed.* The Innovation disseminator declines the assembled package | `tech.declined.package-not-accepted` | It is not a packaged innovation and reaches no team or component set (guarantee 2) | Changes the package and proposes it again |
| *Proposed.* A packaged innovation is asked for and none has been approved for the item | `tech.not-found.packaged-innovation-not-found` | Nothing is returned; no assembled package is returned in its place | Checks whether the item has been validated and its package approved |
| Packaging is asked to put the package into a product, run it, or make a team take it | `tech.declined.components-are-provided-not-run` | Nothing is run and nothing is required of any team (guarantee 5) | The Product Team embeds and runs by its own choice; a requirement on every team comes only from a standard approved in Standards |
| Packaging is asked to record the item, or its adoption, in the register | `tech.declined.packaging-is-not-registering` | Nothing is recorded here (guarantee 4) | Has the recommendation entered by Recommendation and adoption register |
| Packaging is asked to draft a standard proposal, or to send a packaged innovation straight to Technical standards | `tech.declined.packaging-drafts-no-standard-proposal` | Nothing is drafted or sent (guarantee 6) | Offers the item to Pattern catalog curation once it is proven in use; a team's request for a standard goes to the one intake in Technical standards, held in `tech:capability/standards-proposal-drafting` (Q-123), which does not take a packaged innovation as a request |
| A correction or withdrawal is asked for a packaged innovation that is in the maintained reusable set | `tech.declined.packaged-innovation-in-maintained-set` (new) | Nothing is corrected or withdrawn here (guarantee 10) | Goes through Component advisory and withdrawal |
| *Proposed:* The Innovation disseminator declines a correction, or the Innovation generalizer declines a proposed withdrawal, of a packaged innovation | `tech.declined.package-change-not-accepted` (new) | The packaged innovation stays as it is (guarantee 9) | Changes the proposal and puts it again |
| *Proposed.* It is needed what a package holds, to assemble or approve one | `tech.undecided.package-contents-not-defined` | No package is judged against an invented criterion | Stops and raises the open question (entry, open question 1) |
| *Proposed.* It is needed whether a readiness judgement must come before packaging | `tech.undecided.reuse-readiness-before-packaging` | Nothing is refused or packaged on that ground on an assumption | Stops and raises the open question (entry, open question 2) |
| *Proposed.* It is needed whether the packaged tooling is a recommendation the register holds | `tech.undecided.what-counts-as-a-recommendation` | Nothing is handed over as a recommendation on an assumption | Stops and raises the open question (entry, open question 4) |

## Rules enforced

- [tech:catalog/policy/one-register-of-recommendations-and-adoptions](../policies/one-register-of-recommendations-and-adoptions.md) (point 1): guarantee 4, `tech.declined.packaging-is-not-registering`.
- [tech:catalog/policy/tools-development-sandboxes-are-non-production](../policies/tools-development-sandboxes-are-non-production.md) (point 1): guarantee 5, `tech.declined.components-are-provided-not-run`.
- Technical domain map, purpose, "Demonstrate, don't police" (no catalog entry): guarantee 5.
- The capability's candidate mode (graph: "a role holder approves each package before release"): preconditions 2 and 3, guarantees 1 and 2. A candidate, not a rule.

## Related capabilities

Edges to other capabilities of `tech:journey/domain-agent-tooling-release` only. Report only; proposed.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| Innovation packaging | requires | Cross-context validation (`tech:capability/cross-context-validation`) | Precondition 1 holds only because Cross-context validation approved a result showing the item works beyond its origin (its guarantees 1 and 4); same domain, row "validated innovations" |
| Adoption documentation (`tech:capability/adoption-documentation`) | requires | Innovation packaging | Its precondition 1, "an item to document exists: a packaged innovation", holds only because this capability's guarantee 1 made it true; both in stage 5 |
| Innovation packaging | precedes | Recommendation and adoption register (`tech:capability/recommendation-and-adoption-register`) | Both in stage 5; a packaged innovation is one of the items the register holds (register contract, precondition 1). Not `requires`: whether the Technical Team's own tooling is a recommendation is undecided (entry, open question 4) |
| Adopter fault notification (`tech:capability/adopter-fault-notification`) | precedes | Innovation packaging | For a packaged innovation outside the maintained reusable set: a fault reported to adopters is followed by a correction or withdrawal here (open register, tech-046). Added by that decision |
| Innovation packaging | precedes | Adoption support (`tech:capability/adoption-support`) | Order only: stage 5 before stage 6. Not `requires`: Adoption support also starts from an item the register shows (its precondition 1). For agent tooling, AI & Agent Engineering 11 puts Component adoption support in stage 6 instead (guarantee 7); this row goes when the graph's stage changes |

## Links

- Capability entry: [`../capabilities/innovation-packaging.md`](../capabilities/innovation-packaging.md)
- Specification: [`../specifications/innovation-packaging.feature`](../specifications/innovation-packaging.feature)
- Rules: [`../policies/one-register-of-recommendations-and-adoptions.md`](../policies/one-register-of-recommendations-and-adoptions.md), [`../policies/tools-development-sandboxes-are-non-production.md`](../policies/tools-development-sandboxes-are-non-production.md)
- Decisions: Technical domain map, purpose ("Practices and tooling, not execution"; "Demonstrate, don't police"); Decisions from review, "How many registers does the Technical Team keep of what it has recommended and who adopted it?"
- Cross-domain contracts it relies on: [`packaging-dissemination-to-reusable-frameworks-components-reusable-components.md`](packaging-dissemination-to-reusable-frameworks-components-reusable-components.md) (written in this run); [`packaging-dissemination-to-product-engineering-packaged-reusable-assets.md`](packaging-dissemination-to-product-engineering-packaged-reusable-assets.md) (the asset reaches the Product Teams on that row, once documented).

## Open questions

1. What a package holds (entry, open question 1): precondition 2 cannot be checked against a stated criterion.
2. Decided in part (AI & Agent Engineering 11): agent tooling goes through reuse readiness; whether that judgement comes before packaging is not stated (entry, open question 2).
3. Settled for agent tooling (AI & Agent Engineering 11): it goes through component intake (guarantee 7). For other packaged innovations, open (entry, open question 3).
4. Whether the register holds the Technical Team's own tooling, and on which row a recommendation crosses (entry, open question 4).
5. Decided in part (AI & Agent Engineering 11): agent tooling goes through the licence check; whether that comes before packaging is not stated (entry, open question 5).
6. How a release is announced to the teams (entry, open question 6).
7. The secondary mode is deterministic ("scripted builds can produce it"); whether a scripted build may produce a release without approval is not recorded. Every package here needs approval.
