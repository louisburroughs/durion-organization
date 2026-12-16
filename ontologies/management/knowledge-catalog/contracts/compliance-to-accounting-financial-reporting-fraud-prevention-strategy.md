---
id: mgmt:catalog/contract/compliance-to-accounting-financial-reporting-fraud-prevention-strategy
status: accepted
steward: mgmt:role/compliance-officer
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: cross-domain
context_map_link:
  from: mgmt:subdomain/compliance
  to: mgmt:subdomain/accounting-financial-reporting
  carries: "Fraud-prevention strategy"
  maps:
    - ontologies/management/domain-models/context-map.md
graph_nodes:
  - mgmt:subdomain/compliance
  - mgmt:subdomain/accounting-financial-reporting
  - mgmt:capability/fraud-prevention-strategy
  - mgmt:capability/financial-fraud-controls
sources:
  - ontologies/management/domain-models/context-map.md (section 1, Compliance to Accounting & financial reporting; section 2, Risk & Compliance to all domains)
  - ontologies/management/domain-models/domain-map.md (Compliance row; Accounting & financial reporting row; Decisions from review, "Who owns employee expenses, company cards and financial fraud?")
  - mgmt:catalog/policy/fraud-controls-operated-in-finance-under-compliance-strategy
  - mgmt:catalog/policy/obligations-published-once-for-every-domain
  - mgmt:catalog/contract/fraud-prevention-strategy
  - mgmt:catalog/contract/financial-fraud-controls
---

# Fraud-prevention strategy: cross-domain contract

The fraud-prevention strategy set in Compliance, and each revision of it, is made available to Accounting & financial reporting, where the fraud controls are operated under it. It promises nothing about which controls Finance runs or how.

## Context-map link realized

| From | To | What flows | Why |
| --- | --- | --- | --- |
| Compliance | Accounting & financial reporting | Fraud-prevention strategy | Finance operates the fraud controls under Compliance's strategy |

Shown in one map only, [`ontologies/management/domain-models/context-map.md`](../../domain-models/context-map.md) (section 1): both ends are in the Management Team. Section 2 of the same map sets the pattern for what Risk & Compliance publishes: "Risk & Compliance → all domains", an open host service with a published language.

## Owner

Compliance subdomain, Risk & Compliance domain, Management Team. It owns the meaning of the fraud-prevention strategy. Accounting & financial reporting (Finance & Investor Relations domain) is its customer: it owns the fraud controls, their operation and the investigation of suspected fraud, except where anyone in Accounting & financial reporting is implicated: then the finding passes to Compliance by named hand-over and Compliance has it investigated by an outside investigator (Finance & Investor Relations 9, as amended). A subdomain says where the responsibility lives; the accountable role is a separate question.

## Exposed

| What | Kind of fact | Personal data | When it is available |
| --- | --- | --- | --- |
| The fraud-prevention strategy | The strategy the fraud controls are operated under. Open: its content (open question 1) | no | Once it has been set in Compliance (capability contract, guarantee 2) |
| A revision of the strategy | The changed strategy, as a new version | no | When the strategy is revised, including after a fraud case shows a weakness (capability contract, guarantee 3) |

## Required

| What | Kind of fact | Personal data | When it is needed |
| --- | --- | --- | --- |
| *Proposed.* Nothing is recorded as needed from Accounting & financial reporting on this link | Open: whether the operation of the controls and control test results come back; fraud findings come back on their own row (open question 2) | no | Open |

## Permitted interactions

Kind of interface: a published constraint inside the Management Team, in the open-host form every domain consumes as is (context map, section 2). It is not an approval gate on any transaction.

| Who (subdomain or role) | May | May not |
| --- | --- | --- |
| Compliance | Set and revise the strategy and make each version available | Operate or change a fraud control: the controls sit in Accounting & financial reporting (policy, point 1) |
| Compliance | | Establish facts about a suspected fraud or a person: that sits in financial fraud investigation, except fraud implicating someone in Accounting & financial reporting, which is investigated under Compliance with an outside investigator (`mgmt:capability/controller-fraud-outside-investigation`; Finance & Investor Relations 9, as amended) |
| Accounting & financial reporting | Operate the fraud controls under the strategy, including those for expenses and company cards (policy, point 4) | Set or change the strategy (policy, point 2) |
| *Proposed.* Accounting & financial reporting | | Operate a control as if the strategy called for it when no strategy has reached it (`mgmt.not-ready.fraud-prevention-strategy-not-received`) |

Who may change a control after a revision is open (`mgmt.undecided.fraud-control-change-authority`).

## Shared meaning

| Term | Glossary | Note |
| --- | --- | --- |
| Fraud-prevention strategy | Management | Content not recorded |
| Fraud control | Management | Which controls exist is not recorded |

## Error behaviour

| When | Code | What the other side does next |
| --- | --- | --- |
| *Proposed.* Accounting & financial reporting is to operate the controls and no strategy has reached it | `mgmt.not-ready.fraud-prevention-strategy-not-received` (existing) | Asks Compliance for the strategy |
| *Proposed.* The strategy is asked for and none has been set | `mgmt.not-found.fraud-prevention-strategy-not-set` (new) | Asks Compliance to set it |
| *Proposed.* What the strategy must contain is needed and not defined | `mgmt.undecided.fraud-prevention-strategy-content-not-defined` (new) | Stops and raises the open question |

## Links

- Capability contracts on each side: Compliance: [`fraud-prevention-strategy`](fraud-prevention-strategy.md). Accounting & financial reporting: [`financial-fraud-controls`](financial-fraud-controls.md).
- Specifications: [`../specifications/fraud-prevention-strategy.feature`](../specifications/fraud-prevention-strategy.feature), [`../specifications/financial-fraud-controls.feature`](../specifications/financial-fraud-controls.feature)
- Rules: [`../policies/fraud-controls-operated-in-finance-under-compliance-strategy.md`](../policies/fraud-controls-operated-in-finance-under-compliance-strategy.md), [`../policies/obligations-published-once-for-every-domain.md`](../policies/obligations-published-once-for-every-domain.md)
- Decisions: Management domain map, Decisions from review, "Who owns employee expenses, company cards and financial fraud?"

## Open questions

1. What the strategy contains and which controls it calls for (policy, open question 1).
2. Whether the operation of the controls and control test results come back from Accounting & financial reporting to Compliance (policy, open question 2). Fraud findings are decided: they reach Compliance without names, or by named hand-over where someone in Accounting & financial reporting is implicated, over the row Accounting & financial reporting to Compliance, not on this link (steward survey Finance & Investor Relations 9).
3. Whether the strategy also reaches Payables directly (graph edge "application of the strategy to expenses and company cards"); no context-map row runs from Compliance to Payables.
4. How a new version is made known to Accounting & financial reporting, and from when it applies.
