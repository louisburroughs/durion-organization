---
id: pt:catalog/contract/account-health-monitoring
status: accepted
steward: pt:role/customer-success-partner
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: pt:capability/account-health-monitoring
graph_nodes: [pt:capability/account-health-monitoring]
sources:
  - pt:catalog/capability/account-health-monitoring
  - pt:catalog/specification/account-health-monitoring
  - pt:catalog/contract/new-account-handover
  - pt:catalog/contract/usage-analysis
  - pt:catalog/contract/customer-analysis
  - pt:catalog/contract/product-health-assessment
  - pt:catalog/contract/payment-terms-and-service-suspension
  - pt:catalog/policy/subscription-fees-by-card-on-file-or-prepayment
  - bss:catalog/policy/privacy-requirements-published-once-for-every-team
  - ontologies/product-team/domain-models/domain-map.md
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/product-team/domain-models/journey-map.md
  - ontologies/product-team/knowledge-graph/graph.yaml
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Product Evolution 19)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (pt-096)
---

# Account health monitoring: capability contract

Promises the Customer success partner, and the roles that read account health for renewals, reviews, recovery and the product health review, that each account's health is recorded from the usage and support signals available and that accounts at risk are flagged for review afterwards; and promises customers and the team that a flag decides nothing and that the team takes no step on service stopped for non-payment. Written for `pt:journey/product-health-and-continuity-review`, stage 1; the capability's other journeys were read for inputs. It states no law. The grouping of inputs and outputs and the names "account health" and "at-risk flag" are *Proposed*.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The account | A customer with Customer success & accounts, with its agreed terms | Sales & customer contracts, over the row "new accounts" (`pt:catalog/contract/new-account-handover`) | *Proposed:* Open: yes where the customer is a person or a contact is named | always |
| *Proposed.* Usage and customer evidence | Usage insights and customer findings for the account | Business analytics; Business analyst (graph: "source of the team's usage and customer analysis"). Open: no context-map row (open question 2) | Open (`pt.undecided.customer-data-use-in-analysis`) | Open |
| The account's support history | The account's support cases, as a health signal | Customer support; Support specialist (graph role edge; same domain) | *Proposed:* Open, as above | when there is any |
| The stopped-service status | That central billing has stopped or resumed the account's service for non-payment | Revenue collection & billing operations (Management Team), over the row "Status of service stopped or resumed for non-payment, for the team to see", which lands in Customer support (same domain); Open: where the team reads it (open question 5) | no | when service has been stopped |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| Account health | How well an account is succeeding with the product, with the signals it rests on | Customer success & accounts (held there; Renewal management, Customer account reviews, Account expansion, same subdomain); Customer success partner | *Proposed:* Open, as above |
| The at-risk flag | That an account's health shows it at risk | Customer success partner, for review after it is raised | *Proposed:* Open, as above |
| Account health, for the product health review | The same fact, as a health signal | Product succession & continuity; Continuity steward (*Reviewing product health and continuity*, stage 1; `pt:catalog/contract/product-health-assessment`, input "Other health signals"). Open: no context-map row (open question 3) | *Proposed:* Open, as above |
| Account health, aggregated, for the roadmap | How accounts are doing taken together, without naming a customer or a person | Product roadmap & improvement (steward survey, Product Evolution 19; the row is agreed with `pt-product-evolution`, open register pt-096) | no |

## Preconditions

1. The account is with Customer success & accounts: it has been handed over as a new account (scenario "Each account's health is recorded from its usage and support signals"; made true by `pt:capability/new-account-handover`). Whether the end of onboarding is the starting point instead is Open (open question 6).
2. *Proposed.* To flag an account: its recorded health shows it at risk (scenario "An account at risk is flagged and the Customer success partner reviews the flag afterwards"). What "at risk" means is Open (open question 1).

## Guarantees

1. *Proposed.* Each account's health is recorded with the signals it rests on, without a person approving it first ("Each account's health is recorded from its usage and support signals"; graph description and candidate mode).
2. *Proposed.* An account whose recorded health shows it at risk is flagged, and the Customer success partner can review the flag after it is raised ("An account at risk is flagged and the Customer success partner reviews the flag afterwards"; mode reason, "a role reviews the flags").
3. No renewal, credit, refund, recovery action, off-boarding or contact with the customer follows from a flag alone; each sits in its own capability ("A flag decides nothing for the customer").
4. Where central billing has stopped an account's service for non-payment, the stop is visible in the account's health, and this capability neither stops nor resumes service nor tells the customer ("An account stopped for non-payment shows the stop and the team does not act on billing"; `pt:catalog/policy/subscription-fees-by-card-on-file-or-prepayment`; domain map, Decisions from review).
5. Account health is evidence for the product health review and never the judgement of the product's health, which stays with the Continuity steward ("Account health is evidence for the product health review, not its judgement"; `pt:catalog/contract/product-health-assessment`).
6. Account health crosses into Product roadmap & improvement only aggregated, without personal data: nothing that names a customer or a person goes with it ("Account health reaches the roadmap only aggregated"; steward survey, Product Evolution 19).

It promises nothing about how health is scored, what makes an account at risk, which data may be used, or how often health is read (open questions 1, 4 and 7).

