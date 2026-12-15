---
id: pt:catalog/capability/customer-account-reviews
status: accepted
steward: pt:role/customer-success-partner
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [pt:capability/customer-account-reviews]
sources:
  - ontologies/product-team/domain-models/domain-map.md (Customer Experience, Customer success & accounts)
  - ontologies/product-team/domain-models/context-map.md (section 1, "renewal & expansion signals"; section 3, Customers, "renewals, reviews")
  - ontologies/product-team/domain-models/journey-map.md (Customer account review cycle; Recovering an at-risk account)
  - ontologies/product-team/knowledge-graph/graph.yaml
  - pt:catalog/contract/account-health-monitoring
  - pt:catalog/contract/feedback-collection-and-consolidation
  - pt:catalog/contract/account-expansion
  - pt:catalog/contract/renewal-management
  - pt:catalog/contract/customer-contract-register
  - pt:catalog/policy/team-keeps-its-customer-contract-register
  - bss:catalog/policy/privacy-requirements-published-once-for-every-team
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Customer Experience 3)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Customer Experience 4)
---

# Customer account reviews

Holding regular reviews with customers on the value they are getting and what they need next. (Graph description; candidate capability, `props.basis: proposal`.) A review is a conversation between people; what it finds is passed on, and decisions on renewal, expansion, credits or the roadmap sit in their own capabilities.

## Where it sits

Customer success & accounts subdomain, Customer Experience domain, Product Team: "Keeping customers successful, renewals and expansion" (domain map). (A subdomain says where the responsibility lives; it does not act.) The context map gives Customers and this subdomain a two-way link, "renewals, reviews" (section 3), through an anti-corruption layer like every external party; and a link to Customer feedback & discovery, "renewal & expansion signals" (section 1, inside the domain). The graph adds `relates_to` Customer feedback & discovery as the "destination of renewal and expansion signals from reviews".

## Roles

- Accountable: Customer success partner (`pt:role/customer-success-partner`).
- Contributing: Customer insight steward (`pt:role/customer-insight-steward`): "Intake of renewal and expansion signals from reviews".
- In *Recovering an at-risk account*, stage 2, the Support specialist (`pt:role/support-specialist`) works beside the Customer success partner on the diagnosis. The graph gives that role no edge to this capability.

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate. Mode: AI-assisted. Provider: in-house. Reason given in the graph: "Reviews are conversations between people about value and needs; AI prepares the evidence and records the outcome."

## Starts when

- *Customer account review cycle* (`pt:journey/customer-account-review`), stage 2, "Review meeting with the customer": an account review falls due or is requested (journey trigger), once account health and usage have been prepared (stage 1). How often a review falls due is not recorded.
- *Recovering an at-risk account* (`pt:journey/at-risk-account-recovery`), stage 2, "Diagnosis of the cause with the customer": account health signals show a customer at risk (journey trigger; stage 1, Account health monitoring and Customer analysis), or a risk is seen in a customer account review, which counts as an at-risk flag (Decisions from review, steward survey, Customer Experience 4).

## Ends when

- In a review: the review has been held with the customer by the Customer success partner, its outcome is recorded, follow-up actions are agreed with the customer and recorded (*Customer account review cycle*, stage 3), and the signals it produced are passed to Customer feedback & discovery (stage 4; context map, "renewal & expansion signals").
- In a diagnosis: the cause of the risk, as diagnosed with the customer, is recorded, and the recovery actions are agreed with the customer and recorded as follow-ups of the review (*Recovering an at-risk account*, stage 3; steward survey, Customer Experience 3). The next review checks their result (stage 4). A declined review, or a risk the team accepts, is recorded here with its reasons and the team is told.

## Exceptions

Settled by the sources:

- An outcome is to be recorded from prepared evidence alone, with no conversation with the customer. It is not: the graph's mode reason makes the review a conversation between people, with AI preparing the evidence and recording the outcome.
- A flag is taken as the cause. It is not: the at-risk flag decides nothing (`pt:catalog/contract/account-health-monitoring`, guarantee 3), and the cause is diagnosed with the customer (*Recovering an at-risk account*, stage 2).
- A review is asked to agree terms, renew, expand, grant a credit or refund, or change a subscription. It does none of these: renewal sits in Renewal management, expansion in Account expansion, credits and refunds in Service credit and refund decisions, terms in Sales & customer contracts (graph; `pt:catalog/contract/renewal-management`, guarantee 4; `pt:catalog/contract/account-expansion`). A review may show an expansion opportunity, which Account expansion records (that contract, precondition 2).
- An account not handed to Customer success & accounts. It has no account to review (`pt:catalog/contract/account-health-monitoring`, precondition 1).
- **Recovery of an at-risk account** is agreed here: its actions are follow-ups of a customer account review, the next review checks their result, and a declined review or an accepted risk is recorded here with its reasons and the team is told (Decisions from review, steward survey, Customer Experience 3). No separate recovery capability is needed.
- **A risk seen in a review with no at-risk flag** counts as an at-risk flag, and recovery may start from it (Customer Experience 4).
- **A support case raised for the customer.** Customer success & accounts may open a support case for the customer, with the customer's agreement, marked as raised by Customer success & accounts; it is handled in Support request handling (Customer Experience 4).

Not settled; each is an open question:

- How often a review falls due, and who may request one.
- Which customer and usage data may be used to prepare a review, and whether its outcome or signals may name a person.

## Rules it depends on

- [The team keeps its customer contract register](../policies/team-keeps-its-customer-contract-register.md) (draft): what a contract obliges is read from the register (the register's entry names Customer success & accounts as a reader for account reviews).
- [Privacy requirements are published once, for every team, with help to meet them](../../../business-support/knowledge-catalog/policies/privacy-requirements-published-once-for-every-team.md) (Business Support Team, draft): accepted as given; it states no requirement and no law, and neither does this entry.
- That a person holds the review and AI only prepares and records rests on the graph's candidate mode; no rule in a catalog states it.

Jurisdiction: a review handles what a business customer's contacts say and may involve their personal data. Which law applies (US federal law and the law of the US states involved, which are not listed; then Canada, federal and provincial) is not stated here, because the RAG holds no source for it.

## Used by

- `pt:journey/customer-account-review`, stages 2 and 3.
- `pt:journey/at-risk-account-recovery`, stages 2, 3 and 4 (written for stage 2).
- `pt:journey/customer-experience-design`, stage 5 ("Carrying of the design into support, onboarding and success").

## Specification

[`../specifications/customer-account-reviews.feature`](../specifications/customer-account-reviews.feature)

## Contract

[`../contracts/customer-account-reviews.md`](../contracts/customer-account-reviews.md) (draft)

## Open questions

1. How often a regular review falls due, and whether a customer or another role may request one; "regular" is the graph's word and no period is recorded.
2. Settled (steward survey, Customer Experience 3): recovery actions are agreed here as review follow-ups, and the next review checks their result.
3. Settled (Customer Experience 3): a declined review is recorded here with its reasons and the team is told. Still open: whether anything further follows, such as off-boarding if the customer leaves.
4. No context-map row carries what a contract obliges from Sales & customer contracts, or usage and customer analysis from Business analytics, to Customer success & accounts (both read in preparation).
5. Which customer and usage data may be used to prepare a review, and whether a recorded outcome, cause or signal may name a customer contact or a person.
6. Whether the Support specialist's part in the diagnosis needs a graph edge to this capability.
7. How the diagnosed cause reaches Customer feedback & discovery: on the row "renewal & expansion signals" or a link of its own inside the domain (`pt:catalog/contract/feedback-collection-and-consolidation`, input "The cause of an at-risk account").
