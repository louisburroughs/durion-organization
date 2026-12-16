---
id: pt:catalog/contract/customer-account-reviews
status: accepted
steward: pt:role/customer-success-partner
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: pt:capability/customer-account-reviews
graph_nodes: [pt:capability/customer-account-reviews]
sources:
  - pt:catalog/capability/customer-account-reviews
  - pt:catalog/specification/customer-account-reviews
  - pt:catalog/contract/account-health-monitoring
  - pt:catalog/contract/customer-analysis
  - pt:catalog/contract/usage-analysis
  - pt:catalog/contract/customer-contract-register
  - pt:catalog/contract/renewal-management
  - pt:catalog/contract/account-expansion
  - pt:catalog/contract/service-credit-and-refund-decisions
  - pt:catalog/contract/feedback-collection-and-consolidation
  - pt:catalog/policy/team-keeps-its-customer-contract-register
  - bss:catalog/policy/privacy-requirements-published-once-for-every-team
  - ontologies/product-team/domain-models/domain-map.md
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/product-team/domain-models/journey-map.md
  - ontologies/product-team/knowledge-graph/graph.yaml
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Customer Experience 3)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Customer Experience 4)
---

# Customer account reviews: capability contract

Promises a customer and the Customer success partner that a review of the value the customer is getting and what it needs next, or the diagnosis of an account at risk, is held with the customer by a person and ends in a recorded outcome or cause; promises Customer feedback & discovery that the signals it produces are passed on; and promises Renewal management, Account expansion, Service credit and refund decisions and Sales & customer contracts that a review decides nothing that sits with them. Written for `pt:journey/at-risk-account-recovery`, stage 2; *Customer account review cycle* was read for the review itself. It states no law. The grouping of inputs and outputs and the names "review outcome", "follow-up actions" and "diagnosed cause" are *Proposed*.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The account | A customer with Customer success & accounts | Customer success & accounts (handed over as a new account; `pt:catalog/contract/account-health-monitoring`, precondition 1) | *Proposed:* Open: yes where the customer is a person or a contact is named | always |
| *Proposed.* That a review is due or requested | An account review has fallen due or been requested | Open: how often reviews fall due and who may request one are not recorded (open question 1) | no | for a review |
| The at-risk flag | That the account's recorded health shows it at risk, or that a risk was seen in a review (which counts as a flag; steward survey, Customer Experience 4) | Account health monitoring (same subdomain); Customer success partner | *Proposed:* Open, as above | for a diagnosis |
| The customer's agreement to a support case | That the customer agrees a support case be opened for it | External party: customers (context map, section 3: "renewals, reviews") | yes; the customer's contact | to open a support case for the customer |
| *Proposed.* Account health and usage evidence | The account's health with the signals it rests on, usage insights and customer findings | Account health monitoring (same subdomain); Business analytics, Business analyst (*Customer account review cycle*, stage 1; *Recovering an at-risk account*, stage 1). Open: no context-map row from Business analytics (open question 4) | Open (`pt.undecided.customer-data-use-in-analysis`) | always |
| *Proposed.* What a contract obliges | The obligations in the customer's register entry | Sales & customer contracts (customer contract register; graph: read for account reviews). Open: no context-map row (open question 4) | Open, as above | when the review touches the terms |
| The account's support history | Support cases bearing on the risk | Customer support; Support specialist (*Recovering an at-risk account*, stage 2; same domain) | *Proposed:* Open, as above | for a diagnosis, when there is any |
| What the customer says | The value it is getting, what it needs next, or why the account is at risk | External party: customers (context map, section 3: "renewals, reviews") | yes; the customer's contact; held in Customer success & accounts | always |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The review outcome | The value the customer is getting and what it needs next, as recorded after the review | Customer success & accounts (held there); Customer success partner | *Proposed:* Open, as above |
| The follow-up actions | Actions agreed with the customer after a review | Customer success partner; the customer (context map, "renewals, reviews") | *Proposed:* Open, as above |
| The diagnosed cause | Why the account is at risk, as diagnosed with the customer | Customer success partner, for the recovery actions (*Recovering an at-risk account*, stage 3); Customer feedback & discovery (stage 5) | *Proposed:* Open, as above |
| Review signals | What the customer values or needs, an expansion opportunity it shows, or the cause of a risk | Customer feedback & discovery; Customer insight steward (context map, section 1, "renewal & expansion signals"; same domain); Account expansion, Renewal management (same subdomain) | *Proposed:* Open (`pt.undecided.customer-feedback-personal-data`) |
| The recovery actions | Actions agreed with the customer to recover an at-risk account, recorded as review follow-ups | Customer success partner; the customer; Customer training delivery and Support request handling where an action calls on them (same domain) | *Proposed:* Open, as above |
| The result of the recovery actions | What the next review found of the recovery actions | Customer success partner (held with that review's outcome) | *Proposed:* Open, as above |
| A declined review or an accepted risk | That the customer declined a review or diagnosis, or that the team accepted the risk, with the reasons | Held in Customer account reviews; the team is told (steward survey, Customer Experience 3) | *Proposed:* Open, as above |
| A support case raised for the customer | A support case opened with the customer's agreement, marked as raised by Customer success & accounts | Customer support, Support request handling (same domain; Customer Experience 4) | yes; the customer's contact |

## Preconditions

1. The account is with Customer success & accounts (scenario "A review is held with the customer by a person and its outcome is recorded"; made true by New account handover, as in `pt:catalog/contract/account-health-monitoring`, precondition 1).
2. For a review: a review has fallen due or been requested, and the account's health and usage have been prepared as evidence (same scenario; *Customer account review cycle*, stage 1). When a review falls due is Open (open question 1).
3. For a diagnosis: the account has been flagged at risk, by Account health monitoring (guarantee 2 there) or by a risk seen in a review, which counts as a flag (scenarios "The cause of an at-risk account is diagnosed with the customer" and "A risk seen in a review counts as an at-risk flag"; steward survey, Customer Experience 4).
4. To record follow-up actions, recovery actions among them: a review has been held with the customer and its outcome recorded (scenarios "Follow-up actions are agreed with the customer and recorded" and "Recovery actions for an at-risk account are agreed as review follow-ups").
5. To open a support case for the customer: the customer has agreed to it (scenario "Customer success & accounts opens a support case for the customer with its agreement"; Customer Experience 4).

## Guarantees

1. *Proposed.* A review is held with the customer by the Customer success partner; an outcome is recorded only on what was said in it, never from the prepared evidence alone ("A review is held with the customer by a person and its outcome is recorded"; graph mode reason).
2. Follow-up actions agreed with the customer are recorded with the review's outcome ("Follow-up actions are agreed with the customer and recorded"; *Customer account review cycle*, stage 3).
3. The cause of an at-risk account is recorded only as diagnosed with the customer, and the at-risk flag alone is never recorded as the cause ("The cause of an at-risk account is diagnosed with the customer"; `pt:catalog/contract/account-health-monitoring`, guarantee 3).
4. A review agrees no terms, renews or expands nothing, grants no service credit or refund and changes no subscription; what bears on those is passed to the capability where the decision sits ("A review agrees no terms and decides nothing that sits in another capability"; `pt:catalog/contract/renewal-management`, guarantee 4; `pt:catalog/contract/account-expansion`).
5. The signals a review or a diagnosis produces are passed to Customer feedback & discovery ("Signals from a review reach Customer feedback & discovery"; context map, "renewal & expansion signals"; graph `relates_to`).

6. Recovery actions for an at-risk account are agreed with the customer and recorded as follow-ups of the review, and the next review checks their result ("Recovery actions for an at-risk account are agreed as review follow-ups"; "The next review checks the result of recovery actions"; steward survey, Customer Experience 3).
7. A declined review or diagnosis, and a risk the team accepts, are recorded here with their reasons, and the team is told ("A declined review or an accepted risk is recorded with its reasons and the team is told"; Customer Experience 3).
8. A support case is opened for the customer only with its agreement, and is marked as raised by Customer success & accounts ("Customer success & accounts opens a support case for the customer with its agreement"; Customer Experience 4).

It promises nothing about how often reviews are held or which data may be used (open questions 1 and 5).

## Error behaviour

`pt.not-ready.account-not-with-customer-success`, `pt.declined.account-health-flag-is-not-a-decision`, `pt.not-found.customer-contract-not-in-register`, `pt.undecided.customer-data-use-in-analysis` and `pt.undecided.customer-feedback-personal-data` exist. The other codes are new with this contract and are proposed in the notes. No scenario covers the `undecided` rows; they stop and raise the open question.

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| A review or diagnosis is to be held for an account not handed to Customer success & accounts | `pt.not-ready.account-not-with-customer-success` | Nothing is recorded | Has the new account handed over from Sales & customer contracts |
| An outcome, cause or follow-up action is to be recorded and no review or diagnosis has been held with the customer | `pt.not-ready.account-review-not-held` | Nothing is recorded (preconditions 2 to 4) | Has the Customer success partner hold the review with the customer |
| *Proposed.* An outcome is to be recorded from the prepared evidence alone | `pt.not-permitted.account-review-outcome-without-conversation` | No outcome is recorded (guarantee 1) | Has the Customer success partner hold the review |
| The at-risk flag is to be recorded as the cause of the risk | `pt.declined.account-health-flag-is-not-a-decision` | No cause is recorded from the flag (guarantee 3) | Diagnoses the cause with the customer |
| A review is asked to agree terms, renew, expand, grant a credit or refund, or change a subscription | `pt.not-permitted.account-review-agrees-no-terms` | Nothing is agreed, granted or changed (guarantee 4) | Takes it to Renewal management, Account expansion, Service credit and refund decisions or Sales & customer contracts |
| What a contract obliges is looked for and the register holds no entry | `pt.not-found.customer-contract-not-in-register` | Nothing is assumed about the terms | Has the register brought up to date in Sales & customer contracts |
| *Proposed.* A review, its outcome or a diagnosed cause is looked for and none is recorded | `pt.not-found.account-review-not-found` | Nothing is returned | Checks whether the review or diagnosis was held |
| The customer declines to take part in a review or diagnosis | `pt.declined.customer-declined-account-review` | Nothing is recorded as an outcome or cause; the decline is recorded with its reasons and the team is told (guarantee 7) | The team decides whether to accept the risk, which is then recorded here with its reasons |
| A support case is to be opened for the customer and the customer has not agreed (precondition 5) | `pt.not-ready.customer-agreement-to-support-case-missing` | No support case is opened for the customer (guarantee 8) | Asks the customer, or waits for it to raise a request itself |
| *Proposed.* It must be said when a review falls due, or who may request one | `pt.undecided.account-review-frequency` | No review is scheduled on an assumed period | Stops and raises the open question (open question 1) |
| *Proposed.* Usage or customer analysis, or what a contract obliges, is to come from another domain and no context-map row carries it | `pt.undecided.account-review-handover-not-agreed` | Nothing crosses on an unrecorded link | Stops and raises the open question (open question 4) |
| *Proposed.* It must be known which data may be used to prepare a review | `pt.undecided.customer-data-use-in-analysis` | Nothing that names a person is used on an assumed rule | Stops and raises the open question (open question 5) |
| *Proposed.* A recorded outcome, cause or signal would name a person | `pt.undecided.customer-feedback-personal-data` | Nothing that names a person is passed on | Stops and raises the open question (open question 5) |

## Rules enforced

- `pt:catalog/policy/team-keeps-its-customer-contract-register`: the "What a contract obliges" input is read from the register.
- `bss:catalog/policy/privacy-requirements-published-once-for-every-team`: named for the personal-data rows; no requirement is published to Customer success & accounts.
- Guarantees 1 and 3 rest on the graph's mode reason and the journey's stage 2; guarantee 4 on the other capabilities' contracts; guarantee 5 on the context map. No catalog rule states them.

## Related capabilities

Edges within `pt:journey/at-risk-account-recovery` only.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| Account health monitoring (`pt:capability/account-health-monitoring`) | precedes | Customer account reviews | Stage 1 before stage 2: the flag comes before the diagnosis. Not `requires`: a risk seen in a review counts as a flag too (steward survey, Customer Experience 4) |
| Customer analysis (`pt:capability/customer-analysis`) | precedes | Customer account reviews | Stage 1 before stage 2. Mere order: no context-map row brings customer findings to this subdomain |
| Customer account reviews | precedes | Customer training delivery (`pt:capability/customer-training-delivery`) | Recovery actions are agreed here as review follow-ups (Customer Experience 3) and may call for training. Not `requires`: training also starts from other journeys |
| Customer account reviews | triggers | Support request handling (`pt:capability/support-request-handling`) | Customer success & accounts may open a support case for the customer, with its agreement, marked as raised by it (Customer Experience 4) |
| Customer account reviews | precedes | Feedback collection and consolidation (`pt:capability/feedback-collection-and-consolidation`) | Stage 2 before stage 5: the diagnosed cause is passed as a customer signal (that contract, input "The cause of an at-risk account"). Not `requires`: that contract's precondition is met by any source the context map carries |

Not reported: an edge to Account health monitoring at stage 4 (check of the result). The check of the result is made in the next review here (Customer Experience 3), not in Account health monitoring, which records health and judges nothing.

## Links

- Capability entry: [`../capabilities/customer-account-reviews.md`](../capabilities/customer-account-reviews.md)
- Specification: [`../specifications/customer-account-reviews.feature`](../specifications/customer-account-reviews.feature)
- Rules: [`../policies/team-keeps-its-customer-contract-register.md`](../policies/team-keeps-its-customer-contract-register.md), [`privacy-requirements-published-once-for-every-team`](../../../business-support/knowledge-catalog/policies/privacy-requirements-published-once-for-every-team.md)
- Decisions: Product Team domain map, Customer Experience, Customer success & accounts ("Keeping customers successful, renewals and expansion"). No "Decisions from review" row covers account reviews.
- Cross-domain contracts it relies on: none. The signals stay inside the Customer Experience domain, which shares one model; the customer link ("renewals, reviews") is with an external party through an anti-corruption layer. Contract obligations and Business analytics' evidence come on no context-map row (open question 4).

## Open questions

1. How often a regular review falls due, and who may request one.
2. Settled (steward survey, Customer Experience 3): recovery actions are agreed here as review follow-ups, and the next review checks their result.
3. Settled (Customer Experience 3): a declined review, or an accepted risk, is recorded here with its reasons and the team is told.
4. No context-map row carries what a contract obliges from Sales & customer contracts, or usage and customer analysis from Business analytics, to Customer success & accounts. Needs agreement from `pt-go-to-market`.
5. Which data may be used to prepare a review, and whether an outcome, cause or signal may name a person. No law is stated (US federal and state law, states not listed; Canada federal and provincial; no source in the RAG).
6. Whether the Support specialist, who works on the diagnosis at stage 2, needs a graph edge to this capability.
7. Whether the diagnosed cause travels to Customer feedback & discovery on the row "renewal & expansion signals" or a link of its own.
