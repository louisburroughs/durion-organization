---
id: pt:catalog/capability/release-deployment
status: draft
steward: TBD
version: 0.1.0
graph_nodes: [pt:capability/release-deployment]
sources:
  - ontologies/product-team/domain-models/domain-map.md
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/product-team/domain-models/journey-map.md
  - ontologies/technical/domain-models/journey-map.md
  - ontologies/technical/domain-models/context-map.md
  - ontologies/management/domain-models/context-map.md
  - ontologies/product-team/knowledge-graph/graph.yaml
  - mgmt:catalog/policy/mandatory-cross-team-change-declared-in-shared-services-management
  - tech:catalog/policy/shared-vendor-selected-in-component-sourcing-contract-held-in-procurement
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Product Development 9)
  - ontologies/technical/domain-models/decisions-steward-survey.md (Delivery Practices & Tooling 5)
  - ontologies/management/domain-models/reviews/survey-knock-on/conflicts/OUTCOME.md (conflict 14)
  - ontologies/management/domain-models/reviews/open-register-2/CONFIRMATIONS.md (point 10)
  - ontologies/management/domain-models/reviews/open-register-2/confirm-apply/BOARD-ANSWERS.md (C-25)
---

# Release deployment

Deploying the product's releases to production. In the journey *Reselecting the vendor for a shared component* (`tech:journey/shared-vendor-reselection`) it is the switch-over in each product (stage 6): each Product Team deploys, in its own product, the release that moves it to the replacement vendor's integration.

This is a candidate capability (`props.status: candidate`, `basis: map` in the graph). Nothing in this entry is agreed until its steward approves it.

## Where it sits

Subdomain **DevOps**, in the Product Team's **Product Development** domain (`pt:subdomain/devops`): "Deploying and running the product in production, including its pipelines and embedded billing integration" (domain map). "The team builds, deploys and runs its product; the Technical Team supplies practices and tooling but runs nothing."

The graph relates the capability to:

- **Product engineering** (same domain): source of releases. Context-map row "Product engineering | DevOps | releases".

The earlier relation to **Enterprise risk** (Management Team) as the destination of delivery risk is removed (open register 2, confirmation 10, 10 December 2026): `relates_to` `mgmt:subdomain/enterprise-risk` goes from the graph and [`devops-to-enterprise-risk-delivery-risk`](../contracts/devops-to-enterprise-risk-delivery-risk.md) is retired. Delivery risk reaches Enterprise risk only inside the team's risk report, from Release planning and rollback's periodic input (open register, pt-029; open register 2, pt2-036).

Same-domain rows also used: "DevOps | SRE | operational signals". Into DevOps from the Technical Team: "DevOps | pipeline tooling, CI checks".

## Roles

Candidates from the graph; none is agreed.

- **Accountable:** Delivery engineer (`pt:role/delivery-engineer`).
- **Contributing:** Product engineer (`pt:role/product-engineer`): releases ready for deployment. Site reliability engineer (`pt:role/site-reliability-engineer`): watch on production health during and after deployment.
- **Named on stage 6 of the reselection journey:** Product engineer and Delivery engineer.

## How it is done

Candidate, from the graph: **mode** deterministic; **provider** in-house. Reason given: "An approved release is deployed by the pipeline as code; no judgement is needed at the deployment step itself."

## Starts when

- A release has been approved for deployment (`pt:journey/production-release`, stage 4; `pt:journey/feature-delivery`, stage 7; `pt:journey/defect-resolution`, stage 5; `pt:journey/vulnerability-remediation`, stage 4).
- In the reselection journey: a mandatory change to the replacement vendor has been declared and its date set by the Management Team (stage 5), the integration to the new vendor's service is ready (stage 4), the team has recorded its consensus to switch, and the Product engineer has approved the release carrying the switch-over.

## Ends when

- The approved release is running in production and the Site reliability engineer can watch production health.
- In the reselection journey: the product runs on the replacement vendor's integration. The journey's outcome is "the mandatory change is tracked to its date by Management"; how the team's progress gets back is not this capability (it goes through Project management: row "Mandatory cross-team changes and their dates from the Management Team; progress back").

## Exceptions

Settled by a recorded decision or a catalog rule:

