---
id: pt:catalog/contract/renewal-management
status: accepted
steward: pt:role/customer-success-partner
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: pt:capability/renewal-management
graph_nodes: [pt:capability/renewal-management]
sources:
  - pt:catalog/capability/renewal-management
  - pt:catalog/specification/renewal-management
  - pt:catalog/contract/customer-terms-negotiation
  - pt:catalog/contract/subscription-order-handling
  - pt:catalog/contract/customer-contract-register
  - pt:catalog/policy/team-keeps-its-customer-contract-register
  - pt:catalog/policy/prices-and-plans-within-the-team-pricing-limit
  - bss:catalog/policy/contract-signature-by-delegated-authority-or-the-management-team
  - ontologies/product-team/domain-models/domain-map.md
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/product-team/domain-models/journey-map.md
  - ontologies/business-support/domain-models/journey-map.md
  - ontologies/product-team/knowledge-graph/graph.yaml
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Go-to-Market 14)
---

# Renewal management: capability contract

Promises a customer and the Product Team that a renewal is prepared before it falls due, that the renewal conversation is held by a person and ends in a recorded outcome (a renewal to be agreed, or a non-renewal); and promises Sales & customer contracts and Pricing & subscriptions that renewal management agrees no terms, signs nothing and changes no subscription. It states no law. The grouping of inputs and outputs, and the names "renewal preparation" and "renewal outcome", are *Proposed*.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The upcoming renewal | Which customer's subscription approaches its renewal, and when | Pricing & subscriptions (the subscription). *Proposed:* Open: no context-map row carries it (open question 1) | *Proposed:* Open: yes where the customer is a person or a contact person is named | always |
| The current terms | What the signed contract obliges and the service levels promised to the customer | Sales & customer contracts (customer contract register; *Renewing a customer*, stage 1). *Proposed:* Open: no context-map row | *Proposed:* Open, as above | always |
| The account's health | How well the account is succeeding with the product | Customer success & accounts (Account health monitoring; same subdomain) | *Proposed:* Open, as above | always |
| The plans and prices | The plans and prices a renewal is made on | Pricing & subscriptions (graph: "source of the plans and prices a renewal is made on"). *Proposed:* Open: no context-map row to this subdomain | no | always |
| What the customer says | Whether it wishes to renew, and what it values or why it leaves | External party: customers (context map, section 3: Customers and Customer success & accounts, "renewals, reviews") | yes; the customer's contact; held in Customer success & accounts | always |
| The recorded outcome | A renewal to be agreed, or a non-renewal | Customer success partner | no | always |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| *Proposed.* The renewal preparation | The material prepared for the renewal conversation | Customer success partner | Open, as above |
| The renewal to be agreed | That a customer wishes to renew, and what was discussed | Sales & customer contracts (Account executive; Customer terms negotiation, input "The terms to agree"). *Proposed:* Open: no context-map row carries it | *Proposed:* Open, as above |
| The non-renewal | That a customer does not renew | Customer success & accounts (Customer off-boarding; same subdomain) | *Proposed:* Open, as above |
| Renewal signals | What the customer values, or why it leaves | Customer feedback & discovery (context map, section 1: "renewal & expansion signals"; same domain) | *Proposed:* Open: whether signals name a person is not recorded |

## Preconditions

1. A customer's subscription approaches its renewal (scenario "The renewal conversation is held by a person and its outcome is recorded"). Open: how far ahead (open question 2).
2. The customer's signed contract is in the customer contract register *Proposed:* in a confirmed entry (`pt:capability/customer-contract-register`; same scenario).
3. To bring a renewal to be agreed: the Customer success partner has recorded that the customer wishes to renew (scenario "A renewal the customer wants is brought to be agreed, and agrees nothing itself").
4. To start off-boarding: the Customer success partner has recorded that the customer does not renew (scenario "A non-renewal is recorded and off-boarding begins").

## Guarantees

