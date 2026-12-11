---
id: pt:catalog/contract/customer-environment-closure
status: draft
steward: TBD
version: 0.1.0
supersedes:
contract_kind: capability
capability: pt:capability/customer-environment-closure
graph_nodes: [pt:capability/customer-environment-closure]
sources:
  - pt:catalog/capability/customer-environment-closure
  - pt:catalog/specification/customer-environment-closure
  - pt:catalog/policy/team-carries-out-customer-off-boarding
  - pt:catalog/contract/customer-off-boarding
  - pt:catalog/contract/product-retirement-execution
  - pt:catalog/contract/production-infrastructure-operation
  - bss:catalog/policy/retention-schedule-and-legal-holds-reach-everything
  - bss:catalog/policy/access-follows-access-policy
  - bss:catalog/contract/subscription-end-data-handling
  - bss:catalog/contract/contract-ending-and-transfer-support
  - mgmt:catalog/policy/product-succession-and-retirement-reserved-to-the-management-team
  - ontologies/product-team/domain-models/domain-map.md
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/product-team/domain-models/journey-map.md
  - ontologies/product-team/knowledge-graph/graph.yaml
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Product Development 12)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Customer Experience 9)
  - pt:catalog/contract/backup-and-restore-operation
  - ontologies/product-team/domain-models/decisions-steward-survey.md (P-53; pt4-059)
---

# Customer environment closure: capability contract

Promises Customer success & accounts that, on its call, a departing customer's environment and access are closed and its data returned, kept or deleted as the data rules say, that nothing irreversible happens until the accountable role has approved the closure, and that the closure is confirmed back. It promises Records management & retention that data a legal hold or the retention schedule keeps is not deleted. Written for `pt:journey/product-retirement`, stage 4 ("Off-boarding of each customer"); `pt:journey/customer-environment-closure` was read for inputs and steps. The capability sits in **DevOps** (`pt:subdomain/devops`). It states no law. It is a draft of a candidate capability; all roles named are candidates, and the grouping of inputs and outputs and the names "closure call" and "prepared closure" are *Proposed*.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The closure call | That a customer's environment and access are to be closed and its data returned or deleted | Customer success & accounts; Customer success partner (`pt:catalog/contract/customer-off-boarding`, output "The call to close the environment"). Open: no context-map row; in a retirement, whether it comes from there or from the Retirement coordinator (open question 2) | Open: yes where the customer is a person or a contact person is named; held in Customer success & accounts | always |
| The data rules | What is returned, kept or deleted, and whether a legal hold covers any of it | Records management & retention, Business Support Team (graph: "source of the data rules for off-boarding"). The context-map row carries them to Customer success & accounts, not to DevOps (open question 1) | no | before any data is returned or deleted |
| What the customer agreed on data return | What it wants returned and how | Customer success & accounts (`pt:journey/customer-off-boarding`, stage 3). Open: no context-map row | yes: the customer's contact; held in Customer success & accounts | before data is returned |
| The tools that automate off-boarding | The tools the team runs on its own product | Automation & agent tooling, Technical Team (graph edge; the context-map row ends in Customer success & accounts) | no | Open (open question 8) |
| The approval | That the accountable role approves or declines the prepared closure | Delivery engineer | no | always, before anything is closed, returned or deleted |
| The Management Team's decision on a retirement | That the product is to be retired | Through Product retirement execution (`pt:catalog/contract/product-retirement-execution`). No context-map row carries it to DevOps | no | when the closure is part of a retirement |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The prepared closure | What will be returned, kept and deleted for this customer, and what will be closed | Delivery engineer, for approval | Open, as the closure call |
| The returned data | The customer's data, as the data rules and the customer's agreement say | External party: customers. Open: whether directly or through Customer success & accounts | Open: yes where the customer's data holds personal data, which is not recorded |
| The closed environment | That the customer's environment and access in the product are closed | DevOps | no |
| A request to remove access | That access to the customer's environment is to be revoked | Identity & access management, Business Support Team (context map, "access requests"; `pt:journey/customer-environment-closure`, stage 4), for Durion people's access only; the customer's own user accounts are closed here (third open register, pt3-047; open question 5) | yes: whose access; held in Identity & access management |
| Confirmation of the closure | That the environment is closed and the data returned, kept or deleted, and which | Customer success & accounts (`pt:catalog/contract/customer-off-boarding`, input "That a step has been done where it sits"); in a retirement, the Retirement coordinator. Open: no context-map row | Open, as the closure call |
| The closure's disposal confirmation | That deletion from production is done, and the date the backups holding the customer's data expire (guarantee 7; pt4-059 option A) | Product retirement execution (Product Evolution), in a retirement (`pt:catalog/contract/product-retirement-execution`, input of the same name); kept in DevOps otherwise | no |

