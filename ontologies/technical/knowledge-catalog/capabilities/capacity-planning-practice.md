---
id: tech:catalog/capability/capacity-planning-practice
status: accepted
steward: tech:role/reliability-practice-engineer
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [tech:capability/capacity-planning-practice]
sources:
  - ontologies/technical/domain-models/domain-map.md (Delivery Practices & Tooling; Reliability & observability practices; purpose, "Practices and tooling, not execution" and "Demonstrate, don't police"; scope decisions "DevOps, CI/CD & reliability" and "Production operations")
  - ontologies/technical/domain-models/context-map.md (domain coupling "Delivery Practices & Tooling → Product Teams", open host service; Product Teams, "Reliability & observability practices | observability practices & tooling | Out to the team")
  - ontologies/product-team/domain-models/context-map.md (section 4, "The Technical Team runs nothing for the team"; Technical Team, "SRE | observability practices & tooling | Into the Product Team" and "DevOps | pipeline tooling, CI checks | Into the Product Team")
  - ontologies/technical/domain-models/journey-map.md (Adopting capacity planning practice)
  - ontologies/technical/knowledge-graph/graph.yaml (capability, mode, mode reason, roles and relations; candidate journey)
  - tech:catalog/policy/tools-development-sandboxes-are-non-production
  - pt:catalog/invariant/consensus-not-voting
  - pt:catalog/capability/capacity-and-cost-planning
  - pt:catalog/contract/capacity-and-cost-planning
  - pt:catalog/contract/reliability-monitoring
  - pt:catalog/capability/operating-budget-planning
  - tech:catalog/contract/reliability-observability-practices-to-sre-observability-practices-tooling
  - ontologies/technical/domain-models/decisions-steward-survey.md (Delivery Practices & Tooling 1)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (tech-074)
---

# Capacity planning practice

Offers practices and tooling for forecasting a product's production load, planning its infrastructure capacity and cost, and comparing actual use with the forecast (graph description, meaning unchanged). It offers a practice and its tooling; it forecasts no product's load, plans no product's capacity, sets no budget, and what it offers binds no team.

## Where it sits

Subdomain **Reliability & observability practices** (`tech:subdomain/reliability-observability-practices`), in the Technical Team's **Delivery Practices & Tooling** domain. The domain map gives the subdomain "Reliability practices and monitoring tooling that teams operate themselves". The subdomain says where the responsibility sits; it does not act.

The graph relates the capability to three Product Team subdomains:

- **SRE** (Product Development), "forecasting and monitoring of the product's load".
- **DevOps** (Product Development), "planning and running of the product's production capacity". The Product Team's Capacity and cost planning sits there (`pt:catalog/capability/capacity-and-cost-planning`).

The row from this subdomain becomes "reliability and observability practices & tooling" and carries capacity-planning practice (decision, Delivery Practices & Tooling 1; needs agreement from `pt-product-development`). Its Product Team end is SRE only, and it is two-way; DevOps has no end of this row and reaches the practice through SRE and through the "pipeline tooling, CI checks" row (open register, tech-074, Option B, 9 December 2026).
- **Team budget & P&L** (Finance), "destination of infrastructure cost forecasts". No row joins this subdomain to Team budget & P&L, and none is needed for what is offered here: the team's own cost forecast reaches its budget inside the Product Team, on the row "DevOps | Team budget & P&L | Capacity cost" (Product Team context map; decision, Finance 6).

The interface to Product Teams is an **open host service**: "Tooling the teams run themselves" (Technical context map, domain coupling).

## Roles

- **Accountable:** Reliability practice engineer (`tech:role/reliability-practice-engineer`).
- **Contributing:** Observability tooling engineer (`tech:role/observability-tooling-engineer`), "Load and usage metrics for comparison with the forecast".
- **Named on the journey's stage 1** ("Guidance on forecasting"): both roles above. The Product Team roles at stages 2 and 3 (Site reliability engineer, Delivery engineer, Team finance steward) act in the Product Team's capabilities, not in this one.

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate, from the graph: mode **AI-led and human-approved**, secondary **deterministic**; provider **in-house**. Reason given there: "AI builds forecasting practices and tooling for a role to approve; comparing actual use with the forecast is computed." *Proposed:* so an AI agent may draft a practice and its tooling; it is offered to no team until a person holding the Reliability practice engineer role approves it; the comparison of actual use with the forecast is computed by the tooling, once offered, in each Product Team's own environment, never in the Technical Team's.

## Starts when

- A Product Team plans growth, a launch or a cost review (journey trigger) and looks for guidance on forecasting (stage 1, "Guidance on forecasting").
- *Proposed:* an offered practice is to be drafted or revised. What prompts a new or revised practice is not recorded (open question 4).

## Ends when

- A drafted practice and its tooling have been approved by the Reliability practice engineer and are offered to every Product Team; or the draft has been declined and is offered to no team.
- At stage 2 the team forecasts load and plans capacity and its cost itself, with the shared practice if it chooses (`pt:capability/capacity-and-cost-planning`, DevOps; `pt:capability/reliability-monitoring`, SRE). At stage 3 the forecast is used in the team budget (`pt:capability/operating-budget-planning`). Neither is this capability's.

## Exceptions

Settled by a recorded decision or a catalog rule:

