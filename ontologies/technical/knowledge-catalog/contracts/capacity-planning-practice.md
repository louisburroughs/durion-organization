---
id: tech:catalog/contract/capacity-planning-practice
status: accepted
steward: tech:role/reliability-practice-engineer
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: tech:capability/capacity-planning-practice
graph_nodes: [tech:capability/capacity-planning-practice]
sources:
  - tech:catalog/capability/capacity-planning-practice
  - tech:catalog/specification/capacity-planning-practice
  - tech:catalog/policy/tools-development-sandboxes-are-non-production
  - pt:catalog/invariant/consensus-not-voting
  - tech:catalog/policy/engineering-principles-delivery
  - pt:catalog/contract/capacity-and-cost-planning
  - pt:catalog/contract/reliability-monitoring
  - tech:catalog/contract/reliability-observability-practices-to-sre-observability-practices-tooling
  - ontologies/technical/domain-models/domain-map.md
  - ontologies/technical/domain-models/context-map.md
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/technical/domain-models/journey-map.md
  - ontologies/technical/knowledge-graph/graph.yaml
  - ontologies/technical/domain-models/decisions-steward-survey.md (Delivery Practices & Tooling 1)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (tech-074)
---

# Capacity planning practice: capability contract

Promises every Product Team that a capacity planning practice and its tooling offered by the Technical Team were approved by the Reliability practice engineer before they were offered; and promises that the Technical Team forecasts no product's load, plans no product's capacity, runs nothing in production, binds no team and sets no budget. Written for `tech:journey/capacity-planning-practice-adoption`, stage 1 ("Guidance on forecasting"). The capability sits in **Reliability & observability practices** (`tech:subdomain/reliability-observability-practices`). The grouping of inputs and outputs and the name "capacity planning practice" are *Proposed*.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| *Proposed.* A drafted capacity planning practice | A practice for forecasting a product's load, planning its capacity and cost and comparing actual use with the forecast, with its tooling, drafted with AI | Reliability & observability practices, same subdomain (graph mode reason) | no | always |
| Load and usage metrics tooling | Tooling that gives a team its load and usage metrics for comparison with the forecast | Observability tooling engineer (`tech:role/observability-tooling-engineer`; graph, contributing role), same subdomain | no | when a practice needs it: a released version in Monitoring tooling provision (`tech:capability/monitoring-tooling-provision`), to which the practice points (fifth open register, tech5-062; tech4-061) |
| *Proposed.* The approval or the decline of the practice | The Reliability practice engineer's decision on the drafted practice | Reliability practice engineer (`tech:role/reliability-practice-engineer`) | no | always, before a practice is offered |
| That the offered practices are asked for | A Product Team that plans growth, a launch or a cost review looks for the capacity planning practices on offer (journey trigger) | SRE, Product Teams, on the row "reliability and observability practices & tooling" (decision, Delivery Practices & Tooling 1); DevOps asks through SRE and the "pipeline tooling, CI checks" row (open register, tech-074) | no | when a team asks |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| *Proposed.* The drafted practice, awaiting approval | The draft and its tooling | Reliability practice engineer | no |
| An offered capacity planning practice | A practice and its tooling a Product Team may use to forecast its product's load, plan its capacity and cost and compare actual use with the forecast, in its own environment | Product Teams' SRE, on the row "reliability and observability practices & tooling" (decision, Delivery Practices & Tooling 1), and through SRE and the "pipeline tooling, CI checks" row to DevOps (open register, tech-074); used in Capacity and cost planning (DevOps) and Reliability monitoring (SRE) | no |
| *Proposed.* That a practice is offered to no team | That the draft was declined or is not approved | Reliability & observability practices | no |

## Preconditions

1. *Proposed.* A drafted capacity planning practice exists (specification, first and second scenarios, Given).
2. *Proposed.* For a practice to be offered: the Reliability practice engineer has approved it (scenario "A capacity planning practice is offered only once the Reliability practice engineer has approved it"; graph candidate mode).
3. For offered practices to be listed: at least one practice has been offered (guarantee 3).

