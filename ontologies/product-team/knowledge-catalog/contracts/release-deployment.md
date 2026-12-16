---
id: pt:catalog/contract/release-deployment
status: accepted
steward: pt:role/delivery-engineer
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: pt:capability/release-deployment
graph_nodes: [pt:capability/release-deployment]
sources:
  - pt:catalog/capability/release-deployment
  - pt:catalog/specification/release-deployment
  - mgmt:catalog/policy/mandatory-cross-team-change-declared-in-shared-services-management
  - tech:catalog/policy/shared-vendor-selected-in-component-sourcing-contract-held-in-procurement
  - ontologies/product-team/domain-models/domain-map.md
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/product-team/domain-models/journey-map.md
  - ontologies/technical/domain-models/journey-map.md
  - ontologies/product-team/knowledge-graph/graph.yaml
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Product Development 9)
  - ontologies/technical/domain-models/decisions-steward-survey.md (Delivery Practices & Tooling 5)
  - ontologies/management/domain-models/reviews/survey-knock-on/conflicts/OUTCOME.md (conflict 14)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (pt-002)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (pt-029)
  - ontologies/management/domain-models/reviews/open-register-2/CONFIRMATIONS.md (points 10 and 16)
---

# Release deployment: capability contract

Promises the Product Team, and the Management Team tracking a mandatory change, that only an approved release reaches production, that it is deployed by the team's own pipeline in its own product, and that SRE can watch production health while it does. Written for `tech:journey/shared-vendor-reselection`, stage 6 ("Switch-over in each product"); the capability's other journeys were read for inputs and triggers only. It sits in **DevOps** (`pt:subdomain/devops`). Roles are accepted (approval round 4a); the grouping of inputs and outputs is *Proposed*.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| A release | The changes to go to production, built and verified in the pipeline | Product engineering (row "Product engineering \| DevOps \| releases"); Product engineer | no | always |
| The release's approval | That the release is approved for deployment | Product engineer (Product Development 9); *Proposed:* how a higher-risk release is agreed is open (open question 1) | no | always |
| The mandatory change and its date | That the Management Team has declared a change every Product Team must make by a fixed date, here a switch to a replacement vendor | Shared services management (Management Team), through Project management (row "Project management \| Mandatory cross-team changes and their dates from the Management Team; progress back") | no | when the release carries a mandatory change |
| The team's recorded consensus to switch | That the team has agreed by consensus to switch to the replacement vendor, and when (conflict 14; Architecture & Standards 15) | The team (its recorded consensus), kept in Consensus decisions & escalation (`pt:subdomain/consensus-decisions-escalation`; open register, pt-002) | no | when the release carries a switch-over |
| The pipeline tooling | The tooling the deployment runs on, including any tooling for a mandatory change | Technical Team (row "DevOps \| pipeline tooling, CI checks") | no | always |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The release in production | That the approved release is running in production | DevOps; the team | no |
| *Proposed.* The deployment record | Which release was deployed, when, and with what result | DevOps | no |
| Notice of the deployment | That a deployment is under way or done, so production health is watched | SRE; Site reliability engineer (graph contributing edge; row "DevOps \| SRE \| operational signals") | no |

No delivery risk leaves this capability: the periodic delivery-risk input goes from Release planning and rollback to the team's risk report, which reaches Enterprise risk (open register, pt-029; open register 2, pt2-036 and confirmation 10). The older output to Enterprise risk and its contract `devops-to-enterprise-risk-delivery-risk` are retired.

## Preconditions

