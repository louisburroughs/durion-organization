---
id: pt:catalog/capability/sales-readiness-confirmation
status: accepted
steward: pt:role/account-executive
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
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
  - ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (pt2-030)
  - ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (pt2-003)
---

# Sales readiness confirmation

Confirms, explicitly and for the launch of a release, that sales is ready to sell it. The billing setup is a condition: for a launch that sells, the hand-over of the agreed prices and plans must have been accepted by Revenue collection & billing operations before sales readiness is confirmed (open register pt-109, 9 December 2026). **Candidate capability** (`props.status: candidate`), new with that decision.

## Where it sits

Sales & customer contracts subdomain (`pt:subdomain/sales-customer-contracts`), Go-to-Market domain, Product Team. (A subdomain says where the responsibility lives; it does not act.) It is the "sales" side of the explicit readiness each area confirms for its own part of a launch (Go-to-Market 10). Support and education readiness are confirmed in Customer Experience, through `pt:journey/release-education-readiness`.

## Roles

Accountable role confirmed by The Board on 9 December 2026 (point 18).

- Accountable: Account executive (`pt:role/account-executive`). This is now the role's only part in a launch: its older `relates_to` edge to Product launch coordination ("Sales readiness for the release") is removed (open register 2 pt2-003).

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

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
- The acceptance of the hand-over (configured, or returned with reasons) comes back from Revenue collection & billing operations to `pt:capability/billing-service-configuration` on the row Pricing & subscriptions to Revenue collection & billing operations, widened to two-way, and this capability reads it there, inside Go-to-Market. The acceptance is that the prices and plans are configured, not a re-check of the price (open register 2 pt2-030, part 1; Go-to-Market 5).

- What "ready" means for sales (third open register P-51, pt3-056; policy content set by The Board, 10 December 2026, draft): a minimum list of four items: the billing hand-over accepted; standard terms available; the sales roles briefed; and, for new markets abroad, the trade-screening route in place. The team may add items for a launch.

**Proposal** (open register 2 pt2-030, part 3; not a decision): a launch "sells" when its release puts a new or changed plan or price on sale, marked when Product launch coordination takes the launch in; any other launch has no billing condition.

Not settled; each is an open question:

- Where the minimum list is written as a catalog rule (a policy entry); for the steward.

## Rules it depends on

- [Consensus, never voting](../invariants/consensus-not-voting.md): the go or no-go is the team's by consensus; this capability only confirms one area's readiness.

## Used by

- `pt:journey/product-launch`, stage 4, "Readiness check across sales, support and education" (via Product launch coordination, which `requires` it).

## Specification

[`../specifications/sales-readiness-confirmation.feature`](../specifications/sales-readiness-confirmation.feature)

## Contract

[`../contracts/sales-readiness-confirmation.md`](../contracts/sales-readiness-confirmation.md) (draft)

## Open questions

1. Settled (third open register P-51, pt3-056, The Board, 10 December 2026, draft): the minimum list for sales readiness (Exceptions). Earlier parked as pt2-021 (P) (open register 2 pt2-030, part 2).
2. (Answered: the Account executive is accountable, confirmed by The Board on 9 December 2026, point 18.)
3. How a launch that does not sell (for example a release with no new plan or price) is recognised, so that the billing condition does not apply to it: a **Proposal** stands (see Exceptions; open register 2 pt2-030, part 3), not yet a decision.
4. Settled (open register 2 pt2-030, part 1): how the acceptance of the hand-over comes back (see Exceptions).