- **Provided, not run.** The Technical Team runs nothing in production; Product Teams build, deploy and run their own products (Technical domain map, purpose and scope decisions "DevOps, CI/CD & reliability" and "Production operations"; [policy](../policies/tools-development-sandboxes-are-non-production.md), point 1). "The Technical Team runs nothing for the team" (Product Team context map, section 4). So it forecasts no product's load, plans no product's capacity, computes no product's comparison of actual use with the forecast, and buys or changes no capacity.
- **Offered, not required.** "Demonstrate, don't police ... Only standards approved by the Management Team's Standards subdomain are binding" (Technical domain map, purpose). A practice binds no team; a team may plan capacity without it.
- **A practice sets no budget.** A team's operating budget changes only by the team's consensus ([invariant](../../../product-team/knowledge-catalog/invariants/consensus-not-voting.md); `pt:catalog/contract/capacity-and-cost-planning`, guarantee 3). A practice may say how a cost forecast is made; it does not agree, commit or change a budget.
- **A drafted practice is not an offered one.** A person decides whether what AI drafts is offered (graph mode and reason; candidate).
- **Route to the Product Teams.** The practice reaches SRE on the row "reliability and observability practices & tooling", and DevOps (Capacity and cost planning) reads it through SRE and the "pipeline tooling, CI checks" row, so stage 1 of the journey hands to stage 2 on those (decisions, Delivery Practices & Tooling 1; open register, tech-074).

- **Load and usage metrics tooling comes from Monitoring tooling provision** (fifth open register, tech5-062, 11 December 2026, applying tech4-061). Monitoring tooling provision offers it as part of all observability and monitoring tooling. This capability keeps the practice of comparing actual use with the forecast and points to a released version of that tooling.

Not settled; each is an open question:

- What prompts a new practice, and what is checked before approval (open questions 4 and 5).
- What a practice may say about the periods a plan covers: the Product Team has not decided this (open question 6).

## Rules it depends on

- [Tools-development sandboxes are non-production](../policies/tools-development-sandboxes-are-non-production.md) (Technical Team, draft), points 1 and 2.
- [Consensus, never voting](../../../product-team/knowledge-catalog/invariants/consensus-not-voting.md) (Product Team, invariant, draft): the budget is agreed only by the team's consensus.
- "Demonstrate, don't police" and "Only standards approved by the Management Team's Standards subdomain are binding" (Technical domain map, purpose). Recorded; no Technical catalog entry.
- [Engineering principles: delivery](../policies/engineering-principles-delivery.md) (Technical Team, accepted), EP-OPS-12: readiness targets, versioned measures and platform-neutral policies belong in the capacity guidance.
- No law is stated. No legal point arises from offering a forecasting practice on any recorded source.

## Used by

| Journey | Stage |
| --- | --- |
| `tech:journey/capacity-planning-practice-adoption`, Adopting capacity planning practice | 1, Guidance on forecasting |

The specification and contract are written for this journey. No other journey in the graphs uses the capability.

## Specification

[`../specifications/capacity-planning-practice.feature`](../specifications/capacity-planning-practice.feature)

## Contract

[`../contracts/capacity-planning-practice.md`](../contracts/capacity-planning-practice.md) (draft). The practice reaches SRE and DevOps on the row the cross-domain contract [`reliability-observability-practices-to-sre-observability-practices-tooling.md`](../contracts/reliability-observability-practices-to-sre-observability-practices-tooling.md) realizes, renamed "reliability and observability practices & tooling" (decision, Delivery Practices & Tooling 1).

## Personal data

None is held here. A practice says how a team forecasts load and plans capacity; it holds no customer, user or member data. Load and usage metrics stay in the product; whether a measurement can identify a customer or a person is open on the Product Team side (`pt:catalog/contract/capacity-and-cost-planning`, Inputs).

## Open questions

1. *Closed* (Delivery Practices & Tooling 1): stage 1 hands to stage 2 on the row renamed "reliability and observability practices & tooling". Still needs agreement from `pt-product-development` (also `pt:catalog/contract/capacity-and-cost-planning`, open question 7).
2. *Closed* (Delivery Practices & Tooling 1; ends fixed by open register tech-074): the same row carries the practice to SRE; DevOps has no end of it and reads it through SRE and the "pipeline tooling, CI checks" row.
3. **Line with Monitoring tooling provision.** *Closed* (fifth open register, tech5-062, 11 December 2026): Monitoring tooling provision offers the load and usage metrics tooling, as part of all observability and monitoring tooling (tech4-061); this capability keeps the practice of comparing actual use with the forecast and points to a released version there. `tech.undecided.capacity-usage-metrics-tooling-split` is retired, with no replacement. Earlier text: The Observability tooling engineer contributes "load and usage metrics for comparison with the forecast". Whether that tooling is offered here or as part of the monitoring tooling (`tech:capability/monitoring-tooling-provision`) is not recorded.
4. **What prompts a practice.** The journey is a request: a team plans growth, a launch or a cost review. Whether a practice is drafted once for every team, or in answer to one team's request, and whether that request reaches here on any row, is not recorded.
5. **What is checked before approval.** The graph names approval, not its checks.
6. **What a practice may say on points the Product Team has not decided:** what a capacity plan's approval commits is decided (Product Team Finance 7: plans that shape spending stand on the accountable role's approval, and nothing commits spend until the agreed budget holds it; open register 2, confirmation 16, so no code is raised for it), and the periods a plan covers (`pt.undecided.capacity-plan-periods-undefined`). A practice offered here does not settle them. Where tracked cost comes from is decided on the Product Team side: DevOps reads the providers' figures and reconciliation is Team budget & P&L's job (third open register, pt3-047); `pt.undecided.capacity-cost-tracking-source-undefined` is no longer cited here (fourth open register, W row pt4-021).
7. **Withdrawing a superseded practice** is not covered.
8. **Role question, parked:** who holds the Reliability practice engineer role is for the Management domain map's open questions.
