---
id: tech:catalog/capability/innovation-generalization
status: draft
steward: TBD
version: 0.1.0
graph_nodes: [tech:capability/innovation-generalization]
sources:
  - mgmt:rag/organizational-operating-model
  - ontologies/technical/domain-models/domain-map.md (Experimentation & Innovation, Generalization & validation; purpose "Practices and tooling, not execution" and "Demonstrate, don't police"; scope decision "Production operations")
  - ontologies/technical/domain-models/context-map.md (design principle 3 "Generalize at the boundary"; subdomain links "promising results" and "validated innovations"; domain coupling "Product Teams to Experimentation & Innovation, ACL in Experimentation & Innovation")
  - ontologies/technical/domain-models/journey-map.md (Generalizing and validating an innovation, stage 1; Investigating an innovation a Product Team discovered, outcome)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (tech-079)
  - ontologies/technical/knowledge-graph/graph.yaml (candidate capability, mode, roles and journeys; none agreed)
  - ontologies/product-team/domain-models/journey-map.md (Sharing a local innovation with the Technical Team, stages 5 and 6)
  - ontologies/product-team/knowledge-graph/graph.yaml (pt:journey/local-innovation-sharing; edge pt:capability/innovation-sharing relates_to tech:subdomain/generalization-validation)
  - tech:catalog/capability/product-team-innovation-intake
  - tech:catalog/contract/product-team-innovation-intake
  - tech:catalog/contract/cross-context-validation
  - pt:catalog/contract/innovation-sharing
  - tech:catalog/policy/tools-development-sandboxes-are-non-production
  - mgmt:catalog/policy/ip-assignment-reserved-to-the-management-team
  - ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (tech2-044)
  - ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (tech2-042)
---

# Innovation generalization

Translates a team-specific innovation out of its origin team's terms into a general, reusable form. It restates; it does not validate, package, release or recommend anything, and it changes nothing in the origin team's product.

## Where it sits

Generalization & validation subdomain, Experimentation & Innovation domain, Technical Team: "Turning a team-specific innovation into something general, and testing that it works beyond its origin" (Technical domain map). (A subdomain says where the responsibility lives; it does not act.) Testing beyond the origin is Cross-context validation, and judging readiness for packaging is Reuse readiness assessment, other candidate capabilities of the same subdomain.

This capability is where the Technical Team's anti-corruption layer towards the Product Teams does its work: "An innovation from a Product Team arrives in that team's terms. The Technical Team translates it into a general, reusable asset (an anti-corruption layer), so no product's internal model leaks into what other teams reuse" (Technical context map, design principle 3; section 2, "ACL in Experimentation & Innovation").

What it works on comes from Technology research & experiments, in the same domain, on the subdomain link "promising results" ("Only results that hold up are generalized"; graph `relates_to` "source of promising results"). The domain shares one model (Technical context map, section 2, shared kernel "Experiment, innovation, reusable asset, adoption").

## Roles

Candidates from the graph; none is agreed.

- **Accountable:** Innovation generalizer (`tech:role/innovation-generalizer`), who checks that each generalized form keeps the original meaning (graph mode reason).
- **Contributing:** Technology researcher (`tech:role/technology-researcher`), "Experiment results and lessons handed over for generalization" (graph).
- Named with it in `tech:journey/innovation-generalization-and-validation`, stage 1: the Semantic registry curator (`tech:role/semantic-registry-curator`).
- In `pt:journey/local-innovation-sharing`, stage 6, the Product Team journey map names the Innovation generalizer and the Innovation disseminator.

## How it is done

Candidate. Mode: **AI-led and human-approved**. Provider: **in-house**. Reason given in the graph: "AI can restate a team-specific innovation in general terms; a role holder checks each result keeps the original meaning."

## Starts when

