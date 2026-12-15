---
id: pt:catalog/capability/analytics-data-preparation
status: accepted
steward: pt:role/business-analyst
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [pt:capability/analytics-data-preparation]
sources:
  - ontologies/product-team/knowledge-graph/graph.yaml
  - ontologies/product-team/domain-models/domain-map.md (Go-to-Market, Business analytics)
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/product-team/domain-models/journey-map.md
  - ontologies/business-support/domain-models/journey-map.md
  - bss:catalog/policy/marketing-and-analytics-methods-and-training-only
  - bss:catalog/policy/privacy-requirements-published-once-for-every-team
  - bss:catalog/contract/analytics-method-library
  - pt:catalog/contract/customer-analysis
  - pt:catalog/contract/usage-analysis
  - pt:catalog/contract/commercial-results-reporting
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Go-to-Market 8)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Go-to-Market 19)
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Marketing & Analytics Enablement 11)
---

# Analytics data preparation

Frames the questions an analysis must answer, and collects and prepares the usage, customer and commercial data it needs. (Graph description; candidate capability, `props.basis: proposal`.)

## Where it sits

Business analytics subdomain, Go-to-Market domain, Product Team: "The team's own analysis of usage, customers and results" (domain map). (A subdomain says where the responsibility lives; it does not act.) The graph relates it to three Business Support subdomains: Business analytics methods & training ("source of analytics methods and data-use guidance"), Data governance & stewardship ("governance of the data that may be used") and Privacy & data protection ("the privacy requirements for customer data"). Only the first has a context-map row into the team ("Business analytics | analytics methods, training | Into the Product Team"); none lands data governance or privacy requirements in Business analytics (open question 2).

## Roles

- Accountable: Business analyst (`pt:role/business-analyst`).
- Contributing: none recorded in the graph. In the journeys, the question is framed with the role that needs the analysis (Roadmap steward, Customer insight steward in *Answering a request for analysis*, stage 1; Product marketer and Account executive in the marketing and channel journeys), and Business Support's Analytics methods steward is named beside it in *Reporting commercial results*, stage 1.

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate. Mode: AI-assisted, with deterministic as a secondary mode. Provider: in-house. Reason given in the graph: framing the question an analysis must answer needs a person who knows the decision; collecting and preparing the data is programmable.

*Proposed* (shape only): what this capability hands on is called the **prepared data** for an **analysis question**. "Prepared data (for analysis)" is already a Product Team glossary term.

## Starts when

A role in the team needs an analysis: a request for analysis (`pt:journey/analysis-request`, stage 1), a reporting cycle (`pt:journey/commercial-results-reporting`, stage 1), a channel review (`pt:journey/sales-channel-review`, stage 1), the measurement of a campaign (`pt:journey/marketing-campaign`, stage 6) or of the support service (`pt:journey/support-service-review`, stage 1); or the team applies a shared analytics method to its own analysis (`bss:journey/analytics-method-lifecycle`, stage 5; `bss:journey/method-application-help`, stage 3).

## Ends when

The analysis question is recorded as a person framed it, and the data it needs is prepared and recorded for that question, with the analytics method and version used, ready for the analysis capabilities (Usage analysis, Customer analysis, Marketing effectiveness analysis, Channel performance analysis), whose contracts require prepared data.

## Exceptions

Settled by decision:

- **Method and version.** Prepared data records the analytics method and the version used (steward survey, Go-to-Market 8).
- **A method is retired.** The team receives a notice; preparation in progress may finish, marked as done with a retired method (Go-to-Market 8).
- **A data quality problem** is reported with no personal data in the report (Go-to-Market 19).
- **Customer data.** Data is prepared de-identified by default; identifiable customer data only where the customer contract and the applicable US state (or Canadian province) law allow, under Business Support's privacy policy (steward survey, Marketing & Analytics Enablement 11). Which states and provinces apply stays open.

Resting on the sources:

