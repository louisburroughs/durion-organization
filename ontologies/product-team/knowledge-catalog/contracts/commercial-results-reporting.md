---
id: pt:catalog/contract/commercial-results-reporting
status: accepted
steward: pt:role/business-analyst
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: pt:capability/commercial-results-reporting
graph_nodes: [pt:capability/commercial-results-reporting]
sources:
  - pt:catalog/capability/commercial-results-reporting
  - pt:catalog/specification/commercial-results-reporting
  - pt:catalog/invariant/consensus-not-voting
  - pt:catalog/contract/budget-tracking-and-variance
  - bss:catalog/policy/marketing-and-analytics-methods-and-training-only
  - bss:catalog/policy/privacy-requirements-published-once-for-every-team
  - ontologies/product-team/domain-models/domain-map.md
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/product-team/domain-models/journey-map.md
  - ontologies/product-team/knowledge-graph/graph.yaml
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Go-to-Market 8)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Finance 6)
  - ontologies/management/domain-models/reviews/open-register-3/ (pt3-048)
---

# Commercial results reporting: capability contract

Promises a Product Team that its product's commercial results are reported to it from prepared data, with figures computed the same way every time, and that the report decides nothing. Written for `pt:journey/budget-tracking-and-variance`, stage 1 ("Collection of spend and revenue reports"). The capability sits in **Business analytics** (`pt:subdomain/business-analytics`). The grouping of inputs and outputs is *Proposed*. It states no law.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| Prepared data about the product's commercial results | Data made ready for analysis | Business analytics (`pt:capability/analytics-data-preparation`) | *Proposed:* Open; flagged yes until decided: a customer may be a person, and what may be used is open (question 6). Held in Business analytics | always |
| Billing and revenue data | Billing and revenue data for the team's own product only, as collected by the billing service (invoices, payments, subscriptions, credits and refunds, chargebacks, stops and resumptions), read-only; not the booked revenue, which comes from the books | Revenue collection & billing operations (Management Team), on the row Revenue collection & billing operations to Business analytics, one-way, settled by the third open register (pt3-048, round 3, 10 December 2026; the cartographer draws it). No cross-domain contract or event is written yet | Customer personal data only as Business Support's privacy policy allows | when the report includes billed or collected amounts |
| The team's agreed sales targets and marketing goals | The goals the results are set against | Sales & customer contracts and Marketing (`pt:capability/sales-target-setting`, `pt:capability/marketing-goal-setting`; same domain) | no | when goals are agreed |
| *Proposed.* The period reported on | The period the results cover | Business analyst; Open: no rule defines the periods (question 4) | no | always |
| *Proposed.* The reporting standard and metric definitions | How results are measured so teams compare like with like | Business analytics methods & training (Business Support Team), as adopted by the team | no | Open (question 5) |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The commercial results report: the figures | The product's commercial results for the period, against the team's goals or as baselines | Business analytics (held there); the Product Team; roles of Go-to-Market. *Proposed:* Open: Team budget & P&L and Product roadmap & improvement (graph and journeys only; no row; questions 3 and 7) | *Proposed:* Open: no, if the report shows results for the product only (question 6) |
| *Proposed.* The commercial results report: the commentary | Commentary added by AI, marked as commentary | As above | As above |

Nothing leaves the team from this capability.

## Preconditions

1. Data about the product's commercial results has been prepared for analysis (scenario "Commercial results are reported to the team against its goals"; made true by `pt:capability/analytics-data-preparation`).
2. *Proposed.* The period reported on has been stated (entry, "Starts when"; which periods exist is open, question 4).

Agreed goals are not a precondition: the report is used to prepare baselines before goals are agreed (scenario "Results are reported as baselines before goals are agreed").

## Guarantees

1. A commercial results report is recorded and the team's roles can read it; it sets the results against the team's agreed goals ("Commercial results are reported to the team against its goals").
2. Where no goals are agreed, the report gives the results as baselines, starting values without judgement, and says so ("Results are reported as baselines before goals are agreed"; steward survey, Go-to-Market 8).
3. *Proposed.* The figures are computed the same way every time: the same prepared data gives the same figures. Commentary added by AI is marked as commentary and kept apart from the figures ("The same data gives the same figures"; rests on the candidate mode).
4. No report is produced from data that has not been prepared ("No report is produced from data that has not been prepared").
5. The report decides nothing: it changes no budget, target, price or roadmap, and the decision stays with the role or the team that makes it ("The report decides nothing"; `pt:catalog/invariant/consensus-not-voting`). It is not a record in the books and not the product P&L (entry, Exceptions). Where it informs the next budget, it does so through Revenue and cost forecasting, never directly into the draft budget (steward survey, Finance 6).
6. Every report records the method and the version used; a retired method does not stop work in progress, which is marked as done with a retired method ("The report records the method and version used"; Go-to-Market 8).

7. Billed and collected amounts from central billing are shown as billing figures, never as booked revenue; they may differ from booked revenue in a period, and the explained P&L from Business Support stays the source of booked results (third open register pt3-048, round 3, notes of `mgmt-finance-investor-relations` and `bss-financial-advisory`; "Billing figures are not reported as booked revenue").

It promises nothing about which results the report holds, about billing and revenue data being complete, or about the report reaching another domain (questions 1, 3 and 7).

## Error behaviour

