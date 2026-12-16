---
id: mgmt:catalog/contract/accounting-financial-reporting-to-disputes-claims-fraud-finding-that-caused-a-loss
status: accepted
steward: mgmt:role/financial-controller
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: cross-domain
context_map_link:
  from: mgmt:subdomain/accounting-financial-reporting
  to: mgmt:subdomain/disputes-claims
  carries: "A fraud finding that caused a loss"
  maps:
    - ontologies/management/domain-models/context-map.md
graph_nodes:
  - mgmt:subdomain/accounting-financial-reporting
  - mgmt:subdomain/disputes-claims
  - mgmt:capability/financial-fraud-investigation
  - mgmt:capability/lawsuit-and-claim-intake
sources:
  - ontologies/management/domain-models/context-map.md (section 1, Accounting & financial reporting to Disputes & claims)
  - ontologies/management/domain-models/decisions-steward-survey.md (Risk & Compliance 15; Finance & Investor Relations 9)
  - mgmt:catalog/capability/financial-fraud-investigation
  - mgmt:catalog/contract/financial-fraud-investigation
  - mgmt:catalog/specification/financial-fraud-investigation
  - ontologies/management/domain-models/reviews/open-register-3/FINAL-SET.md (mgmt3-044)
  - ontologies/management/domain-models/reviews/open-register-4/README.md (W row mgmt4-006)
---

# A fraud finding that caused a loss: cross-domain contract

Accounting & financial reporting tells Disputes & claims of a fraud finding that caused a loss, so that Disputes & claims can decide whether there is a claim to take in or pursue, against a supplier or another party, or an insurance claim. It covers only the main branch of `mgmt:journey/suspected-financial-fraud`, where nobody in Accounting & financial reporting is implicated. It promises nothing about whether a claim is made or how it is pursued. Written in the fourth open register apply (work item mgmt4-006, 11 December 2026).

## Context-map link realized

| From | To | What flows | Why |
| --- | --- | --- | --- |
| Accounting & financial reporting | Disputes & claims | A fraud finding that caused a loss | Decided 7 December 2026 (Risk & Compliance 15): a claim arising from it goes straight to Disputes & claims |

Shown in one map only, [`ontologies/management/domain-models/context-map.md`](../../domain-models/context-map.md) (section 1): both ends are in the Management Team. The row runs one way.

## Owner

Accounting & financial reporting subdomain, Finance & Investor Relations domain, Management Team: it owns the meaning of the finding and the loss it reports. Disputes & claims (Risk & Compliance domain) receives it and owns every decision on whether a claim exists and how it is pursued. A subdomain says where the responsibility lives; the accountable role is a separate question.

Source capability: `mgmt:capability/financial-fraud-investigation` (operation `hand-over-findings`). Receiving capability: `mgmt:capability/lawsuit-and-claim-intake` (operation `propose-claim-record`, input "A fraud finding that caused a loss"); `mgmt:capability/supplier-claim-pursuit` names the same input for a claim from a fraud loss; Claim pursuit reads it from the claim record (confirmed by `mgmt-risk-compliance`, round 6).

## Exposed

| What | Kind of fact | Personal data | When it is available |
| --- | --- | --- | --- |
| A report of a failure by a supplier or another party | The established finding that a supplier or another party failed, and the loss it caused, in Finance's terms; only what Disputes & claims must act on | *Proposed:* yes: the other party may be a person, and a finding may name one | When the findings are established (capability contract, precondition 3) |

*Proposed:* Event: `mgmt:event/financial-fraud-investigation/fraud-loss-reported-for-claim` (draft name, proposed in the fourth open register apply), emitted by `mgmt:operation/financial-fraud-investigation/hand-over-findings`.

## Required

| What | Kind of fact | Personal data | When it is needed |
| --- | --- | --- | --- |
| Nothing is recorded as needed from Disputes & claims on this link | The row runs one way | no | – |

## Permitted interactions

Kind of interface: an agreed message between two domains of one team.

| Who (subdomain or role) | May | May not |
| --- | --- | --- |
| Accounting & financial reporting | Report the finding and the loss in its own terms | Take in or pursue a claim itself (`mgmt.not-permitted.claim-pursuit-by-fraud-investigation`); decide an employee's conduct; report from the branch where someone in Accounting & financial reporting is implicated |
| Disputes & claims | Decide at intake whether it is a claim; pursue it; give notice of an insurable loss | Ask on this link for the findings in full, or for anything it need not act on |

## Shared meaning

| Term | Glossary | Note |
| --- | --- | --- |
| Fraud alert | Management | Not a finding; an alert does not cross this link |
| Loss | none | The loss the investigation established, not the loss as booked (as on the Enterprise risk contract) |

## Error behaviour

| When | Code | What the other side does next |
| --- | --- | --- |
| The finding is asked for or to be reported before the investigation has established it | `mgmt.not-ready.fraud-findings-not-established` | Waits for the established findings |
| Accounting & financial reporting is asked to take in or pursue the claim itself | `mgmt.not-permitted.claim-pursuit-by-fraud-investigation` | Disputes & claims takes it in |
| The suspicion implicates someone in Accounting & financial reporting | `mgmt.not-permitted.controller-fraud-investigated-in-finance` | Receives what it must act on from Compliance instead, on the row Compliance to Disputes & claims |

## Links

- Capability contracts on each side: Accounting & financial reporting: [`financial-fraud-investigation`](financial-fraud-investigation.md). Disputes & claims: `lawsuit-and-claim-intake` (the consumer, confirmed by `mgmt-risk-compliance`, round 6) and `supplier-claim-pursuit`, which reads it from the claim record.
- Specification: [`../specifications/financial-fraud-investigation.feature`](../specifications/financial-fraud-investigation.feature)
- Rules: [`../policies/fraud-controls-operated-in-finance-under-compliance-strategy.md`](../policies/fraud-controls-operated-in-finance-under-compliance-strategy.md), [`../policies/disputes-and-claims-handled-in-disputes-claims.md`](../policies/disputes-and-claims-handled-in-disputes-claims.md)
- Decisions: steward survey, Risk & Compliance 15 and Finance & Investor Relations 9; third open register, mgmt3-044.

## Open questions

1. Whether the loss as booked is also reported, and whether intake is told of an insurance cover, is not stated.
2. Which personal data the report may carry beyond what Disputes & claims must act on is not stated; the flag awaits review by Data Management & Security (mgmt4-008).
3. The event id is a draft name; `mgmt-risk-compliance` adds the matching `consumes` entry.
