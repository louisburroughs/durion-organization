---
id: pt:catalog/capability/support-performance-measurement
status: accepted
steward: pt:role/support-specialist
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [pt:capability/support-performance-measurement]
sources:
  - ontologies/product-team/domain-models/domain-map.md (Customer Experience, Customer support and Customer feedback & discovery)
  - ontologies/product-team/domain-models/context-map.md (section 1, row "questions & complaints"; section 2, Customer Experience shared kernel; section 3, row "support requests")
  - ontologies/product-team/domain-models/journey-map.md
  - ontologies/product-team/knowledge-graph/graph.yaml
  - pt:catalog/contract/support-request-handling
  - pt:catalog/contract/support-issue-pattern-capture
  - pt:catalog/capability/analytics-data-preparation
  - pt:catalog/invariant/consensus-not-voting
  - bss:catalog/policy/marketing-and-analytics-methods-and-training-only
  - bss:catalog/policy/privacy-requirements-published-once-for-every-team
  - bss:catalog/policy/retention-schedule-and-legal-holds-reach-everything
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Customer Experience 5)
  - ontologies/management/domain-models/reviews/open-register-4/BOARD-ANSWERS.md (P-39)
  - ontologies/management/domain-models/reviews/open-register-5/BOARD-ANSWERS.md (P-27)
  - ontologies/management/domain-models/reviews/open-register-5/FINAL-SET.md (pt5-056)
---

# Support performance measurement

Measuring how well support requests and complaints are handled, including customers' satisfaction with the handling and resolution, and using the results to improve support. (Graph description; candidate capability, `props.status: candidate`, `basis: proposal`.) The measures and satisfaction results are evidence for the team: what is changed in support is agreed by the team (see Exceptions).

## Where it sits

Customer support subdomain, Customer Experience domain, Product Team (`pt:subdomain/customer-support`): "Answering customers and guiding resolution, using the product ontology to interpret questions" (domain map). (A subdomain says where the responsibility lives; it does not act.)

The graph relates it to:

- Customer feedback & discovery, as the "destination of satisfaction results as customer signals". Both subdomains are in the Customer Experience domain, which shares one model of customer, account, request and feedback (context map, section 2); the row "questions & complaints" runs between them. No cross-domain contract is needed.
- Business analytics (Go-to-Market domain), as the "source of the team's analysis of support data". No context-map row runs between Customer support and Business analytics in either direction (see Open questions 4; the same gap is recorded in `pt:catalog/capability/analytics-data-preparation`, open question 4).

## Roles

- Accountable: Support specialist (`pt:role/support-specialist`).
- Contributing: Customer insight steward (`pt:role/customer-insight-steward`): "Use of satisfaction results as customer signals".
- In the journeys, beside it: the Business analyst (*Designing and reviewing the support service*, stage 1, with Analytics data preparation). The Business analyst has no edge to this capability.

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate. Mode: deterministic, with AI-assisted as the secondary mode. Provider: in-house. Reason given in the graph: "Measures and satisfaction scores are computed by rules from support records; deciding what to improve takes a person with AI help." The measures are set by P-39 and the rule for each by P-27 (see Exceptions).

## Starts when

Customer support requests have been handled and their resolutions recorded in Customer support (`pt:catalog/contract/support-request-handling`, guarantee 1). In the journeys:

- *Resolving a customer complaint* (`pt:journey/customer-complaint-resolution`), stage 6, "Capture of the complaint as a customer signal": a complaint has been responded to and closed (stage 5).
- *Designing and reviewing the support service* (`pt:journey/support-service-review`), stage 1, "Measurement of support performance and satisfaction": the support service is set up for a product or comes up for review.
- *Designing the customer experience* (`pt:journey/customer-experience-design`), stage 1, "Gathering of customer needs and signals": the team sets out or revisits its customer experience.

## Ends when

The handling of support requests and complaints for a period has been measured, with customers' satisfaction with the handling and resolution, by the measures the team has set; the results are available to the Support specialist for improving support, and the satisfaction results to Customer feedback & discovery as customer signals. Grouping the results as *support performance results* (*Proposed name*) is shape only.

## Exceptions

Settled by the sources:

- The results are asked for as a decision on how support changes, or on the roadmap. They decide nothing: changes to channels, priorities and escalation are agreed by the team (*Designing and reviewing the support service*, stage 5, Consensus decision-making; [consensus, not voting](../invariants/consensus-not-voting.md)), and needs are stated in Customer need synthesis (Customer insight steward's graph role description).
- Business Support is asked to measure the team's support. It does not: Business Support supplies analytics methods and training only, and the team measures its own support ([Marketing and analytics: methods and training only](../../../business-support/knowledge-catalog/policies/marketing-and-analytics-methods-and-training-only.md)).
- **Complaints are reported separately.** A complaint is a support request marked as a complaint in Customer support; this capability reports complaints apart from ordinary requests, including the remedy chosen or the dispute referral, and they are turned into needs in Customer feedback & discovery (Decisions from review, steward survey, Customer Experience 5).
- **The measures** (draft, The Board, 11 December 2026; open register 4, P-39). Five handling measures and one satisfaction measure, computed monthly from the recorded resolutions: time to first response, time to resolution, the share resolved without escalation, the share reopened within 30 days, and the number of complaints (reported apart); and the share of customers satisfied, from one optional question asked after a request is resolved. Results are totals, never name a customer contact, and decide nothing. The team may change the list by consensus.
- **How the measures are computed** (draft, open register 5, P-27, option A). Monthly, over the cases recorded resolved in the month, over the whole team: the two times as medians (from opened to the first reply from a person or an agent; from opened to recorded resolved); the share never escalated out of Customer support; the share reopened within P-39's reopen window (30 days, figure not sourced), against the cases resolved in the month that ends one window earlier; the count of complaints, reported apart; and the share of responses that say satisfied. Not yet set: the satisfaction answer scale, and whether times count business or calendar hours.
- **How satisfaction is gathered** (draft, open register 5, pt5-056; needs evidence, pt5-089). One question per resolved case, asked once when the case is recorded as resolved, in the channel the case was handled in (the support conversation, or the e-mail address on the case); no reminder, no phone call or text message; responses are held only as monthly totals.

Not settled; each is an open question:

- The exact rule for each measure.
- Through which channel the satisfaction question is asked (**needs evidence**: the law on surveying customers and keeping their answers is not checked).
- Support data passing to, or analysis coming back from, Business analytics (no context-map row).
- Whether handling is measured against the service levels promised to a customer, which the contract register in Sales & customer contracts holds (domain map, Decisions from review); no row carries them to Customer support.

## Rules it depends on

- [Consensus, not voting](../invariants/consensus-not-voting.md) (Product Team, draft): results inform the team's decision and decide nothing.
- [Marketing and analytics: methods and training only](../../../business-support/knowledge-catalog/policies/marketing-and-analytics-methods-and-training-only.md) (Business Support Team, draft): the team measures its own support; using a published method needs no approval.
- [Privacy requirements are published once, for every team](../../../business-support/knowledge-catalog/policies/privacy-requirements-published-once-for-every-team.md) (Business Support Team, draft): accepted as given; no requirement for satisfaction responses is published.
- [The retention schedule and legal holds reach everything Durion holds](../../../business-support/knowledge-catalog/policies/retention-schedule-and-legal-holds-reach-everything.md) (Business Support Team, draft): measurement records are records the team keeps itself; no period is recorded.
- That measures are computed by rules with no person approving each result rests on the graph's candidate mode only; no catalog rule states it.

Jurisdiction: satisfaction responses and support records can hold personal data of customer contacts, and asking customers for feedback can be regulated. Which law applies (US federal law and the law of the US states involved, which are not listed; then Canada, federal and provincial) is not stated here, because the RAG holds no source for it.

## Used by

| Journey | Stage |
| --- | --- |
| `pt:journey/customer-complaint-resolution`, Resolving a customer complaint | 6, Capture of the complaint as a customer signal |
| `pt:journey/support-service-review`, Designing and reviewing the support service | 1, Measurement of support performance and satisfaction |
| `pt:journey/customer-experience-design`, Designing the customer experience | 1, Gathering of customer needs and signals |

This entry was written for the first journey; the others were read for inputs and outputs.

## Specification

[`../specifications/support-performance-measurement.feature`](../specifications/support-performance-measurement.feature)

## Contract

[`../contracts/support-performance-measurement.md`](../contracts/support-performance-measurement.md) (draft). No cross-domain contract: the row it uses runs inside the Customer Experience domain, and no row carries support data to Business analytics.

## Open questions

1. **Which measures.** Settled (open register 4, P-39, draft): see Exceptions. The rule for each is settled as draft (open register 5, P-27); the satisfaction answer scale, and whether times count business or calendar hours, are not yet set. Business Support's analytics methods may be used without approval.
2. **How satisfaction is gathered.** Settled as draft (open register 5, pt5-056): see Exceptions; `pt.undecided.satisfaction-gathering-not-agreed` retires. Needs evidence: survey law (pt5-089); if it rules out the channel, the code comes back. No privacy requirement is published for the answers.
3. **Complaints apart from requests.** Settled (steward survey, Customer Experience 5): a complaint is a support request marked as a complaint, and complaints are reported separately, with the remedy chosen or the dispute referral.
4. **Business analytics.** The graph makes Business analytics the source of the team's analysis of support data; no context-map row carries support data to it or analysis back.
5. **Promised service levels.** Whether support handling is measured against service levels promised to a customer in the contract register (Sales & customer contracts); no row runs from that subdomain to Customer support.
6. **Satisfaction results as customer signals.** The row "questions & complaints" names questions and complaints; whether it also carries satisfaction results, or the shared model of the domain is enough, is not recorded.
7. **How long results and satisfaction responses are kept**: no period is published.
8. **The Business analyst** is named in *Designing and reviewing the support service*, stage 1, with no edge to this capability (roles are candidates; parked in the Management domain map's open questions).