1. *Proposed.* The renewal conversation is held by the Customer success partner, and an outcome is recorded only on what that person recorded; prepared material alone is never an outcome ("The renewal conversation is held by a person and its outcome is recorded"; rests on the candidate mode).
2. *Proposed.* Every renewal conversation ends in one recorded outcome: a renewal to be agreed, or a non-renewal (same scenario).
3. A renewal the customer wants is brought to Sales & customer contracts to be agreed on the plans and prices the team has set ("A renewal the customer wants is brought to be agreed, and agrees nothing itself").
4. Renewal management agrees no terms, signs no contract and changes or ends no subscription (same scenario; "A non-renewal is recorded and off-boarding begins").
5. A recorded non-renewal starts customer off-boarding for that customer ("A non-renewal is recorded and off-boarding begins").
6. Renewal signals are passed to Customer feedback & discovery ("Renewal signals reach Customer feedback & discovery").
7. When the team changes a price, a plan or a sales channel, an existing customer keeps its terms until renewal; the customer is told of the change and moved to the new terms at renewal, here in Customer success & accounts, and Pricing & subscriptions makes the subscription change ("An existing customer keeps its terms until renewal, then is told and moved"; steward survey, Go-to-Market 14).

## Error behaviour

`pt.not-found.customer-contract-not-in-register`, `pt.not-ready.register-entry-not-confirmed`, `pt.not-ready.prices-and-plans-not-set` and `pt.not-permitted.agreed-terms-not-a-signed-contract` exist; the other codes are new with this contract and are proposed in the notes. No scenario covers the `undecided` rows; they stop and raise the open question.

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| *Proposed.* A renewal is to be prepared and the customer has no subscription approaching its renewal | `pt.not-ready.no-renewal-approaching` | Nothing is prepared or recorded | Checks the subscription in Pricing & subscriptions |
| *Proposed.* A renewal is to be prepared and the customer's contract is not in the register | `pt.not-found.customer-contract-not-in-register` | Nothing is assumed about the current terms | Has the register brought up to date in Sales & customer contracts |
| *Proposed.* A renewal is to be prepared and the register entry is not confirmed | `pt.not-ready.register-entry-not-confirmed` | Nothing is assumed about the current terms | Has the Account executive confirm the entry |
| A renewal is to be prepared and the team has set no plans and prices | `pt.not-ready.prices-and-plans-not-set` | Nothing is put to the customer | Has the prices and plans set (Pricing & subscriptions) |
| A renewal is to be brought to be agreed, or off-boarding started, and no outcome is recorded | `pt.not-ready.renewal-outcome-not-recorded` | Nothing is brought to Sales & customer contracts and no off-boarding starts (preconditions 3 and 4) | Has the Customer success partner hold the conversation and record the outcome |
| *Proposed.* An outcome is to be recorded from prepared material, with no conversation held by a person | `pt.not-permitted.renewal-outcome-without-conversation` | No outcome is recorded (guarantee 1) | Has the Customer success partner hold the conversation |
| Renewal management is asked to agree terms, sign, or renew or end the subscription | `pt.not-permitted.renewal-agrees-no-terms` | No terms are agreed, nothing is signed and no subscription changes (guarantee 4) | Takes terms to Customer terms negotiation, the contract to Contract signature routing, the subscription to Subscription order handling |
| A recorded renewal outcome is to be treated as agreed terms or a signed contract | `pt.not-permitted.agreed-terms-not-a-signed-contract` | Nobody is bound | Takes the final contract to Contract signature routing |
| *Proposed.* A renewal is looked for and none is recorded | `pt.not-found.renewal-not-found` | Nothing is returned | Checks whether a renewal was prepared |
| *Proposed.* It must be said how far ahead a renewal is prepared or what notice the customer is owed, and no rule says | `pt.undecided.renewal-notice-period` | Nothing is done on an assumed period | Stops and raises the open question (open question 2) |
| *Proposed.* A subscription renews under the plan's rules with no conversation, and no rule says whether renewal management applies | `pt.undecided.renewal-without-conversation` | Nothing is assumed | Stops and raises the open question (open question 3) |
| *Proposed.* The team, not the customer, wishes not to renew, and no rule says who decides | `pt.undecided.non-renewal-by-the-team` | No non-renewal is recorded on an assumption | Stops and raises the open question (open question 4) |
| *Proposed.* The renewal, the renewal date or the register's terms are to cross between subdomains and no agreed message carries them | `pt.undecided.renewal-handover-not-agreed` | Nothing passes on an unrecorded link | Stops and raises the open question (open question 1) |
| *Proposed.* The customer changes its mind after the outcome is recorded | `pt.withdrawn.customer-changed-renewal-outcome` | The earlier outcome no longer stands. Open: what else follows | Open (open question 5) |

