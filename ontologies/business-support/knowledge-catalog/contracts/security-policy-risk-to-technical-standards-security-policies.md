---
id: bss:catalog/contract/security-policy-risk-to-technical-standards-security-policies
status: accepted
steward: bss:role/security-risk-architect
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: cross-domain
context_map_link:
  from: bss:subdomain/security-policy-risk
  to: tech:subdomain/technical-standards
  carries: security policies
  maps: [ontologies/business-support/domain-models/context-map.md, ontologies/technical/domain-models/context-map.md]
graph_nodes: [bss:subdomain/security-policy-risk, tech:subdomain/technical-standards]
sources: [ontologies/business-support/domain-models/context-map.md, ontologies/technical/domain-models/context-map.md, ontologies/business-support/domain-models/journey-map.md, bss:catalog/capability/security-policy-and-standards, bss:catalog/specification/security-policy-and-standards, bss:catalog/policy/security-policies-published-once-for-every-team, "ontologies/business-support/domain-models/decisions-steward-survey.md (Data Management & Security 10)", "ontologies/management/domain-models/reviews/open-register-3/FINAL-SET.md (tech3-032)"]
---

# Security policy & risk to Technical standards, security policies: cross-domain contract

Promises the Technical Team's Technical standards the security policies and standards that Security policy & risk has published, so that the Technical Team builds them into its standards and tooling. It is a published constraint, not an approval gate.

## Context-map link realized

- Business Support context map, section 4, Technical Team: "Security policy & risk | security policies; a request for a standard, a revision or a retirement, into the one intake (Q-123; open register 3, tech3-032) | Two-way" (`ontologies/business-support/domain-models/context-map.md`).
- Technical Team context map, Business Support Team: "Technical standards | security policies; a request for a standard, a revision or a retirement, into the one intake (Q-123; open register 3, tech3-032), to Security policy & risk | Two-way", with the note "Business Support sets the security and privacy policies the Technical Team builds into its standards and tooling" (`ontologies/technical/domain-models/context-map.md`).

The graph agrees: `bss:capability/security-policy-and-standards` relates to `tech:subdomain/technical-standards`, "destination of security policies".

## Owner

Security policy & risk (Business Support Team, Data Management & Security) owns the meaning of the security policies. Technical standards (Technical Team) is its customer and owns the technical-standard proposals it builds from them. (A subdomain says where the responsibility lives; the accountable role is a separate question.)

## Exposed

| What | Kind of fact | Personal data | When it is available |
| --- | --- | --- | --- |
| The published security policy | A security policy or standard every team must meet, with its explanation | no | Once approved and published (`bss:catalog/contract/security-policy-and-standards`, guarantee 1) |
| Notice of a revision or retirement | That a published policy has been revised or retired, and what replaces it | no | When it is revised or retired (same contract, guarantee 3) |
| A request for a standard, a revision or a retirement | That Security policy & risk asks Technical standards for one, and why; a request channel that approves nothing | no | When Security policy & risk needs one; taken into the one intake in Technical standards (`tech:operation/standards-proposal-drafting/record-standard-request`; Q-123; third open register, tech3-032) |

## Required

| What | Kind of fact | Personal data | When it is needed |
| --- | --- | --- | --- |

Nothing by this row: it runs both ways (tech3-032), and both of its parts are sent by Security policy & risk.

## Permitted interactions

A **published constraint with help to meet it**. The Technical Team builds the policies into its standards and tooling; a technical standard binds only once the Management Team approves it (`bss:journey/security-policy-lifecycle`, stage 4).

| Who (subdomain or role) | May | May not |
| --- | --- | --- |
| Security policy & risk | Publish approved policies and their revisions; explain them | Publish a draft as binding; approve a technical standard (that is the Management Team's) |
| Technical standards | Read the published policies and build them into standard proposals and tooling | Keep its own version of a security policy, or change one |

## Shared meaning

| Term | Glossary | Note |
| --- | --- | --- |
| Published security policy | Business Support | In the Business Support glossary |

## Error behaviour

| When | Code | What the other side does next |
| --- | --- | --- |
| A draft that is not approved is to be built into a standard | `bss.not-ready.security-policy-not-approved` | Uses only published policies |
| *Proposed.* A standard proposal needs a policy that does not exist | `bss.not-found.no-security-policy-covers-question` | Takes the need to the Security risk architect |

## Links

- Capability contracts on each side: [`security-policy-and-standards.md`](security-policy-and-standards.md). Technical side: [`security-policy-incorporation`](../../../technical/knowledge-catalog/contracts/security-policy-incorporation.md); for requests, [`standards-proposal-drafting`](../../../technical/knowledge-catalog/contracts/standards-proposal-drafting.md).
- Specifications: [`../specifications/security-policy-and-standards.feature`](../specifications/security-policy-and-standards.feature)
- Rules: [`../policies/security-policies-published-once-for-every-team.md`](../policies/security-policies-published-once-for-every-team.md)
- Decisions: Business Support decisions from the steward survey, Data Management & Security 10; third open register, tech3-032 (requests into the one intake).

## Open questions

1. Settled (Data Management & Security 10): a published security policy binds on publication; Standards incorporates it into a technical standard only where one is needed.
2. How the Technical Team's view on a draft reaches Security policy & risk (gap, `bss:journey/security-policy-lifecycle`, stage 2).
