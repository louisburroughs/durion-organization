---
id: pt:catalog/contract/customer-screening-referral
status: draft
steward: TBD
version: 0.1.0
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
---

# Customer screening referral: capability contract

Promises Compliance (Management Team) that a prospective customer is referred to it for trade screening before terms are agreed, and that a blocked result binds the team; promises the team that the result is recorded in Sales & customer contracts and tells it whether signature and activation may go ahead. It screens nobody and states no law. The grouping of inputs and outputs is *Proposed*.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The prospective customer's details | Who the prospect is. Open: which details (entry, open question 5) | Sales & customer contracts (a qualified opportunity or a sign-up) | yes where the prospect is a person or a contact person is named; held in Sales & customer contracts | always |
| The result of the screening | Clear, pending (a match awaiting a decision) or blocked, as Compliance gives it, never the findings behind it | Compliance (Management Team), received in Sales & customer contracts (decision). Open: the context-map row still lands in Product engineering | yes, as above | to end the referral |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The referral | The prospect's details, passed for screening | Compliance (Management Team). Open: the context-map row still lands in Product engineering | yes, as above |
| The recorded result | The screening result against the prospect: clear, pending or blocked | Sales & customer contracts; Account executive; read by Contract signature routing and Subscription order handling | yes, as above |
| That the opportunity is closed on a blocked result | A fact about the opportunity | Sales & customer contracts (Opportunity management) | no |

## Preconditions

1. A prospective customer is known to Sales & customer contracts and terms are not yet agreed with it (entry, "Starts when"; scenario "A prospective customer is referred to Compliance for trade screening").
2. Compliance runs the screening (`mgmt:capability/sanctions-and-export-screening`; Product Team domain map, Decisions from review, trade compliance).

## Guarantees

1. The prospect's details are passed to Compliance for trade screening ("A prospective customer is referred to Compliance for trade screening").
2. The referral screens nobody and decides no result; the screening and its result are Compliance's ("The referral screens nobody").
3. The result that comes back is recorded against the prospect and the Account executive is told ("The result is recorded against the prospect").
4. Nothing is done about a prospect on an adverse result by rule alone: the Account executive acts ("An adverse result is acted on by a person"; rests on the graph's mode reason, candidate). What the action is, is Open.

## Error behaviour

`pt.undecided.terms-before-screening-result` and `pt.undecided.prospect-data-safeguards` exist; the other codes are new with this contract.

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| A referral is asked for and no prospective customer is known | `pt.not-ready.no-prospect-to-refer` | Nothing is passed to Compliance | Qualifies the opportunity or waits for the sign-up |
| A referral or its result is looked for and none is recorded | `pt.not-found.screening-referral-not-found` | Nothing is returned | Refers the prospect |
| The result is asked for and Compliance has returned none | `pt.not-ready.screening-result-not-received` | No result is given or assumed | Waits for Compliance |
| The Product Team is asked to screen a prospect, or to give or change a result | `pt.not-permitted.screening-sits-in-compliance` | Nothing is screened or decided here (guarantee 2) | Takes it to Compliance (Management Team) |
| An adverse result is recorded and it must be known what the team does, who decides or what the prospect is told | `pt.undecided.adverse-screening-result-action` | Nothing is done by rule alone (guarantee 4) | Stops and raises the open question (entry, open question 2) |
| Terms are to be agreed, a contract signed or a subscription activated and no result has come back | `pt.undecided.terms-before-screening-result` | Nothing is assumed | Stops and raises the open question (entry, open question 1) |
| The referral or the result is to cross between Sales & customer contracts and Compliance and no context-map row carries it | `pt.undecided.screening-referral-handover-not-agreed` | No detail that names a person leaves the team on an unrecorded link | Stops and raises the open question (entry, open question 3) |
| A self-service sign-up, or an existing customer, is to be screened | `pt.undecided.self-service-sign-up-screening` | Nothing is assumed | Stops and raises the open question (entry, open question 4) |
| It must be known which details of a prospect may be passed or kept | `pt.undecided.prospect-data-safeguards` | Nothing is assumed | Stops and raises the open question |

## Rules enforced

- Product Team domain map, Decisions from review, "Who owns trade compliance (sanctions screening, export control, product classification)?": guarantee 2 and the not-permitted error. Not yet a Product Team catalog rule; the rule is Compliance's.
- Guarantee 4 rests on the graph's mode reason (candidate).

## Related capabilities

Edges to capabilities of `pt:journey/lead-to-signed-contract`.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| Customer screening referral | triggers | Sanctions and export screening (`mgmt:capability/sanctions-and-export-screening`) | The referral starts the screening (Management journey map, stages 1 and 2) |
| Opportunity management (`pt:capability/opportunity-management`) | precedes | Customer screening referral | Stage 1 comes before stage 2; a referral needs a known prospect |
| Customer screening referral | precedes | Customer terms negotiation (`pt:capability/customer-terms-negotiation`) | The graph places the referral "before terms are agreed"; no rule makes the result a condition, so the edge is order only |

No edge is reported to Trade compliance advice (`bss:capability/trade-compliance-advice`): advice is asked for only when the team has a question, and nothing in the sources ties it to a referral.

## Links

- Capability entry: [`../capabilities/customer-screening-referral.md`](../capabilities/customer-screening-referral.md)
- Specification: [`../specifications/customer-screening-referral.feature`](../specifications/customer-screening-referral.feature)
- Rules: none written in the Product Team catalog
- Decisions: Product Team domain map, Decisions from review, "Who owns trade compliance (sanctions screening, export control, product classification)?"
- Cross-domain contracts it relies on: none. No context-map row lands the screening in Sales & customer contracts (open question 1).

## Open questions

1. No context-map row carries the referral or the result: the Product Team map lands "Trade-compliance programme and screening" in Product engineering (entry, open question 3).
2. Whether a result is a condition of agreeing terms, signing or activating (entry, open question 1).
3. The action on an adverse result (entry, open question 2).
4. Self-service sign-ups and existing customers (entry, open question 4).
5. Which results Compliance returns besides cleared and adverse (for example a result that needs more facts) is for Compliance's contract.
6. Personal data and the law on screening; no law is stated (entry, open questions 5 and 6).