1. The release has been approved for deployment by the Product engineer (scenarios "An approved release is deployed to production by the pipeline", "A release that has not been approved is not deployed" and "Every change bound for production counts as done only once deployed here"; graph mode reason; Product Development 9). *Proposed:* How a higher-risk release is agreed is open.
2. For a switch-over to a replacement vendor: the Management Team has declared the mandatory change and its date (scenario "The team switches its own product to a replacement vendor's integration"; `mgmt:catalog/policy/mandatory-cross-team-change-declared-in-shared-services-management`, point 1).
3. For a switch-over to a replacement vendor: the team has recorded its consensus to switch, in addition to the Product engineer's approval of precondition 1 (scenarios "A switch-over release without the team's recorded consensus is not deployed" and "The team's consensus to switch does not replace the Product engineer's approval"; conflict 14).

## Guarantees

1. An approved release is deployed to production by the pipeline and runs there (scenario "An approved release is deployed to production by the pipeline").
2. A release not approved for deployment is not deployed; production runs as before (scenario "A release that has not been approved is not deployed").
3. The Site reliability engineer is told of each deployment and can watch production health during and after it (scenario "An approved release is deployed to production by the pipeline").
4. A switch-over to a replacement vendor is deployed by the team in its own product; the Technical Team deploys nothing in it (scenario "The team switches its own product to a replacement vendor's integration"; mandatory change policy, points 2 and 3; shared vendor policy, point 4).
5. It does not roll a failed release back, track a mandatory change to its date or select a vendor (capability entry, Exceptions; no scenario).
6. Every change bound for production, customer integrations and mandatory changes included, goes through this capability; it is handed back or reported as carried out only once deployed here, and afterwards DevOps runs it and SRE supports it like the rest of the product (scenarios "Every change bound for production counts as done only once deployed here" and "A change not yet deployed is not handed back or reported as carried out"; Product Development 9).
7. For a contract change, the Documentation and permissions checks run in the team's own pipeline after the documentation is updated and before the release is deployed (scenario "For a contract change the documentation and permissions checks run before deployment"; Delivery Practices & Tooling 5). Whether a check's result blocks the release is not decided here: it blocks only under an approved standard or a check the team adopted (Product Ontology 10).
8. A switch-over release is deployed only with both the team's recorded consensus to switch and the Product engineer's approval; the approval cannot override a consensus not to switch, and no Technical Team, Procurement or Standards approval is needed (scenarios "The Product engineer's approval does not override a consensus not to switch" and "No Technical Team, Procurement or Standards approval is needed for a product's switch-over release"; conflict 14).

It promises nothing about how a higher-risk release is agreed or what happens when the date will be missed (open questions 1 and 4), and reports no delivery risk (open question 2).

## Error behaviour

New codes are proposed in the run's notes; those marked existing are defined.

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| Deployment is asked for a release that has not been approved (precondition 1) | `pt.not-ready.release-not-approved-for-deployment` | Nothing is deployed (guarantee 2) | Have the release approved |
| *Proposed.* The release asked for does not exist | `pt.not-found.release-not-found` | Nothing is deployed | Check which release is meant |
| A switch-over release is asked for and the team has not recorded its consensus to switch (precondition 3) | `pt.not-ready.switch-over-consensus-not-recorded` (new, proposed) | Nothing is deployed as a switch-over (guarantee 8) | Have the team reach and record its consensus |
| A release is to carry a mandatory change and no change has been declared (precondition 2) | `pt.not-ready.mandatory-change-not-declared` | Nothing is deployed as a mandatory change | Wait for the Management Team's declaration, through Project management |
| *Proposed.* A cloud or technology provider the product runs on is unavailable | `pt.provider-unavailable.cloud-or-technology-provider-unavailable` (existing) | The release is not recorded as running | Try again; a failing product is handled as a product incident |
| *Proposed.* It must be said how a higher-risk release is agreed | `pt.undecided.release-approval-not-defined` | Nothing is deployed on an assumed approval | Stop and raise the open question (open question 1) |
| A change bound for production is to be handed back or reported as carried out and has not been deployed here | `pt.not-ready.change-not-deployed` | It is not handed back or reported (guarantee 6) | Deploy the approved release through Release deployment |
| *Proposed.* A deployment fails and it must be said what state production is left in | `pt.undecided.failed-deployment-state` | Open; roll-back is Release planning and rollback's | Take it to Release planning and rollback and raise the open question (open question 6) |
| *Proposed.* Progress of a mandatory change is to pass from DevOps to Project management and no context-map row carries it | `pt.undecided.mandatory-change-progress-handover` | The deployment record stands; nothing is reported on an unrecorded link | Stop and raise the open question (open question 3) |

