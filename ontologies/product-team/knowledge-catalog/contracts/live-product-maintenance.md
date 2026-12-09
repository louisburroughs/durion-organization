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
---

# Live product maintenance: capability contract

Promises the Product Team, and whoever relies on the records a product holds being kept and disposed of by rule, that no fix, patch or upgrade changes the live product before the Product engineer has approved it, that approved changes go to DevOps for deployment, and that records the product holds are disposed of only once their published period has passed and no legal hold covers them. Written for `bss:journey/retention-and-disposal-cycle`, stage 5 ("Disposal by each holder"); the capability's other journeys were read for inputs and triggers only. It sits in **Product engineering** (`pt:subdomain/product-engineering`). Draft of a candidate capability; all roles are candidates and the grouping of inputs and outputs is *Proposed*.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| A drafted change to the live product | What a fix, patch or dependency upgrade changes in the released product | Product engineering; drafted by AI or the Product engineer (graph mode reason) | no | when the product is to change |
| A defect or vulnerability signal | That the running product shows a defect or vulnerability | SRE; Site reliability engineer (graph contributing edge; row "SRE \| Product engineering \| fixes, sandbox environments"). Vulnerability notice from Security operations & incident response: Open, no context-map row (open question 5) | no. Whether a signal can identify a customer is not recorded | when a defect or vulnerability is to be fixed |
| A model change notice | That an AI model the product depends on changes or is ending | Automation & agent tooling, Technical Team (`tech:catalog/contract/automation-agent-tooling-to-product-engineering-model-change-notice`; Finance other 18) | no | when a model changes |
| The approval | That the Product engineer approves or declines the drafted change or disposal | Product engineer | no | always, before a change or disposal takes effect |
| The published retention period | How long a kind of record the product holds is kept | Records management & retention (`bss:capability/retention-schedule-management`). Open: no context-map row carries it to the team (open question 2). None is published | no | for a disposal |
| Whether a legal hold covers the records | That a hold covers them, or that none does | Records management & retention (`bss:capability/legal-hold-handling`, guarantee 5). Open: no context-map row (open question 2) | no | for a disposal |
| The approved disposal method | How records of a kind are disposed of | Records management & retention (`bss:catalog/contract/records-disposal`, outputs). Open: no context-map row; whether a holder must use it is not recorded (open question 3) | no | Open |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| A release | An approved fix, patch or upgrade, ready for deployment | DevOps (row "Product engineering \| DevOps \| releases") | no |
| The model change notice, passed on | That an AI model the product depends on changes or is ending | Purchasing & outside services and SRE, inside the team (Finance other 18) | no |
| The disposal of records the product holds | That records past their published period, with no hold, have been disposed of in the product | Product engineering | Open: the records may hold customer personal data; the disposal states kinds of record, not content |
| Evidence of disposal | That disposal took place, of which kinds of record, when | Records management & retention. Open: what it is and by what hand-over (open question 3) | no (kinds of record) |

## Preconditions

1. Before a change stands: the Product engineer has approved it (scenario "A change to the live product stands only once the Product engineer has approved it"; graph candidate mode).
2. Before a disposal: the retention schedule publishes a period for the kind of record and it has passed (scenario "Records the product holds are disposed of only once their published period has passed and no hold covers them"; made true by `bss:capability/retention-schedule-management`). Not yet true: no period is published.
3. Before a disposal: no legal hold covers the records (same scenario; made true by the check in `bss:capability/legal-hold-handling`, guarantee 5).
4. Before a disposal: the Product engineer has approved it (same scenario; graph candidate mode).

## Guarantees

1. The released product never changes on a draft the Product engineer has not approved; a declined draft does not stand (scenario "A change to the live product stands only once the Product engineer has approved it").
2. An approved change leaves this capability only as a release to DevOps; nothing is deployed here (scenario "Fixes and upgrades are deployed in DevOps, not here").
3. Records the product holds are disposed of only once their published period has passed, no hold covers them and the Product engineer has approved (scenario "Records the product holds are disposed of only once their published period has passed and no hold covers them").
4. No record is disposed of while a legal hold covers it (scenario "A legal hold keeps records the product holds"; `bss:catalog/policy/retention-schedule-and-legal-holds-reach-everything`).
5. No record is disposed of on an assumed period; the need for a period is raised with Records management & retention (scenario "Nothing the product holds is disposed of on an assumed period").
6. It sets no retention period and places or lifts no legal hold (bss policy, point 1; capability entry, Exceptions; no scenario).
7. A model change notice that reaches Product engineering is passed on to Purchasing & outside services and to SRE inside the team (scenario "A model change notice is passed on to Purchasing & outside services and SRE"; Finance other 18).

It promises nothing about which records the product holds fall to this capability rather than another, what evidence is returned, or the order of fixes against planned work (open questions 1, 3 and 6).

