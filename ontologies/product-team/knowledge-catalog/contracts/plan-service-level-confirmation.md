---
id: pt:catalog/contract/plan-service-level-confirmation
status: draft
steward: TBD
version: 0.1.0
supersedes:
contract_kind: capability
capability: pt:capability/plan-service-level-confirmation
graph_nodes: [pt:capability/plan-service-level-confirmation]
sources:
  - pt:catalog/capability/plan-service-level-confirmation
  - pt:catalog/specification/plan-service-level-confirmation
  - pt:catalog/contract/reliability-monitoring
  - pt:catalog/contract/plan-and-subscription-design
  - ontologies/product-team/knowledge-graph/graph.yaml
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Go-to-Market 6)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (pt-052)
  - ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (pt2-032)
---

# Plan service level confirmation: capability contract

Promises the team, and Pricing & subscriptions, that a plan's service levels are confirmed as ones that can be kept before the team agrees the plan, on measured reliability or, where there is none, on the team's own recorded targets, and that the confirmation is the Site reliability engineer's. It sits in **SRE** (`pt:subdomain/sre`). A draft of a candidate capability; roles and mode are *Proposals*, and the grouping of inputs and outputs is *Proposed*.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The drafted plan's service levels | What service levels a drafted plan offers | Pricing & subscriptions, through the team (`pt:capability/plan-and-subscription-design`). Inside the Product Team, on the `requires` edge; no context-map row is drawn (FINAL-SET pt-052; open register 2, pt2-032) | no | always |
| Reliability measurements | How reliable the product has been | Reliability monitoring (SRE) | no | when measured |
| The team's own reliability targets | What the team has set itself | SRE (place open) | no | where there are no measurements |
| The approval | That the role approves or declines the drafted confirmation | Site reliability engineer (*Proposal*) | no | always |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| A plan service level confirmation, approved or declined | The drafted plan it refers to and, for each service level the plan offers: the level; whether SRE confirms it can be met; its basis (measured reliability with the period measured, or "the team's recorded target" where nothing is measured); approved or declined by the Site reliability engineer; and the date (open register 2, pt2-032) | Pricing & subscriptions, through the team, on the `requires` edge from `plan-and-subscription-design`; no context-map row (FINAL-SET pt-052; pt2-032) | no |

## Preconditions

1. Measured reliability is recorded or the team has recorded targets (scenarios "SRE confirms a plan's service levels before the team agrees the plan", "Without measurements the confirmation rests on the team's recorded targets", "With neither measurements nor recorded targets nothing is confirmed").
2. The Site reliability engineer has approved the drafted confirmation (scenario "A drafted confirmation that is not approved is not a confirmation").

## Guarantees

1. A plan's service levels are confirmed by SRE before the team agrees the plan (scenario "SRE confirms a plan's service levels before the team agrees the plan"; Go-to-Market 6).
2. Where there are no measurements, the confirmation states that it rests on the team's recorded targets; with neither, nothing is confirmed (scenarios in precondition 1; open register, pt-052).
3. A drafted confirmation is not a confirmation until approved; a declined one leaves the plan not the product's plan (scenarios "A drafted confirmation that is not approved is not a confirmation", "A declined confirmation does not stand").
4. Reliability monitoring confirms nothing (scenario "Reliability monitoring confirms nothing").
5. A confirmation records the drafted plan, and for each service level the level, whether it can be met and its basis, with the approval or decline and the date (scenario "A confirmation records each service level with its basis"; open register 2, pt2-032).

## Error behaviour

New codes are listed in the notes of the open-register apply (`apply/pt-product-development.md`); the others exist.

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| Neither measurements nor recorded targets exist (precondition 1) | `pt.not-ready.reliability-targets-not-set` (existing) | Nothing is confirmed | Has the team set its targets |
| The confirmation is to take effect and the role has not approved it (precondition 2) | `pt.not-ready.plan-service-level-confirmation-not-approved` (new) | The plan's service levels are not confirmed | Takes the draft to the role |
| The role declines the drafted confirmation | `pt.declined.plan-service-level-confirmation-not-accepted` (new) | The plan is not the product's plan | Changes the plan's service levels and asks again |
| A confirmation is looked for and none exists | `pt.not-found.plan-service-level-confirmation-not-found` (new) | Nothing is changed | Has it drafted |

## Rules enforced

None in the catalog.

## Related capabilities

Graph edge decided in the open register (pt-052): `pt:capability/plan-and-subscription-design` `requires` `pt:capability/plan-service-level-confirmation`. `pt:capability/reliability-monitoring` stays as is.

## Links

- Capability entry: [`../capabilities/plan-service-level-confirmation.md`](../capabilities/plan-service-level-confirmation.md)
- Specification: [`../specifications/plan-service-level-confirmation.feature`](../specifications/plan-service-level-confirmation.feature)
- Related contracts: [`reliability-monitoring.md`](reliability-monitoring.md), [`plan-and-subscription-design.md`](plan-and-subscription-design.md)

## Open questions

1. **How the confirmation reaches Pricing & subscriptions.** *Decided 10 December 2026 (open register 2, pt2-032, as FINAL-SET pt-052 settled):* on the `requires` edge from `pt:capability/plan-and-subscription-design`; no context-map row is drawn. The stale context-map row "SRE -> Pricing & subscriptions" is for the cartographer to remove.
2. **What a confirmation holds.** *Decided 10 December 2026 (open register 2, pt2-032):* the drafted plan it refers to and, for each service level the plan offers, the level, whether SRE confirms it can be met, its basis (measured reliability with the period measured, or "the team's recorded target" where nothing is measured), approved or declined by the Site reliability engineer, and the date (output row).
3. **Roles and mode** are Proposals.
