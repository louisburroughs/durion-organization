---
id: pt:catalog/contract/usage-analysis
status: accepted
steward: pt:role/business-analyst
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: pt:capability/usage-analysis
graph_nodes: [pt:capability/usage-analysis]
sources:
  - pt:catalog/capability/usage-analysis
  - pt:catalog/specification/usage-analysis
  - pt:catalog/invariant/consensus-not-voting
  - pt:catalog/contract/roadmap-prioritization
  - bss:catalog/policy/privacy-requirements-published-once-for-every-team
  - ontologies/product-team/domain-models/domain-map.md
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/product-team/domain-models/journey-map.md
  - ontologies/product-team/knowledge-graph/graph.yaml
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Go-to-Market 8)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Go-to-Market 9)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (pt-070)
---

# Usage analysis: capability contract

Promises Product roadmap & improvement, and the other roles that use them, that usage insights are produced from prepared data and reported; and promises the team that insights are evidence and decide nothing about the roadmap. It states no law. The grouping of inputs and outputs is *Proposed*.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| Prepared usage data | Data about how customers use the product, made ready for analysis | Business analytics (Analytics data preparation) | *Proposed:* Open: yes where it can be tied to a person using the product; what may be used is open (entry, open question 1) | always |
| What is to be analysed | The question, or the continuous analysis | Business analyst; Roadmap steward, Pricing steward or another using role | no | when a question is put |
| The analytics method | How the analysis is done, with the method's version | Business analytics methods & training (Business Support Team), as adopted by the team | no | when the team has adopted one |
| A notice that a method is retired | Which method and version is retired | Business analytics methods & training (Business Support Team) | no | when one is sent |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| Usage insights | Analysis of how the product is used (Product Team glossary, "Usage insights") | Product roadmap & improvement (context map: "usage insights"); Business analytics (held there); Pricing & subscriptions and Marketing. *Proposed:* Open: SRE, Customer success & accounts, Customer feedback & discovery (journeys and graph only; no row) | *Proposed:* Open: insights are about usage across customers; whether one may name a person is open |

## Preconditions

1. Data about how customers use the product has been prepared for analysis (`pt:capability/analytics-data-preparation`; scenario "Usage is analysed and usage insights are reported for the roadmap").

## Guarantees

1. Usage insights are recorded and reported to Product roadmap & improvement ("Usage is analysed and usage insights are reported for the roadmap").
2. No insights are produced from data that has not been prepared ("No insights are produced from data that has not been prepared").
3. Insights are evidence: they decide nothing about the roadmap, a price or a plan; the team judges them when it uses them ("The team judges the insights when it uses them").
4. Every usage insight records the analytics method and the version used; a retired method does not stop work in progress, which is marked as done with a retired method ("Usage insights record the method and version used"; steward survey, Go-to-Market 8).
5. Routine usage insights are reviewed afterwards by the Business analyst role; insights that inform a decision on a price, a plan, positioning or an opportunity are approved by the Business analyst role before they are used for it ("Insights that inform a decision are approved before use"; Go-to-Market 9).

## Error behaviour

`pt.not-ready.analytics-data-not-prepared`, `pt.undecided.customer-data-use-in-analysis`, `pt.undecided.analysis-findings-handover-not-agreed` and `pt.declined.analysis-findings-are-not-a-decision` are defined with the Customer analysis contract; `pt.not-found.usage-insights-not-found` is new with this contract. `pt.not-ready.analysis-method-not-recorded` and `pt.not-ready.analysis-not-approved-for-decision` are new with the steward-survey decisions and are defined in `errors.md`.

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| Insights are asked for and the usage data has not been prepared for analysis | `pt.not-ready.analytics-data-not-prepared` | No insights are produced (guarantee 2) | Has the data prepared (Analytics data preparation) |
| *Proposed.* Usage insights are looked for and none are recorded | `pt.not-found.usage-insights-not-found` | Nothing is returned | States what is to be analysed, or waits for the analysis |
| *Proposed.* It must be known what usage data may be analysed, or whether an insight may name a customer or a person | `pt.undecided.customer-data-use-in-analysis` | Nothing that names a person is recorded as an insight | Stops and raises the open question (entry, open question 1) |
| *Proposed.* Insights are to pass to a subdomain other than Product roadmap & improvement outside Go-to-Market, and no context-map row carries them | `pt.undecided.analysis-findings-handover-not-agreed` | Nothing crosses on an unrecorded link | Stops and raises the open question (entry, open question 3) |
| Insights are asked for as the roadmap, or as a decision on a price or a plan | `pt.declined.analysis-findings-are-not-a-decision` | Nothing is decided (guarantee 3) | Takes the insights to Roadmap prioritization or to the team |
| Insights are to be recorded with no method and version stated | `pt.not-ready.analysis-method-not-recorded` | Nothing is recorded as an insight (guarantee 4) | States the method and version used |
| Insights are to be used for a decision on a price, a plan, positioning or an opportunity and the Business analyst role has not approved them | `pt.not-ready.analysis-not-approved-for-decision` | They are not given as the basis of that decision (guarantee 5) | Has the Business analyst role approve them |

## Rules enforced

- `pt:catalog/invariant/consensus-not-voting`: guarantee 3 (the roadmap is the team's collective decision).
- Guarantees 1 and 2 rest on the context-map row and the decided scenarios "Usage is analysed and usage insights are reported for the roadmap" and "No insights are produced from data that has not been prepared".
- `bss:catalog/policy/privacy-requirements-published-once-for-every-team`: named for the undecided error; no requirement is published to Business analytics.

## Related capabilities

Edges to capabilities of `pt:journey/price-and-plan-change`, and the edge that precondition 1 states.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| Usage analysis | requires | Analytics data preparation (`pt:capability/analytics-data-preparation`) | No insights without prepared usage data (precondition 1; error `pt.not-ready.analytics-data-not-prepared`) |
| Usage analysis | parallel_with | Market and competitor analysis (`pt:capability/market-and-competitor-analysis`) | Both are stage 1 and neither needs the other |

The edges with Customer analysis (`parallel_with`) and to Plan and subscription design (`precedes`) are in those capabilities' contracts.

## Links

- Capability entry: [`../capabilities/usage-analysis.md`](../capabilities/usage-analysis.md)
- Specification: [`../specifications/usage-analysis.feature`](../specifications/usage-analysis.feature)
- Rules: [`../invariants/consensus-not-voting.md`](../invariants/consensus-not-voting.md)
- Decisions: Product Team `decisions-steward-survey.md` (Go-to-Market 8 and 9); open register pt-069 and pt-070
- Cross-domain contracts it relies on: [`business-analytics-to-product-roadmap-improvement-usage-insights`](business-analytics-to-product-roadmap-improvement-usage-insights.md)

## Open questions

1. Usage data and personal data in insights; no law is stated (entry, open question 1). Needs agreement from `bss-data-management-security`.
2. Whether "usage insights" includes results (entry, open question 2).
3. No rows to SRE or the Customer Experience subdomains (entry, open question 3). Needs agreement from `pt-product-development` and `pt-customer-experience`.
4. Settled (Go-to-Market 9): routine insights are reviewed afterwards, and insights that inform a decision are approved before use (guarantee 5). The approval is recorded by the operation `approve-insight-for-decision` (open register pt-070).
