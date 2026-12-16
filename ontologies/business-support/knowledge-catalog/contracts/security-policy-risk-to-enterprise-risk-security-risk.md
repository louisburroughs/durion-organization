---
id: bss:catalog/contract/security-policy-risk-to-enterprise-risk-security-risk
status: accepted
steward: bss:role/security-risk-architect
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: cross-domain
context_map_link:
  from: bss:subdomain/security-policy-risk
  to: mgmt:subdomain/enterprise-risk
  carries: security risk
  maps: [ontologies/business-support/domain-models/context-map.md, ontologies/management/domain-models/context-map.md]
graph_nodes: [bss:subdomain/security-policy-risk, mgmt:subdomain/enterprise-risk]
sources: [ontologies/business-support/domain-models/context-map.md, ontologies/management/domain-models/context-map.md, ontologies/business-support/domain-models/journey-map.md, bss:catalog/capability/security-risk-assessment, bss:catalog/specification/security-risk-assessment, ontologies/business-support/domain-models/decisions-steward-survey.md (Data Management & Security 11)]
---

# Security policy & risk to Enterprise risk, security risk: cross-domain contract

Promises Enterprise risk (Management Team) the security risks that Security policy & risk has rated and the Security risk architect has approved, so that the enterprise risk register can reflect them. It carries no assessment to a Product Team; no context-map row does.

## Context-map link realized

- Business Support context map, section 4, Management Team: "Security policy & risk | security risk | Out to the team" (`ontologies/business-support/domain-models/context-map.md`).
- Management context map: "Business Support Team | Enterprise risk | Security risk | Into the Management Team" (`ontologies/management/domain-models/context-map.md`).

The Business Support map names the Management Team and no subdomain; the Management map names Enterprise risk and no Business Support subdomain. The two are read together here; the graph agrees (`bss:capability/security-risk-assessment` relates to `mgmt:subdomain/enterprise-risk`, "destination of security risk").

## Owner

Security policy & risk (Business Support Team, Data Management & Security) owns the meaning of the security risk it rates. Enterprise risk (Management Team, Risk & Compliance) is its customer and owns the enterprise risk register. (A subdomain says where the responsibility lives; the accountable role is a separate question.)

## Exposed

| What | Kind of fact | Personal data | When it is available |
| --- | --- | --- | --- |
| The rated security risk | A security risk to Durion's data, systems or products, its rating and the recommended treatment | no | Once the Security risk architect (candidate role) has approved the assessment it comes from |

## Required

| What | Kind of fact | Personal data | When it is needed |
| --- | --- | --- | --- |

Nothing by this row: it runs one way, out to the Management Team. The journey map notes that the rating scale "should align with the Management Team's enterprise risk method"; no row carries that method to Security policy & risk (open question 1).

## Permitted interactions

An **agreed message**: rated security risk is passed to Enterprise risk. It is not an approval of the assessment by Enterprise risk, and not an acceptance of the risk.

| Who (subdomain or role) | May | May not |
| --- | --- | --- |
| Security policy & risk | Pass approved, rated security risk | Pass a rating the Security risk architect has not approved; record a risk as accepted |
| Enterprise risk | Receive the rated security risk for the enterprise risk register | Accept a security risk for the owning team (the owning team accepts, within the risk appetite, recorded in Security policy & risk; Data Management & Security 11). *Proposed:* Open: whether it may change a rating |

## Shared meaning

| Term | Glossary | Note |
| --- | --- | --- |
| *Proposed.* Security risk | Business Support | Not defined in the Business Support glossary; used in "Security risk assessment" |
| *Proposed.* Risk rating | Business Support | The scale is not defined |
| Enterprise risk register | Management | Management glossary |

## Error behaviour

| When | Code | What the other side does next |
| --- | --- | --- |
| *Proposed.* Enterprise risk relies on a rating that is not approved | `bss.not-ready.security-risk-assessment-not-approved` | Waits for the approval |
| *Proposed.* A risk is to be passed and no rating scale is defined | `bss.undecided.security-risk-rating-scale` | Raises the open question |
| *Proposed.* A risk left untreated is to be accepted and the risk appetite is not set | `mgmt.undecided.risk-appetite-not-set` (Management Team; replaces `bss.undecided.security-risk-treatment-and-acceptance`, settled by Data Management & Security 11) | Raises the open question; nothing is accepted against an assumed appetite |

## Links

- Capability contracts on each side: [`security-risk-assessment.md`](security-risk-assessment.md). Enterprise risk side: the Management catalog's contracts for the enterprise risk register and risk assessment and treatment, where written.
- Specifications: [`../specifications/security-risk-assessment.feature`](../specifications/security-risk-assessment.feature)
- Rules: none in a catalog.
- Decisions: Business Support decisions from the steward survey, Data Management & Security 11 (who accepts a security risk). Business Support domain map, Decisions from review, "Insurance: part of the Management Team's enterprise risk".

## Open questions

1. The rating scale is not defined, and no row carries the Management Team's enterprise risk method to Security policy & risk (gap in `bss:journey/security-risk-assessment-cycle`, stage 3). Needs agreement from `mgmt-risk-compliance`.
2. Decided (Data Management & Security 11; confirmed 10 December 2026 under The Board's point 16): the owning team accepts a security risk left untreated only within the risk appetite, in writing and time-limited, recorded in Security policy & risk; nobody accepts above appetite. `bss.undecided.security-risk-treatment-and-acceptance` is retired; until the appetite is set, `mgmt.undecided.risk-appetite-not-set` is raised. Needs agreement from `mgmt-risk-compliance` for the use of its code.
3. Whether every rated security risk crosses, or only those above some level (capability entry, open question 7).
4. The two context maps name different ends of the link (a team on one side, a subdomain on the other); whether each should name both subdomains is for the maps' owners.
