---
id: pt:catalog/contract/imposed-change-assessment
status: draft
steward: TBD
version: 0.1.0
supersedes:
contract_kind: capability
capability: pt:capability/imposed-change-assessment
graph_nodes: [pt:capability/imposed-change-assessment]
sources:
  - pt:catalog/capability/imposed-change-assessment
  - pt:catalog/specification/imposed-change-assessment
  - pt:catalog/contract/change-impact-tracing
  - pt:catalog/contract/roadmap-prioritization
  - ontologies/product-team/knowledge-graph/graph.yaml
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Product Evolution 3)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (pt-053)
  - ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (pt2-050)
---

# Imposed change assessment: capability contract

Promises Product roadmap & improvement that an imposed change reaches the roadmap with Product engineering's assessment of what it does to the product and of any binding date, and that the assessment orders nothing. It sits in **Product engineering** (`pt:subdomain/product-engineering`). A draft of a candidate capability; roles are candidates and the grouping of inputs and outputs is *Proposed*.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The imposed change | A mandatory cross-team change, a retired standard or an AI model changing or ending, with any binding date | Project management (mandatory changes); Automation & agent tooling (model notice, via Live product maintenance); Standards (approved standards) | no | always |
| The effect on the meaning of catalog entries | What the change does to approved meaning | Change impact tracing (Catalog stewardship & change control) | no | when the change changes meaning |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The assessment | What the imposed change does to the product, with any binding date | Product roadmap & improvement (Roadmap prioritization), on the context-map row "Product engineering -> Product roadmap & improvement: Assessment of an imposed change" (Product Evolution 3; open register 2, pt2-050) | no |

## Preconditions

1. An imposed change has been received (scenario "Nothing is assessed for a change that was not received").
2. For a change of meaning: its effect has been traced in Change impact tracing (scenario "A change of meaning is also traced in Change impact tracing").

## Guarantees

1. The assessment states what the change does to the product and any binding date it carries (scenario "An imposed change is assessed by Product engineering, with any binding date"; Product Evolution 3).
2. No assessment is available until a person has recorded it (scenario "AI may help but a person records the assessment"; mode decided in the open register, pt-053).
3. The assessment orders nothing; the order is the team's (scenario "The assessment reaches Roadmap prioritization and orders nothing").

## Error behaviour

New codes are listed in the notes of the open-register apply (`apply/pt-product-development.md`); the other exists.

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| An order is to be proposed for an imposed change and no assessment is in hand | `pt.not-ready.imposed-change-not-assessed` (existing, Roadmap prioritization) | No order is proposed | Asks Product engineering for its assessment |
| An assessment is asked for and no imposed change is recorded (precondition 1) | `pt.not-found.imposed-change-not-found` (new) | Nothing is assessed | Checks that the change was received |
| An assessment is looked for and none was recorded | `pt.not-found.imposed-change-assessment-not-found` (new) | Nothing is changed | Has the Product engineer record it |

## Rules enforced

[Consensus, never voting](../invariants/consensus-not-voting.md): guarantee 3 (the assessment informs a decision the team takes by consensus).

## Related capabilities

Graph edges decided in the open register (pt-053): `imposed-change-assessment` `requires` `change-impact-tracing` (added here); `precedes` `pt:capability/roadmap-prioritization`, owner `pt:role/product-engineer` and a use of `pt:capability/production-ai-agent-oversight` at stage 2 (added by `pt-product-evolution`).

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| `pt:capability/imposed-change-assessment` | requires | `pt:capability/change-impact-tracing` | The assessment rests on the traced impact of the change (open register, FINAL-SET pt-053) |

## Links

- Capability entry: [`../capabilities/imposed-change-assessment.md`](../capabilities/imposed-change-assessment.md)
- Specification: [`../specifications/imposed-change-assessment.feature`](../specifications/imposed-change-assessment.feature)
- Related contracts: [`change-impact-tracing.md`](change-impact-tracing.md), [`roadmap-prioritization.md`](roadmap-prioritization.md)

## Open questions

1. **The row that carries the assessment** to Product roadmap & improvement. *Decided 10 December 2026 (open register 2, pt2-050):* no new row; the existing row "Product engineering -> Product roadmap & improvement: Assessment of an imposed change" (Product Evolution 3) carries it. Product Development holds this capability's entry set; Product Evolution edits only what FINAL-SET pt-053 gives it.
2. **What an assessment holds.**