- In `pt:journey/local-innovation-sharing`, stage 6, "Generalization and packaging": a Product Team has handed an innovation over (stage 5, Innovation sharing) and the Technical Team has recorded it as received (stage 5, Product Team innovation intake, guarantee 1).
- Generally: "An experiment yields a promising result" (`tech:journey/innovation-generalization-and-validation`, trigger), and the innovation has been "put forward for generalization" (`tech:journey/innovation-intake-and-experiment`, outcome).

In `pt:journey/local-innovation-sharing` no Technical Team experiment stands between intake and generalization, and the row "promising results" says only results that hold up are generalized. Whether a received innovation may be generalized without a Technical Team experiment, on the origin team's own trial, is not recorded (Open questions 1).

## Ends when

The Innovation generalizer has approved the drafted general form, which then stands as a generalized innovation, available in the same subdomain to Cross-context validation; or the draft has been declined and stands for nothing. *Proposed:* this entry calls the draft awaiting approval "the draft generalization" and the approved form "the generalized innovation".

A generalized innovation is not a validated innovation: only a validation result the Innovation generalizer has approved makes it one (`tech:catalog/contract/cross-context-validation`, guarantee 1).

## Exceptions

Settled by a domain map, a context map or a catalog rule:

- **Nothing is reused before it is generalized, and nothing is reused because it is generalized.** Innovations "are generalized before anyone else reuses them" (Technical context map, section 2), and only validated innovations are packaged for others (row "validated innovations"). A generalized innovation is offered to no team.
- **A draft is not a generalization.** No general form stands until a role holder approves it as keeping the original meaning (graph mode reason; candidate).
- **The origin team's product is untouched.** Generalizing approves, changes and stops nothing in the origin team's use of its innovation in its own product (context-map design rules: Product Teams are customers, never routine approval gates; Technical domain map, purpose, "Demonstrate, don't police").
- **Nothing is run in production.** The Technical Team runs only its own tools-development sandboxes ([policy](../policies/tools-development-sandboxes-are-non-production.md), point 1).
- **No intellectual property is assigned.** Assigning Durion's intellectual property is reserved to the Management Team ([policy](../../../management/knowledge-catalog/policies/ip-assignment-reserved-to-the-management-team.md), draft).
- **The origin team's view of meaning is advice.** Before approving a draft, the Innovation generalizer asks the origin team about its meaning through Product Team innovation intake, on the row from Generalization & validation to Local innovation; the answer is recorded as advice and the approval does not wait for it. "The origin team's advice does not bind it to adopt the generalized result (FINAL-SET pt-076: an offer, not an obligation)" (open register 2, FINAL-SET tech2-044, Board choice C).
- **It generalizes portability patterns too.** A portability pattern is generalized out of one team's terms here; the existing edge `portability-pattern-capture` `requires` this capability carries it (open register 2, FINAL-SET tech2-042).

Not settled; each is an open question:

- Generalizing a received innovation with no Technical Team experiment (Open questions 1).
- Whether generalization waits for the recording of intellectual property (Open questions 3).
- Material that holds customer data or personal data (Open questions 4).
- The origin team withdrawing what it shared (Open questions 5).
- Generalizing a shared semantic model, which the team that built it governs (Open questions 6).

## Rules it depends on

- [Tools-development sandboxes are non-production](../policies/tools-development-sandboxes-are-non-production.md) (Technical Team, draft), point 1.
- [Assigning intellectual property is reserved to the Management Team](../../../management/knowledge-catalog/policies/ip-assignment-reserved-to-the-management-team.md) (Management Team, draft).
- [The retention schedule and legal holds reach everything Durion holds](../../../business-support/knowledge-catalog/policies/retention-schedule-and-legal-holds-reach-everything.md) (Business Support Team, draft): a generalized innovation is a record the team keeps itself.
- "Generalize at the boundary" (Technical context map, design principle 3). Recorded; no catalog entry.
- "Demonstrate, don't police" (Technical domain map, purpose). Recorded; no catalog entry.

No rule was written for this capability.

## Used by