## Error behaviour

New codes are proposed in the run's notes; those marked existing are defined.

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| A change or disposal is to take effect and the Product engineer has not approved it (preconditions 1 and 4) | `pt.not-ready.live-product-change-not-approved` | The product and its records are unchanged (guarantees 1 and 3) | Take the draft to the Product engineer |
| The Product engineer declines a drafted change or disposal | `pt.declined.live-product-change-not-accepted` | The draft does not stand | Change the draft and propose it again |
| A drafted change or disposal is looked for and none exists | `pt.not-found.live-product-change-not-found` | Nothing is changed | Have it drafted |
| The capability is asked to deploy a change itself | `pt.not-permitted.deployment-sits-in-devops` | Nothing is deployed here (guarantee 2) | Pass the release to Release deployment in DevOps |
| The published period has not passed for the records (precondition 2) | `pt.not-ready.product-records-retention-period-not-passed` | The records are kept (guarantee 3) | Wait |
| A legal hold covers the records (precondition 3) | `pt.declined.product-records-under-legal-hold` | The records are kept while the hold applies (guarantee 4) | Wait for Records management & retention to lift the hold |
| No period is published for the kind of record | `pt.undecided.product-records-retention-period` | Nothing is disposed of (guarantee 5) | Stop and raise the open question with Records management & retention |
| It must be said whether disposal of a kind of record the product holds sits here or in another capability | `pt.undecided.product-records-disposal-capability` | Nothing is disposed of on that assumption | Stop and raise the open question (open question 1) |
| The schedule, a hold or the disposal method is to reach the team and no context-map row carries it | `bss.undecided.retention-schedule-handover-message` (existing), `bss.undecided.legal-hold-notice-handover-message` (existing) | Open; nothing is disposed of on an unrecorded link | Stop and raise the open question (open question 2) |
| Evidence of disposal is to be returned | `bss.undecided.disposal-evidence-from-holder` (existing) | Open | Stop and raise the open question (open question 3) |
| A vulnerability notice is to arrive from Security operations & incident response | `pt.undecided.vulnerability-notice-handover-not-agreed` | Open; the signal from SRE is still used | Stop and raise the open question (open question 5) |

## Rules enforced

- `bss:catalog/policy/retention-schedule-and-legal-holds-reach-everything`: preconditions 2 and 3, guarantees 3 to 6 (the holder carries the rule out; it sets no period and no hold).
- Preconditions 1 and 4 and guarantee 1 rest on the graph's candidate mode, not on a catalog rule.

## Related capabilities

Edges within `bss:journey/retention-and-disposal-cycle` only.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| `pt:capability/live-product-maintenance` | requires | `bss:capability/retention-schedule-management` | Precondition 2: a disposal rests on the published period |
| `pt:capability/live-product-maintenance` | requires | `bss:capability/legal-hold-handling` | Precondition 3: that no hold covers the records comes from the check (stage 4 before stage 5) |
| `pt:capability/live-product-maintenance` | parallel_with | `pt:capability/production-ai-agent-oversight` | Both disposals at stage 5; no source orders them |

Not reported: an edge with `bss:capability/records-disposal` (stages 3, 5 and 6). Whether the approved disposal method and the evidence pass between them is open (open questions 2 and 3).

## Links

- Capability entry: [`../capabilities/live-product-maintenance.md`](../capabilities/live-product-maintenance.md)
- Specification: [`../specifications/live-product-maintenance.feature`](../specifications/live-product-maintenance.feature)
- Rules: [`retention-schedule-and-legal-holds-reach-everything`](../../../business-support/knowledge-catalog/policies/retention-schedule-and-legal-holds-reach-everything.md)
- Decisions: Product Team domain map, Decisions from review, "How far do legal holds and the retention schedule reach?".
- Cross-domain contracts it relies on: `tech:catalog/contract/automation-agent-tooling-to-product-engineering-model-change-notice` (other journeys). None for the retention schedule, legal holds or the disposal method: no context-map row carries them to the Product Team.

## Open questions

Question 1 is for the steward; the rest are parked.

1. Which Product Team capability disposes of records a product holds (Data Management & Security 14 decided that one is named but names none; customer data inside the product outside off-boarding and retirement). Would change which capability stage 5 names, or this contract's guarantees 3 to 5.
2. No context-map row carries the retention schedule, legal hold notices or the disposal method to the Product Team.
3. What evidence of disposal the team returns, and whether the approved disposal method binds a holder.
4. No retention period is published, so precondition 2 cannot hold today.
5. No context-map row carries a vulnerability notice from Security operations & incident response into Product engineering.
6. How a defect is triaged against planned work (journey gap, `pt:journey/defect-resolution`, stage 2).
7. Outside law on deleting customer data (US federal and the states involved; Canada): no source in the RAG.