## Error behaviour

`pt.undecided.customer-data-use-in-analysis`, `pt.not-permitted.service-stop-sits-in-central-billing` and `pt.not-found.subscription-payment-terms-not-found` exist. `pt.not-ready.account-not-with-customer-success`, `pt.not-found.account-health-not-found`, `pt.declined.account-health-flag-is-not-a-decision`, `pt.undecided.account-health-criteria` and `pt.undecided.account-health-handover-not-agreed` are new and proposed in the notes. No scenario covers the `undecided` rows; they stop and raise the open question.

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| Health is to be recorded for an account that has not been handed to Customer success & accounts | `pt.not-ready.account-not-with-customer-success` | Nothing is recorded for it | Has the new account handed over from Sales & customer contracts |
| *Proposed.* Account health is looked for and none is recorded for the account | `pt.not-found.account-health-not-found` | Nothing is returned as the account's health | Checks that the account is with Customer success & accounts |
| A flag or a health record is asked to stand as a decision on the account (a renewal, a credit, an off-boarding, a contact) | `pt.declined.account-health-flag-is-not-a-decision` | Nothing is decided (guarantee 3) | Takes it to the capability where the decision sits |
| This capability is asked to stop or resume service for non-payment, or to tell the customer of a stop | `pt.not-permitted.service-stop-sits-in-central-billing` | Nothing is done here (guarantee 4) | Leaves it to Revenue collection & billing operations (Management Team) |
| *Proposed.* The stopped-service status is looked for and none is recorded | `pt.not-found.subscription-payment-terms-not-found` | The account's health shows no stop | Checks the status where Customer support reads it |
| *Proposed.* It must be said what makes an account at risk or how health is scored | `pt.undecided.account-health-criteria` | No account is flagged on an assumed criterion | Stops and raises the open question (open question 1) |
| *Proposed.* It must be known which customer or usage data may be used, or whether health or a flag may name a person | `pt.undecided.customer-data-use-in-analysis` | Nothing that names a person is recorded | Stops and raises the open question (open question 4) |
| *Proposed.* Evidence is to come from Business analytics, or account health is to go to Product succession & continuity, and no context-map row carries it | `pt.undecided.account-health-handover-not-agreed` | Nothing crosses on an unrecorded link | Stops and raises the open question (open questions 2 and 3) |

## Rules enforced

- `pt:catalog/policy/subscription-fees-by-card-on-file-or-prepayment`: guarantee 4.
- `bss:catalog/policy/privacy-requirements-published-once-for-every-team`: named for the data-use row; no requirement is published to Customer success & accounts.
- Guarantees 1 and 2 rest on the graph's description and candidate mode; guarantee 5 on the specification's scenario (decided, approval round 5c) and the Product health assessment contract. No catalog rule states them.

## Related capabilities

Edges within `pt:journey/product-health-and-continuity-review` only.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| Account health monitoring | parallel_with | Product results reporting (`pt:capability/product-results-reporting`) | Both stage 1; neither uses the other's output |
| Account health monitoring | parallel_with | Reliability monitoring (`pt:capability/reliability-monitoring`) | Both stage 1; neither uses the other's output |
| Account health monitoring | parallel_with | Product P&L review (`pt:capability/product-p-l-review`) | Both stage 1; neither uses the other's output |
| Account health monitoring | precedes | Product health assessment (`pt:capability/product-health-assessment`) | Stage 1 before stage 2. Not `requires`: whether account health is an input there is open (that contract, open question 3) |

## Links

- Capability entry: [`../capabilities/account-health-monitoring.md`](../capabilities/account-health-monitoring.md)
- Specification: [`../specifications/account-health-monitoring.feature`](../specifications/account-health-monitoring.feature)
- Rules: [`../policies/subscription-fees-by-card-on-file-or-prepayment.md`](../policies/subscription-fees-by-card-on-file-or-prepayment.md), [`privacy-requirements-published-once-for-every-team`](../../../business-support/knowledge-catalog/policies/privacy-requirements-published-once-for-every-team.md)
- Decisions: Product Team domain map, Decisions from review, "Who stops and resumes service on non-payment, and who tells the customer?"
- Cross-domain contracts it relies on: [`sales-customer-contracts-to-customer-success-accounts-new-accounts`](sales-customer-contracts-to-customer-success-accounts-new-accounts.md) (the account comes in). None is written here: account health crosses to Product succession & continuity and evidence comes from Business analytics on no context-map row.

## Open questions

1. What makes an account at risk, which signals are scored and how.
2. No context-map row carries Business analytics' usage and customer analysis to Customer success & accounts.
3. No context-map row carries account health to Product succession & continuity, though the product health review collects it. Needs agreement from `pt-product-evolution`.
4. Which customer and usage data may be used, and whether health or a flag may name a person. No law is stated (US federal and state law, states not listed; Canada federal and provincial; no source in the RAG).
5. Whether customer success acts on an account stopped for non-payment, and where it reads the stopped-service status.
6. Whether monitoring starts at the hand-over from sales or at the end of onboarding, and whether it ends with off-boarding.
7. How often health is read, and how long it is kept.
