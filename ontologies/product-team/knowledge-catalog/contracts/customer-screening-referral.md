---
id: pt:catalog/contract/customer-screening-referral
status: accepted
steward: pt:role/account-executive
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: pt:capability/customer-screening-referral
graph_nodes: [pt:capability/customer-screening-referral]
sources:
  - pt:catalog/capability/customer-screening-referral
  - pt:catalog/specification/customer-screening-referral
  - pt:catalog/contract/customer-terms-negotiation
  - bss:catalog/contract/trade-compliance-advice
  - ontologies/product-team/domain-models/domain-map.md
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/management/domain-models/context-map.md
  - ontologies/management/domain-models/journey-map.md
  - ontologies/product-team/knowledge-graph/graph.yaml
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Go-to-Market 2)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (pt-023)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (pt-066)
  - ontologies/management/domain-models/reviews/open-register-2/confirm-apply/ROUND-2-OUTCOME.md (Q-032, confirmed by The Board on 10 December 2026)
  - ontologies/management/domain-models/reviews/open-register-3/ (pt3-028, conflict A8)
---

# Customer screening referral: capability contract

Promises Compliance (Management Team) that a prospective customer is referred to it for trade screening before the contract is signed or the subscription activated (terms may be negotiated while the result is pending), and that a blocked result binds the team; promises the team that the result is recorded in Sales & customer contracts and tells it whether signature and activation may go ahead. It screens nobody and states no law. The grouping of inputs and outputs is *Proposed*.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The prospective customer's details | Who the prospect is. *Proposed:* Open: which details (entry, open question 5) | Sales & customer contracts (a qualified opportunity or a sign-up) | yes where the prospect is a person or a contact person is named; held in Sales & customer contracts | always |
| The result of the screening | Clear, pending (a match awaiting a decision) or blocked, as Compliance gives it, never the findings behind it | Compliance (Management Team), received in Sales & customer contracts (decision; Product Team context map, Management Team row "Sales & customer contracts: Trade-screening referrals; the result back", two-way) | yes, as above | to end the referral |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The referral | The prospect's details, passed for screening | Compliance (Management Team), on the context-map row "Sales & customer contracts: Trade-screening referrals; the result back" (two-way) | yes, as above |
| The recorded result | The screening result against the prospect: clear, pending or blocked | Sales & customer contracts; Account executive; read by Contract signature routing and Subscription order handling | yes, as above |
| That the opportunity is closed on a blocked result | A fact about the opportunity | Sales & customer contracts (Opportunity management) | no |

## Preconditions

1. A prospective customer is known to Sales & customer contracts and no contract is yet signed or subscription activated for it (entry, "Starts when"; scenario "A prospective customer is referred to Compliance for trade screening").
2. Compliance runs the screening (`mgmt:capability/sanctions-and-export-screening`; Product Team domain map, Decisions from review, trade compliance).

## Guarantees

1. The prospect's details are passed to Compliance for trade screening ("A prospective customer is referred to Compliance for trade screening").
2. The referral screens nobody and decides no result; the screening and its result are Compliance's ("The referral screens nobody").
3. The result that comes back is recorded against the prospect in Sales & customer contracts and the Account executive is told ("The result is recorded against the prospect").
4. A pending or missing result does not stop negotiation, but no contract is signed and no subscription is activated until the result is clear ("Negotiation may go on while a match is pending"; steward survey, Go-to-Market 2).
5. A blocked result binds the team: the opportunity is closed and nothing is signed or activated for the prospect ("A blocked result closes the opportunity"; steward survey, Go-to-Market 2).
6. A self-service sign-up is not billed and no subscription is activated for it until its result is clear ("A self-service sign-up is not billed until its result is clear"; steward survey, Go-to-Market 2).
7. When the result is blocked, Sales & customer contracts tells the prospect one fixed message: Durion cannot go ahead with the sale. It gives no reason, no screening detail and no result. Any question from the prospect is referred to Compliance and not answered by Sales. The opportunity is closed ("A blocked prospect is told one fixed message"; open register pt-023). Compliance approves the wording once, Business Support's Legal advises on it, and the Product Team does not set it alone. The wording is not fixed here: what may be disclosed to a blocked party is a legal question that needs outside evidence (open register, E).

## Error behaviour

`pt.undecided.prospect-data-safeguards` exists; the other codes are new with this contract. `pt.not-ready.screening-not-cleared` and `pt.declined.prospect-blocked-by-screening` are new with the steward-survey decisions and are defined in `errors.md`; they replace the undecided codes for terms before a result, the action on an adverse result and self-service screening.

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| A referral is asked for and no prospective customer is known | `pt.not-ready.no-prospect-to-refer` | Nothing is passed to Compliance | Qualifies the opportunity or waits for the sign-up |
| *Proposed.* A referral or its result is looked for and none is recorded | `pt.not-found.screening-referral-not-found` | Nothing is returned | Refers the prospect |
| The result is asked for and Compliance has returned none | `pt.not-ready.screening-result-not-received` | No result is given or assumed | Waits for Compliance |
| The Product Team is asked to screen a prospect, or to give or change a result | `pt.not-permitted.screening-sits-in-compliance` | Nothing is screened or decided here (guarantee 2) | Takes it to Compliance (Management Team) |
| A contract is to be signed, a subscription activated or a self-service sign-up billed, and the result is pending or has not come back | `pt.not-ready.screening-not-cleared` | Nothing is signed, activated or billed (guarantees 4 and 6) | Waits for Compliance's result; negotiation may go on |
| Compliance has returned a blocked result and the sale is to go on | `pt.declined.prospect-blocked-by-screening` | The opportunity is closed; nothing is signed or activated (guarantee 5); the prospect gets only the fixed message (guarantee 7) | Closes the opportunity; refers any question from the prospect to Compliance |
| *Proposed.* It must be known which details of a prospect may be passed or kept | `pt.undecided.prospect-data-safeguards` | Nothing is assumed | Stops and raises the open question |

