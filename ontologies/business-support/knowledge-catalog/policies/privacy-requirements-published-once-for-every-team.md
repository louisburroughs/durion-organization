---
id: bss:catalog/policy/privacy-requirements-published-once-for-every-team
status: accepted
steward: bss:role/privacy-officer
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5a (policies and invariants)"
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
  - ontologies/management/domain-models/reviews/open-register-4/BOARD-ANSWERS.md (P-19, P-21, C-05)
  - ontologies/management/domain-models/reviews/open-register-4/FINAL-SET.md (mgmt4-047, bss4-057, tech4-064)
  - ontologies/management/domain-models/reviews/open-register-5/BOARD-ANSWERS.md (P-14, P-21, P-26, R-06, C-02)
  - ontologies/management/domain-models/reviews/open-register-5/FINAL-SET.md (bss5-041, pt5-059, X16)
  - ontologies/business-support/domain-models/reviews/runtime-policies/OUTCOME.md
---

# Privacy requirements are published once, for every team, with help to meet them

Durion's privacy requirements are set in Privacy & data protection, published once, and apply to every team. A team accepts them as they are; they always come with an explanation and help to meet them.

1. **Where they sit.** Privacy requirements sit in Privacy & data protection, in the Data Management & Security domain of the Business Support Team.[^1]
2. **Every team.** They apply to every team, including the Technical Team.[^2]
3. **Published once.** Security and data policies are published once and used by every domain; other domains do not keep a version of their own.[^3]
4. **Accepted as given.** Security and privacy policies are among the few constraints a team must accept as they are; toward Product Teams they are non-negotiable.[^4]
5. **With an explanation and help.** Even a constraint a team must accept comes with an explanation and help to meet it. Business Support explains the requirements and helps teams meet them; it enables rather than gates.[^5]
6. **They come from law, through the obligations register.** Privacy rules come from law.[^6] Compliance's obligations register is the single source: Regulatory & compliance advisory watches the law and passes changes to Compliance, which updates the register; Privacy & data protection reads the register.[^7]
7. **Customer off-boarding.** A Product Team's customer off-boarding is governed directly by these requirements; leaving reasons that name a contact stay in the off-boarding record and are passed on with the contact removed.[^8]
8. **Analytics data is de-identified by default.** Analytics data preparation uses de-identified data by default, and identifiable customer data only where the customer contract and the applicable US state (or Canadian province) law allow. Which states and provinces apply is not recorded.[^9]

**Privacy requirement text The Board set** (third open register, 10 December 2026; to be published by the Privacy officer as requirements):[^10]

9. **Evidence used to review a rule is de-identified first** (P-67, pt3-044, pt3-043.14): names, contacts and account ids are removed before review; where that is impossible, a data protection impact check is made and access is restricted to the review only.
10. **No group under 5 is reported** (P-15, bss3-062, mgmt3-084; widened by mgmt4-047, fourth open register, 11 December 2026): in a usage report, a people-risk report, or an engagement-survey or exit-feedback summary, counts or figures for a group of fewer than 5 are merged or withheld, with the reason sent to Enterprise risk; confidential-service use for teams under 5 goes into one Business Support-wide total. That total is published only when it covers two or more teams with fewer than 5 members; otherwise it is merged into the next period's line, and its counts come from service request counts only, never from coaching records (bss4-057). Whether the reason sent to Enterprise risk also covers the merged line is not decided (conflict C15, parked).
11. **What goes into a Technical Team sandbox** (P-78, tech3-061; conflict A6): both lists are allowed (The Board, K-21, 10 December 2026): synthetic or made-up data, the team's own test accounts, public data and Durion's own non-personal artifacts; never customer data and never personal data. Public data can still be personal data: in Canada, public information about a person stays personal information outside a few listed kinds (`tech:rag/research-note-public-data-about-people-california-and-canada`, finding 2); rule 16 below keeps such data out. The rest of the list, and US law, are still marked "needs evidence". **A copy of a product's own application** counts as one of Durion's own non-personal artifacts only when all of these hold (P-21, bss4-075, fourth open register, 11 December 2026): it is code, configuration and schema only, with no database copy, backup or log from a running environment; every secret, key and production address is removed; it holds no customer or personal data (seed and test data are synthetic or the team's own test accounts); and the owning Product Team agreed.
12. **Reading a member's TMLU by a Management Team member** (R-17; safeguards confirmed by The Board, K-09, 10 December 2026): reads are only for the team's work, every read is logged, no AI agent reads, and no copies are made.

**Privacy requirement text The Board set** (fourth open register, 11 December 2026):[^11]

13. **No payment card data** (P-19, bss4-073): Durion holds no payment card data. Card numbers, security codes and other card authentication data stay with the third-party billing provider. They never pass on the row from billing and revenue to Business analytics, and never enter a Durion store, report, log or AI-agent context. What may pass on that row is a provider's reference token, the last four digits and the card type, and only where a report needs it. The same rule is part of the security policy ([Security policies are published once](security-policies-published-once-for-every-team.md)).
14. **Personal data is masked before hand-over** (C-05, C3, C42, tech4-090): personal data is masked before any product material goes to a Technical Team sandbox or is used for reverse engineering. This is in addition to the Technical Team's rule P-69 (ontology tooling reads a product's artifacts only inside the Product Team's environment), which stands and is not restated here (tech4-064). No masking method is named (The Board's answer: no law names one); the method stays a policy item for Data Management & Security (open question 7). *Fifth open register: the method and who masks are now set in point 15.*

