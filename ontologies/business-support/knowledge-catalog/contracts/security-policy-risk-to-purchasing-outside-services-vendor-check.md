---
id: bss:catalog/contract/security-policy-risk-to-purchasing-outside-services-vendor-check
status: accepted
steward: bss:role/security-risk-architect
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: cross-domain
context_map_link:
  from: bss:subdomain/security-policy-risk
  to: pt:subdomain/purchasing-outside-services
  carries: "a request for a vendor check and the vendor's evidence; the signed-off result back, as advice before the team's choice and not an approval of the purchase"
  maps: [ontologies/business-support/domain-models/context-map.md, ontologies/product-team/domain-models/context-map.md]
graph_nodes: [bss:subdomain/security-policy-risk, pt:subdomain/purchasing-outside-services]
sources: [ontologies/business-support/domain-models/context-map.md, ontologies/product-team/domain-models/context-map.md, bss:catalog/capability/vendor-security-requirements, bss:catalog/contract/vendor-security-requirements, bss:catalog/policy/procurement-advice-is-advisory, "ontologies/management/domain-models/reviews/open-register-2/confirm-apply/ROUND-2-OUTCOME.md (Q-100)", "ontologies/management/domain-models/reviews/open-register-2/confirm-apply/BOARD-ANSWERS.md (C-27)", "ontologies/management/domain-models/reviews/open-register-3/FINAL-SET.md (bss3-024, P-13, R-11)", "ontologies/business-support/domain-models/decisions-steward-survey.md (Legal 3)"]
---

# Security policy & risk to Purchasing & outside services, vendor check: cross-domain contract

Promises a Product Team's Purchasing & outside services the signed-off result of a vendor security check it asked for, before it chooses the vendor. The result is advice. It is a conditional input of the team's contract request and never a precondition of it: the team still chooses, buys and signs within its own limits. Written in the third open register (10 December 2026, bss3-024).

## Context-map link realized

- Business Support context map, Product Teams section: "Security policy & risk | A request for a vendor check and the vendor's evidence, from Purchasing & outside services; the signed-off result back, as advice before the team's choice and not an approval of the purchase (Q-100; Board answer C-27) | Two-way" (`ontologies/business-support/domain-models/context-map.md`), and its mirror in the Product Team context map.

Security policy & risk sits in the Business Support Team (Data Management & Security); Purchasing & outside services sits in each Product Team. Product Teams are customers: this row is a service with a published constraint behind it, never a routine approval gate (CLAUDE.md, context-map design rules).

## Owner

Security policy & risk owns the vendor security requirements and the signed-off check result. Purchasing & outside services owns the request, the vendor's evidence it supplies, its choice of vendor and its purchase. (A subdomain says where the responsibility lives; the accountable role is a separate question.)

## Exposed

| What | Kind of fact | Personal data | When it is available |
| --- | --- | --- | --- |
| The signed-off check result | Which published requirements the vendor's evidence meets and what is missing; passed, not passed or not yet done | no | Once the Security risk architect has signed it off (The Board, 10 December 2026, R-11; the Privacy officer contributes where personal data is involved). Event `bss:event/vendor-security-requirements/vendor-assessment-result-approved` |

## Required

| What | Kind of fact | Personal data | When it is needed |
| --- | --- | --- | --- |
| The request for a vendor check | Which vendor, for what purchase or renewal | no | To start a check, *Proposed:* as `pt:event/outside-service-contracting/vendor-check-requested`, which carries the vendor's evidence with the request (bss4-029; draft name); asking is the team's choice |
| The vendor's evidence | What the vendor shows about its security | Open: assumed no (capability contract, open question 4) | With the request. For a vendor that receives no personal or restricted data, a self-declaration recorded with the purchase is enough (P-13) |

## Permitted interactions

| Who (subdomain or role) | May | May not |
| --- | --- | --- |
| Purchasing & outside services | Ask for a check; supply the vendor's evidence; read the signed-off result; choose and buy with or without it, handling a "not met" by an exception recorded in Security policy & risk, a compensating control, or not buying (Legal 3) | Treat an unsigned result as a result; accept a "not met" above the risk appetite |
| Security policy & risk | Assess the evidence and sign off the result; publish it by the event | Approve or refuse the purchase; make the result a precondition of the team's contract request; choose the vendor |

## Shared meaning

| Term | Glossary | Note |
| --- | --- | --- |
| Vendor security requirements | Business Support (`bss:term/vendor-security-requirements`) | In the Business Support glossary |
| Vendor assessment result | Business Support (`bss:term/vendor-assessment-result`) | The signed-off result this contract carries (fourth open register, bss4-064) |
| Vendor's evidence | Business Support (`bss:term/vendor-s-evidence`) | What the team provides with its request (bss4-064) |
| *Proposed.* Vendor | Business Support (`bss:term/vendor`) | No definition is recorded; Procurement Advisory's to define. The edge only points to it (bss4-064) |
| Advice (as opposed to approval) | Business Support (`bss:term/advice-as-opposed-to-approval`) | The result is advice before the team's choice, never an approval of the purchase (bss4-064) |
| *Proposed.* Vendor check | Open | The row's wording; in no glossary. Not `bss:term/vendor-check-result`, whose definition covers Vendor management advice explaining the result, not this hand-over (bss4-064) |

## Error behaviour

| When | Code | What the other side does next |
| --- | --- | --- |
| A check is asked for and the vendor's evidence has not been provided | `bss.not-ready.vendor-evidence-not-provided` | Provides the evidence, then asks again |
| A result is relied on before it is signed off | `bss.not-ready.vendor-assessment-result-not-approved` | Waits for the sign-off, or chooses without it |
| *Proposed.* The sign-off is declined | `bss.declined.vendor-assessment-result-not-accepted` | Has the evidence assessed again |
| A "not met" is to be accepted above appetite, or not in writing, or without a time limit | `bss.declined.security-risk-acceptance-outside-appetite` | Asks for an exception, puts a compensating control in place, or does not buy |

## Links

- Capability contracts on each side: [`vendor-security-requirements.md`](vendor-security-requirements.md). Product Team side: the outside-service contracting capability (`pt:operation/outside-service-contracting/request-contract` consumes the event as a conditional input; the request is sent by `pt:operation/outside-service-contracting/request-vendor-check`).
- Related cross-domain contract: [`security-policy-risk-to-vendor-management-vendor-security-requirements.md`](security-policy-risk-to-vendor-management-vendor-security-requirements.md), which carries the same event read-only to Vendor management advice.
- Rules: [`../policies/procurement-advice-is-advisory.md`](../policies/procurement-advice-is-advisory.md).

## Open questions

1. Settled (fourth open register, bss4-029): request and evidence travel as one event, `pt:event/outside-service-contracting/vendor-check-requested` (draft name).
2. Which evidence is acceptable, and whether it can hold personal data (capability contract, open question 4).
3. No vendor security requirement or security policy is written yet, so no check can be run against published requirements today (capability contract, open question 7).
