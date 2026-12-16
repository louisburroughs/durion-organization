---
id: pt:catalog/contract/marketing-effectiveness-analysis
status: accepted
steward: pt:role/business-analyst
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: pt:capability/marketing-effectiveness-analysis
graph_nodes: [pt:capability/marketing-effectiveness-analysis]
sources:
  - pt:catalog/capability/marketing-effectiveness-analysis
  - pt:catalog/specification/marketing-effectiveness-analysis
  - pt:catalog/contract/analytics-data-preparation
  - bss:catalog/policy/marketing-and-analytics-methods-and-training-only
  - bss:catalog/policy/privacy-requirements-published-once-for-every-team
  - ontologies/product-team/domain-models/domain-map.md
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/product-team/domain-models/journey-map.md
  - ontologies/product-team/knowledge-graph/graph.yaml
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Go-to-Market 8)
---

# Marketing effectiveness analysis: capability contract

Promises Marketing that insights on which positioning, materials and campaigns work are measured from prepared data against the measures the team agreed, recorded and fed back to it; and promises the team that the insights are evidence and decide nothing. It states no law. The grouping of inputs and outputs is *Proposed*.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| Prepared campaign and marketing data | Data about positioning, materials and campaigns, made ready for analysis | Business analytics (`pt:capability/analytics-data-preparation`) | *Proposed:* Open: yes where it tracks a prospect or customer who is a person (entry, open question 2) | always |
| The agreed measures | The measures the team agreed with its marketing goals | Marketing (`pt:journey/commercial-goal-setting`, outcome; same domain). *Proposed:* Open: what they are (entry, open question 1) | no | always |
| The analytics method | How the analysis is done, with the method's version | Business analytics methods & training (Business Support Team), as adopted by the team | no | when the team has adopted one |
| A notice that a method is retired | Which method and version is retired | Business analytics methods & training (Business Support Team) | no | when one is sent |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| Marketing effectiveness insights | Which positioning, materials and campaigns worked, measured against the agreed measures | Business analytics (held there); Marketing (context map: "insights"); Product marketer. *Proposed:* Open: Roadmap steward and Product Evolution (no row) | *Proposed:* Open: about campaigns and audiences, not a named person, until decided |

## Preconditions

1. The data has been prepared for analysis (`pt:capability/analytics-data-preparation`, guarantee 1; scenario "No insights are produced from data that has not been prepared").
2. The measures for the team's marketing goals are agreed (scenario "Nothing is measured against measures nobody agreed"; graph, mode reason).

## Guarantees

1. Insights on what works, measured against the agreed measures, are recorded and Marketing can read them ("What works is measured and the insights are fed back to marketing").
2. No insights are produced from data that has not been prepared ("No insights are produced from data that has not been prepared").
3. Nothing is recorded as measured against agreed measures when none are agreed ("Nothing is measured against measures nobody agreed").
4. The Product marketer reviews the insights when Marketing acts on them; the insights do not wait for the review ("Marketing reviews the insights when it acts on them"; rests on the candidate mode).
5. Insights are evidence: the marketing approach stays the team's decision ("Insights decide nothing"; domain map, "What the team decides").
6. Every insight records the analytics method and the version used; before measures are agreed, results are recorded only as baselines, starting values without judgement; a retired method does not stop work in progress, which is marked as done with a retired method ("Insights record the method and version used"; steward survey, Go-to-Market 8).

## Error behaviour

`pt.not-ready.analytics-data-not-prepared`, `pt.undecided.customer-data-use-in-analysis`, `pt.undecided.analysis-findings-handover-not-agreed` and `pt.declined.analysis-findings-are-not-a-decision` exist; `pt.not-ready.analysis-method-not-recorded` is new with the steward-survey decisions and is defined in `errors.md`; the other codes are new with this contract.

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| Insights are asked for and the data has not been prepared | `pt.not-ready.analytics-data-not-prepared` | No insights are produced (guarantee 2) | Has the data prepared (Analytics data preparation) |
| Effectiveness is to be measured and no measures are agreed for the team's marketing goals | `pt.not-ready.marketing-measures-not-agreed` | Nothing is recorded as measured against agreed measures (guarantee 3) | Takes the marketing goals and their measures to the team (Setting sales and marketing goals); baselines may be recorded meanwhile (guarantee 6) |
| Insights are to be recorded with no method and version stated | `pt.not-ready.analysis-method-not-recorded` | Nothing is recorded as an insight (guarantee 6) | States the method and version used |
| *Proposed.* Marketing effectiveness insights are looked for and none are recorded | `pt.not-found.marketing-effectiveness-insights-not-found` | Nothing is returned | States the campaign or material, or waits for the analysis |
| Insights are asked for as a decision on the marketing approach | `pt.declined.analysis-findings-are-not-a-decision` | Nothing is decided (guarantee 5) | Takes the insights to the team |
| *Proposed.* It must be known whether campaign data about a person may be used, or whether an insight may name one | `pt.undecided.customer-data-use-in-analysis` | Nothing that names a person is recorded as an insight | Stops and raises the open question (entry, open question 2) |
| *Proposed.* Insights are to pass to a subdomain outside Go-to-Market and no context-map row carries them | `pt.undecided.analysis-findings-handover-not-agreed` | Nothing crosses on an unrecorded link | Stops and raises the open question (entry, open question 3) |

## Rules enforced

- `bss:catalog/policy/marketing-and-analytics-methods-and-training-only`: the team measures its own marketing; a supplied method sets no measure (precondition 2 names the team's own measures).
- `bss:catalog/policy/privacy-requirements-published-once-for-every-team`: named for the undecided error.
- Guarantees 3 and 4 rest on decided scenarios of the accepted specification; guarantee 5 on the domain map's "What the team decides".

## Related capabilities

Edges inside `bss:journey/analytics-method-lifecycle`, and only what the sources show.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| Marketing effectiveness analysis | requires | Analytics data preparation (`pt:capability/analytics-data-preparation`) | Precondition 1 holds only because the data was prepared |
| Marketing effectiveness analysis | parallel_with | Channel performance analysis (`pt:capability/channel-performance-analysis`) | Both at stage 5; neither needs the other |

No edge is reported to Usage analysis or Customer analysis (both at stage 5): nothing ties them. Marketing goal setting, which gives the agreed measures, is not in this journey.

## Links

- Capability entry: [`../capabilities/marketing-effectiveness-analysis.md`](../capabilities/marketing-effectiveness-analysis.md)
- Specification: [`../specifications/marketing-effectiveness-analysis.feature`](../specifications/marketing-effectiveness-analysis.feature)
- Rules: [`marketing-and-analytics-methods-and-training-only`](../../../business-support/knowledge-catalog/policies/marketing-and-analytics-methods-and-training-only.md); [`privacy-requirements-published-once-for-every-team`](../../../business-support/knowledge-catalog/policies/privacy-requirements-published-once-for-every-team.md)
- Decisions: Product Team steward survey, Go-to-Market 8
- Cross-domain contracts it relies on: none. The row to Marketing stays inside the Go-to-Market domain.

## Open questions

1. What the agreed measures are (entry, open question 1).
2. Personal data in campaign data and insights; no law is stated (entry, open question 2). Needs agreement from `bss-data-management-security`.
3. Insights to roles outside Go-to-Market (entry, open question 3). Needs agreement from `pt-product-evolution`.
4. Campaign data from outside agencies and channels (entry, open question 4).