- `pt:journey/local-innovation-sharing`, "Sharing a local innovation with the Technical Team", stage 6, Generalization and packaging. The specification and contract are written for this journey.
- Generalizing a portability pattern for `tech:capability/portability-pattern-capture` (open register 2, tech2-042).
- Also, in the graph, not taken through phase 5 here: `tech:journey/innovation-generalization-and-validation` (stage 1) and `tech:journey/shared-model-registration` (stage 2, with the gap "Whether generalization changes the model, given that the building team governs it, is not decided").

## Specification

[`../specifications/innovation-generalization.feature`](../specifications/innovation-generalization.feature)

## Contract

[`../contracts/innovation-generalization.md`](../contracts/innovation-generalization.md) (draft). No cross-domain contract: what it takes in comes from Technology research & experiments and what it gives passes to Cross-context validation, both in the same domain (shared kernel).

## Personal data

None is described. A generalized innovation is stated in general terms and names its origin team, not a member. Whether the material a team shares names the member who made the discovery, or rests on customer data, is not recorded (`pt:catalog/contract/innovation-sharing`, open question 3; Open questions 4).

No law is stated here. Which rules bear on carrying customer data or personal data from a product into a generalized form (US federal law first, then the states involved, which are not listed; Canada differs federally and by province; going beyond the US and Canada would change the answer again) has no source in the RAG.

## Open questions

1. **Generalizing without a Technical Team experiment.** In `pt:journey/local-innovation-sharing`, generalization (stage 6) follows intake (stage 5) directly; in `tech:journey/innovation-generalization-and-validation` it follows "a promising result" of an experiment, and the row "promising results" says only results that hold up are generalized. Whether the origin team's own trial (`pt:capability/local-innovation-trials`, stage 3) is enough, and what makes a result promising ("not recorded", Technical glossary), is not decided. Needs agreement from `pt-product-evolution`.
2. **Asking the origin team about meaning.** (The reply with the outcome and the credit back is settled, open register tech-079 and pt-075: `tech:capability/product-team-innovation-intake` sends it at stage 5 of `tech:journey/innovation-generalization-and-validation`; this capability sends nothing to the origin team.) **Closed** (open register 2, FINAL-SET tech2-044, Board choice C, with `pt-product-evolution`): before approving a draft, the Innovation generalizer asks the origin team about its meaning through `tech:capability/product-team-innovation-intake`; the answer is recorded as advice and the approval does not wait; the advice does not bind the origin team to adopt the result (FINAL-SET pt-076). `tech.undecided.meaning-check-with-origin-team-route` is retired. Who answers for the origin team is a role question (`pt:role/innovation-liaison` is a candidate only).
3. **Intellectual property first.** "When a local innovation needs to be recorded as Durion IP is not decided" (gap, `pt:journey/local-innovation-sharing`, stage 4). Whether generalizing waits for it is not recorded. The recording sits in Business Support's Intellectual property support.
4. **Data in the material.** Which data may enter a sandbox "belong[s] to Business Support's security and privacy policies and [is] not yet stated" (sandbox policy, "Not settled"); the same is unstated for the material of an innovation. Needs agreement from `bss-data-management-security`.
5. **Withdrawal.** Nothing says what happens to a draft or a generalized innovation when the origin team withdraws what it shared (`tech.withdrawn.innovation-withdrawn-by-origin-team`).
6. **Shared semantic models.** "Whether generalization changes the model, given that the building team governs it, is not decided" (gap, `tech:journey/shared-model-registration`, stage 2). Not in this journey; needs agreement from `tech-knowledge-engineering`.
7. **Where the innovation arrives.** Both context maps carry "innovations discovered locally" into Technology research & experiments; the Product Team graph has Innovation sharing `relates_to` Generalization & validation ("destination of innovations to generalize") (`pt:catalog/contract/innovation-sharing`, open question 7). Cross-team; not resolved here.
8. **Role question, parked:** who holds the Innovation generalizer role belongs in the Management domain map's open questions.
