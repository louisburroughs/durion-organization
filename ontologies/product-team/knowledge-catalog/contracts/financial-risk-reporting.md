---
id: pt:catalog/contract/financial-risk-reporting
status: draft
steward: TBD
version: 0.1.0
supersedes:
contract_kind: capability
capability: pt:capability/financial-risk-reporting
graph_nodes: [pt:capability/financial-risk-reporting]
sources:
  - pt:catalog/capability/financial-risk-reporting
  - pt:catalog/specification/financial-risk-reporting
  - pt:catalog/invariant/consensus-not-voting
  - bss:catalog/policy/financial-advice-is-advisory
  - bss:catalog/contract/pricing-budgeting-expense-advisory-to-team-budget-pl-advice
  - pt:catalog/contract/budget-tracking-and-variance
  - pt:catalog/contract/revenue-and-cost-forecasting
  - ontologies/product-team/domain-models/domain-map.md
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/management/domain-models/context-map.md
  - ontologies/management/domain-models/journey-map.md
  - ontologies/product-team/knowledge-graph/graph.yaml
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Financial Advisory 3)
  - ontologies/management/domain-models/reviews/survey-knock-on/conflicts/open-points/leftovers/OUTCOME.md (L3)
---

# Financial risk reporting: capability contract

Promises a Product Team, and whoever reads its report, that a financial risk report states risks identified in the product's budget, forecast and P&L, that it is the team's report only once the accountable role has approved it, and that reporting a risk decides nothing by itself. Written for `mgmt:journey/portfolio-review-cycle`, stage 1 ("Collection of product results and health"); the capability's other journeys were read for inputs and triggers only. The capability sits in **Team budget & P&L** (`pt:subdomain/team-budget-pl`). It is a draft of a candidate capability; all roles named are candidates, and the grouping of inputs and outputs is *Proposed*.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The agreed operating budget and the comparison with actuals | The team's budget and its variances (`pt:catalog/contract/budget-tracking-and-variance`) | Team budget & P&L (same subdomain) | Open: the comparison is flagged until it is decided whether the spend report shows spend by person | at least one of the three sources |
| The forecast | The product's projected revenue and costs, with its assumptions (`pt:catalog/contract/revenue-and-cost-forecasting`) | Team budget & P&L (same subdomain) | no | at least one of the three sources |
| The product P&L | The product's results for a period, as reported and explained | Business Support reports and explains it; it arrives as the one message "team P&L explained", which lands in Team budget & P&L (Financial Advisory 3). Open: the context-map row still ends in Profit participation allocation until it is moved (question 6) | no | at least one of the three sources |
| Financial exposure from vendor commitments | What the team is committed to pay its vendors | Purchasing & outside services (same domain); Team purchasing coordinator (graph, contributing role) | no | when the team has vendor commitments |
| The team's own vendor risk result | The supplier risk result the team made and keeps for its own vendor, with any dependency and second-source view (L3). Nobody outside the team approves it; any vendor risk is stated in the financial part of the report | Purchasing & outside services (`pt:capability/team-vendor-management`, `pt:capability/team-vendor-exit-planning`; same domain) | no | when the team has a vendor risk result |
| Advice on the risk | Business Support's advice on the budget and forecast the risks are read from | Pricing, budgeting & expense advisory (Business Support Team), row "pricing, expense, budget and funding advice" | no | when the team asks for it |
| The team's agreement | What the team agrees it reports and how it responds | Consensus decisions & escalation (graph edge). Open: whether a report needs it to stand (question 1) | no | Open |
| The approval of the report | That the accountable role approves or declines the drafted report | Team finance steward | no | always, before a draft is the report |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The financial risk report | The financial risks identified in the product's budget, forecast and P&L, and what each was read from. Open: whether it also carries the team's response (question 5) | Team budget & P&L; Team finance steward | no. Open: a risk read from people costs could show a member's own pay (question 7) |
| The report, as an input to the team's risk report | The same fact, with any vendor risk stated in it (L3) | Team risk reporting (`pt:capability/team-risk-reporting`, Project management; Product Team Management domain), which sends the team's one approved risk report per cycle to `mgmt:capability/enterprise-risk-register`. This capability sends nothing to Enterprise risk on its own | as above |
| The report, for the portfolio review | The same fact, collected at stage 1 of the review | Open: no row carries it to Product portfolio management; the review may read it from the enterprise risk register instead (question 3) | as above |

