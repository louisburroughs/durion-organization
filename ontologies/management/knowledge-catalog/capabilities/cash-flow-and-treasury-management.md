---
id: mgmt:catalog/capability/cash-flow-and-treasury-management
status: accepted
steward: mgmt:role/treasurer
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [mgmt:capability/cash-flow-and-treasury-management]
sources:
  - ontologies/management/domain-models/domain-map.md (Finance & Investor Relations, Capital planning; Decisions from review, "Who keeps the corporation's own records and the list of who may bind it")
  - ontologies/management/domain-models/context-map.md (section 1, links of Capital planning; section 2, All domains to Risk & Compliance)
  - ontologies/management/domain-models/journey-map.md
  - ontologies/management/knowledge-graph/graph.yaml (capability, roles and journeys)
  - mgmt:catalog/capability/capital-allocation
  - ontologies/management/domain-models/decisions-steward-survey.md (Finance & Investor Relations 4)
---

# Cash flow and treasury management

Forecasts and manages the corporation's cash position, tracking the plan against receipts and actuals. This entry covers what the journey *Allocating capital and funding envelopes across the product portfolio* needs: the cash forecast, its tracking against cash receipts and actuals, and the report of financial exposure to Enterprise risk. Moving cash is not covered: release sits in Treasury controls administration (Finance & Investor Relations 4; R-13 and K-10 on who releases).

## Where it sits

Capital planning subdomain, Finance & Investor Relations domain, Management Team. (A subdomain says where the responsibility lives; it does not act.) The domain map gives Capital planning "cash flow and treasury" (Management domain map, Capital planning row and the table of where capabilities sit).

## Roles

- Accountable: Treasurer (`mgmt:role/treasurer`).
- Contributing: Billing operations specialist (`mgmt:role/billing-operations-specialist`): cash receipts from central revenue collection. Financial controller (`mgmt:role/financial-controller`): actuals from the closed books.
- The Enterprise risk officer (`mgmt:role/enterprise-risk-officer`) receives the financial exposure in other journeys (`mgmt:journey/cash-and-payment-run-cycle`, stage 6); that role is not a contributor to this capability in the graph.

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate. Mode: AI-led and human-approved, with a deterministic part. Provider: in-house. Reason given in the graph: AI builds the forecast from receipts and actuals by rule; a role holder approves the forecast and any movement of cash.

## Starts when

In this journey: a capital planning round opens, or the strategy, the cash position or the product portfolio changes materially (trigger of `mgmt:journey/portfolio-capital-allocation`, candidate), and a forecast of available cash and funding sources is needed (stage 2). In other journeys a cash forecasting date arrives (`mgmt:journey/cash-and-payment-run-cycle`, trigger). What counts as "materially", and how often a forecast is made, are not defined.

## Ends when

In this journey: a cash forecast that a role holder has approved exists, built from the cash receipts and the actuals, and is available to capital allocation as the forecast of available cash and funding sources (capital allocation contract, precondition 3). Any funding gap or commitment the forecast shows has been reported to Enterprise risk as financial exposure.

## Exceptions

Settled by a recorded decision, a map or the candidate mode:

- A forecast has been prepared and no role holder has approved it: it is not the cash forecast, and capital allocation does not rely on it (graph, mode reason; a candidate).
- The cash receipts or the actuals have not been supplied: no forecast is built. The two are the only sources the maps name ("Collected cash funds the cash-flow plan"; "Plans are tracked against actuals", Management context map).
- The forecast shows a funding gap or a commitment: it is reported to Enterprise risk as financial exposure, in Finance's own terms; Risk & Compliance translates it into its risk taxonomy (Management context map, section 1, Capital planning to Enterprise risk; section 2, All domains to Risk & Compliance).

Not settled; each is an open question:

