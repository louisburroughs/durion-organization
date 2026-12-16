---
id: pt:catalog/contract/customer-terms-negotiation
status: accepted
steward: pt:role/account-executive
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: pt:capability/customer-terms-negotiation
graph_nodes: [pt:capability/customer-terms-negotiation]
sources:
  - pt:catalog/capability/customer-terms-negotiation
  - pt:catalog/specification/customer-terms-negotiation
  - bss:catalog/policy/contract-signature-by-delegated-authority-or-the-management-team
  - bss:catalog/contract/contract-negotiation-support
  - ontologies/product-team/domain-models/domain-map.md
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/product-team/domain-models/journey-map.md
  - ontologies/business-support/domain-models/journey-map.md
  - ontologies/product-team/knowledge-graph/graph.yaml
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Go-to-Market 2)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Go-to-Market 15)
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Legal 10)
  - bss:catalog/contract/contract-support-to-sales-customer-contracts-contract-drafts-for-deals
  - ontologies/management/domain-models/reviews/open-register-2/confirm-apply/ROUND-2-OUTCOME.md (Q-052, confirmed by The Board on 10 December 2026)
  - ontologies/management/domain-models/reviews/open-register-4/BOARD-ANSWERS.md (P-41, C-01, P-03)
  - ontologies/management/domain-models/reviews/open-register-4/CHOICES.md (P-41 option A, full text)
  - ontologies/management/domain-models/reviews/open-register-3/FINAL-SET.md (P-63)
---

# Customer terms negotiation: capability contract

Promises the Product Team that the commercial terms agreed with a customer rest on the plans and prices it has set and are agreed by a person for the team; and promises the customer and the corporation that agreed terms bind nobody until the contract is signed under the right authority. It states no law. The grouping of inputs and outputs is *Proposed*.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The terms to agree | For which customer or prospect, and for what: a new deal, a renewal, an expansion or a change of terms | Sales & customer contracts (a qualified opportunity); Customer success & accounts (a renewal or expansion; *Proposed:* Open: no context-map row carries it) | *Proposed:* Open: yes where the customer is a person or a contact person is named | always |
| The plans and prices | The plans and prices the team has set | Pricing & subscriptions (context map: "plans & prices") | no | always |
| What the customer proposes | The terms the customer asks for | External party: customers (context map, section 3: Customers and Sales & customer contracts, "orders, contracts") | *Proposed:* Open, as above | always |
| The position on the terms in question | Business Support's position on each term and why | Contract support (Business Support Team). *Proposed:* Open: no context-map row names it | no | when the team asked for support |
| The decision on each term | Accepted or refused | Account executive | no | always |
| The draft contract for the deal | The approved draft Contract support prepared for the deal (`bss:event/contract-drafting/contract-draft-for-deal`); a draft, not agreed terms | Contract support (Business Support Team), on the row "contract drafts for deals", under `bss:catalog/contract/contract-support-to-sales-customer-contracts-contract-drafts-for-deals` (second open register, Q-052) | yes where the customer or a named signatory is a person | when the team asked for a draft |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The agreed commercial terms | What the customer and the team have agreed, not yet signed | Sales & customer contracts (held there); as deal facts to Contract support where a draft is asked for or changed | *Proposed:* Open, as above |
| *Proposed.* That the negotiation ended without agreement | A fact about the negotiation | Sales & customer contracts | no |
| The team's own approval of the contract, on record | Who approved it as P-41 requires (the Account executive alone, or the team's consensus with its decision record) | Sales & customer contracts (Contract signature routing); Business Support's Signature routing checks it is on record (C-01). It reaches Signature routing under [`sales-customer-contracts-to-contract-support-customer-contract-approval`](sales-customer-contracts-to-contract-support-customer-contract-approval.md), on the row "contract drafts for deals" (fifth open register pt5-025) | no |

## Preconditions

1. The team has set its plans and prices (`pt:capability/price-setting`, `pt:capability/plan-and-subscription-design`; scenario "Commercial terms are agreed on the plans and prices the team has set").
2. A customer or prospect and the team have terms to agree: a qualified opportunity, or a renewal, expansion or change of terms brought to be agreed (entry, "Starts when").

## Guarantees

