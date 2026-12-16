---
id: mgmt:catalog/contract/accounting-financial-reporting-to-enterprise-risk-fraud-loss-and-risk-entry
status: accepted
steward: mgmt:role/financial-controller
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: cross-domain
context_map_link:
  from: mgmt:subdomain/accounting-financial-reporting
  to: mgmt:subdomain/enterprise-risk
  carries: "From a fraud investigation on the main branch, only what Enterprise risk must act on: the loss and the risk entry"
  maps:
    - ontologies/management/domain-models/context-map.md
graph_nodes:
  - mgmt:subdomain/accounting-financial-reporting
  - mgmt:subdomain/enterprise-risk
  - mgmt:capability/financial-fraud-investigation
  - mgmt:capability/enterprise-risk-register
sources:
  - ontologies/management/domain-models/context-map.md (section 1, Accounting & financial reporting to Enterprise risk; section 2, All domains to Risk & Compliance)
  - mgmt:catalog/capability/financial-fraud-investigation
  - mgmt:catalog/contract/financial-fraud-investigation
  - mgmt:catalog/specification/financial-fraud-investigation
  - ontologies/management/domain-models/reviews/open-register-2/CONFIRMATIONS.md (Confirmation 20)
  - ontologies/management/domain-models/reviews/open-register-2/confirm-apply/ROUND-2-OUTCOME.md (Q-026)
  - ontologies/management/domain-models/reviews/open-register-3/FINAL-SET.md (mgmt3-017, mgmt3-028)
---

# Fraud loss and risk entry: cross-domain contract

Accounting & financial reporting tells Enterprise risk the loss a financial fraud investigation established, and the risk entry Enterprise risk must act on, in Finance's own terms. It covers only the main branch of `mgmt:journey/suspected-financial-fraud`, where nobody in Accounting & financial reporting is implicated. Nothing else of the findings crosses. It promises nothing about how Enterprise risk rates or treats the risk. Written in the third open register (work item mgmt3-017, 10 December 2026).

## Context-map link realized

| From | To | What flows | Why |
| --- | --- | --- | --- |
| Accounting & financial reporting | Enterprise risk | From a fraud investigation on the main branch of suspected-financial-fraud (nobody in Accounting & financial reporting implicated), only what Enterprise risk must act on: the loss and the risk entry | Enterprise risk is a reader of the findings in both branches; mirrors the Compliance to Enterprise risk row of the outside-investigation branch (Confirmation 20; Q-026) |

Shown in one map only, [`ontologies/management/domain-models/context-map.md`](../../domain-models/context-map.md) (section 1): both ends are in the Management Team. Section 2 of the same map sets the pattern "All domains to Risk & Compliance", with an anti-corruption layer in Risk & Compliance: the report is made in Finance's terms and translated on arrival. The row runs one way; "risk insight back" stays on the team-report rows only (third open register, mgmt3-051).

## Owner

Accounting & financial reporting subdomain, Finance & Investor Relations domain, Management Team: it owns the meaning of the loss it reports. Enterprise risk (Risk & Compliance domain) receives it and owns the risk taxonomy, the register and every decision on treatment. A subdomain says where the responsibility lives; the accountable role is a separate question.

Source capability: `mgmt:capability/financial-fraud-investigation` (operation `hand-over-findings`). Receiving capability: `mgmt:capability/enterprise-risk-register` (operation `record-risk-report`); where the loss may be insured, also the input "Notice of a loss that may be insured" of `mgmt:operation/insurance-programme-management/hand-over-claim-notification`. Both as their tool designs name them. In the graph, the investigation `precedes` the register on the main branch (third open register, mgmt3-028; a graph change for the steward).

## Exposed

| What | Kind of fact | Personal data | When it is available |
| --- | --- | --- | --- |
| The loss | The loss the investigation established, as an amount *Proposed:* and the area it arose in | no | When the findings are established (capability contract, guarantee 2) |
| The risk entry | *Proposed:* What Enterprise risk must act on: the control failure or exposure the loss shows, in Finance's terms | no | When the findings are established (capability contract, guarantee 2) |

*Proposed:* Event: `mgmt:event/financial-fraud-investigation/fraud-loss-and-risk-entry-reported`, emitted by `mgmt:operation/financial-fraud-investigation/hand-over-findings`.

## Required

| What | Kind of fact | Personal data | When it is needed |
| --- | --- | --- | --- |
| Nothing is recorded as needed from Enterprise risk on this link | The row runs one way (mgmt3-051) | no | – |

No fact about a named person crosses this link.

## Permitted interactions

Kind of interface: a report from one domain to Risk & Compliance in the reporting domain's own terms, translated on arrival (context map, section 2).

| Who (subdomain or role) | May | May not |
| --- | --- | --- |
| Accounting & financial reporting | Report the loss and the risk entry in its own terms | Pass the findings in full, or anything naming a person (capability contract, guarantee 9); report from the branch where someone in Accounting & financial reporting is implicated |
| Enterprise risk | Translate the report into its risk taxonomy, record it and decide treatment; pass notice of an insurable loss to Insurance programme management | Ask for the findings in full on this link; change the fraud controls or the books |

## Shared meaning

| Term | Glossary | Note |
| --- | --- | --- |
| Fraud alert | Management | Not a finding; an alert does not cross this link |
| Loss | none | The loss the investigation established, not the loss as booked; whether intake must also be told the loss as booked is not stated (competency question on the fraud investigation) |

## Error behaviour

| When | Code | What the other side does next |
| --- | --- | --- |
| The loss is asked for or to be reported before the investigation has established it | `mgmt.not-ready.fraud-findings-not-established` | Waits for the established findings |
| The suspicion implicates someone in Accounting & financial reporting | `mgmt.not-permitted.controller-fraud-investigated-in-finance` | Receives the loss and risk entry from Compliance instead, on the row Compliance to Enterprise risk |

## Links

- Capability contracts on each side: Accounting & financial reporting: [`financial-fraud-investigation`](financial-fraud-investigation.md). Enterprise risk: [`enterprise-risk-register`](enterprise-risk-register.md).
- Specification: [`../specifications/financial-fraud-investigation.feature`](../specifications/financial-fraud-investigation.feature) ("Enterprise risk receives only the loss and the risk entry")
- Rules: [`../policies/fraud-controls-operated-in-finance-under-compliance-strategy.md`](../policies/fraud-controls-operated-in-finance-under-compliance-strategy.md)
- Decisions: open register 2, Confirmation 20; second confirmation cycle, Q-026; third open register, mgmt3-028 and mgmt3-051.

## Open questions

1. What a risk entry contains is Enterprise risk's to define; this contract names only that it is the control failure or exposure the loss shows.
2. Whether the loss as booked (after Accounting & financial reporting records it at stage 6) is also reported is not stated.
