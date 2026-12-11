---
id: pt:catalog/contract/live-product-maintenance
status: draft
steward: TBD
version: 0.1.0
supersedes:
contract_kind: capability
capability: pt:capability/live-product-maintenance
graph_nodes: [pt:capability/live-product-maintenance]
sources:
  - pt:catalog/capability/live-product-maintenance
  - pt:catalog/specification/live-product-maintenance
  - bss:catalog/policy/retention-schedule-and-legal-holds-reach-everything
  - bss:catalog/contract/records-disposal
  - bss:catalog/contract/legal-hold-handling
  - bss:catalog/contract/retention-schedule-management
  - ontologies/product-team/domain-models/domain-map.md
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/business-support/domain-models/journey-map.md
  - ontologies/product-team/knowledge-graph/graph.yaml
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Data Management & Security 14)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Finance other 18)
  - ontologies/management/domain-models/reviews/open-register-4/BOARD-ANSWERS.md (R-08)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (bss-039)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (pt-054)
---

# Live product maintenance: capability contract

Promises the Product Team that no fix, patch or upgrade changes the live product before the Product engineer has approved it, that approved changes go to DevOps for deployment, and that a model change notice is passed on inside the team. The disposal of records the product holds is not here: it sits in Backup and restore operation (open register, bss-039). Written originally for `bss:journey/retention-and-disposal-cycle`, stage 5, which the decision moves to Backup and restore operation; the capability's other journeys were read for inputs and triggers only. It sits in **Product engineering** (`pt:subdomain/product-engineering`). Draft of a candidate capability; all roles are candidates and the grouping of inputs and outputs is *Proposed*.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| A drafted change to the live product | What a fix, patch or dependency upgrade changes in the released product | Product engineering; drafted by AI or the Product engineer (graph mode reason) | no | when the product is to change |
| A defect or vulnerability signal | That the running product shows a defect or vulnerability | SRE; Site reliability engineer (graph contributing edge; row "SRE \| Product engineering \| fixes, sandbox environments"). Vulnerability notice from Security operations & incident response: Open, no context-map row (open question 5) | no. Whether a signal can identify a customer is not recorded | when a defect or vulnerability is to be fixed |
| A model change notice | That an AI model the product depends on changes or is ending | Automation & agent tooling, Technical Team (`tech:catalog/contract/automation-agent-tooling-to-product-engineering-model-change-notice`; Finance other 18) | no | when a model changes |
| The approval | That the Product engineer approves or declines the drafted change | Product engineer | no | always, before a change takes effect |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| A release | An approved fix, patch or upgrade, ready for deployment | DevOps (row "Product engineering \| DevOps \| releases") | no |
| The model change notice, passed on | That an AI model the product depends on changes or is ending | Purchasing & outside services and SRE, inside the team (Finance other 18); for a provider exit touching the team's vendor account, the Team purchasing coordinator, with the Site reliability engineer contributing (R-08) | no |

## Preconditions

1. Before a change stands: the Product engineer has approved it (scenario "A change to the live product stands only once the Product engineer has approved it"; graph candidate mode).
2. (Moved to Backup and restore operation: disposal of records the product holds; open register, bss-039.)
3. (Moved, as precondition 2.)
4. (Moved, as precondition 2.)

## Guarantees

1. The released product never changes on a draft the Product engineer has not approved; a declined draft does not stand (scenario "A change to the live product stands only once the Product engineer has approved it").
2. An approved change leaves this capability only as a release to DevOps; nothing is deployed here (scenario "Fixes and upgrades are deployed in DevOps, not here").
3. It disposes of no record: records the product holds in production are disposed of in Backup and restore operation (scenario "Records the product holds are not disposed of here"; open register, bss-039).
4. (Moved to Backup and restore operation, as guarantee 3.)
5. (Moved to Backup and restore operation, as guarantee 3.)
6. It sets no retention period and places or lifts no legal hold (bss policy, point 1; capability entry, Exceptions; no scenario).
7. A model change notice that reaches Product engineering is passed on to Purchasing & outside services and to SRE inside the team (scenario "A model change notice is passed on to Purchasing & outside services and SRE"; Finance other 18). It is received by task (R-08, The Board, 11 December 2026): a model change or end of support that affects the product's model integration is received by the Product engineer (`pt:role/product-engineer`); a provider exit that touches the team's vendor account is for the Team purchasing coordinator (`pt:role/team-purchasing-coordinator`), with the Site reliability engineer (`pt:role/site-reliability-engineer`) contributing. The sender stays `tech:role/model-provider-watcher` (scenario "A model provider's notice is received by task"). Both hold (L4-26, The Board, 11 December 2026): the notice is addressed to Product engineering; the team's purchasing coordinator acts on the vendor account.