1. The agreed commercial terms rest on the plans and prices the team has set ("Commercial terms are agreed on the plans and prices the team has set").
2. Terms are recorded as agreed only when the Account executive and the customer have agreed them; *Proposed:* a prepared position is not an agreement (same scenario; rests on the candidate mode).
3. Agreed terms bind nobody, and this capability never signs: a contract is signed only under delegated authority within the limits or by the Management Team above them ("Agreed terms bind nobody until the contract is signed").
4. Every term is accepted or refused by the Account executive for the team; a position from Business Support remains advice ("The team decides every term").
5. No customer credit is agreed: payment is by card on file or prepayment ("No customer credit is agreed").
6. A negotiated expansion is negotiated as one request, together with any renewal that comes with it, and its agreed terms include the setup, agreed before the subscription changes; a self-service upgrade within the plan's rules is not negotiated here and goes straight to Subscription order handling ("A negotiated expansion is one request with any renewal"; steward survey, Go-to-Market 15).
7. A discount inside the range the team agreed by consensus for the plan is granted by the Account executive; a discount outside that range, or any other term outside the set plans and prices, is recorded as agreed only with the team's consensus; a price beyond the Management Team's pricing limit is not agreed here and goes to Governance as a request through Price setting ("A discount inside the agreed range is granted by the Account executive"; "A discount outside the agreed range needs the team's consensus"; steward survey, Legal 10).
8. A negotiated discount counts as price: the effective price over the term is measured against the team pricing limit. The Account executive may agree alone only terms within the agreed plans and a discount range the team set by consensus (third open register P-63, pt3-067; policy content set by The Board, 10 December 2026, draft). The Board's form of the pricing limit (P-31, mgmt3-075, draft): a discount up to 20% off the published price; it applies once Governance sets and Business Support publishes it. Since K-17 and C-01 a non-price term is not measured against any value-based signature limit: a term outside the published standard terms sends the contract to the Management Team for signature whatever its value (`pt:catalog/contract/contract-signature-routing`, guarantee 3). Scenarios "A discount inside the agreed range is granted by the Account executive" and "A customer contract is approved by its terms, not its value, before Signature routing".
9. A customer contract is approved inside Sales & customer contracts by its terms, not its value, before it goes to Signature routing (fourth open register P-41, option A, The Board, 11 December 2026; draft): (1) standard terms at published prices, or within the discount range the team set by consensus: the Account executive approves alone (P-63); (2) a discount beyond that range but within the team pricing limit, or a plan exception: the team agrees by consensus first; (3) a price above the team pricing limit takes the above-limit route, where the chief executive officer decides (R-31). Non-standard terms go higher whatever the value (P-62), and the Management Team signs. Signature stays in Signature routing in every case. The approval is recorded so Signature routing can find it on record (C-01). Scenario "A customer contract is approved by its terms, not its value, before Signature routing".
10. One discount's value is also capped by the dollar figure P-03 sets for one purchase a team makes alone (the lower of 10% of the team's yearly budget and 2.5% of the company's annual operating budget); no figure exists until the first operating budget (fourth open register P-03, draft; agents' figures not checked against a Durion number). Scenario "A discount's value is also capped by the one-purchase dollar figure".

## Error behaviour

`pt.not-ready.prices-and-plans-not-set`, `bss.undecided.delegated-limit-values` and `bss.not-permitted.signing-outside-signature-authority` exist; the other codes are new with this contract. `pt.undecided.negotiated-term-against-pricing-limit` is no longer cited: the measure is set (guarantee 8; third open register P-63).

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| Terms are to be agreed and the team has set no plans and prices | `pt.not-ready.prices-and-plans-not-set` | No terms are recorded as agreed | Has the prices and plans set (Pricing & subscriptions) |
| A negotiation is asked for and there is no opportunity, renewal, expansion or change of terms to agree | `pt.not-ready.no-terms-to-negotiate` | Nothing is negotiated | Qualifies the opportunity or brings the renewal or expansion first |
| An expansion's terms are to be recorded as agreed and its setup has not been agreed | `pt.not-ready.expansion-setup-not-agreed` (new with the steward-survey decisions) | The terms are not recorded as agreed (guarantee 6) | Agrees the setup with the customer |
| *Proposed.* Agreed terms are looked for and none are recorded | `pt.not-found.agreed-terms-not-found` | Nothing is returned | Checks whether the negotiation has ended |
| Agreed terms are to be treated as a signed contract, or this capability is asked to sign | `pt.not-permitted.agreed-terms-not-a-signed-contract` | Nobody is bound (guarantee 3) | Takes the final contract to Contract signature routing |
| Customer credit is asked for | `pt.declined.customer-credit-not-agreed` | No credit is agreed; payment is by card on file or prepayment (guarantee 5) | Offers card on file or prepayment |
| A discount outside the range the team agreed, or another term outside the set plans and prices, is to be recorded as agreed without the team's recorded consensus | `pt.not-ready.term-outside-agreed-range-not-agreed` | The term is not recorded as agreed (guarantee 7) | Takes the term to the team's consensus (Consensus decision-making) |
| *Proposed.* The team pricing limit must be known and has no value | `bss.undecided.delegated-limit-values` | Nothing is assumed about the limit | Stops and raises the open question |
| Terms are to be agreed and Compliance has returned a blocked result for the prospect | `pt.declined.prospect-blocked-by-screening` | No terms are recorded as agreed; the opportunity is closed (steward survey, Go-to-Market 2) | Ends the negotiation. A pending result does not stop it |
| *Proposed.* The customer withdraws from the negotiation | `pt.withdrawn.customer-withdrew-from-negotiation` | No terms are recorded as agreed. Open: what else follows | Open |
| Business Support is asked to sign, or agreed terms are passed to it as signed | `bss.not-permitted.signing-outside-signature-authority` | Nobody is bound | Takes the final contract to Contract signature routing |
| A contract is to go to Signature routing and the approval P-41 requires for it is not recorded | `pt.not-ready.customer-contract-approval-not-recorded` (new with the fourth open register; proposed for `errors.md`) | The contract does not go to signature routing (guarantee 9) | Has the Account executive approve it, or takes it to the team's consensus, as P-41 says |

