---
id: mgmt:catalog/contract/compliance-to-records-management-retention-records-to-preserve
status: accepted
steward: mgmt:role/compliance-officer
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes: mgmt:catalog/contract/compliance-to-accounting-financial-reporting-records-to-preserve
contract_kind: cross-domain
context_map_link:
  from: mgmt:subdomain/compliance
  to: bss:subdomain/records-management-retention
  carries: "Which records to preserve under a legal hold on finance records that the Records manager places (never the hold notice, which Compliance holds)"
  maps:
    - ontologies/management/domain-models/context-map.md
    - ontologies/business-support/domain-models/context-map.md
graph_nodes:
  - mgmt:subdomain/compliance
  - bss:subdomain/records-management-retention
  - mgmt:capability/controller-fraud-outside-investigation
  - bss:capability/legal-hold-handling
sources:
  - ontologies/management/domain-models/context-map.md (section 3, Business Support Team, Compliance, "Legal hold requests ...")
  - ontologies/business-support/domain-models/context-map.md (Records management & retention, "Legal hold requests, and requests from Compliance or Disputes & claims to widen or lift a hold; which records to preserve ...")
  - ontologies/management/domain-models/reviews/open-register-2/CONFIRMATIONS.md (5)
  - ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (mgmt2-034)
  - ontologies/management/domain-models/reviews/open-register-3/FINAL-SET.md (mgmt3-016; R-27, mgmt3-104)
  - ontologies/management/domain-models/reviews/open-register-4/BOARD-ANSWERS.md (R-01, mgmt4-073; C-06)
  - ontologies/management/domain-models/reviews/open-register-5/FINAL-SET.md (mgmt5-010)
  - mgmt:catalog/contract/controller-fraud-outside-investigation
  - mgmt:catalog/contract/compliance-to-accounting-financial-reporting-records-to-preserve
  - bss:catalog/contract/legal-hold-handling
---

# Records to preserve under a legal hold the Records manager places: cross-domain contract

When a legal hold on finance records is placed by the Records manager, because Accounting & financial reporting may be implicated, Records management & retention is told from Compliance which records to preserve, and nothing else: not the hold notice, which is kept in Compliance, and not who is implicated. The Board decided on 11 December 2026 that the contract goes to Records management & retention, not to Accounting & financial reporting (fourth open register, C-06). It replaces [`compliance-to-accounting-financial-reporting-records-to-preserve`](compliance-to-accounting-financial-reporting-records-to-preserve.md), now retired. Written by `mgmt-risk-compliance` in the fourth open register's apply; draft.

## Context-map link realized

| From | To | What flows | Why |
| --- | --- | --- | --- |
| Compliance | Records management & retention (Business Support) | Which records to preserve under the legal hold (never the hold notice, which Compliance holds) | The Compliance officer could not rule out that Accounting & financial reporting is implicated, so the Records manager places the hold (R-01, R-27) and receives what to preserve (C-06) |

It travels on the existing row between Compliance and Business Support's Records management & retention (Management context map, section 3, "Legal hold requests and requests to widen or release them, also on behalf of Tax & statutory filings; which records to preserve ..."; Business Support context map, Records management & retention, "Legal hold requests, and requests from Compliance or Disputes & claims to widen or lift a hold; which records to preserve ..."). Both rows' labels name which records to preserve and the notice to suspend disposal back (The Board, C-06; R-01; fifth open register, mgmt5-010).

## Owner

