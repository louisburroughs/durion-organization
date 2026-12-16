---
id: pt:catalog/contract/account-expansion
status: accepted
steward: pt:role/customer-success-partner
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: pt:capability/account-expansion
graph_nodes: [pt:capability/account-expansion]
sources:
  - pt:catalog/capability/account-expansion
  - pt:catalog/specification/account-expansion
  - pt:catalog/contract/customer-terms-negotiation
  - pt:catalog/contract/subscription-order-handling
  - pt:catalog/contract/customer-analysis
  - pt:catalog/policy/prices-and-plans-within-the-team-pricing-limit
  - bss:catalog/policy/contract-signature-by-delegated-authority-or-the-management-team
  - ontologies/product-team/domain-models/domain-map.md
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/product-team/domain-models/journey-map.md
  - ontologies/product-team/knowledge-graph/graph.yaml
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Customer Experience 2)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Go-to-Market 15)
  - ontologies/management/domain-models/reviews/open-register/register-product-team.md (pt-079)
---

# Account expansion: capability contract

Promises a customer that an opportunity to use more of the product is put to it by a person, on that person's decision, and never on computed findings alone; and promises Sales & customer contracts and Pricing & subscriptions that account expansion agrees no terms, signs nothing, sets no price and changes no subscription. Every opportunity ends accepted and brought to be agreed, or closed. It states no law. The grouping of inputs and outputs, and the names "expansion opportunity" and "expansion proposal", are *Proposed*.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| What shows the opportunity | An account review, a usage pattern or a customer request | Customer success & accounts (account reviews; same subdomain); Business analytics (usage and customer analysis; Open: no context-map row to this subdomain); external party: customers (context map, section 3, "renewals, reviews") | *Proposed:* Open: yes where the customer is a person, a contact is named or usage is that of named users | always |
| *Proposed.* The current terms | What the customer's signed contract and subscription now cover | Sales & customer contracts (customer contract register). Open: no context-map row | Open, as above | to make a proposal |
| The plans and prices | The plans and prices the team has set | Pricing & subscriptions. Open: no context-map row to this subdomain | no | to make a proposal |
| The decision to pursue | Pursue, or do not pursue | Customer success partner | no | always |
| What the customer answers | Accepts or declines the proposal, and what more it needs or why it declines | External party: customers | yes; the customer's contact; held in Customer success & accounts | when a proposal was made |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The expansion opportunity | That a customer could use more of the product, and what shows it | Customer success partner | *Proposed:* Open, as above |
| The expansion proposal | What is proposed to the customer, on the set plans and prices; not agreed terms | External party: customers, through the Customer success partner | *Proposed:* Open, as above |
| The expansion to be agreed | That the customer accepts the proposal, and what was proposed | Sales & customer contracts (Account executive; Customer terms negotiation, input "The terms to agree"). Open: no context-map row carries it | *Proposed:* Open, as above |
| That the opportunity is closed | A fact about the opportunity, and whether it was not pursued or declined | Customer success & accounts | no |
| Expansion signals | What more the customer needs, or why it declines | Customer feedback & discovery (context map, section 1: "renewal & expansion signals"; same domain) | *Proposed:* Open: whether signals name a person is not recorded |
| The request for setup on an expansion | That the changed subscription needs new configuration, data migration or integration | Customer onboarding & education, Onboarding specialist, who confirms the scope (same domain; steward survey, Customer Experience 2; `pt:catalog/contract/customer-onboarding`, precondition 5) | *Proposed:* Open, as above |

## Preconditions

1. The customer is an existing customer with a signed contract in the customer contract register (graph description, "an existing customer"; `pt:capability/customer-contract-register`).
2. An opportunity is recorded: an account review, a usage pattern or a customer request shows it (scenario "An identified opportunity is pursued only by a person's decision").
3. To put a proposal to the customer: the Customer success partner has decided to pursue the opportunity, and the team has set its plans and prices (same scenario; scenario "A proposal the customer accepts is brought to be agreed, and agrees nothing itself").
4. To bring an expansion to be agreed: the customer has accepted the proposal (same scenario).

## Guarantees

