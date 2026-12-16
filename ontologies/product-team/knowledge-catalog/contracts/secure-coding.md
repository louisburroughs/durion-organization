---
id: pt:catalog/contract/secure-coding
status: accepted
steward: pt:role/product-engineer
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: pt:capability/secure-coding
graph_nodes: [pt:capability/secure-coding]
sources:
  - pt:catalog/capability/secure-coding
  - pt:catalog/specification/secure-coding
  - bss:catalog/policy/security-policies-published-once-for-every-team
  - bss:catalog/contract/security-policy-risk-to-product-engineering-security-policies
  - mgmt:catalog/contract/standards-to-product-engineering-approved-standards
  - pt:catalog/contract/incident-response
  - pt:catalog/contract/architecture-and-framework-selection
  - bss:catalog/contract/security-testing
  - ontologies/product-team/domain-models/domain-map.md
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/product-team/domain-models/journey-map.md
  - ontologies/product-team/knowledge-graph/graph.yaml
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Product Development 2)
---

# Secure coding: capability contract

Promises the Product Team, and whoever relies on its product being secure, that no security change alters the product before the Product engineer has approved it, that the product is built to Business Support's published security policies as they are and to approved standards, that a departure from an approved standard goes to Standards as a request and is never decided in the team, and that approved changes go to DevOps for deployment. Written for `pt:journey/security-incident-product-side`, stage 5 ("Recovery and hardening of the product"); the capability's other journeys were read for inputs and triggers only. It sits in **Product engineering** (`pt:subdomain/product-engineering`). Roles are accepted (approval round 4a); the grouping of inputs and outputs is *Proposed*.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| Fixes needed after a security incident | The code changes a contained security incident calls for | SRE; Incident response (`pt:catalog/contract/incident-response`, output "Fixes needed during the incident"; row "SRE \| Product engineering \| fixes, sandbox environments") | no | in this journey, always |
| A drafted security change | What a change to the product does to meet a published policy or an approved standard, or to harden the product | Product engineering; *Proposed:* drafted by AI or the Product engineer (graph mode reason) | no | always |
| The published security policies | The security policies and standards every team must meet, with their explanation | Security policy & risk, Business Support Team (`bss:catalog/contract/security-policy-risk-to-product-engineering-security-policies`). No policy content is in the repository (open question 2) | no | always |
| The approved standards | The standards in force that bind the product | Standards, Management Team (`mgmt:catalog/contract/standards-to-product-engineering-approved-standards`). None is written (open question 2) | no | always |
| Results of the security checks | What the scanners in the delivery pipelines found in a change | Delivery engineer (graph contributing edge, "Security checks in the delivery pipelines"); DevOps (same domain) | no | when a change is checked |
| Standards' decision on an exception | Granted or refused | Standards, through Architecture and framework selection (`pt:catalog/contract/architecture-and-framework-selection`) | no | when a change departs from an approved standard |
| The approval | That the Product engineer approves or declines the drafted change | Product engineer | no | always, before a change takes effect |
| Confirmation that a hardening closes the cause | That the hardening change closes the security incident's cause | Security operations & incident response, Business Support Team (decided 7 December 2026, Product Development 2; row "Product engineering \| Confirmation that a hardening closes the cause, while the incident is open") | no | while a security incident is open, before a hardening change is released |
| Fixes found in the joint review | The fixes the joint post-incident review calls for | Post-incident review, SRE (same domain) | no | after the joint review |
| *Proposed:* Rated security-test findings; vulnerability notices | Findings or vulnerabilities to fix | Security policy & risk; Security operations & incident response. *Proposed:* Open: no context-map row carries rated security-test findings into Product engineering (open question 5); vulnerability notices come on the row "Product engineering \| Single vulnerability notice" | *Proposed:* Open: assumed no | *Proposed:* Open |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| A release | An approved security change, ready for deployment | DevOps (row "Product engineering \| DevOps \| releases") | no |
| A departure for an exception request | That a change departs from an approved standard, which standard and why | Architecture and framework selection, Product engineering (same subdomain), which asks Standards | no |
| A security question no policy covers | The question, and the change that raised it | Security policy & risk. *Proposed:* Open: no row carries it back from the team (open question 6) | no |

## Preconditions

