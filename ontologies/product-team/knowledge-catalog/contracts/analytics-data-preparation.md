---
id: pt:catalog/contract/analytics-data-preparation
status: accepted
steward: pt:role/business-analyst
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: pt:capability/analytics-data-preparation
graph_nodes: [pt:capability/analytics-data-preparation]
sources:
  - pt:catalog/capability/analytics-data-preparation
  - pt:catalog/specification/analytics-data-preparation
  - bss:catalog/policy/marketing-and-analytics-methods-and-training-only
  - bss:catalog/policy/privacy-requirements-published-once-for-every-team
  - bss:catalog/contract/analytics-method-library
  - pt:catalog/contract/customer-analysis
  - pt:catalog/contract/usage-analysis
  - pt:catalog/contract/commercial-results-reporting
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/product-team/domain-models/journey-map.md
  - ontologies/business-support/domain-models/journey-map.md
  - ontologies/product-team/knowledge-graph/graph.yaml
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Go-to-Market 8)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Go-to-Market 19)
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Marketing & Analytics Enablement 11)
---

# Analytics data preparation: capability contract

Promises the team's analysis capabilities that every analysis starts from a question a person has framed and from data prepared for that question, and promises the team that preparing data needs no approval from Business Support and decides nothing. It states no law. The grouping of inputs and outputs is *Proposed*.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The need for an analysis | What decision or question the analysis serves | Business analyst; the role that needs it (Roadmap steward, Customer insight steward, Product marketer, Account executive, Pricing steward, Team finance steward) | no | always |
| The framed question | The question the analysis must answer, as the Business analyst framed it | Business analyst | no | always |
| Usage, customer and commercial data | The data the question needs | Business analytics and Go-to-Market (shared kernel). Billing and revenue data for the team's own product come from Revenue collection & billing operations (Management Team) on their own one-way row to Business analytics, read-only and not as booked revenue (third open register pt3-048; entry, open question 3). *Proposed:* Open: no context-map row from Product Development, Customer success & accounts or Customer support (entry, open question 4) | De-identified by default; identifiable customer data only where the customer contract and the applicable US state (or Canadian province) law allow, under Business Support's privacy policy (steward survey, Marketing & Analytics Enablement 11); held where it comes from | always |
| The analytics method and data-use guidance | How the analysis and its data are done, with the method's version | Business analytics methods & training (Business Support Team; context-map row "analytics methods, training"), as adopted by the team | no | when the team has adopted one |
| A notice that a method is retired | Which method and version is retired | Business analytics methods & training (Business Support Team) | no | when one is sent |
| *Proposed.* The privacy requirements for customer data | What may be used | Privacy & data protection (Business Support Team). Open: no context-map row lands them in Business analytics (entry, open question 2) | no | when customer data is prepared |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The analysis question | The question as framed, with the need it serves | Held in Business analytics | no |
| Prepared data | Data made ready for the analysis of one question, with the method and version used, and marked where the method was retired while the work was in progress | Business analytics (Usage analysis, Customer analysis, Marketing effectiveness analysis, Channel performance analysis, Commercial results reporting) | *Proposed:* Open, as the data (entry, open question 1) |
| A data quality problem found | That data does not meet what the analysis needs; it carries no personal data (steward survey, Go-to-Market 19) | Data governance & stewardship (Business Support Team). *Proposed:* Open: no context-map row (entry, open question 5) | no |

## Preconditions

1. A role in the team needs an analysis (entry, "Starts when"; scenario "A question is framed and the data it needs is prepared", first Given).
2. To prepare data: the Business analyst has framed the question (scenarios "A question is framed and the data it needs is prepared" and "Nothing is prepared for a question no person has framed"; graph, mode reason).

## Guarantees

