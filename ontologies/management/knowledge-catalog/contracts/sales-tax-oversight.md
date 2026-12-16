---
id: mgmt:catalog/contract/sales-tax-oversight
status: accepted
steward: mgmt:role/financial-controller
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: mgmt:capability/sales-tax-oversight
graph_nodes: [mgmt:capability/sales-tax-oversight]
sources:
  - mgmt:catalog/capability/sales-tax-oversight
  - mgmt:catalog/specification/sales-tax-oversight
  - mgmt:catalog/contract/billing-provider-management
  - mgmt:catalog/policy/books-kept-per-team-and-consolidated
  - mgmt:catalog/policy/billing-and-collection-through-the-standard-billing-service
  - mgmt:catalog/policy/obligations-published-once-for-every-domain
  - ontologies/management/domain-models/domain-map.md
  - ontologies/management/domain-models/context-map.md
  - ontologies/management/domain-models/journey-map.md
  - ontologies/management/knowledge-graph/graph.yaml
  - ontologies/management/domain-models/decisions-steward-survey.md (Finance & Investor Relations 13)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (mgmt-040)
---

# Sales tax oversight: capability contract

Promises the Financial controller that the sales tax the billing provider handles is compared with the books and that every difference found is flagged for review, and promises Accounting & financial reporting and Revenue collection & billing operations that the check changes neither the books nor the billing service and files nothing. Written for `mgmt:journey/product-billing-setup`, stage 5, which it has since left (Finance & Investor Relations 13); it is used in `mgmt:journey/tax-and-statutory-filing-cycle`, stage 2, and `mgmt:journey/tax-obligation-in-new-jurisdiction`, stage 4. The grouping of inputs and outputs is *Proposed*.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The provider's sales tax figures | The billing provider's reports of the sales tax it has handled (graph, Billing operations specialist's contribution; billing provider management contract, output "The provider's sales tax handling, for review") | Revenue collection & billing operations (same domain); Billing operations specialist | no by kind. Open: whether the reports show individual customers (entry, open question 6) | always |
| The financial records | The books' record of sales tax (context map: "Financial records") | Accounting & financial reporting (same domain) | no | always |
| *Proposed.* Tax rules | The rules the tax position must follow (context map: "Tax rules") | Compliance, in the published form of the obligations register. Open: their content | no | Open |
| *Proposed.* That a place has been set up | That sales tax collection is set up for a new place. A new plan is no longer an input: its treatment is set by billing service configuration and the plan is checked in the filing cycle (Finance & Investor Relations 13) | Revenue collection & billing operations. Open: what the check does for a new place (entry, open question 2) | no | Open |
| Tax & statutory filings' decision on a difference | How a flagged difference is to be put right (Finance & Investor Relations 13) | Tax & statutory filings | no | before any correction |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| *Proposed.* The result of the check | That the provider's sales tax figures agree with the books, or do not. *Proposed:* shape only | Tax & statutory filings; Financial controller | no |
| A sales tax difference | A difference between the provider's figures and the books, flagged for review | Financial controller, for Tax & statutory filings' decision (Finance & Investor Relations 13) | no |
| The decided correction | What is to be corrected, once Tax & statutory filings has decided the difference | Accounting & financial reporting (the books) or billing service configuration in Revenue collection & billing operations (Finance & Investor Relations 13) | no |
| *Proposed.* That something is not done here | That a return, a change to the books, a change to the billing service or a matter for the provider was asked for | Whoever brought it | no |

## Preconditions

1. The billing provider's sales tax figures have been supplied from Revenue collection & billing operations ("Sales tax handled by the billing provider that agrees with the books is recorded as checked", first Given).
2. The financial records have been supplied from Accounting & financial reporting (same scenario, second Given; context map, Accounting & financial reporting to Tax & statutory filings).
3. *Proposed.* A rule says what is compared and what counts as a difference. Open: none is recorded (entry, open question 1).
4. *Proposed.* For a list or a reading: a check has been recorded.

## Guarantees

1. *Proposed.* Where the provider's sales tax figures agree with the books, the check is recorded as showing no difference ("Sales tax handled by the billing provider that agrees with the books is recorded as checked").
2. Where they do not agree, the difference is flagged for the Financial controller's review and the check is never recorded as showing no difference ("A difference is flagged for the Financial controller's review").
3. The check changes nothing in the books ("The check changes neither the books nor the billing service").
4. The check changes nothing in the configuration of the billing service and takes nothing up with the billing provider (same scenario).
5. No tax return or statutory filing is prepared or filed by the check ("The check files nothing").
6. No figure is made up: where the provider's figures or the financial records have not been supplied, nothing is recorded as checked (no scenario; follows from preconditions 1 and 2).
7. *Proposed.* The accountable role holder reviews the results and the flagged differences afterwards (rests on the capability's candidate mode; no scenario, and no period is recorded).
8. The check works in the filing cycle; it does not set a new plan's sales tax treatment, which billing service configuration sets before the plan goes live ("The check works in the filing cycle, not at a plan's set-up"; Finance & Investor Relations 13).
9. Nothing is corrected, in the books or in the configuration, before Tax & statutory filings has decided the difference ("Tax & statutory filings decides each difference before anything is corrected"; Finance & Investor Relations 13).

## Error behaviour

Codes marked *new* are proposed in this run's notes and are not in `errors.md` yet. No scenario covers the `undecided`, `not-found` and `not-ready` ones.

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| A check is to be made and the provider's sales tax figures have not been supplied | `mgmt.not-ready.provider-sales-tax-figures-not-supplied` (*new*) | Nothing is recorded as checked (guarantee 6) | Asks Revenue collection & billing operations for the provider's sales tax reports |
| A check is to be made and the financial records have not been supplied | `mgmt.not-ready.financial-records-for-sales-tax-not-supplied` (*new*) | Nothing is recorded as checked (guarantee 6) | Asks Accounting & financial reporting for the records |
| A return, a change to the books, a change to the billing service configuration or a matter for the provider is asked for here | `mgmt.not-permitted.not-part-of-sales-tax-oversight` (*new*) | Nothing is filed or changed (guarantees 3 to 5) | Takes it where it sits: tax return preparation, Accounting & financial reporting, billing service configuration or billing provider management |
| *Proposed.* A check or a difference is asked about and none is recorded | `mgmt.not-found.sales-tax-check-not-found` (*new*) | Nothing is returned | Checks whether a check was made for the period |
| *Proposed.* The rule of the check is needed and none is recorded | `mgmt.undecided.sales-tax-check-rule-not-defined` (*new*) | Nothing is recorded as agreeing or differing by guess | Stops and raises the open question (entry, open question 1) |
| *Proposed.* The check is called at the set-up of a new place and there are no figures to compare | `mgmt.undecided.sales-tax-oversight-at-set-up` | Nothing is recorded as checked | Stops and raises the open question (entry, open question 2). At a new plan's set-up the treatment is set by billing service configuration (guarantee 8); the call is taken there under `mgmt.not-permitted.not-part-of-sales-tax-oversight` |
| A correction is asked for before Tax & statutory filings has decided the difference | `mgmt.not-ready.sales-tax-difference-not-decided` | The difference stays flagged; nothing is corrected (guarantee 9) | Takes the difference to Tax & statutory filings for its decision |
| *Proposed.* It must be settled how sales tax work divides with billing provider management | `mgmt.undecided.sales-tax-work-division-with-oversight` | Nothing is taken up with the provider here (guarantee 4) | Stops and raises the open question (entry, open question 4) |
| *Proposed.* The check depends on a US state or a Canadian province and the places where customers are located are not listed | `mgmt.undecided.jurisdictions-not-listed` | No state or province is assumed | Stops and raises the open question (entry, open question 7) |

## Rules enforced

- Management domain map, Tax & statutory filings ("sales tax is handled by the billing provider"; no catalog entry): guarantee 5.
- `mgmt:catalog/policy/books-kept-per-team-and-consolidated`: guarantee 3.
- Management domain map, Decisions from review, "Is the standard billing service part of the finance system?" (no catalog entry): guarantee 4.
- `mgmt:catalog/policy/billing-and-collection-through-the-standard-billing-service`: the figures in precondition 1 are those of the one standard billing service.
- The capability's candidate mode (graph: "AI flags differences for periodic review"): guarantee 7. A candidate, not a rule.
- `mgmt:catalog/policy/obligations-published-once-for-every-domain`: the input "Tax rules".

## Related capabilities

Edges to other capabilities of the journey *Setting up a product or plan in central billing* (`mgmt:journey/product-billing-setup`).

None in this journey. After steward survey Finance & Investor Relations 13, this capability works in the filing cycle and has left stage 5 of the set-up journey, which billing service configuration now takes for the plan's sales tax treatment (graph: `mgmt:journey/product-billing-setup`). Its earlier rows here (`parallel_with` Billing provider management, and Finance system configuration `precedes` it) were removed with it. Whether billing service configuration `requires` this capability's decided correction in the filing cycle is not yet an edge of the graph.

In `mgmt:journey/tax-and-statutory-filing-cycle`:

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| Tax planning (`mgmt:capability/tax-planning`) | precedes | Sales tax oversight | Order only: stage 1 before stage 2 |

## Links

- Capability entry: [`../capabilities/sales-tax-oversight.md`](../capabilities/sales-tax-oversight.md)
- Specification: [`../specifications/sales-tax-oversight.feature`](../specifications/sales-tax-oversight.feature)
- Rules: [`../policies/books-kept-per-team-and-consolidated.md`](../policies/books-kept-per-team-and-consolidated.md), [`../policies/billing-and-collection-through-the-standard-billing-service.md`](../policies/billing-and-collection-through-the-standard-billing-service.md)
- Decisions: Management domain map, Decisions from review, "Is the standard billing service part of the finance system?"
- Cross-domain contracts it relies on: none written. Everything this capability takes and gives stays inside Finance & Investor Relations, except "Tax rules", whose row (Compliance to Tax & statutory filings) is Compliance's to write.

## Open questions

1. Precondition 3 cannot be met today: the rule of the check is not recorded (entry, open question 1). `mgmt.undecided.sales-tax-check-rule-not-defined` marks it.
2. Settled for a new plan: oversight leaves set-up (Finance & Investor Relations 13); the graph's stage 5 has changed. What it does for a new place is open (entry, open question 2).
3. Settled: Tax & statutory filings decides each difference, then the books or the configuration are corrected (Finance & Investor Relations 13). Which role in Tax & statutory filings decides is parked as a role question.
4. The division of work with billing provider management (entry, open question 4).
5. Guarantees 6 and 7 have no scenario; guarantee 7 rests on a candidate mode and names no period.
6. The outputs "The result of the check" and "That something is not done here" are *Proposed* shape with no row behind them.
7. The personal-data cells rest on entry open question 6.