Compliance subdomain, Risk & Compliance domain, Management Team. It owns what is to be preserved and the hold notice behind it. Records management & retention (Business Support's Data Management & Security domain) is its customer: the Records manager (`bss:role/records-manager`) places the hold and keeps the named records from change and disposal (`bss:capability/legal-hold-handling`). The instruction is taken in by `bss:operation/legal-hold-handling/propose-hold-scope`, as a second input next to the hold request, and a confirmation comes back (fifth open register, mgmt5-010, consent; candidate wording). A subdomain says where the responsibility lives; the accountable role is a separate question.

## Exposed

| What | Kind of fact | Personal data | When it is available |
| --- | --- | --- | --- |
| Which records to preserve | The records, by class, store or reference, to be kept from change and disposal while the hold lasts. Event `mgmt:event/controller-fraud-outside-investigation/records-to-preserve-named`, emitted by `mgmt:operation/controller-fraud-outside-investigation/issue-investigator-instruction` | no | Once Compliance has requested the legal hold and the Compliance officer has recorded in the request that implication cannot be ruled out, when the investigator is instructed (capability contract, guarantees 10 and 12) |

## Required

| What | Kind of fact | Personal data | When it is needed |
| --- | --- | --- | --- |
| The Compliance officer's judgement | That the Compliance officer has judged whether Accounting & financial reporting may be implicated and recorded the judgement in the hold request (R-01) | no | Before the hold is placed |
| The confirmation that the hold is placed | The notice to suspend disposal, in an outside fraud investigation: the existing output of `bss:operation/legal-hold-handling/approve-hold-scope`, sent to Compliance on the drawn row Records management & retention to Compliance; no new event or row (fifth open register, mgmt5-010) | no | Once the hold is placed |

## Permitted interactions

Kind of interface: a legal obligation passed on to Business Support, which the receiver accepts as it is (CLAUDE.md, context-map design rules: legal and financial obligations). It is not an approval gate on any transaction.

| Who (subdomain or role) | May | May not |
| --- | --- | --- |
| Compliance | Say which records are to be preserved; record the Compliance officer's judgement in the hold request | Send the hold notice beyond what the hold needs, or say who is implicated (`mgmt.not-permitted.fraud-hold-notice-outside-compliance`) |
| Records management & retention | Keep exactly the named records from change and disposal; a disposal still checks the legal hold when it takes effect | Pass the instruction, the hold notice or who is implicated to Accounting & financial reporting (`mgmt.not-permitted.fraud-hold-notice-outside-compliance`) |

## Shared meaning

| Term | Glossary | Note |
| --- | --- | --- |
| Legal hold | Business Support | Applied in `bss:capability/legal-hold-handling` |
| Records to preserve | none | Only the list of records, never the notice behind it (as in the retired contract) |

## Error behaviour

| When | Code | What the other side does next |
| --- | --- | --- |
| The hold notice, or more than which records to preserve, is asked for by or is to go to Accounting & financial reporting | `mgmt.not-permitted.fraud-hold-notice-outside-compliance` (existing) | Preserves what it was told to preserve |

## Links

- Capability contracts on each side: Compliance: [`controller-fraud-outside-investigation`](controller-fraud-outside-investigation.md) (guarantees 10 and 12). Records management & retention: [`legal-hold-handling`](../../../business-support/knowledge-catalog/contracts/legal-hold-handling.md) (open question 11 there; the receiving operation is `propose-hold-scope`, fifth open register mgmt5-010).
- Decisions: The Board's confirmations of 10 December 2026, point 5; second open register mgmt2-034; third open register mgmt3-016 and R-27; fourth open register R-01 (mgmt4-073) and C-06.

## Open questions

1. *Decided 11 December 2026 (fifth open register, mgmt5-010, consent):* `bss:operation/legal-hold-handling/propose-hold-scope` takes in which records to preserve as a second input (Owner). Its `consumes` entry is in Business Support's tool design.
2. *Decided 11 December 2026 (fifth open register, mgmt5-010, option a):* a confirmation comes back: the notice to suspend disposal from `approve-hold-scope` (Required).
3. How the records are named (by class, store or reference) is not defined.
4. *Settled (C-06; approval round 5c, decided scenario):* nothing about the hold goes to Accounting & financial reporting on this branch: not the hold notice, the hold request, the judgement or which records to preserve.
