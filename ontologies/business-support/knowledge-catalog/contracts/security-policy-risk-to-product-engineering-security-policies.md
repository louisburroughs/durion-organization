---
id: bss:catalog/contract/security-policy-risk-to-product-engineering-security-policies
status: accepted
steward: bss:role/security-risk-architect
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: cross-domain
context_map_link:
  from: bss:subdomain/security-policy-risk
  to: pt:subdomain/product-engineering
  carries: security policies
  maps: [ontologies/business-support/domain-models/context-map.md, ontologies/product-team/domain-models/context-map.md]
graph_nodes: [bss:subdomain/security-policy-risk, pt:subdomain/product-engineering]
sources: [ontologies/business-support/domain-models/context-map.md, ontologies/product-team/domain-models/context-map.md, bss:catalog/capability/security-policy-and-standards, bss:catalog/specification/security-policy-and-standards, bss:catalog/policy/security-policies-published-once-for-every-team, bss:catalog/policy/one-exception-route-for-security-and-privacy-policies, "ontologies/business-support/domain-models/decisions-steward-survey.md (Data Management & Security 10, 11)"]
---

# Security policy & risk to Product engineering, security policies: cross-domain contract

Promises each Product Team's Product engineering the security policies and standards that Security policy & risk has published, with help to meet them. It is a published constraint, not an approval gate.

## Context-map link realized

- Business Support context map, section 4, Product Teams: "Security policy & risk | security policies | Out to the team" (`ontologies/business-support/domain-models/context-map.md`).
- Product Team context map, Business Support Team: "Product engineering | security policies | Into the Product Team" (`ontologies/product-team/domain-models/context-map.md`).

Each map names its own subdomain and the other team; they are read together here. The graph agrees in part: `bss:capability/security-policy-and-standards` relates to `pt:domain/product-development`, "destination of security policies" (open question 3).

## Owner

Security policy & risk (Business Support Team, Data Management & Security) owns the meaning of the security policies. Product engineering (Product Team) is its customer. (A subdomain says where the responsibility lives; the accountable role is a separate question.)

## Exposed

| What | Kind of fact | Personal data | When it is available |
| --- | --- | --- | --- |
| The published security policy | A security policy or standard every team must meet, with its explanation | no | Once approved and published (`bss:catalog/contract/security-policy-and-standards`, guarantee 1) |
| Notice of a revision or retirement | That a published policy has been revised or retired, and what replaces it | no | When it is revised or retired (same contract, guarantee 3) |

## Required

| What | Kind of fact | Personal data | When it is needed |
| --- | --- | --- | --- |

Nothing by this row: it runs one way, out to the team. How a team's view reaches a draft is open (open question 1).

## Permitted interactions

A **published constraint with help to meet it** (Business Support context map, section 2, "Data Management & Security → Product Teams: Conformist"). It is not a routine approval gate.

| Who (subdomain or role) | May | May not |
| --- | --- | --- |
| Security policy & risk | Publish approved policies and their revisions; explain them and help the team meet them (with Security awareness guidance) | Publish a draft as binding; approve or refuse the team's product decisions as a routine gate |
| Product engineering | Read and apply the published policies; ask for help to meet them; report a shortfall (Policy non-conformance handling); ask Security policy & risk for an exception where the policy allows, on the row "Requests for an exception to a security policy; the decision back" (Data Management & Security 11; one exception route) | Keep its own version of a security policy; set a published policy aside |

## Shared meaning

| Term | Glossary | Note |
| --- | --- | --- |
| Published security policy | Business Support | In the Business Support glossary |
| Security and access policies | Business Support | In the Business Support glossary |

## Error behaviour

| When | Code | What the other side does next |
| --- | --- | --- |
| The team relies on a draft that is not approved | `bss.not-ready.security-policy-not-approved` | Applies only published policies |
| *Proposed.* The team asks which policy covers a matter and none does | `bss.not-found.no-security-policy-covers-question` | Takes the need to the Security risk architect |
| *Proposed.* The team asks for an exception and the risk appetite is not set | `mgmt.undecided.risk-appetite-not-set` (Management Team; replaces `bss.undecided.security-policy-exception-route`, settled by Data Management & Security 11) | Meets the policy as published meanwhile; reports the shortfall |

## Links

- Capability contracts on each side: [`security-policy-and-standards.md`](security-policy-and-standards.md). Product engineering side: [`secure-coding`](../../../product-team/knowledge-catalog/contracts/secure-coding.md).
- Specifications: [`../specifications/security-policy-and-standards.feature`](../specifications/security-policy-and-standards.feature)
- Rules: [`../policies/security-policies-published-once-for-every-team.md`](../policies/security-policies-published-once-for-every-team.md), [`../policies/one-exception-route-for-security-and-privacy-policies.md`](../policies/one-exception-route-for-security-and-privacy-policies.md)
- Decisions: Business Support decisions from the steward survey, Data Management & Security 10 (a published policy binds on publication) and 11 (exceptions sit in Security policy & risk; the owning team accepts only within the risk appetite, in writing and time-limited).

## Open questions

1. How affected teams are consulted before a policy is published (gap, `bss:journey/security-policy-lifecycle`, stage 2); no row carries a team's view back.
2. Decided (Data Management & Security 11; confirmed 10 December 2026 under The Board's point 16): exceptions sit in Security policy & risk, and the owning team accepts a security risk only within the risk appetite, in writing and time-limited, where the policy allows; nobody accepts above appetite. `bss.undecided.security-policy-exception-route` is retired; until the risk appetite is set, `mgmt.undecided.risk-appetite-not-set` is raised.
3. The graph relates the capability to the Product Development domain, the maps to Product engineering; whether other Product Team subdomains (DevOps, SRE) receive security policies directly is not recorded.
