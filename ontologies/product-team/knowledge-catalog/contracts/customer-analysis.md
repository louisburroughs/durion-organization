---
id: pt:catalog/contract/customer-analysis
status: accepted
steward: pt:role/business-analyst
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: pt:capability/customer-analysis
graph_nodes: [pt:capability/customer-analysis]
sources:
  - pt:catalog/capability/customer-analysis
  - pt:catalog/specification/customer-analysis
  - bss:catalog/policy/privacy-requirements-published-once-for-every-team
  - ontologies/product-team/domain-models/domain-map.md
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/product-team/domain-models/journey-map.md
  - ontologies/product-team/knowledge-graph/graph.yaml
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Go-to-Market 8)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Go-to-Market 9)
---

# Customer analysis: capability contract

Promises the roles that use them that findings on the customer base are produced from prepared data, recorded and reviewed afterwards, and promises the team that findings are evidence and decide nothing. It states no law. The grouping of inputs and outputs is *Proposed*.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| Prepared data about the customer base | Data made ready for analysis | Business analytics (Analytics data preparation) | *Proposed:* Open: yes where a customer is a person; what may be used is open (entry, open question 2) | always |
| *Proposed.* What is to be analysed | The question, or the recurring analysis | Business analyst; Pricing steward, Product marketer or another using role | no | always |
| The analytics method | How the analysis is done, with the method's version | Business analytics methods & training (Business Support Team), as adopted by the team | no | when the team has adopted one |
| A notice that a method is retired | Which method and version is retired | Business analytics methods & training (Business Support Team) | no | when one is sent |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| Customer findings | Segments, acquisition and retention patterns of the customer base | Business analytics (held there); Marketing (context map: "insights"); Pricing & subscriptions. *Proposed:* Open: Customer success & accounts and Customer feedback & discovery (graph only; no row) | *Proposed:* Open: findings are about the customer base; whether one may name a person is open |

## Preconditions

1. Data about the customer base has been prepared for analysis (`pt:capability/analytics-data-preparation`; scenario "The customer base is analysed and the findings are recorded").
2. *Proposed.* What is to be analysed has been stated, or the analysis is a recurring one.

## Guarantees

1. Findings on the customer base are recorded and the roles that use them can read them ("The customer base is analysed and the findings are recorded").
2. No findings are produced from data that has not been prepared ("No findings are produced from data that has not been prepared").
3. The Business analyst reviews the findings after they are recorded; the findings do not wait for the review ("The Business analyst reviews the findings afterwards"; rests on the candidate mode).
4. Findings are evidence: they set no price, plan, target or roadmap, and the decision stays with the role or the team that makes it ("Findings decide nothing").
5. Every finding records the analytics method and the version used; a retired method does not stop work in progress, which is marked as done with a retired method ("Findings record the method and version used"; steward survey, Go-to-Market 8).
6. Findings that inform a decision on positioning, a price or a plan, or an opportunity assessment are approved by the Business analyst role before they are used for it; routine findings are reviewed afterwards as in guarantee 3 ("Findings that inform a decision are approved before use"; Go-to-Market 9).

## Error behaviour

The first five codes are new with this contract; the first, third and fourth are shared with the Usage analysis contract. `pt.not-ready.analysis-method-not-recorded` and `pt.not-ready.analysis-not-approved-for-decision` are new with the steward-survey decisions and are defined in `errors.md`.

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| Findings are asked for and the data has not been prepared for analysis | `pt.not-ready.analytics-data-not-prepared` | No findings are produced (guarantee 2) | Has the data prepared (Analytics data preparation) |
| *Proposed.* Customer findings are looked for and none are recorded for the question | `pt.not-found.customer-findings-not-found` | Nothing is returned | States what is to be analysed |
| *Proposed.* It must be known what customer data may be used, or whether a finding may name a person | `pt.undecided.customer-data-use-in-analysis` | Nothing that names a person is recorded as a finding | Stops and raises the open question (entry, open question 2) |
| *Proposed.* Findings are to pass to a subdomain outside Go-to-Market and no context-map row carries them | `pt.undecided.analysis-findings-handover-not-agreed` | Nothing crosses on an unrecorded link | Stops and raises the open question (entry, open question 3) |
| Findings are asked for as a decision on a price, a plan, a target or the roadmap | `pt.declined.analysis-findings-are-not-a-decision` | Nothing is decided (guarantee 4) | Takes the findings to the role or the team that decides |
| Findings are to be recorded with no method and version stated | `pt.not-ready.analysis-method-not-recorded` | Nothing is recorded as a finding (guarantee 5) | States the method and version used |
| Findings are to be used for a decision on positioning, a price, a plan or an opportunity and the Business analyst role has not approved them | `pt.not-ready.analysis-not-approved-for-decision` | They are not given as the basis of that decision (guarantee 6) | Has the Business analyst role approve them |

## Rules enforced

- No catalog rule governs this capability yet. Guarantees 1 to 4 rest on decided scenarios of the accepted specification; guarantees 5 and 6 on Go-to-Market 8 and 9.
- `bss:catalog/policy/privacy-requirements-published-once-for-every-team`: named for the undecided error; no requirement is published to Business analytics.

## Related capabilities

Edges to capabilities of `pt:journey/price-and-plan-change`, and the edge that precondition 1 states.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| Customer analysis | requires | Analytics data preparation (`pt:capability/analytics-data-preparation`) | No findings without prepared data (precondition 1; error `pt.not-ready.analytics-data-not-prepared`) |
| Customer analysis | parallel_with | Usage analysis (`pt:capability/usage-analysis`) | Both are stage 1 and neither needs the other |
| Customer analysis | parallel_with | Market and competitor analysis (`pt:capability/market-and-competitor-analysis`) | As above |

The edge to Plan and subscription design (`precedes`) is in that capability's contract.

## Links

- Capability entry: [`../capabilities/customer-analysis.md`](../capabilities/customer-analysis.md)
- Specification: [`../specifications/customer-analysis.feature`](../specifications/customer-analysis.feature)
- Rules: none written in the Product Team catalog
- Decisions: Product Team steward survey, Go-to-Market 8 and 9
- Cross-domain contracts it relies on: none. The row to Marketing stays inside the Go-to-Market domain; no row leaves it.

## Open questions

1. Delivery of findings and a shared record of analyses (entry, open question 1).
2. Customer data and personal data in findings; no law is stated (entry, open question 2). Needs agreement from `bss-data-management-security`.
3. No rows to Customer success & accounts or Customer feedback & discovery (entry, open question 3). Needs agreement from `pt-customer-experience`.
4. What the review afterwards tests (entry, open question 4).
