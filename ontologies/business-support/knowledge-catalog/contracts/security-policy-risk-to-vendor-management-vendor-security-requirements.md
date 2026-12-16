---
id: bss:catalog/contract/security-policy-risk-to-vendor-management-vendor-security-requirements
status: accepted
steward: bss:role/security-risk-architect
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: cross-domain
context_map_link:
  from: bss:subdomain/security-policy-risk
  to: bss:subdomain/vendor-management
  carries: vendor security requirements
  maps: [ontologies/business-support/domain-models/context-map.md]
graph_nodes: [bss:subdomain/security-policy-risk, bss:subdomain/vendor-management]
sources: [ontologies/business-support/domain-models/context-map.md, ontologies/business-support/domain-models/domain-map.md, bss:catalog/capability/vendor-security-requirements, bss:catalog/specification/vendor-security-requirements, bss:catalog/policy/procurement-advice-is-advisory, "ontologies/management/domain-models/reviews/open-register-3/FINAL-SET.md (bss3-024)", "ontologies/management/domain-models/reviews/open-register-2/confirm-apply/BOARD-ANSWERS.md (C-27)", "ontologies/management/domain-models/reviews/open-register-3/FINAL-SET.md (R-11)", "ontologies/business-support/domain-models/decisions-steward-survey.md (Legal 3)"]
---

# Security policy & risk to Vendor management advice, vendor security requirements: cross-domain contract

Promises Vendor management advice the published security requirements vendors must meet, so that its guidance to teams rests on them. It does not carry the requirements to Contract support, which `bss:journey/contract-request-to-signature` would need and no context-map row provides; it was written because it is the one row that carries the requirements out of Security policy & risk.

## Context-map link realized

- Business Support context map, section 1: "Security policy & risk | Vendor management advice | vendor security requirements | Vendors must meet security requirements" (`ontologies/business-support/domain-models/context-map.md`).

Both subdomains are in the Business Support Team, in different domains (Data Management & Security; Procurement Advisory), so only this agreed message crosses. Section 2 of the same map gives the pattern: "Data Management & Security → other domains: Open host service, published language. Security and data policies are published once and used by every domain."

## Owner

Security policy & risk (Business Support Team, Data Management & Security) owns the vendor security requirements. Vendor management advice (Procurement Advisory) is its customer. (A subdomain says where the responsibility lives; the accountable role is a separate question.)

## Exposed

| What | Kind of fact | Personal data | When it is available |
| --- | --- | --- | --- |
| *Proposed.* The published vendor security requirements | The security requirements vendors must meet | no | Once the Security risk architect has approved them; published, so no request is needed |
| The signed-off check result, read-only | Which published requirements a vendor's evidence meets and what is missing, so that Vendor management advice can explain it (`read-vendor-check-result`) | no | Once the Security risk architect has signed it off (R-11). Event `bss:event/vendor-security-requirements/vendor-assessment-result-approved` (third open register, 10 December 2026, bss3-024: the same event, added read-only here; no second contract) |

The result is read, never produced, approved or declined in Vendor management advice (C-27).

## Required

| What | Kind of fact | Personal data | When it is needed |
| --- | --- | --- | --- |

Nothing: the row runs one way, from Security policy & risk.

## Permitted interactions

This is a **published language**: the requirements are published once and Vendor management advice uses them as they are in its guidance (context map, section 2). It is not an approval of anything Vendor management advice or a team does.

| Who (subdomain or role) | May | May not |
| --- | --- | --- |
| Vendor management advice | Read the published requirements; explain them to a team in its guidance | *Proposed:* Treat a draft as a requirement; set, change or waive a requirement |
| Security policy & risk | Publish approved requirements | *Proposed:* Publish a requirement the Security risk architect has not approved; choose a vendor or approve or refuse a purchase through this link |

## Shared meaning

| Term | Glossary | Note |
| --- | --- | --- |
| Vendor security requirements | Business Support | The link's own wording; in the Business Support glossary |
| *Proposed.* Vendor | Business Support | Named as shared-kernel vocabulary of Procurement Advisory (context map, section 2); listed in the glossary with no definition |

## Error behaviour

| When | Code | What the other side does next |
| --- | --- | --- |
| *Proposed.* Vendor management advice relies on a requirement that is not approved | `bss.not-ready.vendor-security-requirements-not-approved` | Uses what is published; waits for the approval |
| *Proposed.* Its guidance needs a requirement and none is published for the matter | `bss.not-found.no-vendor-security-requirement-published` | Raises the need with the Security risk architect |
| *Proposed.* An assessment request is to cross by this link, or a result to a destination no row names | `bss.undecided.vendor-security-requirements-handover-message` | Raises the open question (open question 2) |

## Links

- Capability contracts on each side: [`vendor-security-requirements.md`](vendor-security-requirements.md). Vendor management advice side: [`vendor-security-requirements-guidance.md`](vendor-security-requirements-guidance.md); also [`vendor-selection-guidance.md`](vendor-selection-guidance.md) and [`purchase-requirements-definition.md`](purchase-requirements-definition.md), which state published requirements as published.
- Specifications: [`../specifications/vendor-security-requirements.feature`](../specifications/vendor-security-requirements.feature)
- Rules: [`../policies/procurement-advice-is-advisory.md`](../policies/procurement-advice-is-advisory.md)
- Decisions: Business Support decisions from the steward survey, Legal 3: a vendor's "not met" is a risk the owning team handles by an exception in Security policy & risk, a compensating control, or not buying; nobody accepts it above appetite. Vendor management advice can give that answer itself, so `bss.undecided.vendor-non-conformance-handling` no longer crosses this link (retired 10 December 2026 under The Board's point 16).

## Open questions

1. Settled (C-27; third open register bss3-024): the check is held in Security policy & risk; the signed-off result crosses here read-only by one event; a request and evidence do not cross by this row.
2. No row carries the requirements to Contract support or the Technical Team. For the Management Team's Procurement rows are drawn (mgmt-073) with no contract; for a Product Team the result travels on [`security-policy-risk-to-purchasing-outside-services-vendor-check.md`](security-policy-risk-to-purchasing-outside-services-vendor-check.md).
3. How Vendor management advice is told that a requirement changed (capability entry, open question 8).
4. "Vendor" has no definition in the glossary (left for `bss-procurement-advisory`).
