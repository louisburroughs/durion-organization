---
id: pt:catalog/contract/production-infrastructure-operation
status: accepted
steward: pt:role/delivery-engineer
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: pt:capability/production-infrastructure-operation
graph_nodes: [pt:capability/production-infrastructure-operation]
sources:
  - pt:catalog/capability/production-infrastructure-operation
  - pt:catalog/specification/production-infrastructure-operation
  - pt:catalog/contract/product-handover
  - bss:catalog/policy/access-follows-access-policy
  - bss:catalog/policy/emergency-access-not-held-in-identity-access-management
  - bss:catalog/contract/access-provisioning
  - ontologies/product-team/domain-models/domain-map.md
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/product-team/domain-models/journey-map.md
  - ontologies/product-team/knowledge-graph/graph.yaml
  - bss:catalog/policy/retention-schedule-and-legal-holds-reach-everything
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Product Development 12)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Product Evolution 13)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Product Evolution 14)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Product Evolution 15)
---

# Production infrastructure operation: capability contract

Promises a Product Team, and a team that receives its product, that production hosting and services change only on the accountable role's approval, that a member's need for access to production is passed on as an access request and granted nowhere else, and that SRE has the operational signals of what is running. Written for `pt:journey/product-transfer`, stage 3 ("Transfer of operation and access"); the capability's other journeys were read for inputs and triggers only. The capability sits in **DevOps** (`pt:subdomain/devops`). The roles named are accepted (approval round 4a); the grouping of inputs and outputs is *Proposed*.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| A drafted change to production | What is to change in the product's production hosting, services or providers | DevOps; the Delivery engineer | no | when production is to change |
| A member's need for access to production | That a member needs access to the product's production systems or providers, or no longer needs it | The team's members; in a transfer, the receiving team's members | yes: which member, and which access. Held in DevOps until passed on; the access record is held in Identity & access management | when access is to be asked for or removed |
| The approval | That the accountable role approves or declines the drafted change or the access request | Delivery engineer. *Proposed:* Open: which team's, in a transfer (open question 1) | no | always, before a change takes effect or an access request is passed on |
| *Proposed.* Reliability requirements for the infrastructure | What the product's reliability needs of production | SRE; Site reliability engineer (graph edge; same domain) | no | Open |
| Hosting and services | What the providers supply | Cloud & technology providers (external party; context map, "hosting, services") | no | always |
| *Proposed.* The Management Team's decision on a transfer | That the product is to be transferred, and to whom | Through Product handover (`pt:catalog/contract/product-handover`, precondition 1). No context-map row carries it to DevOps | no | when a product is transferred |
| The switch-off order | That a retired product is to be switched off, under the retirement plan | Product retirement execution, Product succession & continuity (Product Evolution 13) | no | when a retired product is to be switched off |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| Production running | That the product's production hosting and services are running, as last approved | DevOps; the team | no |
| Operational signals | How production is running | SRE (context map, "operational signals") | *Proposed:* no. Whether a signal can identify a customer or a person is not recorded |
| An access request | A request that a member be granted access to production, or that it be removed | Identity & access management, Business Support Team (context map, "access requests") | yes: which member, and which access. Held in Identity & access management |

## Preconditions

1. Before a change takes effect in production: the Delivery engineer has approved it (specification, scenario "A change to production takes effect only once the Delivery engineer has approved it"; rests on the candidate mode and its reason in the graph).
2. *Proposed.* Before an access request is passed on: the Delivery engineer has approved it (scenarios "A member's need for production access is passed on as an access request and is not granted here" and "Access for the receiving team is asked for when a product is transferred"; candidate mode).
3. *Proposed.* For access asked for because of a transfer: the Management Team has decided to transfer the product and the receiving team is known (scenario "Access for the receiving team is asked for when a product is transferred"; made true as `pt:catalog/contract/product-handover`, preconditions 1 and 2).
4. Before a retired product is switched off: every customer environment closure has been confirmed or recorded as an exception, and data under a legal hold has been preserved (scenarios "A retired product is switched off only once every customer environment closure is settled" and "Data under a legal hold is preserved before the product is switched off"; made true by `pt:capability/customer-environment-closure` and `bss:capability/legal-hold-handling`; Product Development 12).
5. Before a product is switched off: Product retirement execution has ordered the switch-off (scenario "The switch-off is carried out on Product retirement execution's order"; made true by `pt:capability/product-retirement-execution`; Product Evolution 13).

## Guarantees