## Rules enforced

- Product Team domain map, Decisions from review, "Who owns trade compliance (sanctions screening, export control, product classification)?": guarantee 2 and the not-permitted error. Not yet a Product Team catalog rule; the rule is Compliance's.
- Steward survey, Go-to-Market 2 (Product Team decisions): guarantees 4, 5 and 6 and the not-ready and declined errors. Not yet a catalog rule.

## Related capabilities

Edges to capabilities of `pt:journey/lead-to-signed-contract`.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| Sanctions and export screening (`mgmt:capability/sanctions-and-export-screening`) | requires | Customer screening referral | For a prospective customer, screening starts only on the team's referral (Management contract `sanctions-and-export-screening`, precondition 1 and its Related capabilities row). Replaces the earlier `triggers` from this capability |
| Opportunity management (`pt:capability/opportunity-management`) | precedes | Customer screening referral | Stage 1 comes before stage 2; a referral needs a known prospect |
| Customer screening referral | precedes | Customer terms negotiation (`pt:capability/customer-terms-negotiation`) | The referral comes before the contract is signed; negotiation may go on while a match is pending, so the edge is order only (steward survey, Go-to-Market 2) |
| Contract signature routing (`pt:capability/contract-signature-routing`) | requires | Customer screening referral | No contract is signed until the result is clear (guarantee 4) |
| Subscription order handling (`pt:capability/subscription-order-handling`) | requires | Customer screening referral | No subscription is activated, and no self-service sign-up billed, until the result is clear (guarantees 4 and 6) |

No edge is reported to Trade compliance advice (`bss:capability/trade-compliance-advice`): advice is asked for only when the team has a question, and nothing in the sources ties it to a referral.

## Links

- Capability entry: [`../capabilities/customer-screening-referral.md`](../capabilities/customer-screening-referral.md)
- Specification: [`../specifications/customer-screening-referral.feature`](../specifications/customer-screening-referral.feature)
- Rules: none written in the Product Team catalog
- Decisions: Product Team domain map, Decisions from review, "Who owns trade compliance (sanctions screening, export control, product classification)?"; Product Team steward survey, Go-to-Market 2; open registers pt-023 and pt-066; second open register Q-032; third open register pt3-028
- Cross-domain contracts it relies on: [`compliance-to-sales-customer-contracts-trade-screening`](../../../management/knowledge-catalog/contracts/compliance-to-sales-customer-contracts-trade-screening.md) (Management Team owns it), split from the earlier Compliance contract on the row "Sales & customer contracts: Trade-screening referrals; the result back" (second open register Q-032; third open register pt3-028 and conflict A8, 10 December 2026).

## Open questions

1. Settled (steward survey, Go-to-Market 2; context-map row "Sales & customer contracts: Trade-screening referrals; the result back"): the referral and the result cross between Sales & customer contracts and Compliance on that row; `pt.undecided.screening-referral-handover-not-agreed` is no longer used here and is to be retired (open register 2, confirmation 16). The row "Product engineering: Trade-compliance programme and screening; the product's classification back" stays for the programme and the product's classification, its label narrowed to "Trade-compliance programme". Settled (second open register, Q-032, confirmed by The Board on 10 December 2026): Sales & customer contracts receives the screening result and the match decision (`mgmt:event/sanctions-and-export-screening/screening-result`, `.../match-decision`), consumed by `record-screening-result`. Settled (third open register pt3-028 and conflict A8, 10 December 2026): the screening is carried by its own contract, `mgmt:catalog/contract/compliance-to-sales-customer-contracts-trade-screening`, split from the Compliance programme contract; both `consumes` entries of the tool design name it.
2. Settled (steward survey, Go-to-Market 2): a result is a condition of signing and activating, not of agreeing terms.
3. Settled (steward survey, Go-to-Market 2; open register pt-023): a blocked result closes the opportunity and the prospect is told one fixed message (guarantee 7). Still open, for Compliance and Business Support's Legal: the wording of the message and what may lawfully be disclosed to a blocked party (E, US federal and state first, then Canada; no source in the RAG).
4. Settled in part (steward survey, Go-to-Market 2): self-service sign-ups wait for a clear result before billing. Existing customers whose result changes are open.
5. Which results Compliance returns besides cleared and adverse (for example a result that needs more facts) is for Compliance's contract.
6. Personal data and the law on screening; no law is stated (entry, open questions 5 and 6).
