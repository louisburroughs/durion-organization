---
id: pt:catalog/capability/sales-readiness-confirmation
status: draft
steward: TBD
version: 0.1.0
graph_nodes: [pt:capability/sales-readiness-confirmation]
sources:
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (pt-109)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Go-to-Market 10)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Go-to-Market 5)
  - ontologies/management/domain-models/reviews/open-register/round-2/pt-go-to-market.md (pt-109)
  - pt:catalog/capability/product-launch-coordination
  - pt:catalog/contract/product-launch-coordination
  - pt:catalog/contract/billing-service-configuration
  - ontologies/management/domain-models/reviews/open-register/CONFIRMATIONS.md (point 18)
---

# Sales readiness confirmation

Confirms, explicitly and for the launch of a release, that sales is ready to sell it. The billing setup is a condition: for a launch that sells, the hand-over of the agreed prices and plans must have been accepted by Revenue collection & billing operations before sales readiness is confirmed (open register pt-109, 9 December 2026). **Candidate capability** (`props.status: candidate`), new with that decision. Nothing in this entry is agreed until its steward approves it.

## Where it sits

Sales & customer contracts subdomain (`pt:subdomain/sales-customer-contracts`), Go-to-Market domain, Product Team. (A subdomain says where the responsibility lives; it does not act.) It is the "sales" side of the explicit readiness each area confirms for its own part of a launch (Go-to-Market 10). Support and education readiness are confirmed in Customer Experience, through `pt:journey/release-education-readiness`.

## Roles

Accountable role confirmed by The Board on 9 December 2026 (point 18).

- Accountable: Account executive (`pt:role/account-executive`), which the graph already names for "Sales readiness for the release" on Product launch coordination.

## How it is done

Mode: AI-assisted. Provider: in-house. Confirmed by The Board on 9 December 2026 (point 18); realization left to Component sourcing. Mode reason: "Sales readiness is a person's explicit confirmation that the team can sell the release; AI tracks the checklist of conditions (agreed plans and prices, accepted billing hand-over, approved material) and drafts nothing that stands as the confirmation." Component sourcing has not yet reviewed a realization.

## Starts when

Product launch coordination asks for readiness for a launch (`pt:journey/product-launch`, stage 4), and the plans and prices for the release have been agreed.

## Ends when

The Account executive has recorded that sales is ready, or has recorded that it is not ready; the result goes to Product launch coordination, which records readiness only when every area has confirmed its own.

## Exceptions

Settled by decision (open register pt-109; Go-to-Market 10):

- Sales readiness is confirmed by this capability and by nobody else: Marketing never confirms another area's readiness.
- For a launch that sells, sales readiness is not confirmed until Revenue collection & billing operations has accepted the hand-over of the agreed prices and plans (Go-to-Market 5; `pt:capability/billing-service-configuration`).
- If sales is not ready, the team decides by consensus to wait or to go without it, as for any area (Go-to-Market 10).

Not settled; each is an open question:

- What else sales needs to be ready (contract forms, channels, sales material) beyond the accepted billing hand-over.
- Which role confirms (a role question; parked).

## Rules it depends on

- [Consensus, never voting](../invariants/consensus-not-voting.md): the go or no-go is the team's by consensus; this capability only confirms one area's readiness.

## Used by

- `pt:journey/product-launch`, stage 4, "Readiness check across sales, support and education" (via Product launch coordination, which `requires` it).

## Specification

[`../specifications/sales-readiness-confirmation.feature`](../specifications/sales-readiness-confirmation.feature)

## Contract

[`../contracts/sales-readiness-confirmation.md`](../contracts/sales-readiness-confirmation.md) (draft)

## Open questions

1. What conditions beyond the accepted billing hand-over make sales ready.
2. (Answered: the Account executive is accountable, confirmed by The Board on 9 December 2026, point 18.)
3. How a launch that does not sell (for example a release with no new plan or price) is recognised, so that the billing condition does not apply to it.