1. Production runs as last approved: a drafted change never takes effect before the Delivery engineer has approved it, and a declined change does not stand (scenario "A change to production takes effect only once the Delivery engineer has approved it").
2. Operational signals from production are available to SRE (scenario "Running production gives SRE its operational signals").
3. A member's need for access to production leaves this capability only as an access request to Identity & access management, and *Proposed:* only on the Delivery engineer's approval; no access is granted, reviewed or revoked here (scenario "A member's need for production access is passed on as an access request and is not granted here"; `bss:catalog/policy/access-follows-access-policy`).
4. *Proposed.* In a transfer, the access the receiving team's members need is asked for in the same way; the transfer decision grants nobody access by itself, and production keeps running (scenario "Access for the receiving team is asked for when a product is transferred").
5. No break-glass access is held or given here; a request for it is directed to the Management Team (scenario "Break-glass access is not held in DevOps"; Decisions from review).
6. It decides no transfer, chooses no receiver, buys nothing from a provider and signs no contract with one (capability entry, Exceptions and Rules it depends on; no scenario).
7. A retired product is not switched off while a customer environment closure is neither confirmed nor recorded as an exception, nor before data under a legal hold is preserved (scenarios "A retired product is switched off only once every customer environment closure is settled" and "Data under a legal hold is preserved before the product is switched off"; Product Development 12).
8. The switch-off of a retired product is carried out here, and only on Product retirement execution's order; this capability decides no retirement, holds no retirement plan and schedules no retirement step (scenario "The switch-off is carried out on Product retirement execution's order"; Product Evolution 13).
9. During a transfer both teams hold production access for an overlap: the receiving members' access is asked for while the handing-over members' access stands, and Identity & access management grants and revokes it under Business Support's policy (Product Evolution 14 and 15; no scenario). The overlap ends when the receiving team has carried one full on-call rotation alone without calling the handing-over team, and at the latest 30 days after the hand-over is confirmed; then the removal of the handing-over members' access is asked for from Identity & access management (third open register, P-54, pt3-059, 10 December 2026; no scenario yet). Nothing here removes access itself.
10. An automatic adjustment of production inside approved limits (for example autoscaling within the limits the Delivery engineer approved) needs no further approval; a change outside those limits still needs it under precondition 1 (scenario "An automatic adjustment inside approved limits needs no further approval"; third open register, pt3-047 `production-change-approval-scope`, retired, 10 December 2026).

It promises nothing about when access asked for is granted, which team's Delivery engineer approves the receiving members' requests, whether provider accounts and arrangements pass with the product, or what happens while a provider is unavailable (open questions 1, 3 and 4).

## Error behaviour

Codes are proposed in the notes for the team's `contracts/errors.md`, except those marked existing. No scenario covers the `undecided` or `provider-unavailable` rows.

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| A change is to take effect, or an access request is to be passed on, and the Delivery engineer has not approved it (preconditions 1 and 2) | `pt.not-ready.production-change-not-approved` | Production runs as before; no access request is passed on (guarantees 1 and 3) | Take the draft to the Delivery engineer |
| The Delivery engineer declines a drafted change or an access request | `pt.declined.production-change-not-accepted` | The draft does not stand; production and access are unchanged | Change the draft and propose it again |
| *Proposed.* A drafted change or access request is looked for and none exists | `pt.not-found.production-change-not-found` | Nothing is changed | Have it drafted |
| The capability is asked to grant, review or revoke access itself | `pt.not-permitted.production-access-granted-in-identity-access-management` | No access is changed here (guarantee 3) | Pass an access request to Identity & access management (Business Support Team) |
| Emergency access to a critical production account is asked for here | `pt.not-permitted.break-glass-access-held-by-management-team` (existing) | No break-glass access is given (guarantee 5) | Take it to Workplace technology & support (Management Team) |
| *Proposed.* Access is asked for because of a transfer and the Management Team has not decided one (precondition 3) | `pt.not-ready.product-handover-not-decided` (existing) | No access request is passed on for the transfer | Wait for the Management Team's decision |
| *Proposed.* A cloud or technology provider the product runs on is unavailable | `pt.provider-unavailable.cloud-or-technology-provider-unavailable` | No approved change is recorded as in effect. Open: what the team does meanwhile (open question 4) | Try again; a failing product is handled as a product incident |
| *Proposed.* It must be said which access to production a role carries, or what counts as privileged | `bss.undecided.access-policy-not-defined` (existing, Business Support) | Open: the access policy is not written | Stop and raise the open question (open question 5) |
| *Proposed.* It must be said which team's Delivery engineer approves the receiving members' requests in a transfer, or whether provider accounts pass with the product (the overlap and when it ends are settled, guarantee 9) | `pt.undecided.production-access-and-accounts-on-product-transfer` (to narrow: third open register, P-54) | Open; nobody's access is removed by this capability | Stop and raise the open question (open questions 1 and 3) |
| A retired product is to be switched off and a customer environment closure is neither confirmed nor recorded as an exception, or data under a legal hold is not yet preserved (precondition 4) | `pt.not-ready.switch-off-before-closures-settled` | The product keeps running (guarantee 7) | Have each closure confirmed or recorded as an exception, and the held data preserved |
| A product is to be switched off and Product retirement execution has not ordered it (precondition 5) | `pt.not-ready.product-retirement-not-decided` (existing) | The product keeps running (guarantee 8) | Wait for the order from Product retirement execution |

