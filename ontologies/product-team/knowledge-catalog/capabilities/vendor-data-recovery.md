---
id: pt:catalog/capability/vendor-data-recovery
status: draft
steward: TBD
version: 0.1.0
graph_nodes: [pt:capability/vendor-data-recovery]
sources:
  - ontologies/product-team/domain-models/domain-map.md
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/product-team/domain-models/journey-map.md
  - ontologies/product-team/knowledge-graph/graph.yaml
  - pt:catalog/contract/team-vendor-management
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Product Development 6)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Product Development 11)
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Legal 11)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (pt-046)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (bss-037)
  - ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (pt2-051)
---

# Vendor data recovery

Recovering the product's data from a vendor the team is leaving, and moving it to where the team keeps it.

This is a candidate capability (`props.status: candidate`, `basis: proposal` in the graph). Nothing in this entry is agreed until its steward approves it.

## Where it sits

Subdomain **DevOps**, in the Product Team's **Product Development** domain (`pt:subdomain/devops`). Decided (open register, bss-037; confirmed 9 December 2026): it stays in DevOps. It does not sit in Business Support's Contract support, whose capability Contract ending and transfer support only helps.

The Legal 11 context-map row runs from **Contract ending and transfer support** (Business Support, Legal) to **DevOps** (Product Team). It carries what the vendor contract obliges on the return of data. Business Support's help ends nothing for the team (`pt:catalog/contract/team-vendor-management`, guarantee 8).

## Roles

All roles are candidates. None is agreed. The accountable role is the Delivery engineer (`pt:role/delivery-engineer`) (The Board, 9 December 2026: open register confirmations, point 3). *Proposal:* the Delivery engineer (`pt:role/delivery-engineer`) approves the result, as for Backup and restore operation; this is not decided.

## How it is done

Decided (open register, pt-046; confirmed 9 December 2026):

- **Mode:** AI-led and human-approved, with deterministic as the secondary mode.
- **Provider:** in-house.
- **Reason:** *Proposal* wording: "The export and transfer are scripted and AI maps the data; a role approves the result before the team leaves the vendor."

## Starts when

The team is leaving a vendor (`pt:journey/team-vendor-exit`, stage 4, "Return of data and closure of the contract") and has what the vendor's contract obliges on the return of data.

## Ends when

The data has been exported from the vendor, moved to where the team keeps it, and the result has been approved by the role; or the approval is declined and the team does not leave the vendor on that result.

## Exceptions

Settled by a recorded decision:

- **The vendor's contract sets what the vendor must return.** Contract ending and transfer support passes this to DevOps on the Legal 11 row; this capability does not read the contract itself.
- **The role approves before the team leaves the vendor.** Nothing is taken as recovered until the approval.
- **Customer environment migration is another capability.** [Customer environment and data migration](customer-environment-and-data-migration.md) sets up a new customer's environment and does nothing at a vendor exit (its open question 1, settled by Product Development 11 and pt2-051).
- **Disposal of the vendor's copies is not here.** Records disposal sits in Records management & retention and the holder's disposal capability.

Not settled; each is an open question:

- Whether the data recovered includes personal data and what law on its handling applies: the states involved are not listed (US) and Canada's rules are not recorded.
- The approver role (the accountable role was answered on 9 December 2026: the Delivery engineer).

## Rules it depends on

No catalog rule entry applies.

## Used by

| Journey | Stage |
| --- | --- |
| `pt:journey/team-vendor-exit` | 4, Return of data and closure of the contract, alongside `bss:capability/contract-ending-and-transfer-support`, in place of `pt:capability/customer-environment-and-data-migration` (open register 2, pt2-051; the `uses` edge is in the graph) |

It is the receiving end of the Legal 11 row at that stage.

## Specification

[`../specifications/vendor-data-recovery.feature`](../specifications/vendor-data-recovery.feature)

## Contract

[`../contracts/vendor-data-recovery.md`](../contracts/vendor-data-recovery.md) (draft)

## Open questions

1. **Stage 4 of `pt:journey/team-vendor-exit`.** *Decided 10 December 2026 (open register 2, pt2-051):* the stage uses this capability, alongside `bss:capability/contract-ending-and-transfer-support`, which passes it what the vendor contract obliges on data return, in place of `pt:capability/customer-environment-and-data-migration` (which sets up a new customer's environment).
2. **Accountable role** (open register, pt-047): answered on 9 December 2026, the Delivery engineer.
3. **Personal data in the recovered data.** The flags are not reviewed by Data Management & Security.
4. **Realization** is for Component sourcing to propose.
