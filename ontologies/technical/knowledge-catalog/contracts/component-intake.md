---
id: tech:catalog/contract/component-intake
status: draft
steward: TBD
version: 0.1.0
supersedes:
contract_kind: capability
capability: tech:capability/component-intake
graph_nodes: [tech:capability/component-intake]
sources:
  - tech:catalog/capability/component-intake
  - tech:catalog/specification/component-intake
  - tech:catalog/policy/tools-development-sandboxes-are-non-production
  - tech:catalog/contract/build-or-buy-evaluation
  - tech:catalog/contract/component-maintenance-and-release
  - ontologies/technical/domain-models/domain-map.md
  - ontologies/technical/domain-models/context-map.md
  - ontologies/technical/domain-models/journey-map.md
  - ontologies/technical/knowledge-graph/graph.yaml
---

# Component intake: capability contract

Promises Component sourcing (build or buy) and Packaging & dissemination, which hand components over, and Component maintenance and release, which releases them, that a component is in the maintained reusable set only once the Component maintainer has accepted it, and that its maintenance then sits in Reusable frameworks & components; and promises that intake releases nothing, runs nothing in production and obliges no team. Written for `tech:journey/build-or-buy-decision`, stage 6. The grouping of inputs and outputs, and the terms "candidate component" and "intake check", are *Proposed*.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| A sourced or built component | The component and the build-or-buy outcome it follows | Component sourcing (build or buy), Sourcing analyst (context-map row "sourced or built components"; graph, "Hand-over of sourced or built components") | no | when the candidate is sourced or built |
| A packaged reusable component | The packaged innovation, ready for the reusable set | Packaging & dissemination (context-map row "reusable components") | no | when the candidate is a packaged innovation |
| The intake check | How the candidate component meets the intake criteria, prepared with AI. Open: which criteria (entry, open question 1) | Reusable frameworks & components, same subdomain | no | always |
| The acceptance or the decline | The Component maintainer's decision on the candidate component | Component maintainer (`tech:role/component-maintainer`) | no | always |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The intake check, awaiting a decision | The check | Component maintainer | no |
| The component in the maintained reusable set | That the component is in the set and maintained in Reusable frameworks & components | Reusable frameworks & components (Component maintenance and release; Recommendation and adoption register) | no |
| That the candidate is not taken in | That the candidate was declined, or the request was not one this capability takes | Whoever handed it over. Open: what happens next (entry, open question 3) | no |

## Preconditions

1. A candidate component has been handed over, from Component sourcing (build or buy) or from Packaging & dissemination (specification, first two scenarios, Given; context-map rows "sourced or built components" and "reusable components").
2. For the candidate to be taken in: an intake check has been prepared (first two scenarios, Given; graph mode reason).
3. For the candidate to be taken in: the Component maintainer has accepted it (first two scenarios, When; graph mode reason).

## Guarantees

1. A component is in the maintained reusable set only once the Component maintainer has accepted it, and its maintenance then sits in Reusable frameworks & components ("The Component maintainer takes a sourced or built component into the reusable set"; "A packaged innovation is taken into the reusable set").
2. A check the Component maintainer has not accepted is not an intake, and nothing is released on it ("A prepared check is not an intake").
3. A declined candidate is not in the maintained reusable set ("A declined candidate is not taken in").
4. Taking a component in obliges no Product Team to adopt it, and the Technical Team runs it in no product ("Taking a component in obliges no team and runs nothing"; Technical domain map, purpose; `tech:catalog/policy/tools-development-sandboxes-are-non-production`, point 1).

It promises nothing about the intake criteria, about a licence record before intake, about where a declined candidate goes, or about whether intake makes a recommendation (open questions 1 to 3 and 5).

## Error behaviour