## Preconditions

1. The team has at least one of an operating budget, a forecast or a product P&L to read (scenario "Financial risks found in the budget, forecast and P&L are reported once approved", first Given; graph description).
2. Before a draft is the report: the Team finance steward has approved it (scenario "A drafted report is not the team's report until it is approved"; rests on the candidate mode and its reason in the graph).

## Guarantees

1. An approved report states the financial risks identified and what each was read from (scenario "Financial risks found in the budget, forecast and P&L are reported once approved"; graph description).
2. A draft is never given as the team's report before the Team finance steward has approved it, and a declined draft does not stand; an earlier approved report is unchanged by a declined draft (scenarios "A drafted report is not the team's report until it is approved" and "A draft the Team finance steward declines does not stand").
3. Reporting a risk decides nothing: it changes neither the operating budget, which only the team's consensus agrees, nor the forecast (scenario "Reporting a risk changes neither the budget nor the forecast"; `pt:catalog/invariant/consensus-not-voting`).
4. Advice on a risk never approves or refuses the report (scenario "Advice on a risk leaves the report with the team"; `bss:catalog/policy/financial-advice-is-advisory`).
5. Nothing is passed to Enterprise risk from this capability: the financial risk reaches it only inside the team's one risk report, assembled by Team risk reporting (L3). Nothing is passed to the portfolio review on a link no context map records (entry, Exceptions; scenario "The financial risk reaches Enterprise risk only through the team's risk report").

It promises nothing about what counts as a financial risk, when a report is due, the cycle or content of the team's risk report (Enterprise risk's policy content), or how Enterprise risk assesses and treats what it receives (questions 3 and 4).

## Error behaviour

Codes marked *new* are proposed in this run's notes for the team's `contracts/errors.md`. No scenario covers the `undecided` rows; they stop and raise the open question.

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| A report is to be drafted and the team has no budget, forecast or P&L to read (precondition 1) | `pt.not-ready.financial-risk-sources-not-available` (*new*) | No report is drafted; an earlier approved report is unchanged | Have a budget, a forecast or a P&L prepared, then start again |
| The report is asked for and only a draft exists that the Team finance steward has not approved (precondition 2) | `pt.not-ready.financial-risk-report-not-approved` (*new*) | The draft is not given as the report (guarantee 2) | Take the draft to the Team finance steward |
| The Team finance steward declines the drafted report | `pt.declined.financial-risk-report-not-accepted` (*new*) | The draft does not stand; an earlier approved report is unchanged (guarantee 2) | Change the draft and propose it again |
| A report is looked for and none exists for the product | `pt.not-found.financial-risk-report-not-found` (*new*) | Nothing is returned as a report | Have one prepared |
| The report is to pass to the portfolio review | `pt.undecided.financial-risk-report-handover-not-agreed` (*new*) | Nothing is passed on an unrecorded link (guarantee 5) | Stop and raise the open question (question 3). The route to Enterprise risk is decided (L3) and raises no such error |
| It must be known whether the report needs the team's consensus to stand | `pt.undecided.financial-risk-report-agreement-route` (*new*) | Nothing is treated as agreed by assumption | Stop and raise the open question (question 1) |
| It must be known whether something counts as a financial risk, or whether a reporting point has come round | `pt.undecided.financial-risk-criteria-undefined` (*new*) | Nothing is ranked or left out against an assumed threshold | Stop and raise the open question (question 4) |

Failures of the advice are defined by Business Support's contracts; failures of the register by the Management Team's.

