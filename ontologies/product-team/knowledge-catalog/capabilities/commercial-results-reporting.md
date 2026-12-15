---
id: pt:catalog/capability/commercial-results-reporting
status: accepted
steward: pt:role/business-analyst
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [pt:capability/commercial-results-reporting]
sources:
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Go-to-Market 8)
  - ontologies/product-team/domain-models/domain-map.md (Go-to-Market, Business analytics)
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/product-team/domain-models/journey-map.md
  - ontologies/business-support/domain-models/journey-map.md
  - ontologies/business-support/domain-models/domain-map.md
  - ontologies/management/domain-models/context-map.md
  - ontologies/product-team/knowledge-graph/graph.yaml
  - pt:catalog/invariant/consensus-not-voting
  - pt:catalog/contract/budget-tracking-and-variance
  - bss:catalog/policy/marketing-and-analytics-methods-and-training-only
  - bss:catalog/policy/privacy-requirements-published-once-for-every-team
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Finance 6)
---

# Commercial results reporting

Reports the product's commercial results to the team for its collective decisions. (Graph description; candidate capability, `props.basis: map`.)

 It was written for `pt:journey/budget-tracking-and-variance`, stage 1, "Collection of spend and revenue reports"; the capability's other journeys were read for triggers and inputs only.

## Where it sits

Business analytics subdomain, Go-to-Market domain, Product Team (`pt:subdomain/business-analytics`): "The team's own analysis of usage, customers and results" (domain map). (A subdomain says where the responsibility lives; it does not act.) The team does its own analysis with Business Support's analytics methods and training (context map: "Business analytics | analytics methods, training | Into the Product Team").

The graph relates the capability to one other subdomain:

- **Team budget & P&L** (Finance domain, `pt:subdomain/team-budget-pl`): "use of the results alongside the product P&L". No context-map row runs from Business analytics to Team budget & P&L (open question 3). Where the results inform the next budget, they do so through Revenue and cost forecasting, not directly: Operating budget planning requires only the forecast (steward survey, Finance 6).

## Roles

- Accountable: Business analyst (`pt:role/business-analyst`).
- Contributing: Team finance steward (`pt:role/team-finance-steward`): "Reading of the results alongside the product P&L".
- Named in other journeys' stages beside the capability, with no graph edge to it: Roadmap steward (`pt:role/roadmap-steward`), in the roadmap and product-results journeys.

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate, from the graph. Mode: deterministic; secondary mode AI-autonomous. Provider: in-house. Reason given in the graph: "The figures must be computed the same way every time for collective decisions; AI adds commentary that the team reads critically."

*Proposed* (shape only): the output is called the **commercial results report**. It has two parts kept apart: the **figures**, computed by rule, and the **commentary**, which AI adds and which is marked as commentary.

## Starts when

From the triggers and stages of the journeys that use it (candidates):

- The team's reporting cycle comes round, or the team asks for results for a decision (`pt:journey/commercial-results-reporting`).
- Spend and revenue reports are collected for the current budget period (`pt:journey/budget-tracking-and-variance`, stage 1).
- Baselines are prepared for the team's sales targets and marketing goals (`pt:journey/commercial-goal-setting`, stage 1), which is before those goals are agreed.

## Ends when

The team has a current report of commercial results against its goals (outcome of `pt:journey/commercial-results-reporting`), recorded in Business analytics, which the team's roles can read. Where no goals are agreed yet, the report gives the results as baselines and says that no goals are agreed.

## Exceptions

Settled by decision:

- **Method and version.** Every report records the method and the version used; where no goals are agreed, results are baselines, starting values without judgement; a retired method is a notice and work in progress may finish marked as such (steward survey, Go-to-Market 8).

Resting on the sources:

- **The data has not been prepared.** No report is produced. Preparing the data is another capability (`pt:capability/analytics-data-preparation`, stage 1 of `pt:journey/commercial-results-reporting`; no entry yet).
- **The report is taken as a decision.** It decides nothing: the budget, the targets, the prices and the roadmap change only by the role or the team that decides them, and the team decides by consensus ([Consensus, never voting](../invariants/consensus-not-voting.md)).
- **The report is taken as the books or as the product P&L.** It is neither. The Management Team keeps the books (Product Team context map, Management Team); the product P&L is read in Team budget & P&L (`pt:capability/product-p-l-review`, stage 4 of `pt:journey/commercial-results-reporting`).

- **Billing figures are taken as booked revenue.** They are not: billed and collected amounts come from central billing on the row Revenue collection & billing operations to Business analytics, read-only and for the team's own product only, and they may differ from booked revenue in a period (third open register pt3-048, round 3; open question 2).

Not settled; each is an open question:

- The figures are found wrong after the team has used them.
- The commentary and the figures disagree.

