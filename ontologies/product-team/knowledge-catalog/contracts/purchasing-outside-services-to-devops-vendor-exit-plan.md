---
id: pt:catalog/contract/purchasing-outside-services-to-devops-vendor-exit-plan
status: accepted
steward: pt:role/team-purchasing-coordinator
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: cross-domain
context_map_link:
  from: pt:subdomain/purchasing-outside-services
  to: pt:subdomain/devops
  carries: The decision to leave the vendor (the approved vendor exit plan)
  maps: [ontologies/product-team/domain-models/context-map.md]
graph_nodes: [pt:subdomain/purchasing-outside-services, pt:subdomain/devops]
sources: [ontologies/product-team/domain-models/context-map.md, ontologies/product-team/domain-models/domain-map.md, pt:catalog/capability/team-vendor-exit-planning, pt:catalog/contract/team-vendor-exit-planning, pt:catalog/contract/vendor-data-recovery, pt:catalog/invariant/consensus-not-voting, ontologies/management/domain-models/reviews/open-register-3/FINAL-SET.md (pt3-032, R-37), ontologies/management/domain-models/reviews/open-register-4/register-product-team.md (pt4-027)]
---

# Purchasing & outside services to DevOps, the approved vendor exit plan: cross-domain contract

Promises DevOps that when a Product Team has decided by consensus to leave one of its own vendors, the approved vendor exit plan reaches it, so that it can recover the product's data and move what runs on the vendor. Promises the team that DevOps acts on an approved plan only, and that the plan reaching DevOps ends no contract, gives no notice and pays nobody. Both ends are in the Product Team, in different domains (Finance and Product Development), so only this agreed message crosses. Written for the fourth open register's work row pt4-027 (11 December 2026); draft.

## Context-map link realized

- Product Team context map, subdomain links between domains: "Purchasing & outside services | DevOps | The decision to leave the vendor (the approved vendor exit plan)" (open register 3, pt3-032, 10 December 2026; `ontologies/product-team/domain-models/context-map.md`). One-way. The row is in one team's map only, since both ends are in the Product Team.

## Owner

Purchasing & outside services (Product Team, Finance) owns the meaning of what is exposed: the team's decision to leave the vendor and the approved plan. DevOps (Product Team, Product Development) receives it and decides how the technical steps are done. (A subdomain says where the responsibility lives; the accountable role is a separate question.)

## Exposed

| What | Kind of fact | Personal data | When it is available |
| --- | --- | --- | --- |
| The approved vendor exit plan | That the Product Team has agreed by consensus to leave a named team vendor (R-37), with the plan: which vendor services the product depends on, the second source or replacement, and the return of the product's data | *Proposed:* no by kind; yes where the vendor, its signatory or its contact is a person. Held in Purchasing & outside services, and in DevOps once received | Once `pt:operation/team-vendor-exit-planning/approve-vendor-exit-plan` has recorded the team's consensus (`pt:catalog/contract/team-vendor-exit-planning`, precondition 3), as the event `pt:event/team-vendor-exit-planning/vendor-exit-plan-approved` |

## Required

| What | Kind of fact | Personal data | When it is needed |
| --- | --- | --- | --- |
| *Proposed.* Nothing back | The link is one-way. What DevOps does with the plan, and whether it reports the recovery's result to Purchasing & outside services, has no row | no | Open (question 2) |

## Permitted interactions

This is an **agreed message**: the team's decision travels to the domain that carries out the technical side of the exit. It is not an approval gate: DevOps does not approve or refuse the decision to leave the vendor.

| Who (subdomain or role) | May | May not |
| --- | --- | --- |
| Purchasing & outside services (Product Team, Finance) | Send the plan once the team has agreed it by consensus | Send a drafted plan the team has not agreed; send it on the Team purchasing coordinator's say alone, a vote or a tie-breaker (`pt:catalog/invariant/consensus-not-voting`); treat sending it as notice to the vendor or as the end of the contract |
| DevOps (Product Team, Product Development) | Act on the approved plan: recover the product's data and *Proposed:* move what runs on the vendor, as its own capabilities set out | Reopen the team's decision to leave the vendor; *Proposed:* give notice to the vendor, end its contract or pay it |

## Shared meaning

| Term | Glossary | Note |
| --- | --- | --- |
| Vendor exit plan | Product Team | Stands only once the team has agreed it by consensus (R-37); ends no contract and pays nobody |
| Team vendor | Product Team | A vendor every product depends on is never a team vendor; its exit sits with Procurement (Management Team) |
| Second source | Product Team | As in the plan |

## Error behaviour

| When | Code | What the other side does next |
| --- | --- | --- |
| The plan is asked for and the team has not approved it | `pt.not-ready.vendor-exit-plan-not-approved` | Nothing is sent; DevOps waits for the approved plan |
| *Proposed.* The plan is looked for and none exists for the vendor | `pt.not-found.vendor-exit-plan-not-found` | DevOps asks Purchasing & outside services whether an exit was decided |
| The plan is taken as notice, a termination or a payment | `pt.not-permitted.exit-plan-ends-no-contract-and-pays-nothing` | Nothing ends and nothing is paid; the exit's other steps are taken where they sit |

## Links

- Capability contracts on each side: [`team-vendor-exit-planning.md`](team-vendor-exit-planning.md) (sending); DevOps side: [`vendor-data-recovery.md`](vendor-data-recovery.md) (input "The decision to leave the vendor"), which requires this capability (C-26, item 4) and holds the return of data (pt2-051).
- Rules: [`consensus-not-voting`](../invariants/consensus-not-voting.md).
- Decisions: open register 3, pt3-032 (the row) and R-37 (the plan is the team's by consensus); open register 4, pt4-027 (this contract and its event).

## Open questions

1. *Settled:* Vendor data recovery consumes the event (its contract, Inputs; C-26 item 4). Which operation consumes it is still open.
2. Whether DevOps reports anything back to Purchasing & outside services (for example that the data is recovered) has no row.
3. Who gives notice to the vendor and ends its contract is still open (`pt:catalog/contract/team-vendor-exit-planning`, open question 3).
4. Personal-data flags where the vendor or its contact is a person have not been reviewed by Data Management & Security.
