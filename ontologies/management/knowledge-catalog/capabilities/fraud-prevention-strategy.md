---
id: mgmt:catalog/capability/fraud-prevention-strategy
status: accepted
steward: mgmt:role/compliance-officer
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [mgmt:capability/fraud-prevention-strategy]
sources:
  - ontologies/management/domain-models/domain-map.md (Risk & Compliance, Compliance; Finance & Investor Relations, Accounting & financial reporting; Decisions from review, "Who owns employee expenses, company cards and financial fraud?")
  - ontologies/management/domain-models/context-map.md (section 1, Compliance to Accounting & financial reporting, "Fraud-prevention strategy"; Enterprise risk and Compliance, both ways; section 2, Risk & Compliance to all domains)
  - ontologies/management/domain-models/journey-map.md (Investigating suspected financial fraud, stage 6; Setting and revising the fraud-prevention strategy, stages 1 and 4)
  - ontologies/management/knowledge-graph/graph.yaml (capability, basis "map"; roles and journeys)
  - mgmt:catalog/policy/fraud-controls-operated-in-finance-under-compliance-strategy
  - mgmt:catalog/capability/financial-fraud-controls
  - mgmt:catalog/contract/financial-fraud-controls
  - ontologies/management/domain-models/decisions-steward-survey.md (Risk & Compliance 15)
  - ontologies/management/domain-models/decisions-steward-survey.md (Finance & Investor Relations 9)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (mgmt-065)
---

# Fraud-prevention strategy

Sets and keeps current the corporation's strategy for preventing financial fraud, which is operated in Finance through its fraud controls.

## Where it sits