1. *Proposed.* An opportunity is pursued with the customer only on the Customer success partner's decision; an opportunity identified from usage alone is put to no customer ("An identified opportunity is pursued only by a person's decision"; rests on the candidate mode).
2. A proposal is made on the plans and prices the team has set ("A proposal the customer accepts is brought to be agreed, and agrees nothing itself").
3. An expansion the customer accepts is brought to Sales & customer contracts to be agreed (same scenario).
4. Account expansion agrees no terms, signs no contract, sets no price and changes no subscription (same scenario).
5. Every recorded opportunity ends in one of two ways: accepted and brought to be agreed, or closed; nothing is brought to Sales & customer contracts for a closed opportunity ("An opportunity that is not pursued or not accepted is closed").
6. Expansion signals are passed to Customer feedback & discovery ("Expansion signals reach Customer feedback & discovery").
7. Setup is asked of Customer onboarding & education only for an expansion that needs new configuration, data migration or integration, and is agreed before the subscription changes; one that needs none is not sent to setup ("Setup for an expansion is asked of Customer onboarding & education only when the expansion needs it"; steward survey, Customer Experience 2 and Go-to-Market 15).
8. A self-service upgrade within the plan's rules goes straight to Subscription order handling and is not recorded as an expansion opportunity here ("A self-service upgrade goes straight to Subscription order handling"; steward survey, Go-to-Market 15).
9. An expansion that falls at a renewal is brought to Sales & customer contracts as one request with the renewal ("An expansion at a renewal is one request"; Go-to-Market 15).
10. An opportunity ends on signature and the subscription change, or on failure; pursuing an expansion that commits the team's capacity needs the team's consensus first ("An expansion that commits the team's capacity needs the team's consensus"; Go-to-Market 15).

## Error behaviour

`pt.not-found.customer-contract-not-in-register`, `pt.not-ready.prices-and-plans-not-set` and `pt.not-permitted.agreed-terms-not-a-signed-contract` exist; the other codes are new with this contract and are proposed in the notes. No scenario covers the `undecided` rows; they stop and raise the open question.

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| An opportunity is to be recorded for a customer with no signed contract in the register | `pt.not-found.customer-contract-not-in-register` | No expansion opportunity is recorded; a prospect is a sales opportunity | Takes a prospect to Opportunity management, or has the register brought up to date |
| A decision, a proposal or an outcome is asked for and no opportunity is recorded | `pt.not-ready.no-expansion-opportunity` | Nothing is put to the customer | Records the opportunity and what shows it first |
| *Proposed.* A proposal is to be put to the customer and the Customer success partner has not decided to pursue the opportunity | `pt.not-ready.expansion-pursuit-not-decided` | Nothing is put to the customer (guarantee 1) | Has the Customer success partner decide |
| A proposal is to be made and the team has set no plans and prices | `pt.not-ready.prices-and-plans-not-set` | Nothing is proposed | Has the prices and plans set (Pricing & subscriptions) |
| An expansion is to be brought to be agreed and the customer has not accepted a proposal | `pt.not-ready.expansion-proposal-not-accepted` | Nothing is brought to Sales & customer contracts (precondition 4) | Waits for the customer's answer, or closes the opportunity |
| Something is asked of an opportunity that is closed | `pt.declined.expansion-opportunity-closed` | The opportunity stays closed (guarantee 5) | Records a new opportunity if one is shown again |
| Account expansion is asked to agree terms, sign, set a price or change the subscription | `pt.not-permitted.expansion-agrees-no-terms` | No terms are agreed, nothing is signed, no price is set and no subscription changes (guarantee 4) | Takes terms to Customer terms negotiation, the contract to Contract signature routing, the subscription to Subscription order handling, a price to Price setting |
| An accepted proposal is to be treated as agreed terms or a signed contract | `pt.not-permitted.agreed-terms-not-a-signed-contract` | Nobody is bound | Takes the final contract to Contract signature routing |
| *Proposed.* An opportunity is looked for and none is recorded | `pt.not-found.expansion-opportunity-not-found` | Nothing is returned | Checks whether an opportunity was recorded |
| *Proposed.* The opportunity needs something no set plan offers, and no rule says what follows | `pt.undecided.expansion-beyond-set-plans` | Nothing is proposed on an assumed plan or price | Stops and raises the open question (open question 3) |
| *Proposed.* It must be said what use of a customer's usage data to propose an expansion is permitted, and no rule says | `pt.undecided.usage-data-for-expansion` | Nothing is assumed permitted | Stops and raises the open question (open question 4) |
| *Proposed.* The expansion or the analysis behind it is to cross between subdomains of different domains and no agreed message carries it | `pt.undecided.expansion-handover-not-agreed` | Nothing passes on an unrecorded link | Stops and raises the open question (open question 1) |
| *Proposed.* The customer withdraws after accepting a proposal | `pt.withdrawn.customer-withdrew-expansion` | Nothing further is brought to be agreed. Open: what else follows | Open (open question 6) |