## Rules enforced

- `bss:catalog/policy/contract-signature-by-delegated-authority-or-the-management-team`: guarantee 4 and the not-permitted errors.
- `pt:catalog/policy/team-keeps-its-customer-contract-register`: precondition 2 (the current terms are read from the register).
- `pt:catalog/policy/prices-and-plans-within-the-team-pricing-limit`: guarantee 3 (a renewal is made on the plans and prices the team has set).
- Guarantee 1 rests on the graph's candidate mode and its reason; no rule in a catalog states it.
- Guarantees 5 and 6 rest on the journey map (*Renewing a customer*) and the context map ("renewal & expansion signals"); not yet catalog rules.

## Related capabilities

Edges to capabilities of `bss:journey/contract-renewal-renegotiation-termination`.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| Renewal management | precedes | Customer terms negotiation (`pt:capability/customer-terms-negotiation`) | Stage 1 before stage 4; a renewal is brought to be agreed there (that contract's precondition 2). Not `requires`: that precondition also holds for a qualified opportunity |
| Renewal management | precedes | Customer contract register (`pt:capability/customer-contract-register`) | Stage 1 before stage 6: the register is updated with the renewed terms. Mere order in this journey |
| Renewal management | precedes | Subscription order handling (`pt:capability/subscription-order-handling`) | Outside the journey above: stage 1 before stage 4 of `pt:journey/contract-amendment`, where the subscription is renewed once the amendment is signed. Mere order (journey map, "Amending a customer contract for renewal or expansion"; graph edge of the same basis) |

Not reported: an edge with Renewal and licence tracking (`mgmt:capability/renewal-and-licence-tracking`) or Team vendor management (`pt:capability/team-vendor-management`). All three are at stage 1, but for different contracts (a customer's, the corporation's, a team vendor's), as alternatives and not in parallel. None is reported with Renewal and exit advice (`bss:capability/renewal-and-exit-advice`): the journey's stage 2 records that renewal advice is framed for vendors only.

## Links

- Capability entry: [`../capabilities/renewal-management.md`](../capabilities/renewal-management.md)
- Specification: [`../specifications/renewal-management.feature`](../specifications/renewal-management.feature)
- Rules: [`contract-signature-by-delegated-authority-or-the-management-team`](../../../business-support/knowledge-catalog/policies/contract-signature-by-delegated-authority-or-the-management-team.md), [`../policies/team-keeps-its-customer-contract-register.md`](../policies/team-keeps-its-customer-contract-register.md), [`../policies/prices-and-plans-within-the-team-pricing-limit.md`](../policies/prices-and-plans-within-the-team-pricing-limit.md)
- Decisions: Product Team domain map, Customer Experience, Customer success & accounts ("Keeping customers successful, renewals and expansion").
- Cross-domain contracts it relies on: none written. No context-map row carries a renewal to Sales & customer contracts (open question 1). The other side's capability contract is [`customer-terms-negotiation`](customer-terms-negotiation.md).

## Open questions

1. No context-map row carries a renewal from Customer success & accounts to Sales & customer contracts, the renewal date from Pricing & subscriptions, or the register's terms and the plans and prices to Customer success & accounts.
2. How far ahead a renewal is prepared and what notice of a renewal a customer is owed. No legal point is stated; US federal and state law (states not listed), Canadian federal and provincial law and the customer contracts would bear on it and no source is in the RAG.
3. Whether a subscription that renews under the plan's rules with no conversation passes through this capability.
4. Who decides, for the team, not to renew a customer.
5. What follows when a customer changes its mind after the outcome is recorded.
6. Settled (context map, Business Support row "Advice on what a contract obliges ... and on customer renewals"): the team may ask Business Support (Contract support) for advice on a customer renewal.
7. Personal data: contact persons at the customer; no privacy requirement is published to this subdomain.