**Privacy requirement text The Board set** (fifth open register, 11 December 2026):[^12]

15. **How personal data is masked, and who masks it** (P-14 A, R-06 A, bss5-041, pt5-059, X16): personal data is removed by default. Personal fields are emptied or replaced with synthetic values of the same shape, free text is cleared, and nothing that could reverse the masking (a key, a lookup table, an original value) leaves the Product Team's environment. The Product Team capability that hands the material over masks it inside the Product Team's environment, as a step of its one hand-over operation (`pt:capability/sandbox-environment-provisioning`, `hand-over-product-material`); the Product Team role that hands it over does the masking (named by `pt-product-development`). No Technical or Business Support capability masks. The hand-over states "personal data masked: yes", the method and its version, the date, the confirming role and the masking record id, with no personal data, and nothing unmasked is handed over. The Privacy officer (`bss:role/privacy-officer`) is accountable for the method, approves it and each version, and checks a masked copy when asked; the Data steward (`bss:role/data-steward`) contributes through data classification, which says which fields are personal. Both refusal codes stay with the Technical Team, one per receiving route (`tech.declined.data-not-allowed-in-sandbox`, `tech.not-ready.product-artifacts-not-masked`).
16. **Public data about an identifiable person stays out of a tools-development sandbox** (P-21 A, tech5-067): public data that relates to an identifiable person counts as personal data there and does not enter; only public data that relates to no person may enter. This narrows "public data" in open question 6. Canadian federal law: it is, outside a few listed kinds, and even those stay personal information (`tech:rag/research-note-public-data-about-people-california-and-canada`, finding 2). Needs evidence: US federal and state law. For California only a search summary is held, which says some publicly available information is excluded from "personal information" (same note, finding 1).
17. **A vendor may be one individual** (C-02 A, bss5-061): a sole trader is recorded by trading name only (bss4-054), and the privacy requirements apply to that vendor record.

**Privacy rules The Board set on 14 December 2026**, each in an entry of its own: what may go to a hosted AI provider, personal data only masked ([Data sent to a hosted AI provider](data-sent-to-a-hosted-ai-provider.md)), and what an AI agent log may hold and how long it is kept ([AI agent log retention](ai-agent-log-retention.md)).

This entry states no privacy requirement and no law beyond points 9 to 17 and those two entries, which are Durion's own rules, not statements of US, Canadian or any other law. Which privacy laws bind Durion, in which US states and whether in Canada, is not recorded in the repository; nothing here is a statement of US, Canadian or any other law.

## Classification

`application-policy`: a choice about how Durion organizes its privacy requirements, recorded in a domain map, the context maps and the operating model (a working draft, which is evidence and not policy). A later decision could change it. It is not itself a legal requirement.

## Related rules