## Rules enforced

- `pt:catalog/invariant/consensus-not-voting`: guarantee 3.
- `bss:catalog/policy/financial-advice-is-advisory` (Business Support's rule; honoured from the team's side): guarantee 4.
- Precondition 2 and guarantee 2 rest on the candidate mode in the graph, not on a catalog rule.

## Related capabilities

Edges within `mgmt:journey/portfolio-review-cycle` only.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| `pt:capability/financial-risk-reporting` | parallel_with | `pt:capability/product-results-reporting` | Both in stage 1; no source shows either using the other's output |
| `pt:capability/financial-risk-reporting` | parallel_with | `pt:capability/product-health-assessment` | Both in stage 1; no source shows either using the other's output |
| `pt:capability/financial-risk-reporting` | parallel_with | `bss:capability/product-p-l-reporting` | Both in stage 1. Not `requires`: the P&L is one of three sources, and a report can be read from the budget or the forecast alone (precondition 1) |
| `pt:capability/financial-risk-reporting` | precedes | `mgmt:capability/enterprise-risk-register` | Stage 1 before stage 2. Not `triggers` or `requires`: since L3 the report reaches the register inside the team's risk report, so the direct edge is for the graph steward to review (see the notes file) |
| `pt:capability/financial-risk-reporting` | precedes | `pt:capability/team-risk-reporting` | L3: the financial risk report is an input to the team's one risk report |

Not reported: edges to `mgmt:capability/revenue-concentration-monitoring` and `tech:capability/technical-risk-reporting` (stage 2; no source relates them to this capability beyond stage order through the register).

## Links

- Capability entry: [`../capabilities/financial-risk-reporting.md`](../capabilities/financial-risk-reporting.md)
- Specification: [`../specifications/financial-risk-reporting.feature`](../specifications/financial-risk-reporting.feature)
- Rules: [`../invariants/consensus-not-voting.md`](../invariants/consensus-not-voting.md); [`financial-advice-is-advisory`](../../../business-support/knowledge-catalog/policies/financial-advice-is-advisory.md)
- Decisions (domain map "Decisions from review" row, ADR or DDR): none recorded for financial risk. Nearest: Product Team domain map, "Who watches the risk from AI agents ...?" ("as it does other product risk").
- Cross-domain contracts it relies on: [`pricing-budgeting-expense-advisory-to-team-budget-pl-advice`](../../../business-support/knowledge-catalog/contracts/pricing-budgeting-expense-advisory-to-team-budget-pl-advice.md) (Business Support's; carries the advice). None is written for the report to Enterprise risk: no context-map row carries it.

## Open questions

For the steward:

1. **Whether a report stands on the Team finance steward's approval alone, or only once the team has agreed by consensus** what it reports and how it responds. The graph gives approval to a role holder and also relates the capability to Consensus decisions & escalation; the Product Team journey puts consensus at stage 3. The answer would change precondition 2, guarantee 2 and the scenarios on approval.
2. Settled (L3): financial risk reaches Enterprise risk only inside the team's one risk report (`pt:capability/team-risk-reporting`); the report is an input there, so no row from Team budget & P&L to Enterprise risk is needed. Which Product Team role sends the team's report stays parked as a role question (Management domain map).
3. **Where the portfolio review collects the report from**: the team at stage 1, or the enterprise risk register at stage 2. The answer would change the journey's stages. Needs agreement from `mgmt-strategy-governance`.

Parked:

4. **What counts as a financial risk, and when a reporting point comes round.**
5. **Whether the report carries the team's response** as well as the risk.
6. **The P&L as an input**: settled in part (Financial Advisory 3): "team P&L explained" lands in Team budget & P&L, and Profit participation allocation and Pricing & subscriptions read it there. The Product Team context-map row still ends in Profit participation allocation and is to be moved by the context-map cartographer.
7. **Personal data** where a risk is read from people costs; Data Management & Security has not reviewed the flags.