- Whether the bank mandate needs two authorizations for a release (Governance's to record). The release itself sits in Treasury controls administration (Finance & Investor Relations 4; R-13 and K-10 on who releases).
- The forecast shows a shortfall below the risk appetite: what follows is not stated. (A shortfall above it triggers the immediate report: Finance & Investor Relations 4, Open questions 4.)
- The actuals are for a period that is not closed. The graph's role edge says "actuals from the closed books"; whether a forecast may use figures of an open period is not recorded.
- The approver declines the forecast: what the planning round does meanwhile is not recorded.

## Rules it depends on

- "Collected cash funds the cash-flow plan" (Management context map, Revenue collection & billing operations to Capital planning, "Cash receipts"). Recorded on the map; no catalog entry.
- "Plans are tracked against actuals" (Management context map, Accounting & financial reporting to Capital planning, "Actuals"). Recorded on the map; no catalog entry.
- "Funding gaps and commitments are risk" (Management context map, Capital planning to Enterprise risk, "Financial exposure"). Recorded on the map; the link's contract is [`capital-planning-to-enterprise-risk-financial-exposure`](../contracts/capital-planning-to-enterprise-risk-financial-exposure.md) (draft).
- "Capital planning operates the bank controls under the authority Governance records" (Management context map, Governance to Capital planning; Management domain map, Decisions from review). Bears on moving cash, which this entry does not cover.
- "Payments are made within the cash plan" (Management context map, Capital planning to Payables, "Payment runs"). The payment runs are scheduled in payment run planning, another capability of the same subdomain.
- "Only disclosed figures leave the domain" (Management context map, section 2, Finance & Investor Relations). The cash forecast is an internal plan.
- [Portfolio capital is planned apart from the corporation's own capital spending](../policies/portfolio-capital-apart-from-corporate-own-spending.md) (Management Team, draft): the cash forecast covers the corporation's cash as a whole, but nothing here allocates capital to either.

## Used by

- `mgmt:journey/portfolio-capital-allocation`, stage 2, "Forecast of available cash and funding sources" (the journey this entry was written for).
- Also, in the Management graph, not covered by this entry: `mgmt:journey/cash-and-payment-run-cycle` (stage 1), `mgmt:journey/credit-facility-lifecycle` (stage 1), `mgmt:journey/capital-raise` (stage 1), `mgmt:journey/subscription-billing-to-cash` (stage 4), `mgmt:journey/product-financial-wind-down` (stage 6), `mgmt:journey/profit-participation-determination` (stage 5), `mgmt:journey/yearly-pay-rate-adjustment` (stage 2), `mgmt:journey/payroll-run` (stage 4), `mgmt:journey/enterprise-risk-reporting-cycle` (stage 1), `mgmt:journey/corporate-continuity-plan` (stage 1), `mgmt:journey/company-restructuring-or-transaction` (stage 2), `mgmt:journey/product-sale-or-spin-off` (stage 6), `mgmt:journey/mgmt-corporate-capital-spending` (stage 2).

## Specification

[`../specifications/cash-flow-and-treasury-management.feature`](../specifications/cash-flow-and-treasury-management.feature)

## Contract

[`../contracts/cash-flow-and-treasury-management.md`](../contracts/cash-flow-and-treasury-management.md) (draft). Cross-domain: [`../contracts/capital-planning-to-enterprise-risk-financial-exposure.md`](../contracts/capital-planning-to-enterprise-risk-financial-exposure.md) (draft).

## Personal data

None in what this entry covers. Cash receipts and actuals reach the forecast as totals for the corporation and for a product and team, never as what a named customer paid or a named person was paid. Whether any input carries personal data in practice is not recorded (Open question 8).

## Evidence

No outside evidence is in the RAG for this capability. Nothing in this entry states a legal rule. Points still needed are in Open question 9.

## Open questions

1. **Who may release a movement of cash: settled.** Treasury controls administration releases a payment run under the bank mandate, by a role separate from scheduling and paying (Finance & Investor Relations 4, 7 December 2026). This capability moves no cash. Whether the mandate needs two authorizations is Governance's to record.
2. What the cash forecast contains: its horizon, its periods, how often it is made, and whether it is one forecast or one per purpose (planning round, payment run, payroll).
3. What "available cash and funding sources" covers besides cash: the journey map names credit facility management in the same stage, and retained funds reach capital allocation by a liaison that no context-map row carries (capital allocation entry). The forecast tracks facility headroom (Finance & Investor Relations 4); in what form it enters is not recorded.
4. **Shortfalls: settled.** The forecast tracks shortfalls, and one above the risk appetite triggers the immediate report (Finance & Investor Relations 4). What follows on Enterprise risk's and Governance's side is theirs.
5. Whether the forecast may use figures of a period whose books are not closed.
6. What counts as financial exposure, when it is reported to Enterprise risk (at each forecast, or only when a gap appears), and whether capital allocation and credit facility management also report it on the same link (capital allocation entry, open question 10).
7. Who approves the forecast: the graph names only the accountable role. Whether the role holder who approves may be the one who had it prepared is a role question (Management domain map, open questions).
8. Whether cash receipts or actuals ever reach the forecast at a level that identifies a customer or a person. Business Support's security and privacy policies would then apply; none is in a catalog entry this entry rests on.
9. Outside evidence is missing (US first, Delaware for the entity; then Canada): whether the corporation's governing documents, its bank mandate or an investor agreement set conditions on how cash is held or moved; whether a credit facility's covenants require a cash forecast or a minimum cash position. None of these documents is in the RAG.