## Preconditions

1. Customer success has called for the customer's environment to be closed (scenarios "A departing customer's environment is closed and its data handled as the data rules say" and "No environment is closed without a call from Customer success"; made true by `pt:capability/customer-off-boarding`, guarantees 2 and 4). In a retirement too: Product retirement execution opens one off-boarding case per customer in Customer success & accounts, and each closure is called for from that customer's case (Customer Experience 9).
2. To return or delete customer data: the data rules are available, and no legal hold or retention rule keeps the data that is to be deleted (scenarios "A departing customer's environment is closed and its data handled as the data rules say" and "Customer data under a legal hold or kept by the retention schedule is not deleted"; made true by `bss:capability/subscription-end-data-handling`).
3. Before anything is closed, returned or deleted: the Delivery engineer has approved the prepared closure (scenario "Nothing is closed, returned or deleted until the Delivery engineer has approved the closure"; rests on the candidate mode and its reason).
4. For closures called for because of a retirement: the Management Team has decided to retire the product (scenario "In a retirement each customer's environment is closed and the product is not switched off here"; `mgmt:capability/product-succession-and-retirement`).

## Guarantees

1. On an approved closure, the customer's data is returned, kept or deleted as the data rules say, its environment and access are closed, and the closure is confirmed to Customer success ("A departing customer's environment is closed and its data handled as the data rules say").
2. Nothing is closed, returned or deleted before the Delivery engineer has approved the closure; a prepared closure changes nothing and a declined one does not stand ("Nothing is closed, returned or deleted until the Delivery engineer has approved the closure").
3. Data a legal hold or the retention schedule keeps is kept, and the closure is not confirmed as having deleted it ("Customer data under a legal hold or kept by the retention schedule is not deleted").
4. No closure is prepared without a closure call; it ends no subscription, stops no billing and deals with the customer on nothing but the return of its data ("No environment is closed without a call from Customer success"; off-boarding rule, statement 2).
5. In a retirement each customer's closure is called for, approved by the Delivery engineer, carried out and confirmed per customer in the same way (Customer Experience 9), and the product itself is not switched off here; it decides no retirement ("In a retirement each customer's environment is closed and the product is not switched off here"). Each closure's confirmation, or its record as an exception, is what the product's switch-off waits for (Product Development 12; `pt:catalog/contract/production-infrastructure-operation`, precondition 4).
6. The customer's own user accounts in the product are closed here, in DevOps, as part of the approved closure; Identity & access management is asked only to remove Durion people's access, since it covers Durion's people only (scenario "The customer's own user accounts are closed here and Identity & access management removes only Durion people's access"; third open register, pt3-047 `customer-access-closure-scope`, retired, 10 December 2026, with `bss-data-management-security`'s consent; *draft*).
7. Deletion follows P-53's disposal method as Backup and restore operation states it (`pt:catalog/contract/backup-and-restore-operation`, guarantee 8); this contract cites it and does not restate it. For each closed customer the closure keeps its own confirmation, that deletion from production is done and the date the backups holding the customer's data expire, and that confirmation is the record of disposal Product retirement execution cites in a retirement (scenario "A closure confirms deletion from production and the backup expiry date"; fourth open register, pt4-059 option A, 11 December 2026; P-53 is draft policy, partly supported by `pt:rag/research-note-retention-and-disposal-of-product-and-customer-records`, finding 2, and needs evidence on backups expiring normally and on the disposal record as proof).