## Rules enforced

- `bss:catalog/policy/access-follows-access-policy`: guarantee 3 (access is asked for here and granted in Identity & access management).
- `bss:catalog/policy/emergency-access-not-held-in-identity-access-management`: guarantee 5, with the Product Team domain map's decision that the Management Team holds break-glass access.
- Precondition 1 and guarantee 1 rest on pt3-047 (third open register); precondition 2 rests on the candidate mode in the graph; none on a catalog rule.

## Related capabilities

Edges within `pt:journey/product-transfer` only. The `parallel_with` edge to `pt:capability/on-call-and-operating-procedures` (both in stage 3) is reported in the [on-call and operating procedures contract](on-call-and-operating-procedures.md).

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| `pt:capability/product-handover` | precedes | `pt:capability/production-infrastructure-operation` | Stages 1 and 2 before stage 3. Precondition 3 is the Management Team's decision, which Product handover does not produce, so not `requires` |
| `pt:capability/production-infrastructure-operation` | precedes | `pt:capability/customer-contract-register` | Stage 3 before stage 4. Mere order |
| `pt:capability/production-infrastructure-operation` | precedes | `pt:capability/team-vendor-management` | Stage 3 before stage 4. Mere order; whether provider arrangements pass here or there is open (open question 3) |
| `pt:capability/production-infrastructure-operation` | precedes | `bss:capability/contract-ending-and-transfer-support` | Stage 3 before stage 4. Mere order |
| `pt:capability/production-infrastructure-operation` | requires | `pt:capability/customer-environment-closure` | In `pt:journey/product-retirement`: switch-off requires every customer environment closure confirmed or recorded as an exception (precondition 4; decisions-steward-survey, Product Development 12) |
| `pt:capability/production-infrastructure-operation` | requires | `bss:capability/legal-hold-handling` | In `pt:journey/product-retirement`: data under legal hold is preserved before switch-off (Product Development 12) |

Precondition 5 (Product Evolution 13) rests on Product retirement execution's order; whether the graph has a `triggers` edge from it is for the graph's steward.

Not reported: an edge to `bss:capability/access-provisioning` or `bss:capability/access-revocation`. Guarantee 3 hands an access request to Identity & access management, but neither capability is in this journey's stages (open question 6).

## Links

- Capability entry: [`../capabilities/production-infrastructure-operation.md`](../capabilities/production-infrastructure-operation.md)
- Specification: [`../specifications/production-infrastructure-operation.feature`](../specifications/production-infrastructure-operation.feature)
- Rules: [`access-follows-access-policy`](../../../business-support/knowledge-catalog/policies/access-follows-access-policy.md), [`emergency-access-not-held-in-identity-access-management`](../../../business-support/knowledge-catalog/policies/emergency-access-not-held-in-identity-access-management.md)
- Decisions (domain map "Decisions from review" row, ADR or DDR): Product Team domain map, "What is reserved to the Management Team in an emergency?".
- Cross-domain contracts it relies on: none written. The row "DevOps | access requests | Two-way" (Identity & access management) exposes Business Support's handling of access requests, so its contract is Business Support's to write; `bss:catalog/contract/access-provisioning`, open question 7, records that none exists. The external-party row "Cloud & technology providers | DevOps | hosting, services" has no contract either.

## Open questions

Questions 1 and 6 are for the steward; the rest are parked.

1. **Access during a transfer:** *partly settled* (Product Evolution 14 and 15): both teams hold access for an overlap, and Identity & access management grants and revokes it under Business Support's policy (guarantee 9). When the overlap ends is settled (third open register, P-54, pt3-059, 10 December 2026): after one full on-call rotation carried alone by the receiving team without calling the handing-over team, and at the latest 30 days after the hand-over is confirmed; then access is removed (guarantee 9). Still open: which team's Delivery engineer approves the receiving members' requests (open register 2, confirmation 16), so `pt.undecided.production-access-and-accounts-on-product-transfer` stays, narrowed again. Would add scenarios and change precondition 2 and guarantee 4.
2. **Which changes need the role's approval** when infrastructure "runs itself". Settled (third open register, pt3-047, 10 December 2026): an automatic adjustment inside approved limits needs no approval (guarantee 10); `pt.undecided.production-change-approval-scope` is retired.
3. **Whether provider accounts and arrangements pass with the product**, and by which capability (this one, Team vendor management or Product handover).
4. **What happens while a cloud or technology provider is unavailable**, beyond handling a failing product as an incident.
5. **The access policy is not written**, so which access to production a role carries is not recorded.
6. **Stage 3 names the Access administrator and no Business Support capability.** Adding Access provisioning and Access revocation to the stage would change the journey's stages and turn this contract's hand-over into `triggers` edges.
7. **Guarantee 6 has no scenario.**
