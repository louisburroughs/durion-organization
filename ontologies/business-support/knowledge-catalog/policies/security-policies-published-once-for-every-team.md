---
id: bss:catalog/policy/security-policies-published-once-for-every-team
status: draft
steward: TBD
version: 0.2.0
supersedes:
graph_nodes: [bss:subdomain/security-policy-risk, bss:capability/security-policy-and-standards]
rule_kind: application-policy
sources:
  - ontologies/business-support/domain-models/domain-map.md
  - ontologies/business-support/domain-models/context-map.md
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/technical/domain-models/context-map.md
  - ontologies/management/rag/sources/Durion_Organizational_Operating_Model_Rev8.md
  - ontologies/management/domain-models/reviews/open-register-4/BOARD-ANSWERS.md (P-19)
  - ontologies/management/domain-models/reviews/open-register-4/FINAL-SET.md (pt4-060)
  - ontologies/business-support/domain-models/reviews/runtime-policies/OUTCOME.md
---

# Security policies are published once, for every team, with help to meet them

Draft. Not agreed until a steward approves it.

Durion's security policies and standards are set in Security policy & risk, published once, and apply to every team. A team accepts them as they are; they always come with an explanation and help to meet them.

1. **Where they sit.** Security policies and standards sit in Security policy & risk, in the Data Management & Security domain of the Business Support Team.[^1]
2. **Every team.** They apply to every team, including the Technical Team.[^2]
3. **Published once.** Security and data policies are published once and used by every domain; other domains do not keep a version of their own.[^3]
4. **Accepted as given.** Security and privacy policies are among the few constraints a team must accept as they are; toward Product Teams they are non-negotiable.[^4]
5. **With an explanation and help.** Business Support explains the policies and helps teams meet them; it enables rather than gates, and does not acquire routine veto authority by providing expertise.[^5]

**Security policy text The Board set** (fourth open register, 11 December 2026; `status: draft`):[^6]

6. **No payment card data** (P-19, bss4-073): Durion holds no payment card data. Card numbers, security codes and other card authentication data stay with the third-party billing provider. They never pass on the row from billing and revenue to Business analytics, and never enter a Durion store, report, log or AI-agent context. What may pass on that row is a provider's reference token, the last four digits and the card type, and only where a report needs it. The same text is point 13 of the [privacy requirements](privacy-requirements-published-once-for-every-team.md).
7. **A customer's own user accounts at setup** (pt4-060, settled by consent): they are created in the Product Team's Customer environment and data migration (DevOps), under this security policy. Identity & access management covers only Durion people's access.

**Security policies The Board set on 14 December 2026** (`status: draft`), each in an entry of its own: [Access to a published ontology at run time](runtime-access-to-a-published-ontology.md) and [Data sent to a hosted AI provider](data-sent-to-a-hosted-ai-provider.md).

Beyond points 6 and 7 and those two entries, this entry states no security policy, no standard and no law. The rest of the content of Durion's security policies is not in the repository.

## Classification

`application-policy`: a choice about how Durion organizes its security policies, recorded in the domain map, the context maps and the operating model (a working draft, which is evidence and not policy). A later decision could change it. It is not itself a legal requirement.

## Related rules

- [Privacy requirements are published once, for every team](privacy-requirements-published-once-for-every-team.md) (Business Support Team, draft): the same pattern for privacy.
- [Access follows access policy](access-follows-access-policy.md) (Business Support Team, draft): access policies are set in the same subdomain.
- [Access to a published ontology at run time](runtime-access-to-a-published-ontology.md) (Business Support Team, draft): includes who grants an exception (Security policy & risk, time-limited, with a risk assessment).
- [Data sent to a hosted AI provider](data-sent-to-a-hosted-ai-provider.md) (Business Support Team, draft).
- [AI agent log retention](ai-agent-log-retention.md) (Business Support Team, draft).
- [Workplace technology stays within Business Support's security and access policies](../../../management/knowledge-catalog/policies/workplace-technology-within-security-and-access-policies.md) (Management Team, draft): the Management Team's side.

## Open questions

1. Whether a team may be granted an interim exception to a published security policy, and by whom. Settled for the runtime access policy only (The Board, A2, 14 December 2026: Security policy & risk, time-limited, with a recorded risk assessment; [Access to a published ontology at run time](runtime-access-to-a-published-ontology.md), rule 9). The context map says "non-negotiable"; `bss:journey/policy-non-conformance`, stage 3, records the question as a gap.
2. "Only approved standards bind teams" (Management domain map, Standards). Whether a security *standard* written in Security policy & risk binds as a security policy, or only once incorporated into a technical standard the Management Team approves (`bss:journey/security-policy-lifecycle`, stage 4), is not reconciled.
3. No context-map row carries the security policies to the Management Team: the Business Support context map sends "security policies" to Product Teams and the Technical Team only. The Management Team's Workplace technology & support works within them by its own domain map.
4. Who signs off a security policy before publication is not decided (`bss:journey/security-policy-lifecycle`, stage 3, gap).

[^1]: `ontologies/business-support/domain-models/domain-map.md`, Data Management & Security, Security policy & risk row ("Security policies, standards and security risk assessment").
[^2]: Same file, Data Management & Security ("Company-wide data and security, for every team including the Technical Team"); operating model ("Security, privacy and data policies come from the Business Support Team and apply to every team, including the Technical Team").
[^3]: `ontologies/business-support/domain-models/context-map.md`, section 2, "Between domains", row "Data Management & Security → other domains" (open host service, published language).
[^4]: Same file, row "Data Management & Security → Product Teams" (Conformist); `ontologies/product-team/domain-models/context-map.md`, Business Support Team ("Everything here is a service the team requests, or a security or privacy policy with help to meet it"); `ontologies/technical/domain-models/context-map.md`, Business Support Team ("Business Support sets the security and privacy policies the Technical Team builds into its standards and tooling").
[^5]: `ontologies/business-support/domain-models/context-map.md`, Conformist row ("Business Support explains them and helps teams meet them"); operating model ("Enablers explain the reasons, help teams meet requirements ... They do not acquire routine veto authority by providing expertise").
[^6]: `ontologies/management/domain-models/reviews/open-register-4/BOARD-ANSWERS.md` (P-19) and `FINAL-SET.md` (pt4-060), 11 December 2026.