## Rules enforced

- `bss:catalog/policy/contract-signature-by-delegated-authority-or-the-management-team`: guarantee 3 and the not-permitted error.
- Product Team domain map, Decisions from review ("Who decides customer credit and what happens on non-payment?"): guarantee 5 and the declined error. Not yet a catalog rule.
- Product Team domain map and context map ("plans & prices"): precondition 1 and guarantee 1. Not yet a catalog rule.
- Guarantee 2 rests on the graph's mode (candidate).
- The Board's answers P-41, C-01 and P-03 (fourth open register, draft): guarantees 8 (last sentence), 9 and 10. Not yet catalog rules.

## Related capabilities

Edges to capabilities of `bss:journey/contract-request-to-signature`.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| Customer terms negotiation | parallel_with | Contract negotiation support (`bss:capability/contract-negotiation-support`) | Both are stage 5; the support runs while the team negotiates and ends with it |
| Contract signature routing (`pt:capability/contract-signature-routing`) | requires | Customer terms negotiation | A customer contract goes to signature only with terms the customer and the team have agreed (that contract's precondition 1) |

No edge is reported to Contract drafting (`bss:capability/contract-drafting`): the two journeys order drafting and negotiation differently (open question 1).

## Links

- Capability entry: [`../capabilities/customer-terms-negotiation.md`](../capabilities/customer-terms-negotiation.md)
- Specification: [`../specifications/customer-terms-negotiation.feature`](../specifications/customer-terms-negotiation.feature)
- Rules: [`../../../business-support/knowledge-catalog/policies/contract-signature-by-delegated-authority-or-the-management-team.md`](../../../business-support/knowledge-catalog/policies/contract-signature-by-delegated-authority-or-the-management-team.md)
- Decisions: Product Team domain map, Decisions from review, "Who decides customer credit and what happens on non-payment?"; Product Team steward survey, Go-to-Market 2 and 15; Business Support steward survey, Legal 10; second open register Q-052; third open register P-63; fourth open register P-41, C-01, P-03
- Cross-domain contracts it relies on: [`contract-support-to-sales-customer-contracts-contract-drafts-for-deals`](../../../business-support/knowledge-catalog/contracts/contract-support-to-sales-customer-contracts-contract-drafts-for-deals.md) for the draft; [`sales-customer-contracts-to-contract-support-customer-contract-approval`](sales-customer-contracts-to-contract-support-customer-contract-approval.md) for the team's approval (pt5-025). None exists for negotiation support (no context-map row names it).

## Open questions

1. The order of negotiation and drafting differs between `bss:journey/contract-request-to-signature` (draft, then negotiate) and *Winning a customer* (negotiate, then draft).
2. Settled in part (steward survey, Legal 10; guarantee 7): the team agrees the discount range by consensus, the Account executive grants inside it, anything outside needs consensus, and a price beyond the pricing limit goes to Governance as a request. Settled (third open register P-63, The Board, 10 December 2026): a discount counts as price against the pricing limit, a non-price term against the signature limit (guarantee 8). Still open: the limit is not yet set and published (entry, open question 1).
3. Settled (steward survey, Go-to-Market 2): a trade-screening result is not a condition of agreeing terms; a blocked result ends the negotiation.
4. No context-map row for negotiation support, or for a renewal or expansion passing from Customer success & accounts to Sales & customer contracts (entry, open question 5).
5. Personal data: a customer who is a person, or a named contact; no privacy requirement is published to this subdomain.
6. Settled (steward survey, Legal 10): terms outside the set plans and prices, including a discount outside the agreed range, need the team's consensus (guarantee 7).