- **No person has framed the question.** Nothing is prepared: framing needs a person who knows the decision (graph, mode reason; candidate).
- **The team prepares its own data.** Business Support supplies methods and training only and prepares no team's data; using a published method needs no approval ([Marketing and analytics: methods and training only](../../../business-support/knowledge-catalog/policies/marketing-and-analytics-methods-and-training-only.md); `bss:catalog/contract/analytics-method-library`, guarantees 1 and 3).
- **Prepared data is not a finding.** Findings come from the analysis capabilities; preparing data decides nothing.

Not settled; each is an open question:

- Which identifiable customer data the applicable state or provincial law and each contract allow (gap in `pt:journey/analysis-request`, stage 2); the de-identified default is settled.
- How a data quality problem found while preparing data is reported (`bss:journey/data-quality-issue`, stage 1; no context-map row).

## Rules it depends on

- [Marketing and analytics: methods and training only](../../../business-support/knowledge-catalog/policies/marketing-and-analytics-methods-and-training-only.md) (Business Support Team, draft).
- [Privacy requirements are published once for every team](../../../business-support/knowledge-catalog/policies/privacy-requirements-published-once-for-every-team.md) (Business Support Team, draft): a constraint the team accepts as given (Product Team context map, design principle 3). None is recorded as published to Business analytics (open question 2).
- No law is stated. What US federal law and the law of the states involved (not listed), then Canadian law, allow in using customer data for analysis is not in the RAG (open question 1).

## Used by

- `bss:journey/analytics-method-lifecycle`, stage 5, "Use of the method by teams for their own analysis".
- `bss:journey/method-application-help`, stage 3, "Application by the team".
- `bss:journey/data-quality-issue` (*Resolving a business data quality problem*), stage 1, "Report of the quality problem".
- `pt:journey/analysis-request`, stage 1, "Framing of the question".
- `pt:journey/commercial-results-reporting`, stage 1, "Framing of questions and preparation of data".
- `pt:journey/sales-channel-review`, stage 1, "Analysis of channel performance".
- `pt:journey/marketing-campaign`, stage 6, "Measurement of effectiveness".
- `pt:journey/support-service-review`, stage 1, "Measurement of support performance and satisfaction".
## Specification

[`../specifications/analytics-data-preparation.feature`](../specifications/analytics-data-preparation.feature)

## Contract

[`../contracts/analytics-data-preparation.md`](../contracts/analytics-data-preparation.md) (draft)

## Open questions

1. **Which customer and usage data may be prepared**, and whether prepared data may name a customer who is a person. Settled in part (steward survey, Marketing & Analytics Enablement 11): de-identified by default, identifiable only where the contract and the applicable state or provincial law allow, under Business Support's privacy policy. Which states apply stays open. The journey gap says it depends on each customer's state or province and contract. What US federal and state law, and Canadian law, require is not in the RAG (the states are not listed). Needs agreement from `bss-data-management-security`.
2. **No context-map row carries data governance or privacy requirements into Business analytics.** The graph relates the capability to Data governance & stewardship and Privacy & data protection; the only Business Support row into the team on privacy lands in Knowledge acquisition & practitioner research.
3. **Billing and revenue data** from Revenue collection & billing operations. Settled (third open register pt3-048, round 3, 10 December 2026): they reach Business analytics on a new one-way row, for the team's own product only, read-only, not as booked revenue, with customer personal data only as Business Support's privacy policy allows (Commercial results reporting entry, its question 2). Still open: the row's cross-domain contract and event.
4. **Data from the team's other domains** (usage from Product Development, accounts from Customer success & accounts, support data from Customer support): no context-map row carries it to Business analytics.
5. **Reporting a data quality problem** to Data governance & stewardship: no context-map row.
6. **The method need** a team's analysis reveals (`bss:journey/analytics-method-lifecycle`, "Comes from"): no context-map row carries it from the team to Business analytics methods & training (already open in `bss:catalog/contract/analytics-method-library`, open question 4).
7. **What the Business analyst records of a framed question**, and whether a requester outside the team (the Management Team) may ask for one.