## Rules enforced

- `bss:catalog/policy/contract-signature-by-delegated-authority-or-the-management-team`: guarantee 4 and the not-permitted errors.
- `pt:catalog/policy/prices-and-plans-within-the-team-pricing-limit`: precondition 3 and guarantees 2 and 4 (no price is set here).
- Guarantee 1 rests on the graph's candidate mode and its reason, and on the Customer analysis contract's promise that findings decide nothing; no rule in a catalog states it.
- Guarantee 6 rests on the context map ("renewal & expansion signals"); not yet a catalog rule.

## Related capabilities

Report only; proposed, not in a graph. Edges to capabilities of `pt:journey/contract-amendment`.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| Account expansion | precedes | Customer terms negotiation (`pt:capability/customer-terms-negotiation`) | Stage 1 before stage 2; an expansion is brought to be agreed there (that contract's precondition 2). Not `requires`: that precondition also holds for a qualified opportunity or a renewal |
| Account expansion | precedes | Subscription order handling (`pt:capability/subscription-order-handling`) | Stage 1 before the change of the subscription, which is now stage 5 (additional setup is stage 4; open register, pt-079): the subscription is changed there once the amendment is signed. Mere order |
| Account expansion | triggers | Customer onboarding (`pt:capability/customer-onboarding`) | Customer success & accounts asks for setup on an expansion that needs it, agreed before the subscription changes at stage 5 (steward survey, Customer Experience 2 and Go-to-Market 15). Proposed; journey `pt:journey/account-expansion`, not the journey this contract was written for |

Not reported: an edge with Renewal management (`pt:capability/renewal-management`). Both are at stage 1, but as alternatives (a renewal, or an expansion), not in parallel; an expansion at a renewal is one request with it (steward survey, Go-to-Market 15).

## Links

- Capability entry: [`../capabilities/account-expansion.md`](../capabilities/account-expansion.md)
- Specification: [`../specifications/account-expansion.feature`](../specifications/account-expansion.feature)
- Rules: [`contract-signature-by-delegated-authority-or-the-management-team`](../../../business-support/knowledge-catalog/policies/contract-signature-by-delegated-authority-or-the-management-team.md), [`../policies/prices-and-plans-within-the-team-pricing-limit.md`](../policies/prices-and-plans-within-the-team-pricing-limit.md)
- Decisions: Product Team domain map, Customer Experience, Customer success & accounts ("Keeping customers successful, renewals and expansion").
- Cross-domain contracts it relies on: none written. No context-map row carries an expansion to Sales & customer contracts (open question 1). The other side's capability contract is [`customer-terms-negotiation`](customer-terms-negotiation.md).

## Open questions

1. No context-map row carries an expansion from Customer success & accounts to Sales & customer contracts, or usage and customer analysis from Business analytics to Customer success & accounts.
2. Settled (steward survey, Go-to-Market 15): such an upgrade goes straight to Subscription order handling.
3. What follows when an opportunity needs something no set plan offers.
4. What use of a customer's usage data to propose an expansion is permitted. No legal point is stated; US federal and state law (states not listed), Canadian federal and provincial law and the customer contracts would bear on it and no source is in the RAG.
5. Settled (Go-to-Market 15): the team's consensus is needed to pursue an expansion that commits the team's capacity. Still open: which expansions commit capacity, and where the consensus is recorded. (Which expansions need setup is settled: Customer Experience 2.)
6. What follows when a customer accepts and then withdraws.
7. Settled (Go-to-Market 15): one request with the renewal.
