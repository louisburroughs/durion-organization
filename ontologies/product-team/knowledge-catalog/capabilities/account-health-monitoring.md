---
id: pt:catalog/capability/account-health-monitoring
status: accepted
steward: pt:role/customer-success-partner
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [pt:capability/account-health-monitoring]
sources:
  - ontologies/product-team/domain-models/domain-map.md (Customer Experience, Customer success & accounts; Decisions from review, non-payment)
  - ontologies/product-team/domain-models/context-map.md (section 1, "new accounts"; section 4, Management Team, "Status of service stopped or resumed for non-payment")
  - ontologies/product-team/domain-models/journey-map.md
  - ontologies/management/domain-models/journey-map.md (Stopping and resuming service for non-payment, stage 4)
  - ontologies/product-team/knowledge-graph/graph.yaml
  - pt:catalog/contract/new-account-handover
  - pt:catalog/contract/usage-analysis
  - pt:catalog/contract/customer-analysis
  - pt:catalog/contract/product-health-assessment
  - pt:catalog/contract/renewal-management
  - pt:catalog/policy/subscription-fees-by-card-on-file-or-prepayment
  - bss:catalog/policy/privacy-requirements-published-once-for-every-team
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Product Evolution 19)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (pt-096)
---

# Account health monitoring

Tracking how well each customer account is succeeding with the product and spotting accounts at risk. (Graph description; candidate capability, `props.basis: proposal`.) It records and flags; it decides nothing for the customer.

## Where it sits

Customer success & accounts subdomain, Customer Experience domain, Product Team: "Keeping customers successful, renewals and expansion" (domain map). (A subdomain says where the responsibility lives; it does not act.) The graph marks it `basis: proposal`. Its usage and customer evidence comes from Business analytics (graph: "source of the team's usage and customer analysis"), for which no context-map row exists (open question 2).

## Roles

- Accountable: Customer success partner (`pt:role/customer-success-partner`).
- Contributing: Support specialist (`pt:role/support-specialist`): "Support history of the account as a health signal".
- In *Reviewing product health and continuity*, stage 1, the Continuity steward collects health signals beside it; in *Recovering an at-risk account*, stage 1, the Business analyst works beside it. The graph gives neither role an edge to this capability.

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate. Mode: AI-autonomous (secondary: deterministic). Provider: in-house. Reason given in the graph: scoring accounts from usage and support signals and flagging those at risk needs no person per case; a role reviews the flags.

## Starts when

An account is with Customer success & accounts: a won customer has been handed over (context map, "new accounts"; `pt:catalog/contract/new-account-handover`), or onboarding hands the customer to customer success (*Onboarding a new customer*, stage 8; when onboarding ends is not defined there). Monitoring then continues for as long as the account is a customer. In the journeys it is read:

- *Reviewing product health and continuity* (`pt:journey/product-health-and-continuity-review`), stage 1, "Collection of results and health signals".
- *Renewing a customer*, stage 1; *Customer account review cycle*, stage 1; *Recovering an at-risk account*, stages 1 (detection) and 4 (check of the result).
- *Answering a customer whose service is stopped for non-payment*, stage 3, and the Management Team's *Stopping and resuming service for non-payment*, stage 4 ("Visibility of the stop to the Product Team").

## Ends when

For each reading: the account's health is recorded from the signals available, any account whose signals show it at risk is flagged, and the Customer success partner can review the flags. The monitoring of an account ends when the customer is off-boarded (*Proposed*; no source states it).

## Exceptions

Settled by the sources:

- An account's service has been stopped for non-payment. The account's health shows it, and the team takes no step on billing: service is stopped and resumed, and the customer told, in Revenue collection & billing operations; "the Product Team does not act but can see what has happened to its customers" (domain map, Decisions from review; [subscription fees rule](../policies/subscription-fees-by-card-on-file-or-prepayment.md)).
- A flag is treated as a decision on the account. It is not: renewal, expansion, a credit or refund, recovery actions and off-boarding each sit in their own capability with their own approvals (graph; *Recovering an at-risk account*, stages 2 to 4).
- Account health is asked for as the product's health. It is not: the health judgement of the product is the Continuity steward's, in Product health assessment (`pt:catalog/contract/product-health-assessment`; glossary, *Health judgement*).

- **Account health reaches the roadmap only aggregated.** It crosses into Product roadmap & improvement aggregated, without personal data (steward survey, Product Evolution 19; `pt-product-evolution` agrees to the context-map row, open register pt-096).

Not settled; each is an open question:

- What makes an account at risk, and how health is scored.
- Which customer and usage data may be used, and whether a flag may name a person.
- How account health reaches Product succession & continuity, and Business analytics' evidence reaches this capability.
- Whether customer success acts on a stopped account (gap in *Answering a customer whose service is stopped for non-payment*, stage 3).

## Rules it depends on

- [Subscription fees are paid by card on file or prepayment; non-payment stops service, and central billing does the stopping](../policies/subscription-fees-by-card-on-file-or-prepayment.md) (draft).
- [Privacy requirements are published once, for every team, with help to meet them](../../../business-support/knowledge-catalog/policies/privacy-requirements-published-once-for-every-team.md) (Business Support Team, draft): accepted as given; it states no requirement and no law, and neither does this entry.
- That accounts are scored and flagged with no person per case, and that the flags are reviewed afterwards, rests on the graph's candidate mode only; no rule in a catalog states it.

Jurisdiction: scoring customer accounts uses customer data and may involve customer contacts' personal data. Which law applies (US federal law and the law of the US states involved, which are not listed; then Canada, federal and provincial) is not stated here, because the RAG holds no source for it.

## Used by

- `pt:journey/product-health-and-continuity-review`, stage 1.
- `pt:journey/customer-renewal`, stage 1; `pt:journey/customer-account-review`, stage 1; `pt:journey/at-risk-account-recovery`, stages 1 and 4.
- `pt:journey/customer-onboarding`, stage 8; `pt:journey/stopped-service-enquiry`, stage 3.
- `mgmt:journey/non-payment-stop-and-resume`, stage 4.

## Specification

[`../specifications/account-health-monitoring.feature`](../specifications/account-health-monitoring.feature)

## Contract

[`../contracts/account-health-monitoring.md`](../contracts/account-health-monitoring.md) (draft)

## Open questions

1. What makes an account at risk, which signals are scored and how; no criteria are recorded.
2. No context-map row carries Business analytics' usage and customer analysis to Customer success & accounts (the graph edge exists; the Customer analysis contract lists it as "graph only; no row").
3. No context-map row carries account health from Customer success & accounts to Product succession & continuity, although *Reviewing product health and continuity* collects it at stage 1 (`pt:catalog/contract/product-health-assessment`, open question 3).
4. Which customer and usage data may be used, and whether health or a flag may name a customer contact or a person.
5. Whether customer success acts on an account stopped for non-payment, and whether the stopped-service status reaches this capability through Customer support (where the context-map row lands) or directly.
6. Whether monitoring of an account starts at the hand-over from sales or at the end of onboarding, and whether it ends with off-boarding.
7. How often account health is read, and how long it is kept.
