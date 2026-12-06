---
id: tech:catalog/capability/reuse-readiness-assessment
status: draft
steward: TBD
version: 0.1.0
graph_nodes: [tech:capability/reuse-readiness-assessment]
sources:
  - ontologies/technical/domain-models/domain-map.md (Experimentation & Innovation, Generalization & validation; purpose "Demonstrate, don't police")
  - ontologies/technical/domain-models/context-map.md (subdomain link "validated innovations"; Experimentation & Innovation shared kernel)
  - ontologies/technical/domain-models/journey-map.md (Generalizing and validating an innovation, outcome and stages 4 and 5 with their gaps; Packaging and releasing a validated innovation, trigger)
  - ontologies/technical/knowledge-graph/graph.yaml (candidate capability, mode, roles and journeys; none agreed)
  - ontologies/product-team/domain-models/journey-map.md (Sharing a local innovation with the Technical Team, stages 6 and 7)
  - tech:catalog/contract/cross-context-validation
  - tech:catalog/contract/innovation-packaging
  - tech:catalog/capability/innovation-generalization
  - tech:catalog/policy/tools-development-sandboxes-are-non-production
  - tech:catalog/policy/one-register-of-recommendations-and-adoptions
---

# Reuse readiness assessment

Judges, from the validation evidence, whether an innovation is ready to be packaged for other teams. It judges; it validates, packages, releases and recommends nothing, and it obliges no team to adopt anything.

## Where it sits

Generalization & validation subdomain, Experimentation & Innovation domain, Technical Team (Technical domain map). (A subdomain says where the responsibility lives; it does not act.) The evidence it reads comes from Cross-context validation in the same subdomain. What it judges ready goes to Packaging & dissemination (graph `relates_to` "destination of validated innovations"), on the subdomain link "validated innovations" ("Validated innovations are packaged for others"); the domain shares one model (Technical context map, section 2).

## Roles

Candidates from the graph; none is agreed.

- **Accountable:** Innovation generalizer (`tech:role/innovation-generalizer`), the person deciding (graph mode reason).
- **Contributing:** Innovation disseminator (`tech:role/innovation-disseminator`), "Packaging and adoption view of readiness" (graph).
- In `pt:journey/local-innovation-sharing`, stage 6, the Product Team journey map names the same two roles.

## How it is done

Candidate. Mode: **AI-assisted**. Provider: **in-house**. Reason given in the graph: "Declaring an innovation ready for other teams is an accountable judgement; AI summarizes the validation evidence for the person deciding."

## Starts when

- In `pt:journey/local-innovation-sharing`, stage 6, "Generalization and packaging", with Innovation generalization and Innovation packaging.
- Generally: a generalized innovation has an approved validation result (`tech:journey/innovation-generalization-and-validation`, stage 4, after Cross-context validation at stage 3; `tech:catalog/contract/cross-context-validation`, guarantee 1).

Cross-context validation is not a stage of `pt:journey/local-innovation-sharing`. The judgement is made "from the validation evidence" (graph description), so in that journey there is nothing to judge from until an item has been validated (Open questions 1).

## Ends when

The Innovation generalizer has recorded a judgement that the innovation is ready, or not ready, to be packaged for other teams, on the validation evidence (`tech:journey/innovation-generalization-and-validation`, outcome). An innovation judged ready is available to Packaging & dissemination ("An innovation is judged ready for reuse", trigger of `tech:journey/innovation-packaging-and-release`). *Proposed:* this entry calls the recorded judgement "the readiness judgement" and the AI-prepared summary "the summary of the validation evidence".

## Exceptions

Settled by a domain map, a context map, a catalog rule or the candidate mode:

