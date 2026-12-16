---
id: pt:catalog/contract/channel-performance-analysis
status: accepted
steward: pt:role/business-analyst
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: pt:capability/channel-performance-analysis
graph_nodes: [pt:capability/channel-performance-analysis]
sources:
  - pt:catalog/capability/channel-performance-analysis
  - pt:catalog/specification/channel-performance-analysis
  - pt:catalog/contract/analytics-data-preparation
  - bss:catalog/policy/marketing-and-analytics-methods-and-training-only
  - bss:catalog/policy/privacy-requirements-published-once-for-every-team
  - ontologies/product-team/domain-models/domain-map.md
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/product-team/domain-models/journey-map.md
  - ontologies/product-team/knowledge-graph/graph.yaml
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Go-to-Market 8)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (pt-068)
---

# Channel performance analysis: capability contract

Promises Sales & customer contracts and Marketing that findings on how each sales and marketing channel performs are measured from prepared data, recorded with the method and version used, and reported to them; and promises the team that the findings are evidence and choose no channel. It states no law. The grouping of inputs and outputs is *Proposed*.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| Prepared channel data | Data about sales and marketing channels, made ready for analysis | Business analytics (`pt:capability/analytics-data-preparation`); sales channel data from the Account executive and marketing channel data from the Product marketer (graph) | *Proposed:* Open: yes where it tracks a customer or prospect who is a person (entry, open question 3) | always |
| The agreed measures | The measures the team agreed with its sales targets and marketing goals | Sales & customer contracts and Marketing (`pt:journey/commercial-goal-setting`, outcome; same domain) | no | when agreed; before then baselines are recorded as starting values (steward survey, Go-to-Market 8) |
| The analytics method | How the analysis is done, with its version | Business analytics methods & training (Business Support Team), as adopted by the team | no | when the team has adopted one |
| A notice that a method is retired | Which method and version is retired | Business analytics methods & training (Business Support Team) | no | when one is sent |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| Channel findings | How each sales and marketing channel performs, or baselines recorded as starting values, or, for a new product, market evidence and baselines; each with the method and version used, and marked where the method was retired while the work was in progress | Business analytics (held there); Sales & customer contracts; Marketing (context map: "insights") | *Proposed:* Open: about channels, not a named person, until decided |

## Preconditions

1. The data has been prepared for analysis (`pt:capability/analytics-data-preparation`, guarantee 1; scenario "No findings are produced from data that has not been prepared").
2. For findings against measures: the measures the team agreed are known (scenario "Each channel's performance is measured and the findings are reported"; graph, mode reason). Before then, baselines are recorded as starting values ("Baselines are recorded as starting values before measures are agreed"; steward survey, Go-to-Market 8).

## Guarantees

1. Findings on each channel are recorded, and Sales & customer contracts and Marketing can read them ("Each channel's performance is measured and the findings are reported").
2. No findings are produced from data that has not been prepared ("No findings are produced from data that has not been prepared").
3. The team reviews the findings when it receives them; the findings do not wait for the review ("The team reviews the findings when it receives them"; rests on the candidate mode).
4. Findings are evidence: the team chooses its channels ("Findings decide nothing"; `pt:journey/sales-channel-review`, stages 2 and 3).
5. Every finding records the analytics method and the version used ("Every finding records the method and version used"; steward survey, Go-to-Market 8).
6. Before measures are agreed, baselines are recorded as starting values with no judgement; for a new product with no history, the analysis produces market evidence and baselines ("Baselines are recorded as starting values before measures are agreed"; "A new product's channel review starts from market evidence and baselines"; Go-to-Market 8).
7. A retired method does not stop work in progress: the team is told by notice, and findings finished on it are marked as such ("Work in progress on a retired method may finish, marked"; Go-to-Market 8).

## Error behaviour

