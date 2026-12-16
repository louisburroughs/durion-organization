---
id: pt:catalog/contract/new-account-handover
status: accepted
steward: pt:role/account-executive
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: pt:capability/new-account-handover
graph_nodes: [pt:capability/new-account-handover]
sources:
  - pt:catalog/capability/new-account-handover
  - pt:catalog/specification/new-account-handover
  - pt:catalog/contract/customer-contract-register
  - pt:catalog/contract/opportunity-management
  - pt:catalog/policy/team-keeps-its-customer-contract-register
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/product-team/domain-models/journey-map.md
  - ontologies/product-team/knowledge-graph/graph.yaml
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Go-to-Market 3)
  - ontologies/management/domain-models/reviews/open-register-2/confirm-apply/ROUND-2-OUTCOME.md (Q-134, confirmed by The Board on 10 December 2026)
---

# New account handover: capability contract

Promises Customer success & accounts that a won customer reaches it as a new account with its agreed terms, and promises the customer and the team that the handover agrees and changes nothing. The grouping of inputs and outputs is *Proposed*.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The won customer | Which customer has been won | Sales & customer contracts (an opportunity closed as won) | *Proposed:* Open: yes where the customer is a person or a contact person is named | always |
| The agreed terms | What the confirmed register entry holds: what the contract obliges and the service levels promised | Sales & customer contracts (Customer contract register) | *Proposed:* Open, as above | always |
| The state of the subscription | Active, or taken and not active after a failed activation | Pricing & subscriptions (Subscription order handling) | no | when known; not a condition (steward survey, Go-to-Market 3) |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The new account and its agreed terms | That a customer relationship starts, and on what terms | Customer success & accounts (context map: "new accounts") | *Proposed:* Open, as above |
| *Proposed.* The same, for onboarding | Open: no context-map row carries it | Customer onboarding & education | Open |

## Preconditions

1. A customer has been won (`pt:capability/opportunity-management`; scenario "A won customer and its agreed terms are passed to customer success"): its contract is signed and recorded in the customer contract register (Opportunity management guarantee 7; second open register, Q-134).
2. The customer's signed contract has a confirmed entry in the customer contract register (`pt:capability/customer-contract-register`, its guarantees on confirmed entries; same scenario; *Winning a customer*, stage 6 before stage 8).

## Guarantees

1. The new account and its agreed terms are passed to Customer success & accounts ("A won customer and its agreed terms are passed to customer success").
2. The agreed terms passed are the ones the register holds; the handover agrees nothing, changes no term and signs nothing ("The handover changes no term").
3. *Proposed.* The Customer success partner reviews the handover afterwards; the handover does not wait for the review ("Customer success reviews the handover afterwards"; rests on the candidate mode).
4. The handover does not wait for an active subscription: a customer whose activation failed is still won and is handed over with the subscription's state ("A failed activation does not stop the handover"; steward survey, Go-to-Market 3).

## Error behaviour

`pt.not-ready.register-entry-not-confirmed`, `pt.not-found.customer-contract-not-in-register` and `pt.undecided.self-service-terms-in-register` exist; the other codes are new with this contract. `pt.undecided.opportunity-won-not-defined` was removed: a customer is won when the signed contract is recorded in the register (second open register, Q-134), so the case is covered by `pt.not-found.customer-contract-not-in-register`.

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| A handover is asked for and the customer has not been won | `pt.not-ready.customer-not-won` | Nothing is handed over | Closes the opportunity first |
| The register holds no entry for the customer's contract | `pt.not-found.customer-contract-not-in-register` | Nothing is handed over | Has the signed contract entered |
| Only a proposed register entry exists | `pt.not-ready.register-entry-not-confirmed` | Nothing is handed over from a proposed entry | Has the Account executive confirm the entry |
| *Proposed.* The customer signed up by self-service and has no signed contract in the register | `pt.undecided.self-service-terms-in-register` | Nothing is assumed | Stops and raises the open question (entry, open question 4) |
| *Proposed.* A handover is looked for and none is recorded | `pt.not-found.new-account-handover-not-found` | Nothing is returned | Checks whether the customer was won and handed over |
| The handover is asked to agree or change a term with the customer | `pt.not-permitted.handover-changes-no-terms` | No term is agreed or changed (guarantee 2) | Takes it to Customer terms negotiation |
| *Proposed.* The new account is to go to Customer onboarding & education | `pt.undecided.handover-to-onboarding-not-agreed` | Nothing crosses on an unrecorded link | Stops and raises the open question (entry, open question 2) |

## Rules enforced

- `pt:catalog/policy/team-keeps-its-customer-contract-register`: precondition 2 and guarantee 2.
- Guarantee 3 rests on the graph's mode (candidate).

## Related capabilities

Edges to capabilities of `pt:journey/lead-to-signed-contract`.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| New account handover | requires | Customer contract register (`pt:capability/customer-contract-register`) | The agreed terms handed over are read from the confirmed register entry (precondition 2) |
| Subscription order handling (`pt:capability/subscription-order-handling`) | precedes | New account handover | Stage 7 comes before stage 8; an active subscription is not a condition (steward survey, Go-to-Market 3) |

## Links

- Capability entry: [`../capabilities/new-account-handover.md`](../capabilities/new-account-handover.md)
- Specification: [`../specifications/new-account-handover.feature`](../specifications/new-account-handover.feature)
- Rules: [`../policies/team-keeps-its-customer-contract-register.md`](../policies/team-keeps-its-customer-contract-register.md)
- Decisions: `ontologies/product-team/domain-models/decisions-steward-survey.md` (Go-to-Market 3); `ontologies/management/domain-models/reviews/open-register-2/confirm-apply/ROUND-2-OUTCOME.md` (Q-134)
- Cross-domain contracts it relies on: [`sales-customer-contracts-to-customer-success-accounts-new-accounts`](sales-customer-contracts-to-customer-success-accounts-new-accounts.md)

## Open questions

1. What starts the handover (entry, open question 1). Settled in part: not an active subscription (steward survey, Go-to-Market 3); the customer is won when its signed contract is recorded in the register (second open register, Q-134). The fixed trigger the mode reason names is still not stated.
2. No context-map row to Customer onboarding & education (entry, open question 2). Needs agreement from `pt-customer-experience`.
3. What a handover holds, and personal data in it (entry, open question 3).
4. Self-service customers (entry, open question 4).
5. The approver after the effect is the Customer success partner, by the graph's mode reason, not the accountable Account executive. Whether that is right is for the steward.