It promises nothing about the order of fixes against planned work (open question 6).

## Error behaviour

New codes are proposed in the run's notes; those marked existing are defined.

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| A change is to take effect and the Product engineer has not approved it (precondition 1) | `pt.not-ready.live-product-change-not-approved` | The product is unchanged (guarantee 1) | Take the draft to the Product engineer |
| The Product engineer declines a drafted change | `pt.declined.live-product-change-not-accepted` | The draft does not stand | Change the draft and propose it again |
| A drafted change is looked for and none exists | `pt.not-found.live-product-change-not-found` | Nothing is changed | Have it drafted |
| The capability is asked to deploy a change itself | `pt.not-permitted.deployment-sits-in-devops` | Nothing is deployed here (guarantee 2) | Pass the release to Release deployment in DevOps |
| A vulnerability notice is to arrive from Security operations & incident response | `pt.undecided.vulnerability-notice-handover-not-agreed` | Open; the signal from SRE is still used | Stop and raise the open question (open question 5) |

## Rules enforced

- `bss:catalog/policy/retention-schedule-and-legal-holds-reach-everything`: guarantee 6 (it sets no period and no hold; the disposal is in Backup and restore operation).
- Precondition 1 and guarantee 1 rest on the graph's candidate mode, not on a catalog rule.

## Related capabilities

The disposal edges (`requires` `bss:capability/retention-schedule-management` and `bss:capability/legal-hold-handling`, `parallel_with` `pt:capability/production-ai-agent-oversight`) were drawn for the disposal at stage 5 of `bss:journey/retention-and-disposal-cycle`; with the disposal moved to Backup and restore operation (open register, bss-039) they are listed in the notes of the open-register apply for the Product Team steward to move or remove.

## Links

- Capability entry: [`../capabilities/live-product-maintenance.md`](../capabilities/live-product-maintenance.md)
- Specification: [`../specifications/live-product-maintenance.feature`](../specifications/live-product-maintenance.feature)
- Rules: [`retention-schedule-and-legal-holds-reach-everything`](../../../business-support/knowledge-catalog/policies/retention-schedule-and-legal-holds-reach-everything.md)
- Decisions: Product Team domain map, Decisions from review, "How far do legal holds and the retention schedule reach?".
- Cross-domain contracts it relies on: `tech:catalog/contract/automation-agent-tooling-to-product-engineering-model-change-notice` (other journeys). None for the retention schedule, legal holds or the disposal method: no context-map row carries them to the Product Team.

## Open questions

Questions are parked.

1. *Decided* (open register, bss-039; confirmed 9 December 2026): Backup and restore operation (DevOps) disposes of the product records held in production, including backups; disposal of a closed customer's data stays in Customer environment closure. Nothing is disposed of here. Stage 5 of `bss:journey/retention-and-disposal-cycle` is to name Backup and restore operation instead of this capability (graph change in the notes). Whether Production AI agent oversight's disposal of agent records is covered is not decided.
2. (Moved to Backup and restore operation: how the schedule and holds reach the team.)
3. (Moved to Backup and restore operation: evidence of disposal.)
4. (Moved to Backup and restore operation: no retention period is published.)
5. No context-map row carries a vulnerability notice from Security operations & incident response into Product engineering.
6. How a defect is triaged against planned work (journey gap, `pt:journey/defect-resolution`, stage 2).
7. (Moved to Backup and restore operation: outside law on deleting customer data.)
8. *Confirmed* (open register, pt-054): this capability is the Product engineering capability that passes the model change notice (to Purchasing & outside services, and SRE).