- **The Technical Team deploys nothing.** It supplies the method and tooling for a mandatory change and runs nothing in production ([mandatory cross-team change policy](../../../management/knowledge-catalog/policies/mandatory-cross-team-change-declared-in-shared-services-management.md), points 2 and 3; [shared vendor policy](../../../technical/knowledge-catalog/policies/shared-vendor-selected-in-component-sourcing-contract-held-in-procurement.md), point 4).
- **The change is tracked by the Management Team**, not here (same policies).
- **A switch-over release needs two acts (conflict 14, decided 9 December 2026).** The team's recorded consensus to switch (its own decision whether and when, Architecture & Standards 15) is an input; the Product engineer's approval to deploy (Product Development 9) is a separate act. The Product engineer's approval cannot override a consensus not to switch, and the team's consensus does not replace the Product engineer's approval of the change bound for production. No Technical, Procurement or Standards approval of a product's release.
- **A failed release is rolled back in Release planning and rollback**, with Incident response (`pt:journey/production-release`, stage 6), not here.
- **Delivery risk is not reported here.** The periodic delivery-risk input comes from Release planning and rollback and is an input to the team's risk report (open register 2, confirmation 10).

Not settled; each is an open question:

- How the team agrees a release carrying higher risk (journey gap, `pt:journey/production-release`, stage 1). Settled on 7 December 2026 (Product Development 9): the Product engineer approves every change bound for production, customer integrations and mandatory changes included, and it counts as done only once deployed here; DevOps then runs it and SRE supports it.
- What happens when the team will miss the mandatory change's date (mandatory change policy, open question 2).

## Rules it depends on

- [A mandatory cross-team change is declared and tracked in Shared services management](../../../management/knowledge-catalog/policies/mandatory-cross-team-change-declared-in-shared-services-management.md) (`mgmt`, application policy).
- [A vendor every product depends on is selected in Component sourcing; its contract is held in Procurement](../../../technical/knowledge-catalog/policies/shared-vendor-selected-in-component-sourcing-contract-held-in-procurement.md) (`tech`, application policy).
- The approval of a release before deployment rests on the graph's mode reason ("an approved release"), not on a catalog rule.

## Used by

| Journey | Stage |
| --- | --- |
| `tech:journey/shared-vendor-reselection` | 6, Switch-over in each product |
| `pt:journey/production-release` | 4 (stage 7 no longer: The Board, 10 December 2026, C-25) |
| `pt:journey/feature-delivery` | 7 |
| `pt:journey/defect-resolution` | 5 |
| `pt:journey/vulnerability-remediation` | 4 |
| `pt:journey/component-and-dependency-upkeep` | 4 |
| `pt:journey/ai-model-change` | 5 |
| `pt:journey/ai-agent-misbehaviour` | 5 |
| `pt:journey/mandatory-change-implementation` | 5 |
| `pt:journey/contract-change-implementation` | 5 |
| `pt:journey/billing-integration-change` | 5 |
| `pt:journey/design-system-upkeep` | 5 |
| `pt:journey/improvement-outcome-review` | 2 |
| `pt:journey/contract-and-tool-release-cycle` | 7 |

Other teams' journeys (from their graphs; not examined for this draft): `bss:journey/vulnerability-remediation` (4), `mgmt:journey/mandatory-cross-team-change` (4), `tech:journey/component-fault-advisory` (5), `tech:journey/release-and-rollback-practice-adoption` (4), `tech:journey/adopter-fault-notification` (6).

## Specification

[`../specifications/release-deployment.feature`](../specifications/release-deployment.feature)

## Contract

[`../contracts/release-deployment.md`](../contracts/release-deployment.md) (draft)

## Open questions

1. **How the team agrees a release carrying higher risk** (who approves a release was settled on 7 December 2026: the Product engineer, Product Development 9) (gap, `pt:journey/production-release`, stage 1). Release planning and rollback has no entry yet.
2. **Delivery risk.** Settled for this capability (open register 2, confirmation 10): it reports none. Stage 7 of `pt:journey/production-release` is renamed "Periodic delivery-risk input to the team's risk report" and uses Release planning and rollback instead of this capability, with the Delivery engineer and the Work coordinator; Enterprise risk and its officer leave the stage (The Board, 10 December 2026, C-25; Q-135).
3. **Progress of a mandatory change.** The switch-over is deployed here, but progress goes back to the Management Team through Project management, and no context-map row links DevOps with Project management.
4. **A missed date.** What happens when the team cannot switch over by the fixed date is not set (mandatory change policy, open question 2). Needs agreement from `mgmt-shared-operations`.
5. **Whether a mandatory change binds the team.** The context-map design rule lists the constraints a team must accept as they are; a change forced by a shared vendor's exit is none of them by name (mandatory change policy, open question 4).
6. **What state production is in after a failed deployment**, before Release planning and rollback acts.
