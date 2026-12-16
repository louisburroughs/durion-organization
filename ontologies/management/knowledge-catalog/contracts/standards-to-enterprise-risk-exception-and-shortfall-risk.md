---
id: mgmt:catalog/contract/standards-to-enterprise-risk-exception-and-shortfall-risk
status: accepted
steward: mgmt:role/standards-steward
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: cross-domain
context_map_link:
  from: mgmt:subdomain/standards
  to: mgmt:subdomain/enterprise-risk
  carries: "Risk of an accepted exception or an open shortfall"
  maps:
    - ontologies/management/domain-models/context-map.md
graph_nodes:
  - mgmt:subdomain/standards
  - mgmt:subdomain/enterprise-risk
  - mgmt:capability/standards-exception-and-non-conformance-handling
  - mgmt:capability/enterprise-risk-register
sources:
  - ontologies/management/domain-models/context-map.md (section 1, Standards to Enterprise risk; section 2, All domains to Risk & Compliance)
  - ontologies/management/domain-models/decisions-steward-survey.md (Shared Operations 3)
  - ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (mgmt2-054)
  - ontologies/management/domain-models/reviews/open-register-2/confirm-apply/BOARD-ANSWERS.md (C-07)
  - ontologies/management/domain-models/reviews/open-register-3/FINAL-SET.md (mgmt3-018, mgmt3-051)
  - mgmt:catalog/contract/standards-exception-and-non-conformance-handling
  - mgmt:catalog/contract/enterprise-risk-register
---

# Risk of an accepted exception or an open shortfall: cross-domain contract

The risk an exception granted in Standards carries, and the outcome of each exception's review at lapse, are reported from Standards to Enterprise risk, so that the risk entry is made, closed or reassessed. The report is in Standards' own terms; Enterprise risk translates on arrival. It promises nothing about how Enterprise risk rates or treats the risk. Written in the third open register (work item mgmt3-018, 10 December 2026).

## Context-map link realized

| From | To | What flows | Why |
| --- | --- | --- | --- |
| Standards | Enterprise risk | Risk of an accepted exception or an open shortfall | A team that cannot meet a standard asks for an exception, and the risk is entered in the enterprise risk register while the standard applies (Shared Operations 3; The Board, C-07) |

Shown in one map only, [`ontologies/management/domain-models/context-map.md`](../../domain-models/context-map.md) (section 1): both ends are in the Management Team. Section 2 sets the pattern "All domains to Risk & Compliance", with an anti-corruption layer in Risk & Compliance. The row runs one way; "risk insight back" stays on the team-report rows only (third open register, mgmt3-051).

## Owner

Standards subdomain, Shared Operations domain, Management Team: it owns the meaning of the exception and its terms. Enterprise risk (Risk & Compliance domain) owns the risk taxonomy, the register and every decision on treatment. A subdomain says where the responsibility lives; the accountable role is a separate question.

Source capability: `mgmt:capability/standards-exception-and-non-conformance-handling` (operations `approve-exception` and `record-exception-lapse-review`). Receiving capability: `mgmt:capability/enterprise-risk-register` (operation `record-risk-report`; consumer confirmed by `mgmt-risk-compliance`, round 6).

## Exposed

| What | Kind of fact | Personal data | When it is available |
| --- | --- | --- | --- |
| The risk of an accepted exception | Which approved standard, which product or service, the departure granted, its conditions, its end date and its review at lapse | no | When the exception is granted (capability contract, guarantees 6 and 12) |
| The outcome of the review at lapse | That the exception ended, was renewed (with new conditions, end date and review) or was turned into a change to the standard | no | At lapse (guarantee 13) |

Events: `mgmt:event/standards-exception-and-non-conformance-handling/exception-risk-reported`, emitted by `mgmt:operation/standards-exception-and-non-conformance-handling/approve-exception`; `mgmt:event/standards-exception-and-non-conformance-handling/exception-lapse-reviewed`, emitted by `mgmt:operation/standards-exception-and-non-conformance-handling/record-exception-lapse-review`.

The risk of an open shortfall reaches Enterprise risk with the exception the team asks for (Shared Operations 3: the shortfall leads to an exception request). No operation sends a shortfall's risk on its own; see open question 1.

## Required

| What | Kind of fact | Personal data | When it is needed |
| --- | --- | --- | --- |
| Nothing is recorded as needed from Enterprise risk on this link | The row runs one way (mgmt3-051) | no | – |

No fact about a person crosses this link.

## Permitted interactions

Kind of interface: a report from one domain to Risk & Compliance in the reporting domain's own terms, translated on arrival (context map, section 2).

| Who (subdomain or role) | May | May not |
| --- | --- | --- |
| Standards | Report each exception granted and each review at lapse | Rate or treat the risk; keep a risk entry of its own (the exceptions register is Standards' record, mgmt-068) |
| Enterprise risk | Record, rate, close or reassess the risk entry | Grant, refuse, renew or end an exception; change a standard |

## Shared meaning

| Term | Glossary | Note |
| --- | --- | --- |
| Exception to an approved standard | Management (draft) | Granted in Standards after the Technical Team's advice |
| Shortfall (against an approved standard) | Management (draft) | A product or service that does not meet an approved standard |
| *Proposed.* Risk entry | Management (draft; proposed name) | Enterprise risk's to define |

## Error behaviour

| When | Code | What the other side does next |
| --- | --- | --- |
| *Proposed.* A risk is reported for an exception Standards has not granted | `mgmt.not-ready.exception-advice-not-received` (the exception cannot be granted before the advice) | Nothing; no entry is made |
| The standard named is not approved and published | `mgmt.not-found.standard-not-published` | Nothing; no entry is made |

## Links

- Capability contracts on each side: Standards: [`standards-exception-and-non-conformance-handling`](standards-exception-and-non-conformance-handling.md). Enterprise risk: [`enterprise-risk-register`](enterprise-risk-register.md) (consumer confirmed by `mgmt-risk-compliance`, round 6).
- Specification: [`../specifications/standards-exception-and-non-conformance-handling.feature`](../specifications/standards-exception-and-non-conformance-handling.feature)
- Decisions: Shared Operations 3; mgmt2-054; The Board, C-07; third open register, mgmt3-018 and mgmt3-051.

## Open questions

1. A shortfall for which the team has not yet asked an exception: whether its risk is reported on its own is not recorded.
2. Whether an exception renewed at lapse needs the Technical Team's advice again is not recorded (capability tool design).