- **Only validated items are judged.** The judgement is made from the validation evidence (graph description); an item with no approved validation result is not judged ready (`tech:catalog/contract/cross-context-validation`, guarantees 1 and 2).
- **A summary is not a judgement.** AI summarizes the evidence; the judgement is the person's (graph mode reason; candidate).
- **Ready binds no team.** A readiness judgement obliges no team to adopt the innovation and approves nothing in any product; only Standards-approved standards bind (Technical domain map, purpose, "Demonstrate, don't police").
- **Judging is not packaging.** A ready innovation is packaged in Packaging & dissemination, with the Innovation disseminator's approval (`tech:catalog/contract/innovation-packaging`, preconditions 2 and 3).

Not settled; each is an open question:

- The evidence that counts as "ready" (Open questions 2).
- What happens to an innovation judged not ready (Open questions 3).
- Telling the origin team the outcome and crediting its discovery (Open questions 4).
- Whether packaging must wait for a readiness judgement (Open questions 5).

## Rules it depends on

- [Tools-development sandboxes are non-production](../policies/tools-development-sandboxes-are-non-production.md) (Technical Team, draft): the validation evidence comes from runs in the Technical Team's sandboxes, never production.
- [The retention schedule and legal holds reach everything Durion holds](../../../business-support/knowledge-catalog/policies/retention-schedule-and-legal-holds-reach-everything.md) (Business Support Team, draft): a readiness judgement is a record the team keeps itself.
- [One register of recommendations and adoptions](../policies/one-register-of-recommendations-and-adoptions.md) (Technical Team, draft), point 1: judging records nothing in the register.
- "Demonstrate, don't police" (Technical domain map, purpose). Recorded; no catalog entry.

No rule was written for this capability. No rule defines what "ready" means.

## Used by

- `pt:journey/local-innovation-sharing`, "Sharing a local innovation with the Technical Team", stage 6, Generalization and packaging. The specification and contract are written for this journey.
- Also, in the graph, not taken through phase 5 here: `tech:journey/innovation-generalization-and-validation` (stage 4, with the gap "The evidence that counts as 'ready' is not defined").

## Specification

[`../specifications/reuse-readiness-assessment.feature`](../specifications/reuse-readiness-assessment.feature)

## Contract

[`../contracts/reuse-readiness-assessment.md`](../contracts/reuse-readiness-assessment.md) (draft). No cross-domain contract: the evidence and the judgement stay inside Experimentation & Innovation (shared kernel).

## Personal data

None. A readiness judgement describes an innovation and the evidence about it; it names teams and products, not people.

## Open questions

1. **No validation in this journey.** `pt:journey/local-innovation-sharing` puts Innovation generalization, Reuse readiness assessment and Innovation packaging together at stage 6 with no Cross-context validation; the judgement is made from validation evidence and packaging takes only a validated innovation (`tech:catalog/contract/innovation-packaging`, precondition 1). Whether the journey should include validation, or point to `tech:journey/innovation-generalization-and-validation`, is not recorded. Needs agreement from `pt-product-evolution`.
2. **What counts as ready.** "The evidence that counts as 'ready' is not defined" (gap, `tech:journey/innovation-generalization-and-validation`, stage 4). No scenario states a criterion.
3. **Not ready.** Whether an innovation judged not ready returns to generalization or validation, is closed with what was learned, or waits, is not recorded.
4. **Report to the origin team.** "No capability covers telling the origin team the outcome and crediting its discovery" (gap, `tech:journey/innovation-generalization-and-validation`, stage 5). In `pt:journey/local-innovation-sharing` stage 7 reports adoption, not the readiness outcome. No context-map row runs from Generalization & validation to Local innovation. Needs agreement from `pt-product-evolution`.
5. **Readiness before packaging.** `tech:journey/innovation-packaging-and-release` starts when "an innovation is judged ready for reuse"; `tech:journey/domain-agent-tooling-release` packages after validation with no judgement (`tech.undecided.reuse-readiness-before-packaging`).
6. **How long a judgement stands,** and whether a change to the innovation or new evidence calls for a new one, is not recorded.
7. **Role question, parked:** who holds the Innovation generalizer role, and whether the Innovation disseminator takes part in the judgement or only gives a view, belongs in the Management domain map's open questions.