Compliance subdomain, Risk & Compliance domain, Management Team. (A subdomain says where the responsibility lives; it does not act.) Recorded decision: Compliance is responsible for the fraud-prevention strategy; the fraud controls sit in Accounting & financial reporting, and expenses and cards in Payables ([Finance operates the fraud controls under Compliance's strategy](../policies/fraud-controls-operated-in-finance-under-compliance-strategy.md)).

What sits elsewhere, by the capability's graph edges and the same decision:

- Operating the fraud controls, and investigating suspected fraud: Accounting & financial reporting (Finance & Investor Relations), in `mgmt:capability/financial-fraud-controls` and `mgmt:capability/financial-fraud-investigation`.
- Expenses and company cards, to which the strategy applies: Payables (Finance & Investor Relations).
- Fraud risk in the enterprise register: Enterprise risk (same domain).
- Testing the fraud controls: control testing, in Compliance (same subdomain; *Setting and revising the fraud-prevention strategy*, stage 3).

## Roles

- Accountable: Compliance officer (`mgmt:role/compliance-officer`).
- Contributing: Enterprise risk officer (`mgmt:role/enterprise-risk-officer`; fraud risk in the enterprise register).
- In *Investigating suspected financial fraud*, stage 6, the Financial controller (`mgmt:role/financial-controller`) works beside the Compliance officer on the correction of the controls.

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate. Mode: AI-assisted. Provider: in-house. Reason given in the graph: setting strategy is judgement about the corporation's own exposure and controls; AI helps with analysis and drafting.

## Starts when

- In *Investigating suspected financial fraud* (`mgmt:journey/suspected-financial-fraud`), stage 6 "Correction of controls and booking of the loss": the investigation has established the facts and the loss and reported its findings (stage 5), and the findings show a weakness the strategy is revised for.
- In *Setting and revising the fraud-prevention strategy*: the strategy is due for review, or a fraud case or control test shows a weakness (journey trigger); stage 4 takes in fraud findings.

## Ends when

The strategy, or its revision, is set by the Compliance officer and has reached Accounting & financial reporting, where Finance operates the controls under it, and the fraud risk it addresses has been passed to Enterprise risk for the register (journey outcome, *Setting and revising the fraud-prevention strategy*). Changing a control itself is not part of it.

## Exceptions

Settled by a recorded decision:

- A control is to be operated or changed. That is done in Accounting & financial reporting, which operates the controls; setting the strategy operates none ([policy](../policies/fraud-controls-operated-in-finance-under-compliance-strategy.md), points 1 and 2). Who may change a control is still open (`mgmt.undecided.fraud-control-change-authority`, financial fraud controls contract).
- Expenses and company cards: the strategy covers them, and their fraud controls still sit in Accounting & financial reporting (policy, point 4).
- Findings reach Compliance without names. A finding that implicates someone in Accounting & financial reporting passes to Compliance by named hand-over, and Compliance has it investigated by an outside investigator (steward survey Finance & Investor Relations 9; Risk & Compliance 15).

Following from the graph descriptions (not a decision):

- Establishing facts about a person or the loss is not done here: it sits in financial fraud investigation.

Not settled; each is an open question:

- Who agrees the strategy: the Compliance officer alone, or the Management Team by consensus.
- What the strategy contains and which controls it calls for.
- How the operation of the controls comes back to Compliance (open question 3).

## Rules it depends on

- [Finance operates the fraud controls under Compliance's strategy](../policies/fraud-controls-operated-in-finance-under-compliance-strategy.md) (Management Team, draft): points 1 to 4.
- [Obligations are published once for every domain](../policies/obligations-published-once-for-every-domain.md) (Management Team, draft): the strategy is published by Compliance in the open-host form every domain consumes as is (context map, section 2, Risk & Compliance to all domains). Whether the strategy is an obligation in that register is open.
- No rule on the content of the strategy, its review interval or who agrees it is recorded. None can be linked.

## Used by

- `mgmt:journey/suspected-financial-fraud`, stage 6, "Correction of controls and booking of the loss".
- `mgmt:journey/fraud-prevention-strategy-cycle`, stages 1 and 4.

## Specification

[`../specifications/fraud-prevention-strategy.feature`](../specifications/fraud-prevention-strategy.feature)

## Contract

[`../contracts/fraud-prevention-strategy.md`](../contracts/fraud-prevention-strategy.md) (draft). Cross-domain: [`compliance-to-accounting-financial-reporting-fraud-prevention-strategy`](../contracts/compliance-to-accounting-financial-reporting-fraud-prevention-strategy.md), written in this run for the context-map row Compliance to Accounting & financial reporting.

## Open questions

1. Who agrees the strategy: the Compliance officer, or the Management Team by consensus. The mode is AI-assisted, so a person sets it; which role commits the corporation to it is not recorded.
2. What the strategy contains (which frauds, which areas, which controls) and how often it is reviewed. Nothing is in the catalog or the RAG (policy, open question 1).
3. *Decided for findings (steward survey Finance & Investor Relations 9; carried through 10 December 2026, The Board's confirmations, point 16):* the findings reach Compliance without names, or by named hand-over where someone in Accounting & financial reporting is implicated, over the Management context-map row Accounting & financial reporting to Compliance. Still open: how the operation of the controls comes back (policy, open question 2).
4. The graph names Payables for "application of the strategy to expenses and company cards", but no context-map row runs from Compliance to Payables, and the policy (point 4) places the controls for expenses and cards in Accounting & financial reporting. Whether the strategy reaches Payables directly is open.
5. Whether payroll is among the areas the strategy covers (policy, open question 3).
6. Whether the strategy is one of the obligations in the obligations register, or a document of its own.
7. Whether any law or auditor requires an anti-fraud programme of a given form (US federal and the states involved, which are not listed; Canada). No source is in the RAG.
8. The plan for this run listed `mgmt:capability/supplier-claim-pursuit` beside this capability; this run's block did not, so it was not written here.
9. Fraud implicating the Financial controller, or anyone else in Accounting & financial reporting, is investigated under Compliance with an outside investigator (steward survey Risk & Compliance 15, 7 December 2026). *Decided 9 December 2026 (open register, mgmt-065):* the candidate capability `mgmt:capability/controller-fraud-outside-investigation` ("Outside investigation of fraud implicating someone in Accounting & financial reporting") in Compliance runs that investigation; the Compliance officer instructs the outside investigator, who is engaged through Corporate purchasing. Closed here; see that entry for what stays open.
