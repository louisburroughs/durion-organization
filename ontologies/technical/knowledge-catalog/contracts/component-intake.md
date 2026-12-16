---
id: tech:catalog/contract/component-intake
status: accepted
steward: tech:role/component-maintainer
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: tech:capability/component-intake
graph_nodes: [tech:capability/component-intake]
sources:
  - tech:catalog/capability/component-intake
  - tech:catalog/specification/component-intake
  - tech:catalog/policy/tools-development-sandboxes-are-non-production
  - tech:catalog/policy/engineering-principles-architecture
  - tech:catalog/contract/build-or-buy-evaluation
  - tech:catalog/contract/component-maintenance-and-release
  - ontologies/technical/domain-models/domain-map.md
  - ontologies/technical/domain-models/context-map.md
  - ontologies/technical/domain-models/journey-map.md
  - ontologies/technical/knowledge-graph/graph.yaml
  - ontologies/technical/domain-models/decisions-steward-survey.md (Architecture & Standards 8)
  - ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (tech2-020)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (tech-044, tech-045)
---

# Component intake: capability contract

Promises Component sourcing (build or buy) and Packaging & dissemination, which hand components over, and Component maintenance and release, which releases them, that a component is in the maintained reusable set only once the Component maintainer has accepted it, and that its maintenance then sits in Reusable frameworks & components; and promises that intake releases nothing, runs nothing in production and obliges no team. Written for `tech:journey/build-or-buy-decision`, stage 6. The grouping of inputs and outputs, and the terms "candidate component" and "intake check", are *Proposed*.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| A sourced or built component | The component and the build-or-buy outcome it follows | Component sourcing (build or buy), Sourcing analyst (context-map row "sourced or built components"; graph, "Hand-over of sourced or built components") | no | when the candidate is sourced or built |
| The licence record | That a licence record is kept for the sourced or built component | Licence clearance record keeping, Component sourcing (build or buy) (steward survey, Architecture & Standards 8) | no | always (for a packaged innovation too: tech-045) |
| A withdrawn build-or-buy outcome | That the outcome a component follows no longer stands | Build-or-buy evaluation, Component sourcing (build or buy) (steward survey, Architecture & Standards 8) | no | when an outcome is withdrawn |
| A packaged reusable component | The packaged innovation, ready for the reusable set | Packaging & dissemination (context-map row "reusable components") | no | when the candidate is a packaged innovation |
| The intake check | How the candidate component meets the intake criteria, *Proposed:* prepared with AI. Open: which criteria (entry, open question 1) | Reusable frameworks & components, same subdomain | no | always |
| The acceptance or the decline | The Component maintainer's decision on the candidate component | Component maintainer (`tech:role/component-maintainer`) | no | always |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The intake check, awaiting a decision | The check | Component maintainer | no |
| The component in the maintained reusable set | That the component is in the set and maintained in Reusable frameworks & components | Reusable frameworks & components (Component maintenance and release; Recommendation and adoption register) | no |
| That the candidate is not taken in | That the candidate was declined, or the request was not one this capability takes | *Proposed:* Whoever handed it over. Open: what happens next (entry, open question 3) | no |
| A review of a component already in the set | That a withdrawn outcome covers a component already in the set, which is to be reviewed, not removed | Component sourcing (build or buy): Build-or-buy evaluation holds the review (tech-044); sent by the operation `withdraw-pending-intake` (open register 2, tech2-020) | no |

## Preconditions

1. A candidate component has been handed over, from Component sourcing (build or buy) or from Packaging & dissemination (specification, first two scenarios, Given; context-map rows "sourced or built components" and "reusable components").
2. For the candidate to be taken in: an intake check has been prepared (first two scenarios, Given; graph mode reason).
3. For the candidate to be taken in: the Component maintainer has accepted it (first two scenarios, When; graph mode reason).
4. For a candidate to be taken in: a licence record is kept for it, a packaged innovation included (tech-045); for a sourced or built candidate, its build-or-buy outcome also stands ("A sourced component with no licence record or no standing outcome is not taken in"; steward survey, Architecture & Standards 8).

## Guarantees

1. A component is in the maintained reusable set only once the Component maintainer has accepted it, and its maintenance then sits in Reusable frameworks & components ("The Component maintainer takes a sourced or built component into the reusable set"; "A packaged innovation is taken into the reusable set").
2. A check the Component maintainer has not accepted is not an intake, and nothing is released on it ("A prepared check is not an intake").
3. A declined candidate is not in the maintained reusable set ("A declined candidate is not taken in").
4. Taking a component in obliges no Product Team to adopt it, and the Technical Team runs it in no product ("Taking a component in obliges no team and runs nothing"; Technical domain map, purpose; `tech:catalog/policy/tools-development-sandboxes-are-non-production`, point 1).
5. A sourced or built component with no licence record, or whose build-or-buy outcome does not stand, is not taken in ("A sourced component with no licence record or no standing outcome is not taken in"; steward survey, Architecture & Standards 8). A packaged innovation with no licence record is not taken in either (tech-045, 9 December 2026).
6. When a build-or-buy outcome is withdrawn, pending intake of the component stops, a review starts for a component already in the set, and nothing is removed automatically ("A withdrawn build-or-buy outcome stops pending intake and starts a review without removal"; same decision).

It promises nothing about the intake criteria beyond the licence record and the standing outcome, about where a declined candidate goes, or about whether intake makes a recommendation (open questions 1, 3 and 5).

## Error behaviour

