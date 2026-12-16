---
id: pt:catalog/contract/sales-readiness-confirmation
status: accepted
steward: pt:role/account-executive
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: pt:capability/sales-readiness-confirmation
graph_nodes: [pt:capability/sales-readiness-confirmation]
sources:
  - pt:catalog/capability/sales-readiness-confirmation
  - pt:catalog/specification/sales-readiness-confirmation
  - pt:catalog/contract/product-launch-coordination
  - pt:catalog/contract/billing-service-configuration
  - pt:catalog/invariant/consensus-not-voting
  - pt:catalog/policy/launch-ready-means-minimum-lists-met
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Go-to-Market 5)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Go-to-Market 10)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (pt-109)
  - ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (pt2-030)
  - ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (pt2-003)
---

# Sales readiness confirmation: capability contract

Promises Product launch coordination, and the team that decides a launch, that sales has explicitly confirmed its own readiness for a launch before the launch's readiness is recorded as confirmed, and that for a launch that sells the confirmation is not given until Revenue collection & billing operations has accepted the hand-over of the agreed prices and plans (open register pt-109; Go-to-Market 5 and 10). It sits in **Sales & customer contracts** (Product Team, Go-to-Market). It states no law. The grouping of inputs and outputs is *Proposed*.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The request for readiness | That a launch is taken in and sales is asked to confirm its readiness | Marketing (`pt:capability/product-launch-coordination`, same domain) | no | always |
| The plans and prices for the release | That the team has agreed the plans and prices | Pricing & subscriptions (`pt:capability/plan-and-subscription-design`, `pt:capability/price-setting`; same domain, shared kernel) | no | always |
| The acceptance of the hand-over | That Revenue collection & billing operations has accepted the hand-over of the agreed prices and plans: configured, or returned with reasons. It is that the prices and plans are configured, not a re-check of the price (Go-to-Market 5) | Pricing & subscriptions (`pt:capability/billing-service-configuration`, same domain), which receives it from Revenue collection & billing operations (Management Team) on the row Pricing & subscriptions to Revenue collection & billing operations, widened to two-way (open register 2 pt2-030) | no | for a launch that sells |
| *Proposed.* Whether the launch sells | **Proposal** (open register 2 pt2-030, part 3): a launch sells when its release puts a new or changed plan or price on sale, marked when `pt:capability/product-launch-coordination` takes the launch in; any other launch has no billing condition | Marketing (`pt:capability/product-launch-coordination`, same domain) | no | always |
| Sales' confirmation | That the Account executive judges sales ready | Account executive (`pt:role/account-executive`) | no | always |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| Sales readiness | Confirmed, or not ready, for a launch | Marketing (`pt:capability/product-launch-coordination`) | no |

## Preconditions

1. A launch has been taken in and sales is asked to confirm its readiness (scenario "Sales readiness is confirmed once the billing hand-over is accepted", first Given).
2. For a launch that sells: the plans and prices are agreed and Revenue collection & billing operations has accepted the hand-over (same scenario; "Sales readiness is not confirmed before the billing hand-over is accepted").

## Guarantees

1. Sales readiness is confirmed explicitly by the Account executive, and by nobody else; no AI agent and no other area confirms it ("Nobody else confirms sales readiness"; Go-to-Market 10).
2. For a launch that sells, sales readiness is not confirmed until the billing hand-over is accepted ("Sales readiness is not confirmed before the billing hand-over is accepted"; open register pt-109). The acceptance is read from Agreed price and plan handover (`pt:capability/billing-service-configuration`), which receives it from Revenue collection & billing operations; a hand-over returned with reasons is not an acceptance (open register 2 pt2-030).
3. A sales readiness that is not confirmed leaves the launch readiness unconfirmed and puts the choice to wait or go without sales to the team's consensus ("Sales is not ready and the team decides"; Go-to-Market 10).
4. Sales readiness is confirmed only when the sales minimum list of the policy [`launch-ready-means-minimum-lists-met`](../policies/launch-ready-means-minimum-lists-met.md) is met (for a launch that sells, its first item is guarantee 2). The team may add items to the list for a launch; nothing on the list makes another area a gate (third open register P-51, pt3-056; fourth open register pt4-047). Scenario "Sales readiness is confirmed only when the sales minimum list is met".

