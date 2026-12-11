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
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Legal 14)
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Marketing & Analytics Enablement 11)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Customer Experience 8)
  - ontologies/management/domain-models/reviews/open-register-3/FINAL-SET.md (P-15, P-67, P-78, A6, pt3-048)
---

# Privacy requirements are published once, for every team, with help to meet them

Draft. Not agreed until a steward approves it.

Durion's privacy requirements are set in Privacy & data protection, published once, and apply to every team. A team accepts them as they are; they always come with an explanation and help to meet them.

1. **Where they sit.** Privacy requirements sit in Privacy & data protection, in the Data Management & Security domain of the Business Support Team.[^1]
2. **Every team.** They apply to every team, including the Technical Team.[^2]
3. **Published once.** Security and data policies are published once and used by every domain; other domains do not keep a version of their own.[^3]
4. **Accepted as given.** Security and privacy policies are among the few constraints a team must accept as they are; toward Product Teams they are non-negotiable.[^4]
5. **With an explanation and help.** Even a constraint a team must accept comes with an explanation and help to meet it. Business Support explains the requirements and helps teams meet them; it enables rather than gates.[^5]
6. **They come from law, through the obligations register.** Privacy rules come from law.[^6] Compliance's obligations register is the single source: Regulatory & compliance advisory watches the law and passes changes to Compliance, which updates the register; Privacy & data protection reads the register.[^7]
7. **Customer off-boarding.** A Product Team's customer off-boarding is governed directly by these requirements; leaving reasons that name a contact stay in the off-boarding record and are passed on with the contact removed.[^8]
8. **Analytics data is de-identified by default.** Analytics data preparation uses de-identified data by default, and identifiable customer data only where the customer contract and the applicable US state (or Canadian province) law allow. Which states and provinces apply is not recorded.[^9]

**Privacy requirement text The Board set** (third open register, 10 December 2026; `status: draft`, to be published by the Privacy officer as requirements):[^10]

9. **Evidence used to review a rule is de-identified first** (P-67, pt3-044, pt3-043.14): names, contacts and account ids are removed before review; where that is impossible, a data protection impact check is made and access is restricted to the review only.
10. **No group under 5 is reported** (P-15, bss3-062, mgmt3-084): in a usage report or a people-risk report, counts or figures for a group of fewer than 5 are merged or withheld, with the reason sent to Enterprise risk; confidential-service use for teams under 5 goes into one Business Support-wide total.
11. **What goes into a Technical Team sandbox** (P-78, tech3-061; conflict A6): both lists are allowed (The Board, K-21, 10 December 2026): synthetic or made-up data, the team's own test accounts, public data and Durion's own non-personal artifacts; never customer data and never personal data. Marked "needs evidence".
12. **Reading a member's TMLU by a Management Team member** (R-17; safeguards confirmed by The Board, K-09, 10 December 2026): reads are only for the team's work, every read is logged, no AI agent reads, and no copies are made.

This entry states no privacy requirement and no law beyond points 9 to 12, which are Durion's own rules, not statements of US, Canadian or any other law. Which privacy laws bind Durion, in which US states and whether in Canada, is not recorded in the repository; nothing here is a statement of US, Canadian or any other law.

## Classification

`application-policy`: a choice about how Durion organizes its privacy requirements, recorded in a domain map, the context maps and the operating model (a working draft, which is evidence and not policy). A later decision could change it. It is not itself a legal requirement.

## Related rules

- [Obligations are published once, for every domain](../../../management/knowledge-catalog/policies/obligations-published-once-for-every-domain.md) (Management Team, draft): the obligations that bind the corporation sit in Compliance. How its "published once" and this one fit together is an open question below.
- [Access follows access policy](access-follows-access-policy.md) (Business Support Team, draft): the same pattern for access.

## Open questions

1. Whether any route exists for a team to ask for an exception to a published privacy requirement. The context map says "non-negotiable"; no source describes an exception or says there is none for every case.
2. Settled in part (Business Support steward survey, Legal 14; point 6): the obligations register is the single source and Privacy & data protection reads it. Still not reconciled: whether the published privacy requirements are a translation of Compliance's obligations, given that "other domains do not translate them", or a separate publication built on them.
3. Where the requirements are published (the service catalog, the knowledge catalog or a record of their own) and how a change is versioned and made known are not recorded.
4. Point 3 rests on a domain-coupling row that names "security and data policies"; that it covers privacy requirements is read from the row beside it ("Security and privacy policies are non-negotiable") and from the operating model's "Security, privacy and data policies".
5. **Billing and revenue data to Business analytics** (third open register, pt3-048, round 3): the new row carries customer personal data "only as Business Support's privacy policy allows". What may pass is not yet written. A note from the round, not a condition: the policy should say payment card data does not pass on that row.
6. **Settled (The Board, K-21, 10 December 2026): both lists are allowed.** P-78 and conflict A6 differed in wording. A6 (agreed by this domain and both Technical agents) allows synthetic data, public data and Durion's own non-personal artifacts; P-78's recommended text says synthetic data and the team's own test accounts. Both exclude customer and personal data, so the privacy side is the same. The sandbox may hold synthetic data, the team's own test accounts, public data and Durion's own non-personal artifacts.

[^1]: `ontologies/business-support/domain-models/domain-map.md`, Data Management & Security, Privacy & data protection row ("Privacy requirements, data protection impact checks and breach notification").
[^2]: Same file, Data Management & Security ("Company-wide data and security, for every team including the Technical Team"); operating model ("Security, privacy and data policies come from the Business Support Team and apply to every team, including the Technical Team").
[^3]: `ontologies/business-support/domain-models/context-map.md`, section 2, "Between domains", row "Data Management & Security → other domains" (open host service, published language).
[^4]: Same file, design principle 2 and the row "Data Management & Security → Product Teams" (Conformist); `ontologies/product-team/domain-models/context-map.md`, Business Support Team ("Everything here is a service the team requests, or a security or privacy policy with help to meet it").
[^5]: `ontologies/business-support/domain-models/context-map.md`, design principle 2 ("even those come with an explanation and help to meet them") and the Conformist row ("Business Support explains them and helps teams meet them").
[^6]: Same file, section 1, row "Regulatory & compliance advisory | Privacy & data protection | legal requirements | Privacy rules come from law". The row's route now states an old position (footnote 7).
[^7]: `ontologies/business-support/domain-models/decisions-steward-survey.md`, Legal 14 (decided 7 December 2026).
[^8]: `ontologies/product-team/domain-models/decisions-steward-survey.md`, Customer Experience 8 (decided 7 December 2026).
[^9]: `ontologies/business-support/domain-models/decisions-steward-survey.md`, Marketing & Analytics Enablement 11 (decided 7 December 2026).
[^10]: `ontologies/management/domain-models/reviews/open-register-3/FINAL-SET.md`, section 4 (P-15, P-67, P-78) and section 3 (A6). The Board accepted the recommended option on each; the figures are agents' Proposals.
