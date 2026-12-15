---
id: pt:catalog/capability/feedback-collection-and-consolidation
status: accepted
steward: pt:role/customer-insight-steward
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [pt:capability/feedback-collection-and-consolidation]
sources:
  - ontologies/product-team/domain-models/domain-map.md (Customer Experience, Customer feedback & discovery)
  - ontologies/product-team/domain-models/context-map.md (section 1, rows "questions & complaints", "renewal & expansion signals", "feedback & needs"; section 2, Customer Experience shared kernel; section 3, external parties)
  - ontologies/product-team/domain-models/journey-map.md
  - ontologies/product-team/knowledge-graph/graph.yaml
  - pt:catalog/contract/customer-off-boarding
  - pt:catalog/capability/customer-discovery-research
  - bss:catalog/policy/privacy-requirements-published-once-for-every-team
  - bss:catalog/policy/retention-schedule-and-legal-holds-reach-everything
  - ontologies/management/domain-models/reviews/open-register-2/confirm-apply/ROUND-2-OUTCOME.md (Q-140)
---

# Feedback collection and consolidation

Gathering questions, complaints and signals from support, accounts and customers into one body of feedback. (Graph description; candidate capability, `props.basis: map`.) It states no need for the roadmap and decides nothing: turning the feedback into stated needs is Customer need synthesis (`pt:capability/customer-need-synthesis`, same subdomain).

## Where it sits

Customer feedback & discovery subdomain, Customer Experience domain, Product Team: "Turning questions, complaints and signals into needs for the roadmap" (domain map). (A subdomain says where the responsibility lives; it does not act.) Its sources sit in the same domain, which shares one model of customer, account, request and feedback (context map, section 2, "Customer Experience | Shared kernel"): Customer support ("questions & complaints") and Customer success & accounts ("renewal & expansion signals"), both rows of the context map, section 1.

## Roles

- Accountable: Customer insight steward (`pt:role/customer-insight-steward`).
- Contributing: Support specialist (`pt:role/support-specialist`): "Questions and complaints from support cases".
- Contributing: Customer success partner (`pt:role/customer-success-partner`): "Renewal and expansion signals from accounts".
- In *Reviewing whether an improvement achieved its aim* (stage 3) the Business analyst and the Support specialist work beside it; in *Agreeing the product roadmap* (stage 2) the Roadmap steward does.

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate. Mode: AI-autonomous. Provider: in-house. Reason given in the graph: gathering, deduplicating and merging feedback from several sources is collection and classification that AI can run unattended.

## Starts when

A question, complaint or signal reaches Customer feedback & discovery from one of its sources. In the journeys:

- *Off-boarding a customer* (`pt:journey/customer-off-boarding`), stage 6: the reasons a departing customer gives in the exit conversation, which Customer off-boarding records and passes on (`pt:catalog/contract/customer-off-boarding`, guarantee 7).
- *Renewing a customer*, stage 5, and *Customer account review cycle*, stage 4: renewal and expansion signals.
- *Recovering an at-risk account*, stage 5: the cause of the risk, passed as a customer signal.
- *Turning customer feedback into roadmap needs*, stage 1 (with Support issue pattern capture), and stage 5 (feedback on delivered improvements).
- *Agreeing the product roadmap*, stage 2, and *Reviewing whether an improvement achieved its aim*, stage 3: the body of feedback is gathered for the round.

Feedback straight from customers: the graph description names "customers" as a source, but no context-map row connects Customers with Customer feedback & discovery (open question 2).

## Ends when

The item is part of the one body of feedback, merged with what was already there where it is the same, with where it came from kept (*Proposed* shape), and is available to Customer need synthesis. It does not cross to Product roadmap & improvement on its own: consolidated feedback reaches the roadmap only through the needs Customer need synthesis states, over the row "feedback & needs" (open register 2, Q-140, confirmed by The Board on 10 December 2026).

## Exceptions

Settled by the sources:

- Feedback is asked for as a stated need for the roadmap. It is not one: needs are stated in Customer need synthesis (graph descriptions of both capabilities; Customer insight steward's role description, "turning ... signals into stated customer needs").
- Feedback is asked to decide or order the roadmap. It decides nothing: the roadmap is a collective decision (context map, "The roadmap is a collective decision"; `pt:catalog/invariant/consensus-not-voting`), and the Customer insight steward has no authority over roadmap decisions (role description).
- Customer feedback is to be deleted or kept. The retention schedule and legal holds reach "the records each team keeps itself" and customer data inside a product ([retention rule](../../../business-support/knowledge-catalog/policies/retention-schedule-and-legal-holds-reach-everything.md)); no period for feedback is recorded (open question 4).

Not settled; each is an open question:

- Feedback arrives straight from a customer, not through support or an account.
- Feedback names a customer contact or a person, or carries what a person said in confidence.
- Feedback reveals a support matter, an incident or a complaint not yet with Customer support.
- A customer asks that what it said not be used.

## Rules it depends on

- [Privacy requirements are published once, for every team, with help to meet them](../../../business-support/knowledge-catalog/policies/privacy-requirements-published-once-for-every-team.md) (Business Support Team, draft): accepted as given. The policy states no requirement and no law, and neither does this entry.
- [The retention schedule and legal holds reach everything Durion holds](../../../business-support/knowledge-catalog/policies/retention-schedule-and-legal-holds-reach-everything.md) (Business Support Team, draft).
- [Consensus, not voting](../invariants/consensus-not-voting.md) (draft): the feedback informs the roadmap and does not decide it.
- That collection runs with no person approving each item rests on the graph's candidate mode only; no rule in a catalog states it.

Jurisdiction: feedback can hold personal data of customer contacts. Which law applies (US federal law and the law of the US states involved, which are not listed; then Canada, federal and provincial) is not stated here, because the RAG holds no source for it.

## Used by

- `pt:journey/customer-off-boarding` (*Off-boarding a customer*), stage 6, "Exit conversation and capture of reasons for leaving".
- `pt:journey/roadmap-cycle` (*Agreeing the product roadmap*), stage 2, "Gathering of customer needs and feedback".
- `pt:journey/feedback-to-roadmap` (*Turning customer feedback into roadmap needs*), stages 1 and 5.
- `pt:journey/customer-renewal`, stage 5; `pt:journey/customer-account-review`, stage 4; `pt:journey/at-risk-account-recovery`, stage 5.
- `pt:journey/improvement-outcome-review`, stage 3.

## Specification

[`../specifications/feedback-collection-and-consolidation.feature`](../specifications/feedback-collection-and-consolidation.feature)

## Contract

[`../contracts/feedback-collection-and-consolidation.md`](../contracts/feedback-collection-and-consolidation.md) (draft). Cross-domain: [`customer-feedback-discovery-to-product-roadmap-improvement-feedback-needs`](../contracts/customer-feedback-discovery-to-product-roadmap-improvement-feedback-needs.md) (draft).

## Open questions

1. Whether a role reviews the consolidated feedback after it is recorded, and which. The mode reason says AI can run it unattended and names no review; the Customer insight steward is accountable.
2. No context-map row connects Customers with Customer feedback & discovery, although the graph description names customers as a source; customers reach Customer support ("support requests") and Customer success & accounts ("renewals, reviews"). Whether customers give feedback here directly is not recorded (the same gap as `pt:catalog/capability/customer-discovery-research`, open question 4).
3. Whether consolidated feedback may name a customer or a person. *Proposed*: feedback is consolidated by kind of problem and source, and what names a person stays where it was recorded. No privacy requirement is published to Customer feedback & discovery.
4. How long feedback is kept, and what happens when a customer asks that what it said not be used.
5. What happens when feedback reveals a support matter, an incident or a complaint not yet with Customer support: no context-map row runs from Customer feedback & discovery to Customer support.
6. Whether the reasons for leaving are carried by the row "renewal & expansion signals" (the glossary's *Renewal signals* include "why it leaves") or by a link of their own; both sides are in one domain, so nothing is blocked.
