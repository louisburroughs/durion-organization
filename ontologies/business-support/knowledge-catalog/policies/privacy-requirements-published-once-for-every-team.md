---
id: bss:catalog/policy/privacy-requirements-published-once-for-every-team
status: draft
steward: TBD
version: 0.1.0
supersedes:
graph_nodes: [bss:subdomain/privacy-data-protection, bss:capability/privacy-requirements-publication]
rule_kind: application-policy
sources:
  - ontologies/business-support/domain-models/domain-map.md
  - ontologies/business-support/domain-models/context-map.md
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/management/rag/sources/Durion_Organizational_Operating_Model_Rev8.md
---

# Privacy requirements are published once, for every team, with help to meet them

Draft. Not agreed until a steward approves it.

Durion's privacy requirements are set in Privacy & data protection, published once, and apply to every team. A team accepts them as they are; they always come with an explanation and help to meet them.

1. **Where they sit.** Privacy requirements sit in Privacy & data protection, in the Data Management & Security domain of the Business Support Team.[^1]
2. **Every team.** They apply to every team, including the Technical Team.[^2]
3. **Published once.** Security and data policies are published once and used by every domain; other domains do not keep a version of their own.[^3]
4. **Accepted as given.** Security and privacy policies are among the few constraints a team must accept as they are; toward Product Teams they are non-negotiable.[^4]
5. **With an explanation and help.** Even a constraint a team must accept comes with an explanation and help to meet it. Business Support explains the requirements and helps teams meet them; it enables rather than gates.[^5]
6. **They come from law.** Privacy rules come from law: the legal requirements reach Privacy & data protection from Regulatory & compliance advisory.[^6]

This entry states no privacy requirement and no law. Which privacy laws bind Durion, in which US states and whether in Canada, is not recorded in the repository; nothing here is a statement of US, Canadian or any other law.

## Classification

`application-policy`: a choice about how Durion organizes its privacy requirements, recorded in a domain map, the context maps and the operating model (a working draft, which is evidence and not policy). A later decision could change it. It is not itself a legal requirement.

## Related rules

- [Obligations are published once, for every domain](../../../management/knowledge-catalog/policies/obligations-published-once-for-every-domain.md) (Management Team, draft): the obligations that bind the corporation sit in Compliance. How its "published once" and this one fit together is an open question below.
- [Access follows access policy](access-follows-access-policy.md) (Business Support Team, draft): the same pattern for access.

## Open questions

1. Whether any route exists for a team to ask for an exception to a published privacy requirement. The context map says "non-negotiable"; no source describes an exception or says there is none for every case.
2. The Management Team's Compliance publishes obligations and required controls "once in a stable form that every domain consumes as is", and "other domains do not translate them". The graph describes privacy requirements publication as turning privacy law into requirements. Whether privacy requirements are a translation of Compliance's obligations, a separate publication, or part of the same register is not reconciled; the two context maps carry "privacy obligations", two-way, between the two subdomains without saying which side publishes what.
3. Where the requirements are published (the service catalog, the knowledge catalog or a record of their own) and how a change is versioned and made known are not recorded.
4. Point 3 rests on a domain-coupling row that names "security and data policies"; that it covers privacy requirements is read from the row beside it ("Security and privacy policies are non-negotiable") and from the operating model's "Security, privacy and data policies".

[^1]: `ontologies/business-support/domain-models/domain-map.md`, Data Management & Security, Privacy & data protection row ("Privacy requirements, data protection impact checks and breach notification").
[^2]: Same file, Data Management & Security ("Company-wide data and security, for every team including the Technical Team"); operating model ("Security, privacy and data policies come from the Business Support Team and apply to every team, including the Technical Team").
[^3]: `ontologies/business-support/domain-models/context-map.md`, section 2, "Between domains", row "Data Management & Security → other domains" (open host service, published language).
[^4]: Same file, design principle 2 and the row "Data Management & Security → Product Teams" (Conformist); `ontologies/product-team/domain-models/context-map.md`, Business Support Team ("Everything here is a service the team requests, or a security or privacy policy with help to meet it").
[^5]: `ontologies/business-support/domain-models/context-map.md`, design principle 2 ("even those come with an explanation and help to meet them") and the Conformist row ("Business Support explains them and helps teams meet them").
[^6]: Same file, section 1, row "Regulatory & compliance advisory | Privacy & data protection | legal requirements | Privacy rules come from law".