## Guarantees

1. *Proposed.* A practice is offered only once the Reliability practice engineer has approved it (scenario "A capacity planning practice is offered only once the Reliability practice engineer has approved it").
2. *Proposed.* A drafted practice that is not approved, or is declined, is offered to no team, and the practices already offered are unchanged (scenario "A drafted practice that is not approved, or is declined, is offered to no team").
3. An approved practice and its tooling are offered to every Product Team, as a service published once (first scenario; Technical context map, domain coupling, open host service), on the row "reliability and observability practices & tooling" to SRE (decision, Delivery Practices & Tooling 1), DevOps reading it through SRE and the "pipeline tooling, CI checks" row (open register, tech-074).
4. Provided, not run: the Technical Team forecasts no product's load, plans no product's capacity, computes no product's comparison of actual use with the forecast, buys or changes no capacity and runs nothing in production (scenario "A Product Team forecasts its load and plans its capacity itself"; `tech:catalog/policy/tools-development-sandboxes-are-non-production`, point 1; Technical domain map, scope decisions "DevOps, CI/CD & reliability" and "Production operations"; Product Team context map, section 4).
5. An offered practice binds no team; only a standard approved in Standards binds (scenario "An offered practice binds no team and sets no budget"; Technical domain map, purpose).
6. A practice agrees, commits and changes no team's budget; the operating budget changes only by the team's consensus (same scenario; `pt:catalog/invariant/consensus-not-voting`; `pt:catalog/contract/capacity-and-cost-planning`, guarantee 3).

It promises nothing about what a practice contains, what a capacity plan's approval commits, the periods a plan covers, where tracked cost comes from, what is checked before approval, or how a superseded practice is withdrawn (entry, open questions 4 to 7).

## Error behaviour

All `tech.` codes are new and proposed in this run's notes. The `pt.` codes exist. No scenario covers the `not-found` and `undecided` rows.

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| *Proposed.* A drafted practice is asked about, approved or declined and none exists (precondition 1) | `tech.not-found.capacity-planning-practice-draft-not-found` | Nothing is changed | Has the practice drafted |
| *Proposed.* A practice is to be offered and the Reliability practice engineer has not approved it (precondition 2) | `tech.not-ready.capacity-planning-practice-not-approved` | The practice is offered to no team (guarantee 2) | Takes the draft to the Reliability practice engineer |
| *Proposed.* The Reliability practice engineer declines a drafted practice | `tech.declined.capacity-planning-practice-not-accepted` | The practice is offered to no team; practices already offered are unchanged (guarantee 2) | Changes the draft and proposes it again |
| *Proposed.* Offered practices are asked for and none has been offered (precondition 3) | `tech.not-found.no-capacity-planning-practice-offered` | Nothing is returned as offered; a draft is not returned in its place | Waits for, or asks for, a practice; the team's own capacity planning is unaffected |
| The capability is asked to forecast a product's load, plan its capacity, compute its comparison of actual use with the forecast, buy or change capacity, or run tooling in a product | `tech.declined.capacity-planning-is-provided-not-run` | Nothing is done in any product (guarantee 4) | Takes it to the Product Team that owns the product (Capacity and cost planning; Reliability monitoring) |
| The capability is asked to require a team to use a practice, or to treat it as binding | `tech.declined.capacity-planning-practice-is-not-a-requirement` | No team is required to use it (guarantee 5) | A requirement comes only from a standard approved in Standards, proposed through Technical standards |
| A practice is asked to agree, commit or change a team's budget | `tech.declined.capacity-practice-sets-no-budget` | No budget is changed (guarantee 6) | The team agrees its budget by consensus in Operating budget planning |
| *Proposed.* It is needed what is checked before a practice is approved | `tech.undecided.capacity-planning-practice-checks-before-approval` | Nothing is approved on an assumed check | Stops and raises the open question (entry, open question 5) |
| *Proposed.* A practice would say which periods a capacity plan covers | `pt.undecided.capacity-plan-periods-undefined` (existing) | Nothing is offered on an assumption | Stops and raises the open question (entry, open question 6) |