All codes but `tech.declined.components-are-provided-not-run` and `tech.not-found.component-not-in-reusable-set` are new and are proposed in this run's notes. No scenario covers the `not-ready`, `not-found` and `undecided` rows.

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| Intake is asked for and no candidate component has been handed over | `tech.not-ready.intake-candidate-not-handed-over` | Nothing is checked or taken in (precondition 1) | Hands the component over from Component sourcing or Packaging & dissemination |
| A component is to be released or relied on as part of the set and the Component maintainer has not accepted it | `tech.not-ready.component-intake-not-accepted` | It is not in the set (guarantee 2) | Puts the intake check to the Component maintainer |
| The Component maintainer declines the candidate component | `tech.declined.component-intake-not-accepted` | It is not in the set (guarantee 3) | Open: whoever handed it over decides what follows (open question 3) |
| An intake check is asked about, accepted or declined and none exists | `tech.not-found.intake-check-not-found` | Nothing is taken in | Asks for intake |
| Whether a component is in the set is asked and it is not | `tech.not-found.component-not-in-reusable-set` | Nothing is returned as in the set | Has the component taken in through Component intake |
| Intake is asked to put a component into a product, or to run it | `tech.declined.components-are-provided-not-run` | Nothing is run (guarantee 4) | The Product Team embeds and runs it in its own product |
| Intake is asked to require a team to adopt the component | `tech.declined.intake-obliges-no-team` | Nothing is required of any team (guarantee 4) | A requirement on every team comes only from a standard approved in Standards |
| An intake check needs criteria and none is recorded | `tech.undecided.intake-criteria-not-defined` | No candidate is judged against an invented criterion | Stops and raises the open question (entry, open question 1) |
| A sourced component is to be taken in and it is needed whether its licence record must exist first | `tech.undecided.intake-licence-basis-not-defined` | Nothing is refused or taken in on an assumption | Stops and raises the open question (entry, open question 2) |
| Intake is asked for from outside the Technical Team, for example from Business Support's licence-clearance journey | `tech.undecided.intake-request-from-outside-the-team` | Nothing is promised on this contract | Stops and raises the open question (entry, open question 4) |

## Rules enforced

- [tech:catalog/policy/tools-development-sandboxes-are-non-production](../policies/tools-development-sandboxes-are-non-production.md) (point 1): guarantee 4.
- Technical domain map, purpose, "Demonstrate, don't police" (no catalog entry): guarantee 4.
- The capability's candidate mode (graph: "a role accepts the lasting duty to maintain whatever is taken in"): preconditions 2 and 3, guarantees 1 to 3. A candidate, not a rule.

## Related capabilities

Edges to other capabilities of `tech:journey/build-or-buy-decision`. Report only; proposed.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| Build-or-buy evaluation (`tech:capability/build-or-buy-evaluation`) | precedes | Component intake | Order only: stage 3 before stage 6. Not `requires`: a packaged innovation is taken in with no build-or-buy outcome |
| Licence clearance record keeping (`tech:capability/licence-clearance-record-keeping`) | precedes | Component intake | Order only: stage 5 before stage 6; no source makes a licence record a condition of intake (open question 2) |
| Component intake | precedes | Recommendation and adoption register (`tech:capability/recommendation-and-adoption-register`) | Order only: take-on (stage 4) before recording in the register (stage 5) in `tech:journey/innovation-packaging-and-release`; same stage (6) in this journey |

Outside this journey: Component maintenance and release (`tech:capability/component-maintenance-and-release`) requires Component intake. Its precondition 1, "The component is in the maintained reusable set", holds only because this capability's guarantee 1 made it true (`tech:journey/shared-component-lifecycle`, stage 1 before stage 2). Reported in the notes.

## Links

- Capability entry: [`../capabilities/component-intake.md`](../capabilities/component-intake.md)
- Specification: [`../specifications/component-intake.feature`](../specifications/component-intake.feature)
- Rules: [`../policies/tools-development-sandboxes-are-non-production.md`](../policies/tools-development-sandboxes-are-non-production.md)
- Decisions: Technical domain map, purpose ("Practices and tooling, not execution"; "Demonstrate, don't police"); scope decision "Production operations".
- Cross-domain contracts it relies on: none written. The row "Packaging & dissemination | Reusable frameworks & components | reusable components" crosses domains inside the Technical Team; Packaging & dissemination owns what is exposed and has no contract for it yet.

## Open questions

1. What the intake criteria are (entry, open question 1).
2. Whether a licence record must exist before a sourced component is taken in (entry, open question 2).
3. What happens to a declined candidate (entry, open question 3).
4. What Business Support's licence-clearance journey asks of this capability, and on which link (entry, open question 4).
5. Whether a component taken in is thereby recommended (entry, open question 5).
6. No law is stated. Whether duties attach to taking a third-party or open-source component into a set others embed (US federal and the states involved, not listed; Canada federal and provincial) has no source in the RAG.
