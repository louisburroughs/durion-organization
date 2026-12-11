---
id: mgmt:catalog/contract/compliance-to-accounting-financial-reporting-records-to-preserve
status: retired
steward: TBD
version: 0.1.0
supersedes:
contract_kind: cross-domain
context_map_link:
  from: mgmt:subdomain/compliance
  to: mgmt:subdomain/accounting-financial-reporting
  carries: "Which records to preserve under the legal hold (never the hold notice, which Compliance holds)"
  maps:
    - ontologies/management/domain-models/context-map.md
graph_nodes:
  - mgmt:subdomain/compliance
  - mgmt:subdomain/accounting-financial-reporting
  - mgmt:capability/controller-fraud-outside-investigation
  - mgmt:capability/finance-system-configuration
sources:
  - ontologies/management/domain-models/context-map.md (section 1, Compliance to Accounting & financial reporting)
  - ontologies/management/domain-models/reviews/open-register-2/CONFIRMATIONS.md (5, 20)
  - ontologies/management/domain-models/decisions-steward-survey.md (Q-028; C-06)
  - ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (mgmt2-034)
  - ontologies/management/domain-models/reviews/open-register-3/FINAL-SET.md (mgmt3-016; R-27, mgmt3-104; section 9, point 4)
  - mgmt:catalog/contract/controller-fraud-outside-investigation
  - ontologies/management/domain-models/reviews/open-register-4/BOARD-ANSWERS.md (R-01, mgmt4-073; C-06)
---

# Records to preserve under a legal hold: cross-domain contract

> **Retired (fourth open register, C-06, 11 December 2026).** When the Records manager places a legal hold on finance records, the records-to-preserve contract goes to Records management & retention, not Accounting & financial reporting. The only route that used this contract is the outside investigation of fraud implicating someone in Accounting & financial reporting, where implication cannot be ruled out (R-01), so the Records manager places the hold. It is replaced by [`compliance-to-records-management-retention-records-to-preserve`](compliance-to-records-management-retention-records-to-preserve.md). The id is kept. The text below is kept as it stood, for the record.

When an outside investigation of fraud implicating someone in Accounting & financial reporting starts, Compliance tells Accounting & financial reporting which records in the finance system it must preserve under the legal hold Compliance has requested. It tells nothing else: not the hold notice, which Compliance keeps, and not who is implicated. Written by `mgmt-risk-compliance` for the third open register (mgmt3-016); the row and its content were decided earlier (The Board's confirmations of 10 December 2026, point 5; Q-028 and C-06).

## Context-map link realized

| From | To | What flows | Why |
| --- | --- | --- | --- |
| Compliance | Accounting & financial reporting | Which records to preserve under the legal hold (never the hold notice, which Compliance holds) | Someone in Accounting & financial reporting may be implicated, so it is told only what to preserve (confirmations, point 5) |

Shown in one map only, [`ontologies/management/domain-models/context-map.md`](../../domain-models/context-map.md) (section 1, the row Compliance to Accounting & financial reporting, which also carries the fraud-prevention strategy and the loss amount and control failures; those have their own contracts or none). Both ends are in the Management Team.

## Owner

Compliance subdomain, Risk & Compliance domain, Management Team. It owns what is to be preserved and the hold notice behind it. Accounting & financial reporting (Finance & Investor Relations domain) is its customer: it keeps the named records in the finance system from change and disposal (`mgmt:capability/finance-system-configuration`, operation `record-preservation-instruction`). The legal hold itself is applied in Business Support's `bss:capability/legal-hold-handling` (second open register, mgmt2-034). A subdomain says where the responsibility lives; the accountable role is a separate question.

## Exposed

| What | Kind of fact | Personal data | When it is available |
| --- | --- | --- | --- |
| Which records to preserve | The records, by class, store or reference, that Accounting & financial reporting must keep from change and disposal while the hold lasts. Event `mgmt:event/controller-fraud-outside-investigation/records-to-preserve-named`, emitted by `mgmt:operation/controller-fraud-outside-investigation/issue-investigator-instruction` | no | Once Compliance has requested the legal hold, when the investigator is instructed (capability contract, guarantee 10 and 12) |

## Required

| What | Kind of fact | Personal data | When it is needed |
| --- | --- | --- | --- |
| Nothing is required back on this link | Open: whether Accounting & financial reporting confirms that the records are preserved (open question 2) | no | Open |

## Permitted interactions

Kind of interface: a legal obligation passed on inside the Management Team, which the receiver accepts as it is (CLAUDE.md, context-map design rules: legal and financial obligations). It is not an approval gate on any transaction.

| Who (subdomain or role) | May | May not |
| --- | --- | --- |
| Compliance | Say which records are to be preserved | Send the hold notice, or say who is implicated (`mgmt.not-permitted.fraud-hold-notice-outside-compliance`) |
| Accounting & financial reporting | Keep exactly the named records from change and disposal; a disposal still checks the legal hold when it takes effect | Ask for the hold notice or for who is implicated (`mgmt.not-permitted.fraud-hold-notice-outside-compliance`); request, lift or end the hold |

## Shared meaning

| Term | Glossary | Note |
| --- | --- | --- |
| Legal hold | Business Support | Applied in `bss:capability/legal-hold-handling` |
| Records to preserve | none | Proposed here: only the list of records, never the notice behind it |

## Error behaviour

| When | Code | What the other side does next |
| --- | --- | --- |
| The hold notice, or more than which records to preserve, is asked for by or is to go to Accounting & financial reporting | `mgmt.not-permitted.fraud-hold-notice-outside-compliance` (existing) | Preserves what it was told to preserve |

## Links

- Capability contracts on each side: Compliance: [`controller-fraud-outside-investigation`](controller-fraud-outside-investigation.md) (guarantees 10 and 12). Accounting & financial reporting: [`finance-system-configuration`](finance-system-configuration.md) (operation `record-preservation-instruction` in `tools/operations/finance-system-configuration.yaml`).
- Decisions: The Board's confirmations of 10 December 2026, point 5; second confirmation cycle Q-028 and C-06; third open register mgmt3-016.

## Open questions

1. **Who carries out the preservation in the finance system.** R-27 (third open register, mgmt3-104; The Board's choice) says the Financial controller approves and carries out a legal hold on finance records, unless Accounting may be implicated, and then the Records manager places the hold. On this route someone in Accounting & financial reporting is always possibly implicated, so R-27 would have the Records manager (Business Support) place the hold, and the receiver of this contract may then not be Accounting & financial reporting at all. The Board confirmed on 10 December 2026 (K-11) that Compliance's request (Risk & Compliance 10, mgmt2-034) and the R-27 roles stand together: Compliance requests the hold, and on finance records the R-27 roles place it. The receiver stays as decided (confirmations point 5; Q-028); on this route the Records manager places it, as R-27 says. Settled.
2. Whether Accounting & financial reporting confirms back that the records are preserved; no source says.
3. How the records are named (by class, store or reference) is not defined.