It promises nothing about what is returned, in what form or by when (open question 4).

## Error behaviour

`pt.not-ready.off-boarding-data-rules-not-available`, `pt.declined.customer-data-under-legal-hold`, `pt.not-ready.product-retirement-not-decided`, `pt.undecided.off-boarding-handover-not-agreed`, `pt.undecided.customer-data-return-terms` and `pt.provider-unavailable.cloud-or-technology-provider-unavailable` exist; the other codes are new with this contract and are proposed in the notes. No scenario covers the `undecided`, `withdrawn` or `provider-unavailable` rows.

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| A closure is asked for and Customer success has not called for it (precondition 1) | `pt.not-ready.no-closure-call` | No closure is prepared (guarantee 4) | Has the off-boarding case approved and the closure called for in Customer success & accounts |
| Customer data is to be returned or deleted and the data rules are not available (precondition 2) | `pt.not-ready.off-boarding-data-rules-not-available` | No data is returned or deleted | Asks Records management & retention (Business Support Team) for the data rules |
| Customer data is to be deleted and a legal hold or a retention rule keeps it | `pt.declined.customer-data-under-legal-hold` | The data is kept (guarantee 3) | Waits for Records management & retention to lift the hold or for the retention period to pass |
| Something is to be closed, returned or deleted and the Delivery engineer has not approved the closure (precondition 3) | `pt.not-ready.environment-closure-not-approved` | Nothing is closed, returned or deleted (guarantee 2) | Takes the prepared closure to the Delivery engineer |
| The Delivery engineer declines the prepared closure | `pt.declined.environment-closure-not-accepted` | The closure does not stand; nothing changes for the customer | Has the closure prepared again |
| Closures are called for because of a retirement and the Management Team has not decided one (precondition 4) | `pt.not-ready.product-retirement-not-decided` | No environment is closed on that ground | Waits for the Management Team's decision |
| A closure is looked for and none exists for the customer | `pt.not-found.environment-closure-not-found` | Nothing is changed | Checks whether a closure was called for |
| The capability is asked to end the subscription, stop billing, lead the off-boarding, decide a retirement or switch off the product | `pt.not-permitted.closure-step-done-where-it-sits` | None of it is done here (guarantees 4 and 5) | Takes it to where it sits: Pricing & subscriptions, Revenue collection & billing operations (Management Team), Customer success & accounts, Product portfolio management (Management Team), or Production infrastructure operation |
| The cloud or technology provider the environment runs on is unavailable | `pt.provider-unavailable.cloud-or-technology-provider-unavailable` | No closure is recorded as complete or confirmed | Tries again |
| The customer withdraws its cancellation after a closure is called for | `pt.withdrawn.closure-call-withdrawn` | Nothing further is closed, returned or deleted. Open: what happens to a step already done (open question 7) | Open |
| A call, the data rules or a confirmation is to cross to or from DevOps and no agreed message carries it | `pt.undecided.off-boarding-handover-not-agreed` | Nothing passes on an unrecorded link | Stops and raises the open question (open question 1) |
| It must be said what is returned, in what form or by when, or what evidence of deletion is kept | `pt.undecided.customer-data-return-terms` | Nothing is returned or deleted on an assumed term | Stops and raises the open question (open question 4) |

## Rules enforced

- `pt:catalog/policy/team-carries-out-customer-off-boarding`: precondition 1 and guarantees 1 and 4 (DevOps closes the environment; Customer success & accounts carries out the off-boarding; Pricing & subscriptions ends the subscription).
- `bss:catalog/policy/retention-schedule-and-legal-holds-reach-everything`: precondition 2 and guarantee 3.
- `mgmt:catalog/policy/product-succession-and-retirement-reserved-to-the-management-team`: precondition 4 and guarantee 5.
- `bss:catalog/policy/access-follows-access-policy`: the output "A request to remove access".
- Precondition 3 and guarantee 2 rest on the candidate mode in the graph, not on a catalog rule.
- Guarantee 7 cites P-53 (Product Team `decisions-steward-survey.md`, draft policy) through `pt:catalog/contract/backup-and-restore-operation`, guarantee 8 (pt4-059 option A).