## Rules enforced

- `mgmt:catalog/policy/mandatory-cross-team-change-declared-in-shared-services-management`: precondition 2 and guarantee 4 (the work is done by each Product Team in its own product; the Technical Team does not run it).
- `tech:catalog/policy/shared-vendor-selected-in-component-sourcing-contract-held-in-procurement`: guarantees 4 and 5 (the Technical Team runs nothing in production; the vendor is not selected here).
- Precondition 1 and guarantee 2 rest on Product Development 9 and the accepted specification, not on a catalog rule.

## Related capabilities

Edges within `tech:journey/shared-vendor-reselection` only.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| `pt:capability/release-deployment` | requires | `mgmt:capability/mandatory-cross-team-change-coordination` | Precondition 2: a switch-over is deployed as a mandatory change only once it has been declared with its date |
| `tech:capability/component-maintenance-and-release` | precedes | `pt:capability/release-deployment` | Stage 4 (integration to the new vendor's service) before stage 6. Mere order: no source makes the Technical Team's release a precondition |
| `tech:capability/standard-billing-integration` | precedes | `pt:capability/release-deployment` | Stage 4 before stage 6. Mere order |

## Links

- Capability entry: [`../capabilities/release-deployment.md`](../capabilities/release-deployment.md)
- Specification: [`../specifications/release-deployment.feature`](../specifications/release-deployment.feature)
- Rules: [`mandatory-cross-team-change-declared-in-shared-services-management`](../../../management/knowledge-catalog/policies/mandatory-cross-team-change-declared-in-shared-services-management.md), [`shared-vendor-selected-in-component-sourcing-contract-held-in-procurement`](../../../technical/knowledge-catalog/policies/shared-vendor-selected-in-component-sourcing-contract-held-in-procurement.md)
- Decisions: Management and Technical domain maps, Decisions from review, "Who runs a change that every Product Team must make by a fixed date?" and "Does the Technical Team run a mandatory cross-team change, hold a shared vendor's contract, or operate a product whose team cannot?".
- Cross-domain contracts it relies on: none. [`devops-to-enterprise-risk-delivery-risk`](devops-to-enterprise-risk-delivery-risk.md) is retired (open register 2, confirmation 10). None for the mandatory change: the row lands in Project management, and its contract would be the Management Team's to write.

## Open questions

Question 1 is for the steward; the rest are parked.

1. How the team agrees a higher-risk release (gap, `pt:journey/production-release`, stage 1). Who approves a release was settled on 7 December 2026: the Product engineer (Product Development 9).
2. **Delivery risk.** *Settled* (open register 2, confirmation 10): this capability reports none. `pt:capability/release-deployment` `relates_to` `mgmt:subdomain/enterprise-risk` is removed and `devops-to-enterprise-risk-delivery-risk` retired; the periodic delivery-risk input from Release planning and rollback carries delivery risk, inside the team's risk report. What that input holds is Enterprise risk's policy content, now set by P-32 (third open register, 10 December 2026: a quarterly team report listing delivery risk among its contents), so `pt.undecided.delivery-risk-content` is no longer raised by Release planning and rollback. The stage 7 gap of `pt:journey/production-release` is listed for the steward.
3. No context-map row links DevOps with Project management, which carries a mandatory change's progress back to the Management Team.
4. What happens when the team will miss a mandatory change's date.
5. Whether a mandatory change forced by a shared vendor's exit is a constraint the team must accept as it is (mandatory change policy, open question 4).
6. What state production is left in after a failed deployment, before Release planning and rollback acts.