1. Data prepared for a framed question is recorded for that question, and the analysis capabilities can rely on it ("A question is framed and the data it needs is prepared").
2. Nothing is prepared for a question no person has framed ("Nothing is prepared for a question no person has framed"; rests on the graph's candidate mode).
3. The team prepares its own data; using a published analytics method needs no approval, and Business Support prepares none of the team's data ("The team prepares its own data with a published method"; `bss:catalog/policy/marketing-and-analytics-methods-and-training-only`; `bss:catalog/contract/analytics-method-library`, guarantees 1 and 3).
4. Prepared data is not a finding and decides nothing; findings come from the analysis capabilities ("Prepared data is not a finding").
5. Prepared data records the analytics method and the version used; a retired method does not stop preparation in progress, which is marked as done with a retired method ("Prepared data records the method and version used"; "Preparation in progress on a retired method may finish, marked"; steward survey, Go-to-Market 8).
6. A data quality report carries no personal data (steward survey, Go-to-Market 19; no scenario).
7. Data is prepared de-identified by default; identifiable customer data is prepared only where the customer contract and the applicable US state (or Canadian province) law allow it, under Business Support's privacy policy, and is otherwise not prepared ("Customer data is prepared de-identified by default"; "Identifiable customer data is prepared only where the contract and the law allow"; steward survey, Marketing & Analytics Enablement 11). Which states and provinces apply is open.

## Error behaviour

`pt.not-ready.analytics-data-not-prepared` and `pt.undecided.customer-data-use-in-analysis` exist; the other codes are new with this contract. `pt.undecided.billing-and-revenue-data-source-undefined` is no longer cited here: the row Revenue collection & billing operations to Business analytics is settled (third open register pt3-048). `pt.not-ready.analysis-method-not-recorded` is new with the steward-survey decisions and is defined in `errors.md`.

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| Data is to be prepared and no person has framed the question | `pt.not-ready.analysis-question-not-framed` | Nothing is prepared (guarantee 2) | Takes the need to the Business analyst to frame the question |
| *Proposed.* An analysis question is looked for and none is recorded | `pt.not-found.analysis-question-not-found` | Nothing is returned | States the need for the analysis |
| Prepared data is asked for and the data has not been prepared for the question | `pt.not-ready.analytics-data-not-prepared` | No prepared data is given | Waits for the preparation, or has the question framed |
| Findings are asked of the preparation | `pt.declined.prepared-data-is-not-a-finding` | Nothing is given as a finding (guarantee 4) | Asks the analysis capability that answers the question |
| Prepared data is to be recorded with no method and version stated | `pt.not-ready.analysis-method-not-recorded` | Nothing is recorded as prepared (guarantee 5) | States the method and version used |
| *Proposed.* Identifiable customer data is to be prepared and it is not known whether the customer contract and the applicable state or provincial law allow it (which states and provinces apply is not recorded) | `pt.undecided.customer-data-use-in-analysis` | The data is prepared de-identified; nothing that names a person is prepared on an assumption (guarantee 7) | Stops and raises the open question (entry, open question 1). The de-identified default is settled (Marketing & Analytics Enablement 11) |
| *Proposed.* Data from another domain of the team, or from Business Support's data governance, is needed and no context-map row carries it | `pt.undecided.analytics-data-source-handover-not-agreed` | Nothing crosses on an unrecorded link | Stops and raises the open question (entry, open questions 2 and 4) |
| *Proposed.* A data quality problem is to be reported to Data governance & stewardship and no row carries it | `pt.undecided.data-quality-report-handover-not-agreed` | The problem is recorded with the question; nothing is sent on an unrecorded link | Stops and raises the open question (entry, open question 5) |

## Rules enforced

- `bss:catalog/policy/marketing-and-analytics-methods-and-training-only`: guarantee 3.
- `bss:catalog/policy/privacy-requirements-published-once-for-every-team`: named for the undecided customer-data error; no requirement is published to Business analytics.
- Guarantees 2 and 4 rest on decided scenarios of the accepted specification.

## Related capabilities

Edges inside `bss:journey/analytics-method-lifecycle`, and only what the sources show.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| Analytics method library (`bss:capability/analytics-method-library`) | precedes | Analytics data preparation | Publication at stage 4 before use at stage 5. Not `requires`: a team adopts a method on demonstrated value and may prepare data without one (Product Team context map, design principle 2) |
| Analytics data-use guidance (`bss:capability/analytics-data-use-guidance`) | precedes | Analytics data preparation | Stage 3 before stage 5; the graph names the guidance as a source for this capability. Not `requires`: no row lands the guidance in Business analytics as a condition |

The `requires` edges from Usage analysis, Customer analysis, Marketing effectiveness analysis and Channel performance analysis to this capability rest on those contracts' preconditions (reported in this run's notes).

## Links

- Capability entry: [`../capabilities/analytics-data-preparation.md`](../capabilities/analytics-data-preparation.md)
- Specification: [`../specifications/analytics-data-preparation.feature`](../specifications/analytics-data-preparation.feature)
- Rules: [`marketing-and-analytics-methods-and-training-only`](../../../business-support/knowledge-catalog/policies/marketing-and-analytics-methods-and-training-only.md); [`privacy-requirements-published-once-for-every-team`](../../../business-support/knowledge-catalog/policies/privacy-requirements-published-once-for-every-team.md)
- Decisions: Product Team steward survey, Go-to-Market 8 and 19; Business Support steward survey, Marketing & Analytics Enablement 11; third open register pt3-048
- Cross-domain contracts it relies on: none written. The row "Business analytics | analytics methods, training | Into the Product Team" is owned on Business Support's side and has no cross-domain contract yet (`bss:catalog/contract/analytics-method-library`, Links).

## Open questions

1. Settled in part (steward survey, Marketing & Analytics Enablement 11): de-identified by default; identifiable data only where the contract and the applicable state or provincial law allow, under Business Support's privacy policy (guarantee 7). Still open: which US states and Canadian provinces apply, and what they allow; no law is stated (entry, open question 1). Needs agreement from `bss-data-management-security`.
2. No rows for data governance and privacy requirements into Business analytics (entry, open question 2).
3. Settled (third open register pt3-048, round 3, 10 December 2026): billing and revenue data come on the row Revenue collection & billing operations to Business analytics. Its cross-domain contract is `mgmt:catalog/contract/revenue-collection-billing-operations-to-business-analytics-billing-and-revenue-data` and its event `mgmt:event/billing-operations/billing-and-revenue-data-made-available`, consumed by `record-prepared-data` (fourth open register pt4-028; fifth open register pt5-023). Still open: `bss-data-management-security`'s review of the `personal_data` flag. No payment card data passes on that row; only a provider's reference token, the last four digits and the card type, and only where a report needs it (fourth open register P-19, draft). The personal-data flag stays true until Business Support's privacy policy is applied (pt4-028).
4. Data from the team's other domains (entry, open question 4). Needs agreement from `pt-product-development` and `pt-customer-experience`.
5. Reporting a data quality problem, and the method need (entry, open questions 5 and 6).