`pt.not-ready.analytics-data-not-prepared`, `pt.undecided.customer-data-use-in-analysis`, `pt.undecided.analysis-findings-handover-not-agreed` and `pt.declined.analysis-findings-are-not-a-decision` exist; the other codes are new with this contract. `pt.not-ready.analysis-method-not-recorded` is new with the steward-survey decisions and is defined in `errors.md`.

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| Findings are asked for and the data has not been prepared | `pt.not-ready.analytics-data-not-prepared` | No findings are produced (guarantee 2) | Has the data prepared (Analytics data preparation) |
| *Proposed.* Channel findings are looked for and none are recorded | `pt.not-found.channel-findings-not-found` | Nothing is returned | States the channel or period, or waits for the analysis |
| Findings are asked for as the choice of channels | `pt.declined.analysis-findings-are-not-a-decision` | Nothing is chosen (guarantee 4) | Takes the findings to Sales channel selection and the team |
| A finding is to be recorded with no method and version stated | `pt.not-ready.analysis-method-not-recorded` | Nothing is recorded as a finding (guarantee 5) | States the method and version used |
| *Proposed.* A sales-partner channel (reseller, referral partner, marketplace) is to be analysed | `pt.undecided.sales-partner-channel-analysis` | No partner channel is analysed on an assumption | Stops and raises the open question (domain map: out of scope for now) |
| *Proposed.* It must be known whether channel data about a person may be used, or whether a finding may name one | `pt.undecided.customer-data-use-in-analysis` | Nothing that names a person is recorded as a finding | Stops and raises the open question (entry, open question 3) |
| *Proposed.* Findings are to pass to a subdomain outside Go-to-Market and no context-map row carries them | `pt.undecided.analysis-findings-handover-not-agreed` | Nothing crosses on an unrecorded link | Stops and raises the open question |

## Rules enforced

- `bss:catalog/policy/marketing-and-analytics-methods-and-training-only`: the team measures its own channels; a supplied method sets no measure.
- `bss:catalog/policy/privacy-requirements-published-once-for-every-team`: named for the undecided error.
- Product Team domain map, Decisions from review, sales partners out of scope: the undecided partner-channel error.
- Guarantee 3 rests on a decided scenario of the accepted specification (mode reason reworded, open register pt-068).
- Product Team steward-survey decision, Go-to-Market 8: guarantees 5, 6 and 7. Not yet a catalog rule.

## Related capabilities

Edges inside `bss:journey/analytics-method-lifecycle`, and only what the sources show.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| Channel performance analysis | requires | Analytics data preparation (`pt:capability/analytics-data-preparation`) | Precondition 1 holds only because the data was prepared |

The `parallel_with` edge with Marketing effectiveness analysis is in that contract. No edge to Usage analysis or Customer analysis: nothing ties them.

## Links

- Capability entry: [`../capabilities/channel-performance-analysis.md`](../capabilities/channel-performance-analysis.md)
- Specification: [`../specifications/channel-performance-analysis.feature`](../specifications/channel-performance-analysis.feature)
- Rules: [`marketing-and-analytics-methods-and-training-only`](../../../business-support/knowledge-catalog/policies/marketing-and-analytics-methods-and-training-only.md); [`privacy-requirements-published-once-for-every-team`](../../../business-support/knowledge-catalog/policies/privacy-requirements-published-once-for-every-team.md)
- Decisions: Product Team domain map, Decisions from review, "Who owns sales partners (resellers, referral partners, marketplaces)?"; Product Team steward survey, Go-to-Market 8; open register pt-068.
- Cross-domain contracts it relies on: none. The findings stay inside the Go-to-Market domain.

## Open questions

1. Settled (steward survey, Go-to-Market 8): baselines before measures are agreed are starting values without judgement.
2. Which channels and which measures (entry, open question 2).
3. Personal data; no law is stated (entry, open question 3). Needs agreement from `bss-data-management-security`.
4. Channel data from outside channels, agencies and the billing service (entry, open question 4).
5. Guarantee 3 names "the team" as reviewer; the tool design names the Business analyst, the accountable role (entry, open question 5).