- [Obligations are published once, for every domain](../../../management/knowledge-catalog/policies/obligations-published-once-for-every-domain.md) (Management Team): the obligations that bind the corporation sit in Compliance. How its "published once" and this one fit together is an open question below.
- [Access follows access policy](access-follows-access-policy.md) (Business Support Team): the same pattern for access.
- [Data sent to a hosted AI provider](data-sent-to-a-hosted-ai-provider.md) (Business Support Team).
- [AI agent log retention](ai-agent-log-retention.md) (Business Support Team).
- [Access to a published ontology at run time](runtime-access-to-a-published-ontology.md) (Business Support Team).

## Open questions

1. **Settled (Business Support domain map, Decisions from review, "How are data classified, and do security policies other than runtime access have an exception route?", 15 December 2026, point 2).** Every privacy policy has the same one exception route in Security policy & risk ([One exception route](one-exception-route-for-security-and-privacy-policies.md)).
2. Settled in part (Business Support steward survey, Legal 14; point 6): the obligations register is the single source and Privacy & data protection reads it. Still not reconciled: whether the published privacy requirements are a translation of Compliance's obligations, given that "other domains do not translate them", or a separate publication built on them.
3. Where the requirements are published (the service catalog, the knowledge catalog or a record of their own) and how a change is versioned and made known are not recorded.
4. Point 3 rests on a domain-coupling row that names "security and data policies"; that it covers privacy requirements is read from the row beside it ("Security and privacy policies are non-negotiable") and from the operating model's "Security, privacy and data policies".
5. **Settled for card data (The Board, P-19, 11 December 2026; point 13).** Billing and revenue data to Business analytics (third open register, pt3-048): the row carries customer personal data "only as Business Support's privacy policy allows". Point 13 now says what card data may pass. What other customer personal data may pass on that row is still not written; the row's contract and event (pt4-028) are not written yet either.
6. **Settled (The Board, K-21, 10 December 2026): both lists are allowed.** P-78 and conflict A6 differed in wording. A6 (agreed by this domain and both Technical agents) allows synthetic data, public data and Durion's own non-personal artifacts; P-78's recommended text says synthetic data and the team's own test accounts. Both exclude customer and personal data, so the privacy side is the same. The sandbox may hold synthetic data, the team's own test accounts, public data and Durion's own non-personal artifacts. P-21 (11 December 2026) adds when a copy of a product's application counts (point 11).
7. **Settled (The Board, P-14 A and R-06 A, fifth open register, 11 December 2026; point 15).** The method and who masks are set; how a masked copy is checked on request is the Privacy officer's (R-06). Still open: the evidence row below, and the states (E-03, parked again). The earlier text: **Masking method** (C-05, 11 December 2026): point 14 names no method. How personal data is masked, and how a masked copy is checked before it leaves the Product Team's environment, are policy content for this domain; nothing is proposed here. Whether any US federal or state law, or Canadian law, sets a standard for de-identified data is an open evidence row (bss4-087), and the states involved are not listed (E-02, parked).
8. **Evidence.** Points 13 to 17 rest on The Board's answers, not on cited law. PCI DSS, the payment card industry standard (an industry standard, not a law; https://www.pcisecuritystandards.org/standards/pci-dss/), was the background this domain gave when it proposed point 13 (fourth open register, round 1); what it still asks of a merchant that leaves card data with its provider is not checked.
9. **Aggregated feedback** (P-26 A, pt5-071, 11 December 2026): feedback evidence counts as aggregated only when each figure draws on at least a minimum number of customers and of people. Both minimums are for The Board to set, on advice from this domain; no figure is given here. Needs evidence (as P-26 says).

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
[^11]: `ontologies/management/domain-models/reviews/open-register-4/BOARD-ANSWERS.md` (P-19, P-21, C-05) and `FINAL-SET.md` (mgmt4-047, bss4-057, tech4-064), 11 December 2026.
[^12]: `ontologies/management/domain-models/reviews/open-register-5/BOARD-ANSWERS.md` (P-14, P-21, R-06, C-02) and `FINAL-SET.md` (bss5-041, pt5-059, X16), 11 December 2026. The Board accepted the recommended option on each.
