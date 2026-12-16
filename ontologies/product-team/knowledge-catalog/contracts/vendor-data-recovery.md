---
id: pt:catalog/contract/vendor-data-recovery
status: accepted
steward: pt:role/delivery-engineer
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: pt:capability/vendor-data-recovery
graph_nodes: [pt:capability/vendor-data-recovery]
sources:
  - pt:catalog/capability/vendor-data-recovery
  - pt:catalog/specification/vendor-data-recovery
  - pt:catalog/contract/team-vendor-management
  - ontologies/product-team/domain-models/domain-map.md
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/product-team/knowledge-graph/graph.yaml
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Legal 11)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (pt-046)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (bss-037)
  - ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (pt2-051)
  - ontologies/management/domain-models/reviews/open-register-2/register-product-team.md (pt2-043)
  - ontologies/management/domain-models/reviews/open-register-2/confirm-apply/BOARD-ANSWERS.md (C-26)
  - ontologies/management/domain-models/reviews/open-register-2/confirm-apply/ROUND-2-OUTCOME.md (Q-063)
---

# Vendor data recovery: capability contract

Promises the Product Team that the product's data held by a vendor it is leaving is exported and transferred to where the team keeps it against what the vendor's contract obliges, and that the team leaves the vendor only on a result a role has approved. It sits in **DevOps** (`pt:subdomain/devops`). Roles are accepted (approval round 4a) and the approver is the Delivery engineer (open register, confirmations, 3 (roles)); the grouping of inputs and outputs is *Proposed*.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| What the vendor contract obliges on data return | The vendor's duty to return data, and any period | Contract ending and transfer support, Business Support Team (Legal; row Legal 11 to DevOps) | no | always |
| The decision to leave the vendor | That the team is leaving a vendor: the approved vendor exit plan, agreed by the team's consensus (R-37) | Purchasing & outside services (Team vendor exit planning; `pt:journey/team-vendor-exit`), on the row "Purchasing & outside services \| DevOps" (pt3-032), carried by [`purchasing-outside-services-to-devops-vendor-exit-plan`](purchasing-outside-services-to-devops-vendor-exit-plan.md) as the event `pt:event/team-vendor-exit-planning/vendor-exit-plan-approved` (fourth open register, pt4-027) | no by kind; yes where the vendor or its contact is a person | always |
| The product's data held by the vendor | The data to recover | The vendor | *Proposed:* open: may include personal data | always |
| The approval | That the role approves or declines the drafted result | Delivery engineer (`pt:role/delivery-engineer`) | no | before the team leaves the vendor |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| A drafted recovery result | What was exported and transferred, and where it is kept | The approving role | no (kinds of data only) |
| A recovery, approved or declined | Whether the data is taken as recovered | DevOps; Purchasing & outside services for the exit | no |

## Preconditions

1. What the vendor's contract obliges on the return of data has been passed to DevOps (scenarios "Recovery rests on what the vendor's contract obliges on the return of data" and "Recovery without the contract's terms on data return is not drafted"; Legal 11).
2. The team is leaving the vendor (same scenarios).
3. The role has approved the result before the team leaves the vendor (scenario "The team leaves the vendor only on an approved result"; open register, pt-046).

## Guarantees

1. A recovery is drafted only against what the vendor's contract obliges; none on an assumed obligation (scenarios in precondition 1).
2. The export and transfer run as scripted and the result is drafted for approval (scenario "The export and transfer run as scripted and the data is mapped"; mode decided in the open register, pt-046).
3. The team does not leave the vendor on a result the role has not approved; a declined result does not stand (scenarios "The team leaves the vendor only on an approved result", "A declined result does not stand").
4. Business Support's help ends nothing for the team: the recovery is done in DevOps (scenario "Business Support's help ends nothing for the team"; open register, bss-037).

It promises nothing about how quickly the vendor returns data or what happens to the vendor's copies.

## Error behaviour

All codes are new and are listed in the notes of the open-register apply (`apply/pt-product-development.md`).

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| A recovery is drafted and the vendor's data-return terms have not been passed (precondition 1) | `pt.not-ready.vendor-data-return-terms-not-received` | No recovery is drafted | Asks Contract ending and transfer support for the terms |
| The result is to be taken as recovered and the role has not approved it (precondition 3) | `pt.not-ready.vendor-data-recovery-not-approved` | The data is not taken as recovered | Takes the drafted result to the role |
| The role declines the drafted result | `pt.declined.vendor-data-recovery-not-accepted` | The result does not stand | Changes the recovery and drafts it again |
| *Proposed.* A recovery or its result is looked for and none exists | `pt.not-found.vendor-data-recovery-not-found` | Nothing is changed | Has the recovery drafted |

## Rules enforced

None in the catalog.

## Related capabilities

Stage 4 of `pt:journey/team-vendor-exit` uses this capability, alongside `bss:capability/contract-ending-and-transfer-support` and in place of `pt:capability/customer-environment-and-data-migration` (open register 2, pt2-051; the `uses` edge is in the graph since 10 December 2026). Typed edges confirmed in the second confirmation cycle (10 December 2026):

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| `pt:capability/vendor-data-recovery` | requires | `pt:capability/team-vendor-exit-planning` | A recovery starts only once the team is leaving the vendor (precondition 2; Q-065; The Board, C-26 item 4) |
| `pt:capability/outside-service-contracting` | precedes | `pt:capability/vendor-data-recovery` | Stage 3 (contracting of the replacement) before stage 4. Mere order: the recovery does not need the replacement's contract (Q-063, option A) |
| `pt:capability/vendor-data-recovery` | requires | `bss:capability/contract-ending-and-transfer-support` | Precondition 1 holds only because the contract's data-return terms were passed on (Legal 11; guarantee 7 of `bss:catalog/contract/contract-ending-and-transfer-support`), after the team asked for support. It approves nothing about the recovery. Replaces the old `customer-environment-and-data-migration` `parallel_with` edge (Q-064; The Board, C-26 item 3; `bss-legal` agreed on 10 December 2026) |

The `requires` edge to `bss:capability/contract-ending-and-transfer-support` was held until `bss-legal` agreed; it agreed on 10 December 2026 and the edge is drawn (condition: only the data-return terms, passed on after the team asked for support).

## Links

- Capability entry: [`../capabilities/vendor-data-recovery.md`](../capabilities/vendor-data-recovery.md)
- Specification: [`../specifications/vendor-data-recovery.feature`](../specifications/vendor-data-recovery.feature)
- Related contract: [`team-vendor-management.md`](team-vendor-management.md) (guarantee 8)

## Open questions

1. **Stage 4 of `pt:journey/team-vendor-exit`.** *Decided 10 December 2026 (open register 2, pt2-051):* the stage uses this capability, in place of `pt:capability/customer-environment-and-data-migration`; the graph edge is drawn.
2. **Accountable role and approver role** (open register, pt-047): answered on 9 December 2026 (CONFIRMATIONS, "3 (roles)"): the Delivery engineer (`pt:role/delivery-engineer`), accepted in approval round 4a.
3. **Personal data** in the recovered data: flags not reviewed by Data Management & Security.
