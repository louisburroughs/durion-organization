---
id: pt:catalog/capability/imposed-change-assessment
status: accepted
steward: pt:role/product-engineer
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [pt:capability/imposed-change-assessment]
sources:
  - ontologies/product-team/domain-models/domain-map.md
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/product-team/domain-models/journey-map.md
  - ontologies/product-team/knowledge-graph/graph.yaml
  - pt:catalog/capability/change-impact-tracing
  - pt:catalog/capability/roadmap-prioritization
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Product Evolution 3)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (pt-053)
  - ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (pt2-050)
---

# Imposed change assessment

Assessing what a change the team did not choose does to the product (a mandatory cross-team change, a retired standard, or an AI model that is changing or ending), with any binding date, and reporting the assessment to Roadmap prioritization. In `pt:journey/external-change-into-roadmap` it is stage 2, "Assessment of the effect on the product".

This is a capability added by the open register (pt-053).

## Where it sits

Subdomain **Product engineering** (`pt:subdomain/product-engineering`), in the Product Team's **Product Development** domain. Product Evolution 3 placed the assessment in Product engineering without naming a capability; the open register (pt-053) names this one.

It `requires` [Change impact tracing](change-impact-tracing.md): where an imposed change changes the meaning of catalog entries, its effect is traced there. It `precedes` `pt:capability/roadmap-prioritization` (Product Roadmap & improvement), whose assessed-input precondition it makes true.

## Roles

All roles are candidates. None is agreed. The owner is `pt:role/product-engineer`, added by `pt-product-evolution` in the graph (open register, pt-053).

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Decided (open register, pt-053; confirmed 9 December 2026):

- **Mode:** AI-assisted.
- **Provider:** in-house.
- **Reason:** *Proposal* wording: "AI helps read the imposed change against the product's code and dependencies; a person writes and records the assessment."

## Starts when

An imposed change has been received (`pt:journey/external-change-into-roadmap`, stage 1).

## Ends when

The assessment of the effect on the product, with any binding date, has been recorded by the Product engineer and is available to Roadmap prioritization.

## Exceptions

Settled by a recorded decision:

- **The assessment orders nothing.** The order is the team's collective decision (`pt:capability/roadmap-prioritization`).
- **A change of meaning is traced in Change impact tracing**, not here.
- **No re-prioritization without the assessment** (Product Evolution 3; `pt.not-ready.imposed-change-not-assessed` in Roadmap prioritization).
- **The row is the existing one** (open register 2, pt2-050, decided 10 December 2026): the assessment reaches Product roadmap & improvement on the context-map row "Product engineering -> Product roadmap & improvement: Assessment of an imposed change" (Product Evolution 3); no new row is drawn. Product Development holds this entry set, because the capability is `part_of` Product engineering.

Not settled; an open question:

- Stage 2 also uses Production AI agent oversight, in SRE (accepted journey). What passes from it to the assessment is not recorded.

## Rules it depends on

[Consensus, never voting](../invariants/consensus-not-voting.md): the assessment informs a decision the team takes by consensus.

## Used by

| Journey | Stage |
| --- | --- |
| `pt:journey/external-change-into-roadmap`, Taking an imposed change into the roadmap | 2, Assessment of the effect on the product (in place of Change impact tracing) |

## Specification

[`../specifications/imposed-change-assessment.feature`](../specifications/imposed-change-assessment.feature)

## Contract

[`../contracts/imposed-change-assessment.md`](../contracts/imposed-change-assessment.md) (draft)

## Open questions

1. **What the assessment holds.**
2. **Realization** is for Component sourcing to propose.