1. Before a security change stands: the Product engineer has approved it (scenario "A security change to the product stands only once the Product engineer has approved it"; graph candidate mode).
2. Before a change is checked against a security policy: the policy is approved and published (scenario "The product is built to the published security policies as they are"; made true by `bss:capability/security-policy-and-standards` through the cross-domain contract). Not yet true for any policy in the repository.
3. Before a departure from an approved standard stands: Standards has granted the exception (scenario "A change that departs from an approved standard waits for Standards"; Product Team domain map, Decisions from review; made true through `pt:capability/architecture-and-framework-selection`).
4. In this journey, before a hardening change is drafted: Incident response has handed the fixes the contained incident calls for to Product engineering (scenario "The product is hardened after a contained security incident..."; `pt:catalog/contract/incident-response`).
5. While the security incident is open, before a hardening change is released: Security operations & incident response has confirmed that it closes the incident's cause (scenarios "The product is hardened after a contained security incident..." and "A hardening change Security operations has not confirmed is not released while the incident is open"; decided 7 December 2026, Product Development 2).

## Guarantees

1. The product never changes on a security change the Product engineer has not approved; a declined draft does not stand (scenario "A security change to the product stands only once the Product engineer has approved it").
2. A change is checked against the published security policies as published; the team keeps no version of its own and treats no unapproved policy as binding (scenario "The product is built to the published security policies as they are"; `bss:catalog/policy/security-policies-published-once-for-every-team`, points 3 and 4).
3. A change that departs from an approved standard does not stand without a granted exception; the departure leaves this capability only as a request to Standards through Architecture and framework selection, and the team never decides the exception (scenario "A change that departs from an approved standard waits for Standards").
4. An approved change leaves this capability only as a release to DevOps; nothing is deployed here; while a security incident is open, a hardening change leaves only once Security operations & incident response has confirmed it closes the cause; fixes found in the joint post-incident review are built here in a stage of their own (scenarios "The product is hardened after a contained security incident and the hardening is deployed in DevOps", "A hardening change Security operations has not confirmed is not released while the incident is open" and "Fixes found in the joint post-incident review are built through Secure coding"; Product Development 2).
5. A security question no published policy covers is not answered with an assumed rule; it is taken to Security policy & risk (scenario "A security question no published policy covers is not answered with an invented rule").
6. It sets no security policy and decides no standard or exception (bss policy, points 1 and 3; capability entry, Exceptions; no scenario).

It promises nothing about what makes the product "hardened", or how changes after an incident are divided with Live product maintenance (open question 4).

## Error behaviour

New codes are proposed in the run's notes; those marked existing are defined.

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| A security change is to take effect and the Product engineer has not approved it (precondition 1) | `pt.not-ready.security-change-not-approved` | The product is unchanged (guarantee 1) | Take the draft to the Product engineer |
| *Proposed.* The Product engineer declines a drafted security change | `pt.declined.security-change-not-accepted` | The draft does not stand | Change the draft and propose it again |
| *Proposed.* A drafted security change is looked for and none exists | `pt.not-found.security-change-not-found` | Nothing is changed | Have it drafted |
| A change is checked against a policy that is not approved (precondition 2) | `bss.not-ready.security-policy-not-approved` (existing) | The draft policy is not treated as binding (guarantee 2) | Check against published policies only |
| A change raises a security question no published policy covers | `bss.not-found.no-security-policy-covers-question` (existing) | No rule is assumed (guarantee 5) | Take the question to the Security risk architect |
| *Proposed.* A change must be checked and no security policy content is recorded | `pt.undecided.security-policy-content-not-recorded` | Nothing is recorded as meeting a policy | Stop and raise the open question with Security policy & risk (open question 2) |
| *Proposed.* A change must be checked against an approved standard and none is written | `pt.undecided.approved-standards-not-written` (existing) | Open | Stop and raise the open question with Standards (open question 2) |
| A change departs from an approved standard and no exception has been granted (precondition 3) | `pt.declined.choice-departs-from-approved-standard` (existing) | The change does not stand (guarantee 3) | Change it to fit the standard, or ask for an exception through Architecture and framework selection |
| An exception has been asked for and Standards has not decided | `pt.not-ready.standards-exception-not-decided` (existing) | Nothing is recorded as granted | Wait for Standards' decision |
| The team is asked to decide an exception to an approved standard itself | `pt.not-permitted.matter-reserved-outside-team` (existing) | No exception is decided here (guarantee 3) | Ask Standards through Architecture and framework selection |
| The capability is asked to deploy a change itself | `pt.not-permitted.deployment-sits-in-devops` (existing) | Nothing is deployed here (guarantee 4) | Pass the release to Release deployment in DevOps |
| A hardening change is to be released while the security incident is open and Security operations & incident response has not confirmed it closes the cause (precondition 5) | `pt.not-ready.hardening-not-confirmed-by-security-operations` | Nothing is passed to DevOps (guarantee 4) | Ask Security operations & incident response for confirmation |
| *Proposed.* Rated security-test findings are to arrive in Product engineering | `bss.undecided.security-test-findings-handover-message` (existing) | Open | Stop and raise the open question (open question 5) |