## Related capabilities

Edges within `pt:journey/product-retirement` only. Report only; proposed, not in a graph.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| `pt:capability/customer-environment-closure` | requires | `pt:capability/customer-off-boarding` | Precondition 1 holds only because off-boarding, with its approved case, called for the closure (both stage 4). In a retirement too, from the off-boarding case opened per customer (Customer Experience 9) |
| `pt:capability/customer-environment-closure` | requires | `bss:capability/subscription-end-data-handling` | Precondition 2 holds only because that capability supplied the data rules (stage 4) |
| `bss:capability/contract-ending-and-transfer-support` | precedes | `pt:capability/customer-environment-closure` | Stage 3 before stage 4. Mere order |
| `pt:capability/customer-environment-closure` | precedes | `pt:capability/production-infrastructure-operation` | Stage 4 before stage 7: customers' environments are closed before the product is switched off. No longer mere order: the switch-off requires every closure confirmed or recorded as an exception (Product Development 12); proposed to become `requires` from Production infrastructure operation, not yet in the graph |

Not reported: an edge with `bss:capability/records-disposal` (stage 6). It is on stage 5 of `pt:journey/customer-environment-closure` beside this capability as the source of the rule, not of the deletion (pt4-059, `bss-data-management-security`'s condition). Nor an edge with `pt:capability/backup-and-restore-operation` on that stage: guarantee 7 cites its guarantee 8 and no source names an edge type. Nor a `requires` on `mgmt:capability/product-succession-and-retirement` (precondition 4): that capability's decision reaches this one only through Product retirement execution.

## Links

- Capability entry: [`../capabilities/customer-environment-closure.md`](../capabilities/customer-environment-closure.md)
- Specification: [`../specifications/customer-environment-closure.feature`](../specifications/customer-environment-closure.feature)
- Rules: [`../policies/team-carries-out-customer-off-boarding.md`](../policies/team-carries-out-customer-off-boarding.md), [`retention-schedule-and-legal-holds-reach-everything`](../../../business-support/knowledge-catalog/policies/retention-schedule-and-legal-holds-reach-everything.md), [`product-succession-and-retirement-reserved-to-the-management-team`](../../../management/knowledge-catalog/policies/product-succession-and-retirement-reserved-to-the-management-team.md), [`access-follows-access-policy`](../../../business-support/knowledge-catalog/policies/access-follows-access-policy.md)
- Decisions (domain map "Decisions from review" row, ADR or DDR): Product Team domain map, "Who owns the end of a customer subscription (off-boarding)?", "Which subdomains hold customer off-boarding in each team?", "How far do legal holds and the retention schedule reach?" and "Who carries out a product retirement?"
- Cross-domain contracts it relies on: none written, and none can be: no context-map row ends in DevOps for off-boarding. Inside the team, the other side is [`customer-off-boarding`](customer-off-boarding.md).

## Open questions

Question 2 is settled; the rest are parked.

1. **No context-map row reaches DevOps for off-boarding:** the closure call, the confirmation, the data rules and the tools.
2. **Who calls for closure in a retirement, and whether the Delivery engineer approves each closure or the set.** Settled (Customer Experience 9): one off-boarding case per customer in Customer success & accounts calls for each closure, and each is approved per customer.
3. **How deletion reaches backups.** Settled (fourth open register, pt4-059 option A, 11 December 2026): P-53's method is stated once in Backup and restore operation (its guarantee 8); this capability cites it and keeps its own confirmation (guarantee 7); Records disposal is where the rule comes from. `pt.undecided.deletion-from-backups` is no longer cited here.
4. **What is returned, in what form and by when.** No law is stated. The evidence of deletion is now P-53's disposal record (guarantee 7).
5. **Customer user accounts.** Settled (third open register, pt3-047, 10 December 2026): closed here, in DevOps; Identity & access management covers Durion's people only (guarantee 6). `pt.undecided.customer-access-closure-scope` is retired.
6. **One approval or one for each irreversible step.**
7. **A withdrawn cancellation after a closure has begun; a customer that does not take its data.**
8. **Whether the off-boarding tools are a condition of a closure.**