Codes marked *new* are proposed in the notes for the team's `contracts/errors.md`; the others exist there. No scenario covers the `undecided` rows.

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| A report is asked for and the data has not been prepared (precondition 1) | `pt.not-ready.analytics-data-not-prepared` | No report is produced (guarantee 4) | Has the data prepared (Analytics data preparation) |
| A report is to be recorded with no method and version stated | `pt.not-ready.analysis-method-not-recorded` (*new*, steward-survey decisions) | No report is recorded (guarantee 6) | States the method and version used |
| *Proposed.* A report is looked for and none is recorded for the period | `pt.not-found.commercial-results-report-not-found` (*new*) | Nothing is returned | Has the report made |
| The report is asked for as a decision on a budget, a target, a price or the roadmap | `pt.declined.analysis-findings-are-not-a-decision` | Nothing is decided (guarantee 5) | Takes the report to the role or the team that decides |
| *Proposed.* It must be known which results or measures the report holds, or by which metric definitions | `pt.undecided.commercial-results-content-undefined` (*new*) | No result is reported on an assumed definition | Stops and raises the open question (questions 1 and 5) |
| *Proposed.* The report is asked for a period no rule defines | `pt.undecided.commercial-results-period-undefined` (*new*) | Open | Stops and raises the open question (question 4) |
| *Proposed.* It must be known whether the report may show results for a named customer or a person | `pt.undecided.customer-data-use-in-analysis` | Nothing that names a person is recorded in the report | Stops and raises the open question (question 6) |
| *Proposed.* The report is to pass to a subdomain outside Go-to-Market and no context-map row carries it | `pt.undecided.analysis-findings-handover-not-agreed` | Nothing crosses on an unrecorded link | Stops and raises the open question (questions 3 and 7) |

## Rules enforced

- `pt:catalog/invariant/consensus-not-voting`: guarantee 5.
- `bss:catalog/policy/marketing-and-analytics-methods-and-training-only`: the reporting standard enters as a method the team uses; it sets no goal or target (Inputs).
- `bss:catalog/policy/privacy-requirements-published-once-for-every-team`: named for the undecided error; no requirement is published to Business analytics.
- Guarantee 3 rests on the graph's mode and its reason (candidate); guarantee 4 rests on a decided scenario. The absence of an approval rests on the candidate mode (deterministic).

## Related capabilities

Edges within `pt:journey/budget-tracking-and-variance` only.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| `pt:capability/commercial-results-reporting` | parallel_with | `mgmt:capability/budget-spend-tracking` | Both in stage 1, "Collection of spend and revenue reports"; no source shows either using the other's output |
| `pt:capability/commercial-results-reporting` | parallel_with | `mgmt:capability/company-card-administration` | As above |
| `pt:capability/commercial-results-reporting` | parallel_with | `mgmt:capability/employee-expense-reimbursement` | As above |
| `pt:capability/commercial-results-reporting` | parallel_with | `bss:capability/team-usage-reporting` | As above |
| `pt:capability/commercial-results-reporting` | precedes | `pt:capability/budget-tracking-and-variance` | Stage 1 before stage 3. Mere order: that contract's preconditions do not need the report, and it leaves the source of revenue actuals open |

Not reported: `requires` on `pt:capability/analytics-data-preparation` (it makes precondition 1 true, but it is not a capability of this journey).

## Links

- Capability entry: [`../capabilities/commercial-results-reporting.md`](../capabilities/commercial-results-reporting.md)
- Specification: [`../specifications/commercial-results-reporting.feature`](../specifications/commercial-results-reporting.feature)
- Rules: [`../invariants/consensus-not-voting.md`](../invariants/consensus-not-voting.md); [`marketing-and-analytics-methods-and-training-only`](../../../business-support/knowledge-catalog/policies/marketing-and-analytics-methods-and-training-only.md); [`privacy-requirements-published-once-for-every-team`](../../../business-support/knowledge-catalog/policies/privacy-requirements-published-once-for-every-team.md)
- Decisions: Product Team steward survey, Go-to-Market 8 and Finance 6; third open register pt3-048.
- Cross-domain contracts it relies on: none written. No context-map row carries the report out of Go-to-Market. Billing and revenue data come in on the row Revenue collection & billing operations to Business analytics (third open register pt3-048); its cross-domain contract and event are not written yet (the sending side is the Management Team's; fourth open register pt4-028). No payment card data passes on that row; only a provider's reference token, the last four digits and the card type, and only where a report needs it (fourth open register P-19, draft). `pt.undecided.billing-and-revenue-data-source-undefined` is no longer cited here.

## Open questions

For the steward:

3. **Whether this report is the source of revenue actuals for the budget comparison**, or whether they come from the Management Team's central billing (entry, open question 3). The answer would add a context-map row, could change stage 1 of the journey, and would make the `precedes` edge a `requires`. Needs agreement from `pt-finance` and `mgmt-finance-investor-relations`.

Parked (numbers follow the entry):

1. What "commercial results" hold.
2. Settled (third open register pt3-048, round 3, consent of `mgmt-finance-investor-relations`, `bss-data-management-security`, `bss-financial-advisory` and `pt-go-to-market`, 10 December 2026): billing and revenue data come from Revenue collection & billing operations on their own one-way row to Business analytics, read-only, for the team's own product only, and not as booked revenue (guarantee 7). Still open: the cross-domain contract and event for the row; and, as a note for Business Support's privacy policy, that payment card data does not pass on this row.
4. The reporting period and how often.
5. Whether the report must follow Business Support's reporting standards. Needs agreement from `bss-marketing-analytics-enablement`.
6. Customer data and personal data in the report; no law is stated. Needs agreement from `bss-data-management-security`.
7. How the report reaches Product roadmap & improvement. Needs agreement from `pt-product-evolution`.
8. Figures found wrong after use; review of the AI commentary.
9. "Commercial results" and "product results".