## Error behaviour

`pt.not-ready.launch-area-readiness-not-confirmed` exists; `pt.not-ready.billing-handover-not-accepted` is new with this contract and is defined in `errors.md`.

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| Sales readiness is to be confirmed for a launch that sells and Revenue collection & billing operations has not accepted the hand-over | `pt.not-ready.billing-handover-not-accepted` (*new*) | Sales readiness is not confirmed (guarantee 2) | Waits for the acceptance, or has the hand-over corrected in Agreed price and plan handover |
| The launch's readiness is to be recorded and sales has not confirmed | `pt.not-ready.launch-area-readiness-not-confirmed` | The launch readiness is not confirmed; nobody confirms for sales (guarantees 1 and 3) | Asks the Account executive to confirm |
| The plans and prices for the release are not agreed | `pt.not-ready.prices-and-plans-not-agreed` | Nothing is confirmed | Takes them to the team's consensus |

## Rules enforced

- `pt:catalog/invariant/consensus-not-voting`: guarantee 3 (the go or no-go is the team's, by consensus).
- Guarantees 1 and 2 rest on the decisions of Go-to-Market 10 and open register pt-109, not yet on a catalog rule.
- `pt:catalog/policy/launch-ready-means-minimum-lists-met`: guarantee 4 (the sales minimum list, P-51; fourth open register pt4-047).

## Related capabilities

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| `pt:capability/product-launch-coordination` | requires | `pt:capability/sales-readiness-confirmation` | Sales readiness is confirmed here before the launch's readiness is recorded (open register pt-109). For the Product Team graph |
| `pt:capability/sales-readiness-confirmation` | requires | `pt:capability/billing-service-configuration` | For a launch that sells, the accepted hand-over is a condition (open register pt-109; Go-to-Market 5). For the Product Team graph |

## Links

- Capability entry: [`../capabilities/sales-readiness-confirmation.md`](../capabilities/sales-readiness-confirmation.md)
- Specification: [`../specifications/sales-readiness-confirmation.feature`](../specifications/sales-readiness-confirmation.feature)
- Rules: [`../invariants/consensus-not-voting.md`](../invariants/consensus-not-voting.md); [`../policies/launch-ready-means-minimum-lists-met.md`](../policies/launch-ready-means-minimum-lists-met.md)
- Decisions: `ontologies/management/domain-models/reviews/open-register/FINAL-SET.md` (pt-109); Product Team `decisions-steward-survey.md` (Go-to-Market 5 and 10); open register CONFIRMATIONS point 18; open register 2 pt2-003, pt2-030; open register 3 P-51, pt3-056; open register 4 pt4-047
- Cross-domain contracts it relies on: none directly. The acceptance of the hand-over crosses from Revenue collection & billing operations to Agreed price and plan handover on the row Pricing & subscriptions to Revenue collection & billing operations, widened to two-way (open register 2 pt2-030; the row is the cartographer's to redraw); this capability reads it inside Go-to-Market.

## Open questions

1. Settled (third open register P-51, pt3-056, The Board, 10 December 2026, draft): the minimum list for sales readiness (guarantee 4). Written as the draft policy `pt:catalog/policy/launch-ready-means-minimum-lists-met` (fourth open register pt4-047, 11 December 2026); the `governed_by` edge is in the graph.
2. Settled (open register CONFIRMATIONS, point 18): the Account executive confirms sales readiness.
3. Settled (open register 2 pt2-030, part 1): the row Pricing & subscriptions to Revenue collection & billing operations is widened to two-way, carrying the acceptance of the hand-over (configured, or returned with reasons) back to `pt:capability/billing-service-configuration`, from which this capability reads it. No event is defined yet.
4. How a launch that does not sell is recognised: **Proposal** (open register 2 pt2-030, part 3), not a decision: a launch sells when its release puts a new or changed plan or price on sale, marked when Product launch coordination takes the launch in; any other launch has no billing condition.
