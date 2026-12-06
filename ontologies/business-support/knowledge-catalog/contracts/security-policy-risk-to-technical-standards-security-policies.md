---
id: bss:catalog/contract/security-policy-risk-to-technical-standards-security-policies
status: draft
steward: TBD
version: 0.1.0
supersedes:
contract_kind: cross-domain
context_map_link:
  from: bss:subdomain/security-policy-risk
  to: tech:subdomain/technical-standards
  carries: security policies
  maps: [ontologies/business-support/domain-models/context-map.md, ontologies/technical/domain-models/context-map.md]
graph_nodes: [bss:subdomain/security-policy-risk, tech:subdomain/technical-standards]
sources: [ontologies/business-support/domain-models/context-map.md, ontologies/technical/domain-models/context-map.md, ontologies/business-support/domain-models/journey-map.md, bss:catalog/capability/security-policy-and-standards, bss:catalog/specification/security-policy-and-standards, bss:catalog/policy/security-policies-published-once-for-every-team]
---

# Security policy & risk to Technical standards, security policies: cross-domain contract

Promises the Technical Team's Technical standards the security policies and standards that Security policy & risk has published, so that the Technical Team builds them into its standards and tooling. It is a published constraint, not an approval gate.

## Context-map link realized

- Business Support context map, section 4, Technical Team: "Security policy & risk | security policies | Out to the team" (`ontologies/business-support/domain-models/context-map.md`).
- Technical Team context map, Business Support Team: "Technical standards | security policies | Into the Technical Team", with the note "Business Support sets the security and privacy policies the Technical Team builds into its standards and tooling" (`ontologies/technical/domain-models/context-map.md`).

The graph agrees: `bss:capability/security-policy-and-standards` relates to `tech:subdomain/technical-standards`, "destination of security policies".

## Owner

Security policy & risk (Business Support Team, Data Management & Security) owns the meaning of the security policies. Technical standards (Technical Team) is its customer and owns the technical-standard proposals it builds from them. (A subdomain says where the responsibility lives; the accountable role is a separate question.)

## Exposed

| What | Kind of fact | Personal data | When it is available |
| --- | --- | --- | --- |
| The published security policy | A security policy or standard every team must meet, with its explanation | no | Once approved and published (`bss:catalog/contract/security-policy-and-standards`, guarantee 1) |
| Notice of a revision or retirement | That a published policy has been revised or retired, and what replaces it | no | When it is revised or retired (same contract, guarantee 3) |

## Required

| What | Kind of fact | Personal data | When it is needed |
| --- | --- | --- | --- |

Nothing by this row: it runs one way, into the Technical Team.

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
| A standard proposal needs a policy that does not exist | `bss.not-found.no-security-policy-covers-question` | Takes the need to the Security risk architect |

## Links

- Capability contracts on each side: [`security-policy-and-standards.md`](security-policy-and-standards.md). Technical side: `tech:capability/security-policy-incorporation`, no contract written.
- Specifications: [`../specifications/security-policy-and-standards.feature`](../specifications/security-policy-and-standards.feature)
- Rules: [`../policies/security-policies-published-once-for-every-team.md`](../policies/security-policies-published-once-for-every-team.md)
- Decisions: none recorded on this link.

## Open questions

1. Whether a security standard written in Security policy & risk binds teams before it is incorporated into a technical standard the Management Team approves ("Only approved standards bind teams", Management domain map, Standards). Needs agreement from `tech-architecture-standards` and `mgmt-shared-operations`.
2. How the Technical Team's view on a draft reaches Security policy & risk (gap, `bss:journey/security-policy-lifecycle`, stage 2).
