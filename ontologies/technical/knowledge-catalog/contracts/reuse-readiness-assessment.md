---
id: tech:catalog/contract/reuse-readiness-assessment
status: accepted
steward: tech:role/innovation-generalizer
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: tech:capability/reuse-readiness-assessment
graph_nodes: [tech:capability/reuse-readiness-assessment]
sources:
  - tech:catalog/capability/reuse-readiness-assessment
  - tech:catalog/specification/reuse-readiness-assessment
  - tech:catalog/contract/cross-context-validation
  - tech:catalog/contract/innovation-packaging
  - tech:catalog/contract/innovation-generalization
  - tech:catalog/policy/one-register-of-recommendations-and-adoptions
  - tech:catalog/policy/tools-development-sandboxes-are-non-production
  - ontologies/technical/domain-models/domain-map.md
  - ontologies/technical/domain-models/context-map.md
  - ontologies/technical/domain-models/journey-map.md
  - ontologies/technical/knowledge-graph/graph.yaml
  - ontologies/product-team/domain-models/journey-map.md
---

# Reuse readiness assessment: capability contract

Promises Packaging & dissemination that an innovation is available to it as ready only once the Innovation generalizer has recorded that judgement from an approved validation result; and promises every team that a readiness judgement binds no one and changes nothing in any product. Used in `tech:journey/innovation-generalization-and-validation`, stage 4, after Cross-context validation (`pt:journey/local-innovation-sharing` ends at stage 5). The names "readiness judgement" and "summary of the validation evidence", and the grouping of inputs and outputs, are *Proposed*.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The generalized innovation | The innovation in its approved general form, naming its origin team | Innovation generalization, same subdomain (`tech:catalog/contract/innovation-generalization`, guarantee 1) | no | always |
| The approved validation result | Where the innovation was shown to work beyond its origin and where it was not | Cross-context validation, same subdomain (`tech:catalog/contract/cross-context-validation`, guarantee 1) | no | always |
| The packaging and adoption view | How ready the innovation looks from the side of packaging and adoption | Innovation disseminator (`tech:role/innovation-disseminator`), graph `relates_to` | no | when the Innovation disseminator gives one |
| The judgement | Ready or not ready, on the evidence | Innovation generalizer (`tech:role/innovation-generalizer`) | no | always |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| *Proposed.* The summary of the validation evidence | The evidence gathered for the person deciding; not a judgement | Innovation generalizer | no |
| The readiness judgement | That the innovation is ready, or not ready, to be packaged for other teams, with the evidence it rests on | Packaging & dissemination, when ready (graph `relates_to`, "destination of validated innovations"); Innovation disseminator | no |
| *Proposed.* What follows a judgement of not ready | Open (entry, open question 3) | Open | no |
| The outcome for the origin team | That the innovation was judged ready or not ready, for the reply to the team where it started | Product Team innovation intake, same subdomain (`tech:capability/product-team-innovation-intake`, operation `hand-over-outcome-and-credit`), the one sender of the reply and the credit back to Local innovation (tech-079, with pt-075; Experimentation & Innovation 2). This capability sends nothing to the origin team itself | no |

## Preconditions

1. The innovation has been generalized (`tech:catalog/contract/innovation-generalization`, guarantee 1).
2. A validation result showing where the innovation works beyond its origin has been approved (`tech:catalog/contract/cross-context-validation`, guarantees 1 and 2; graph description "from the validation evidence"; specification, first and third scenarios).
3. For a judgement to be recorded: a person holding the Innovation generalizer role makes it (graph mode reason; second scenario). Open: the evidence that counts as ready (entry, open question 2).

## Guarantees

1. A readiness judgement is recorded with the evidence it rests on, and an innovation judged ready is available to Packaging & dissemination ("An innovation judged ready is available for packaging"; `tech:journey/innovation-packaging-and-release`, trigger).
2. *Proposed.* A summary of the validation evidence prepared with AI help is not a judgement; nothing is available to Packaging & dissemination as ready on a summary alone ("A summary of the evidence is not a readiness judgement").
3. No innovation without an approved validation result is judged ready ("An innovation with no approved validation result is not judged ready").
4. A readiness judgement obliges no team to adopt the innovation and approves or changes nothing in any product ("A readiness judgement binds no team"; Technical domain map, purpose, "Demonstrate, don't police").
5. Judging packages, releases and records nothing in the recommendation and adoption register; packaging stays in Innovation packaging (`tech:catalog/contract/innovation-packaging`, preconditions 2 and 3). No scenario states it.

Not promised, because nothing recorded supports it: a criterion for "ready" (entry, open question 2); what follows "not ready" (open question 3); that packaging waits for a judgement (open question 5); how long a judgement stands (open question 6).

## Error behaviour

