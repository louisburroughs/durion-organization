---
id: pt:catalog/capability/plan-service-level-confirmation
status: draft
steward: TBD
version: 0.1.0
graph_nodes: [pt:capability/plan-service-level-confirmation]
sources:
  - ontologies/product-team/domain-models/domain-map.md
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/product-team/knowledge-graph/graph.yaml
  - pt:catalog/capability/reliability-monitoring
  - pt:catalog/capability/plan-and-subscription-design
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Go-to-Market 6)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (pt-052)
  - ontologies/management/domain-models/reviews/open-register/CONFIRMATIONS.md (point 19)
  - ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (pt2-032)
---

# Plan service level confirmation

Confirming, before the team agrees a plan, that the service levels the plan offers can be kept. The confirmation rests on measured reliability where there is some and, where there are no measurements, on the team's own recorded targets.

This is a candidate capability proposed by the open register (pt-052, Board choice, option A). Nothing in this entry is agreed until its steward approves it.

## Where it sits

Subdomain **SRE** (`pt:subdomain/sre`), in the Product Team's **Product Development** domain. [Reliability monitoring](reliability-monitoring.md) stays as it is: it measures and records reliability; it does not confirm plans. [Plan and subscription design](plan-and-subscription-design.md) (Pricing & subscriptions, Go-to-Market) `requires` this capability: a plan is the product's only once SRE has confirmed its service levels and the team has agreed it by consensus (Go-to-Market 6).

## Roles

Confirmed by The Board on 9 December 2026 (point 19): the Site reliability engineer (`pt:role/site-reliability-engineer`), accountable and approver, as for Reliability monitoring.

## How it is done

Mode and provider confirmed by The Board on 9 December 2026 (point 19); the open register fixes the capability, its place and its edge:

- **Mode:** AI-led and human-approved, with deterministic as the secondary mode.
- **Provider:** in-house.
- **Reason:** "AI compares each service level a drafted plan offers with measured reliability and the team's recorded targets; a role confirms, because a plan that promises what cannot be kept breaks promises to customers."

## Starts when

A drafted plan, or a change to a plan, offers service levels and is about to go to the team for agreement (`pt:capability/plan-and-subscription-design`).

## Ends when

The Site reliability engineer has confirmed, or declined to confirm, that the drafted plan's service levels can be kept, and the confirmation is recorded for the team.

## Exceptions

Settled by the open register (pt-052; confirmed 9 December 2026):

- **Where there are no measurements, the confirmation rests on the team's recorded targets.**
- **Reliability monitoring stays as it is.** It does not give the confirmation.
- **No row from SRE to Pricing & subscriptions is drawn** by this decision (that was option B): the link is the `requires` edge, and the confirmation reaches Pricing & subscriptions that way (open register 2, pt2-032).
- **What a confirmation holds** (open register 2, pt2-032, decided 10 December 2026): the drafted plan it refers to and, for each service level the plan offers, the level, whether SRE confirms it can be met, its basis (measured reliability with the period measured, or "the team's recorded target" where nothing is measured), approved or declined by the Site reliability engineer, and the date.

Not settled; an open question:

- Where the team's own targets are recorded (Reliability monitoring, open question 2).

## Rules it depends on

No catalog rule entry applies. It rests on Go-to-Market 6 and the open register, pt-052.

## Used by

No journey stage uses it in the graph yet; it is a precondition of `pt:capability/plan-and-subscription-design` by the `requires` edge.

## Specification

[`../specifications/plan-service-level-confirmation.feature`](../specifications/plan-service-level-confirmation.feature)

## Contract

[`../contracts/plan-service-level-confirmation.md`](../contracts/plan-service-level-confirmation.md) (draft)

## Open questions

1. **How the confirmation reaches Pricing & subscriptions.** *Decided 10 December 2026 (open register 2, pt2-032, as FINAL-SET pt-052 settled):* on the `requires` edge; no context-map row.
2. **What the confirmation holds.** *Decided 10 December 2026 (open register 2, pt2-032):* see Exceptions.
3. **The roles and the mode** were confirmed by The Board on 9 December 2026 (point 19).
4. **Realization** is left to Component sourcing (not yet reviewed).