## Rules enforced

- [tech:catalog/policy/tools-development-sandboxes-are-non-production](../policies/tools-development-sandboxes-are-non-production.md) (point 1): guarantee 4, `tech.declined.capacity-planning-is-provided-not-run`.
- [pt:catalog/invariant/consensus-not-voting](../../../product-team/knowledge-catalog/invariants/consensus-not-voting.md): guarantee 6, `tech.declined.capacity-practice-sets-no-budget`.
- "Demonstrate, don't police" and "Only standards approved by the Management Team's Standards subdomain are binding" (Technical domain map, purpose; no catalog rule entry): guarantee 5, `tech.declined.capacity-planning-practice-is-not-a-requirement`.
- [Engineering principles: delivery](../policies/engineering-principles-delivery.md), EP-OPS-12: readiness targets, versioned measures and platform-neutral policies belong in the capacity guidance (entry, "Rules it depends on").
- The capability's candidate mode (graph): precondition 2, guarantees 1 and 2. A candidate, not a rule.

## Related capabilities

Edges to other capabilities of `tech:journey/capacity-planning-practice-adoption`. Report only; proposed.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| Capacity planning practice | precedes | Capacity and cost planning (`pt:capability/capacity-and-cost-planning`) | Stage 1 before stage 2, handed over on the row "reliability and observability practices & tooling" (decision, Delivery Practices & Tooling 1). A team uses a practice by choice (guarantee 5) and that contract lists no input from this capability, so not `requires` |

Not reported: an edge with Reliability monitoring (`pt:capability/reliability-monitoring`); its contract takes "Observability practices and tooling" and does not yet name a capacity planning practice, though the renamed row now carries one. Not reported: an edge with Operating budget planning; stage 3 is not adjacent and the forecast reaches it through Capacity and cost planning.

## Links

- Capability entry: [`../capabilities/capacity-planning-practice.md`](../capabilities/capacity-planning-practice.md)
- Specification: [`../specifications/capacity-planning-practice.feature`](../specifications/capacity-planning-practice.feature)
- Rules: [`../policies/tools-development-sandboxes-are-non-production.md`](../policies/tools-development-sandboxes-are-non-production.md); [`consensus-not-voting`](../../../product-team/knowledge-catalog/invariants/consensus-not-voting.md)
- Decisions: Technical domain map, purpose and scope decisions "DevOps, CI/CD & reliability" and "Production operations".
- Cross-domain contracts it relies on: [`reliability-observability-practices-to-sre-observability-practices-tooling.md`](reliability-observability-practices-to-sre-observability-practices-tooling.md), the row renamed "reliability and observability practices & tooling" (decision, Delivery Practices & Tooling 1). On the Product Team side: [`capacity-and-cost-planning`](../../../product-team/knowledge-catalog/contracts/capacity-and-cost-planning.md), [`reliability-monitoring`](../../../product-team/knowledge-catalog/contracts/reliability-monitoring.md).

## Open questions

1. *Closed* (Delivery Practices & Tooling 1): the row renamed "reliability and observability practices & tooling" carries the practice to SRE; DevOps has no end of it and reads it through SRE and the "pipeline tooling, CI checks" row (open register, tech-074). Still needs agreement from `pt-product-development`.
2. *Closed* (fifth open register, tech5-062, 11 December 2026): the load and usage metrics tooling is offered in Monitoring tooling provision (tech4-061); a practice points to a released version there. `tech.undecided.capacity-usage-metrics-tooling-split` is no longer raised here (entry, open question 3).
3. What prompts a practice, and what is checked before approval (entry, open questions 4 and 5).
4. What a practice may say on the Product Team's undecided points (entry, open question 6). Where tracked cost comes from is no longer undecided: DevOps reads the providers' figures and reconciliation is Team budget & P&L's job (third open register, pt3-047, a Product Team decision); a practice may describe it and decides nothing. `pt.undecided.capacity-cost-tracking-source-undefined` is no longer cited here (fourth open register, W row pt4-021).
5. Withdrawing a superseded practice (entry, open question 7).