## Rules enforced

- `bss:catalog/policy/security-policies-published-once-for-every-team`: precondition 2, guarantees 2, 5 and 6.
- Guarantee 3 rests on the Product Team domain map's Decisions from review (exceptions) and the glossary entry "Approved standard", not on a catalog rule entry.
- Precondition 1 and guarantee 1 rest on Product Development 7, not on a catalog rule.

## Related capabilities

Edges within `pt:journey/security-incident-product-side` only.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| `pt:capability/secure-coding` | requires | `pt:capability/incident-response` | Precondition 4: the fixes the contained incident calls for come from Incident response (stages 1 and 2) |
| `pt:capability/secure-coding` | parallel_with | `pt:capability/live-product-maintenance` | Both at stage 5; no source orders them |
| `pt:capability/secure-coding` | parallel_with | `pt:capability/backup-and-restore-operation` | Both at stage 5; no source orders recovery and hardening |
| `pt:capability/secure-coding` | precedes | `pt:capability/post-incident-review` | Stage 5 before stage 7; mere order, no precondition of the review names a hardening change |
| `pt:capability/secure-coding` | requires | `bss:capability/security-incident-response` | Only while a security incident is open: Security operations confirms that a hardening closes the cause before release (precondition 5; decisions-steward-survey, Product Development 2) |

The edge `pt:capability/post-incident-review` precedes this capability (Product Development 2, a new stage after the joint review) is listed in the [post-incident review contract](post-incident-review.md).

## Links

- Capability entry: [`../capabilities/secure-coding.md`](../capabilities/secure-coding.md)
- Specification: [`../specifications/secure-coding.feature`](../specifications/secure-coding.feature)
- Rules: [`security-policies-published-once-for-every-team`](../../../business-support/knowledge-catalog/policies/security-policies-published-once-for-every-team.md)
- Decisions: Product Team domain map, Decisions from review, "Who proposes retiring an approved standard, and who decides an exception to one?".
- Cross-domain contracts it relies on: [`security-policy-risk-to-product-engineering-security-policies`](../../../business-support/knowledge-catalog/contracts/security-policy-risk-to-product-engineering-security-policies.md); [`standards-to-product-engineering-approved-standards`](../../../management/knowledge-catalog/contracts/standards-to-product-engineering-approved-standards.md). It writes none: it exposes nothing across a domain boundary on a row it owns.

## Open questions

Question 1 is for the steward; the rest are parked.

1. Settled on 7 December 2026 (Product Development 2): Security operations & incident response confirms a hardening before release while the incident is open (precondition 5). Needs agreement from `bss-data-management-security`.
2. No security policy content and no approved standard is written, so preconditions 2 and 3 cannot yet be checked.
3. **An interim exception to a published security policy.** *Settled* (Business Support Data Management & Security 11; Product Development 15): exceptions sit in Security policy & risk (Business Support Team), which the team asks; until one is granted the policy applies as published, and nothing is decided here (guarantee 6). `bss.undecided.security-policy-exception-route` is no longer cited here (open register 2, confirmation 16; its retirement is for `bss-data-management-security`).
4. Where hardening ends and Live product maintenance begins; and whether a security standard from Security policy & risk binds before Standards approves it.
5. No context-map row carries rated security-test findings into Product engineering (vulnerability notices come on the row "Single vulnerability notice").
6. The security-policies row runs one way; no row carries a question, a request for help or a shortfall back to Security policy & risk.
7. Outside law on securing a product that holds customer personal data (US federal and the states involved; Canada): no source in the RAG.