All codes but `tech.declined.components-are-provided-not-run` and `tech.not-found.component-not-in-reusable-set` are new and are proposed in this run's notes. No scenario covers the `not-ready`, `not-found` and `undecided` rows.

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| *Proposed.* Intake is asked for and no candidate component has been handed over | `tech.not-ready.intake-candidate-not-handed-over` | Nothing is checked or taken in (precondition 1) | Hands the component over from Component sourcing or Packaging & dissemination |
| A component is to be released or relied on as part of the set and the Component maintainer has not accepted it | `tech.not-ready.component-intake-not-accepted` | It is not in the set (guarantee 2) | Puts the intake check to the Component maintainer |
| The Component maintainer declines the candidate component | `tech.declined.component-intake-not-accepted` | It is not in the set (guarantee 3) | *Proposed:* Open: whoever handed it over decides what follows (open question 3) |
| *Proposed.* An intake check is asked about, accepted or declined and none exists | `tech.not-found.intake-check-not-found` | Nothing is taken in | Asks for intake |
| *Proposed.* Whether a component is in the set is asked and it is not | `tech.not-found.component-not-in-reusable-set` | Nothing is returned as in the set | Has the component taken in through Component intake |
| Intake is asked to put a component into a product, or to run it | `tech.declined.components-are-provided-not-run` | Nothing is run (guarantee 4) | The Product Team embeds and runs it in its own product |
| Intake is asked to require a team to adopt the component | `tech.declined.intake-obliges-no-team` | Nothing is required of any team (guarantee 4) | A requirement on every team comes only from a standard approved in Standards |
| *Proposed.* An intake check needs criteria and none is recorded | `tech.undecided.intake-criteria-not-defined` | No candidate is judged against an invented criterion | Stops and raises the open question (entry, open question 1) |
| A component is to be taken in and no licence record is kept for it | `tech.not-found.licence-record-not-found` | It is not taken in (guarantee 5) | Has the licence record kept in Component sourcing first |
| A sourced or built component is to be taken in and its build-or-buy outcome does not stand | `tech.withdrawn.build-or-buy-outcome-withdrawn` | It is not taken in, and pending intake stops (guarantees 5 and 6) | Asks Component sourcing for a new evaluation if the need remains |
| Intake is asked for as a request for licence advice, for example from Business Support's licence-clearance journey | `tech.not-ready.intake-candidate-not-handed-over` | Nothing is taken in; intake is not a request for advice (steward survey, Architecture & Standards 8) | Build-or-buy evaluation asks for licence advice |

## Rules enforced

- [tech:catalog/policy/tools-development-sandboxes-are-non-production](../policies/tools-development-sandboxes-are-non-production.md) (point 1): guarantee 4.
- Technical domain map, purpose, "Demonstrate, don't police" (no catalog entry): guarantee 4.
- The capability's candidate mode (graph: "a role accepts the lasting duty to maintain whatever is taken in"): preconditions 2 and 3, guarantees 1 to 3. A candidate, not a rule.
- [`tech:catalog/policy/engineering-principles-architecture`](../policies/engineering-principles-architecture.md), EP-ARC-08 (accepted, The Board, 15 December 2026). Which guarantee it backs is open.

## Related capabilities

Edges to other capabilities of `tech:journey/build-or-buy-decision`. Report only; proposed.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| Component intake | requires | Build-or-buy evaluation (`tech:capability/build-or-buy-evaluation`) | Precondition 4: a sourced or built component needs a standing outcome (steward survey, Architecture & Standards 8). Replaces the earlier `precedes`; a packaged innovation is taken in with no build-or-buy outcome |
| Component intake | requires | Licence clearance record keeping (`tech:capability/licence-clearance-record-keeping`) | Precondition 4: a sourced or built component needs a licence record (steward survey, Architecture & Standards 8). Replaces the earlier `precedes` |
| *Proposed.* Component intake | precedes | Recommendation and adoption register (`tech:capability/recommendation-and-adoption-register`) | Order only: take-on (stage 4) before recording in the register (stage 5) in `tech:journey/innovation-packaging-and-release`; same stage (6) in this journey |

Outside this journey: Component maintenance and release (`tech:capability/component-maintenance-and-release`) requires Component intake. Its precondition 1, "The component is in the maintained reusable set", holds only because this capability's guarantee 1 made it true (`tech:journey/shared-component-lifecycle`, stage 1 before stage 2). Reported in the notes.

## Links

- Capability entry: [`../capabilities/component-intake.md`](../capabilities/component-intake.md)
- Specification: [`../specifications/component-intake.feature`](../specifications/component-intake.feature)
- Rules: [`../policies/tools-development-sandboxes-are-non-production.md`](../policies/tools-development-sandboxes-are-non-production.md)
- Decisions: Technical domain map, purpose ("Practices and tooling, not execution"; "Demonstrate, don't police"); scope decision "Production operations"; steward survey, Architecture & Standards 8.
- Cross-domain contracts it relies on: none written. The row "Packaging & dissemination | Reusable frameworks & components | reusable components" crosses domains inside the Technical Team; Packaging & dissemination owns what is exposed and has no contract for it yet.

## Open questions

1. What the intake criteria are (entry, open question 1).
2. Decided: a licence record and a standing outcome before intake (Architecture & Standards 8). Build-or-buy evaluation holds the review after a withdrawal (tech-044); the tool design's `withdraw-pending-intake` stops pending intake and sends the review there (open register 2, tech2-020). A packaged innovation needs a licence record too (tech-045).
3. What happens to a declined candidate (entry, open question 3).
4. Decided: intake leaves Business Support's licence-clearance journey (Architecture & Standards 8; entry, open question 4).
5. Whether a component taken in is thereby recommended (entry, open question 5).
6. No law is stated. Whether duties attach to taking a third-party or open-source component into a set others embed (US federal and the states involved, not listed; Canada federal and provincial) has no source in the RAG.