## Rules it depends on

- [Consensus, never voting](../invariants/consensus-not-voting.md) (`pt`, invariant): the report informs the team's collective decisions and makes none.
- [Marketing and analytics: methods and training only](../../../business-support/knowledge-catalog/policies/marketing-and-analytics-methods-and-training-only.md) (Business Support Team, draft): the team produces its own analysis; a method supplied sets no measure or target for the team.
- [Privacy requirements are published once for every team](../../../business-support/knowledge-catalog/policies/privacy-requirements-published-once-for-every-team.md) (Business Support Team, draft): none is recorded as published to Business analytics (open question 6).

No rule is recorded for which results are reported, for which period, how often, or by which metric definitions (open questions 1, 4 and 5).

## Used by

Product Team journeys (from the graph):

| Journey | Stage |
| --- | --- |
| `pt:journey/budget-tracking-and-variance`, Tracking spend against the budget and acting on variances | 1, Collection of spend and revenue reports |
| `pt:journey/commercial-results-reporting`, Reporting commercial results | 3, Report to the team against goals |
| `pt:journey/commercial-goal-setting`, Setting sales and marketing goals | 1, Preparation of baselines |
| `pt:journey/roadmap-cycle` | 3, Gathering of usage and commercial evidence |
| `pt:journey/product-results-and-portfolio-exchange` | 2, Assembly of product results |

Business Support journey (from its graph; not examined for this draft): `bss:journey/reporting-standard-lifecycle`, stage 6, "Reporting by teams to the standard".

## Specification

[`../specifications/commercial-results-reporting.feature`](../specifications/commercial-results-reporting.feature)

## Contract

[`../contracts/commercial-results-reporting.md`](../contracts/commercial-results-reporting.md) (draft). No cross-domain contract is written: no context-map row carries the report out of Go-to-Market.

## Open questions

1. **What "commercial results" hold.** No source lists the results or measures (revenue, subscriptions, sales against targets, marketing against goals, or others). The domain map says only "results".
2. **Where billing and revenue data for the report comes from.** The journey map records the gap (`pt:journey/commercial-results-reporting`, stage 1): "How the team receives billing and revenue data from the Management Team's central billing for its analysis is not set out as a capability on either side." The only row on billing data runs out of the team ("Pricing & subscriptions | billing data | Out to the Management Team"). Settled (third open register pt3-048, round 3, 10 December 2026, consent of `mgmt-finance-investor-relations`, `bss-data-management-security`, `bss-financial-advisory` and `pt-go-to-market`): a new one-way row, Revenue collection & billing operations to Business analytics, "Billing and revenue data for the team's own product only, as collected by the billing service (invoices, payments, subscriptions, credits and refunds, chargebacks, stops and resumptions), read-only; not the booked revenue, which comes from the books; customer personal data only as Business Support's privacy policy allows". `pt.undecided.billing-and-revenue-data-source-undefined` retires and the stage 1 gap is removed (graph change, steward). Still open: the row's cross-domain contract and event (Management side), and the note for the privacy policy that payment card data does not pass on this row.
3. **Whether the report is the source of revenue actuals for the budget comparison.** The journey places this capability in stage 1 beside the spend reports; the budget tracking contract leaves the source of revenue actuals open (its question 3) and the budget-revision review notes name two candidates (Business analytics, or Revenue collection & billing operations of the Management Team). No context-map row carries the report to Team budget & P&L; the graph alone relates them. Needs agreement from `pt-finance` and `mgmt-finance-investor-relations`. For the steward.
4. **The reporting period and how often**, and how they relate to the budget period (also open in the budget tracking contract, its question 2).
5. **Whether the report must follow Business Support's reporting standards and common metric definitions.** Business Support's journey has teams "reporting to the standard"; the standards have no content yet, and whether they are Management-approved standards is open there. Needs agreement from `bss-marketing-analytics-enablement`.
6. **Customer data in the report.** Whether the report may show results for a named customer, and whether a customer may be a person. What US federal and state law, and Canadian law, require is not in the RAG (the states are not listed). Evidence needed; no rule is stated. This entry assumes the report shows results for the product, not for a named person (*Proposed*); Data Management & Security has not reviewed that.
7. **How the report reaches Product roadmap & improvement.** The row there carries "usage insights", which the glossary defines as analysis "of how the product is used and of its results"; whether commercial results travel as usage insights is open (already raised in the Usage analysis entry, its question 2). Needs agreement from `pt-product-evolution`.
8. **What follows when figures already used are found wrong**, and who reviews the AI commentary, if anyone.
9. **"Commercial results" and "product results".** Business Support's glossary defines product results as a product's actual figures (the product-level P&L view); the Management glossary as what a team sends to Product portfolio management. How commercial results relate to either is not recorded.