`tech.undecided.reuse-readiness-before-packaging` exists (raised by Innovation packaging); the other codes are new and are reported in the run notes for `errors.md`.

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| A judgement is asked for an innovation that has not been generalized | `tech.not-found.generalized-innovation-not-found` | Nothing is judged (precondition 1) | Has the innovation generalized first |
| A judgement is asked for an innovation with no approved validation result | `tech.not-ready.validation-evidence-missing` | No judgement is recorded; nothing is available as ready (precondition 2; guarantee 3) | Has the innovation validated through Cross-context validation first |
| *Proposed.* A judgement is to be made and nothing records what evidence counts as ready | `tech.undecided.readiness-evidence-not-defined` | No innovation is judged ready or not ready against an invented criterion; the summary may still be read | Stops and raises the open question (entry, open question 2) |
| *Proposed.* A readiness judgement is asked for and none has been recorded for the innovation | `tech.not-found.readiness-judgement-not-found` | Nothing is returned; no summary is returned in its place | Checks whether a judgement has been made |
| The assessment is asked to package or release the innovation, enter it in the register, require a team to adopt it or approve anything in a product | `tech.declined.outside-reuse-readiness-assessment` | Nothing is packaged, released, registered, required or approved (guarantees 4 and 5) | Goes to Innovation packaging for a package; a team adopts by its own choice |
| *Proposed.* An innovation is judged not ready and what follows is needed | `tech.undecided.not-ready-innovation-outcome-not-defined` | The judgement stands as recorded; nothing is closed, returned or discarded on an assumption | Stops and raises the open question (entry, open question 3) |
| The assessment is asked to send the outcome to the origin team itself | `tech.declined.outside-reuse-readiness-assessment` | Nothing is sent from here; the outcome is available to Product Team innovation intake | Goes to Product Team innovation intake, the one sender (tech-079) |
| *Proposed.* It is needed whether packaging must wait for a readiness judgement | `tech.undecided.reuse-readiness-before-packaging` | Nothing is refused or packaged on that ground on an assumption | Stops and raises the open question (entry, open question 5) |

## Rules enforced

- Technical domain map, purpose, "Demonstrate, don't police" (no catalog entry): guarantee 4.
- [tech:catalog/policy/one-register-of-recommendations-and-adoptions](../policies/one-register-of-recommendations-and-adoptions.md) (point 1): guarantee 5, the register is kept in Reusable frameworks & components.
- [tech:catalog/policy/tools-development-sandboxes-are-non-production](../policies/tools-development-sandboxes-are-non-production.md): the validation evidence comes from sandbox runs, never production.
- *Proposed.* The capability's candidate mode (graph: "AI summarizes the validation evidence for the person deciding"): precondition 3, guarantee 2. A candidate, not a rule.

## Related capabilities

Edges to other capabilities of `tech:journey/innovation-generalization-and-validation`. Report only; proposed.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| Cross-context validation (`tech:capability/cross-context-validation`) | precedes | Reuse readiness assessment | Stage 3 before stage 4 (graph) |
| Innovation generalization (`tech:capability/innovation-generalization`) | precedes | Reuse readiness assessment | Reported in that contract: order only, stage 1 before stage 4 of `tech:journey/innovation-generalization-and-validation`; validation stands between them |
| Reuse readiness assessment | precedes | Innovation packaging (`tech:capability/innovation-packaging`) | Order only: `tech:journey/innovation-packaging-and-release` starts when "an innovation is judged ready for reuse". Not `requires`: whether packaging must wait for a judgement is undecided (`tech.undecided.reuse-readiness-before-packaging`) |

## Links

- Capability entry: [`../capabilities/reuse-readiness-assessment.md`](../capabilities/reuse-readiness-assessment.md)
- Specification: [`../specifications/reuse-readiness-assessment.feature`](../specifications/reuse-readiness-assessment.feature)
- Rules: [`../policies/one-register-of-recommendations-and-adoptions.md`](../policies/one-register-of-recommendations-and-adoptions.md); [`../policies/tools-development-sandboxes-are-non-production.md`](../policies/tools-development-sandboxes-are-non-production.md)
- Decisions: Technical domain map, purpose ("Demonstrate, don't police"); Decisions from review, "How many registers does the Technical Team keep of what it has recommended and who adopted it?"
- Cross-domain contracts it relies on: none. The evidence and the judgement stay inside Experimentation & Innovation (shared kernel).

## Open questions

1. Closed (entry, open question 1): the judgement follows validation in `tech:journey/innovation-generalization-and-validation`.
2. The evidence that counts as ready (entry, open question 2): precondition 3 and guarantee 1 have no criterion.
3. What follows a judgement of not ready (entry, open question 3): the third output is open.
4. Settled (tech-079, with pt-075; Experimentation & Innovation 2): the origin team is told, and credited, by Product Team innovation intake, the one sender; `tech.undecided.readiness-outcome-to-origin-team-not-defined` is no longer raised here (open register 2, confirmation point 16).
5. Whether packaging must wait for a judgement (entry, open question 5).
6. How long a judgement stands (entry, open question 6).
