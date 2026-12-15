---
id: mgmt:catalog/policy/obligations-published-once-for-every-domain
status: accepted
steward: mgmt:role/compliance-officer
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5a (policies and invariants)"
supersedes:
graph_nodes: [mgmt:subdomain/compliance, mgmt:capability/obligations-register-publication]
rule_kind: application-policy
sources:
  - ontologies/management/domain-models/domain-map.md
  - ontologies/management/domain-models/context-map.md
  - ontologies/business-support/domain-models/context-map.md
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/management/domain-models/reviews/survey-knock-on/conflicts/OUTCOME.md (conflict 13)
---

# Obligations are published once, for every domain

The legal and regulatory obligations that bind the corporation, and the controls that meet them, are published in one place, once, in a stable versioned form that every domain uses as it is.

1. **Where they sit.** Legal and regulatory obligations and the controls that meet them sit in Compliance and are published once for every domain.[^1]
2. **One stable form.** Obligations and required controls are published once in a stable form that every domain consumes as is. Other domains do not translate them and do not keep a version of their own.[^2]
3. **Changes are versions.** A change to what is published is a new version; changes are versioned in the knowledge catalog.[^2]
4. **Accepted as given, with help.** Legal obligations are among the few constraints a team accepts as they are. They come with an explanation and help to meet them, which is Business Support's work, not part of the publication.[^3]

5. **Mandatory changes.** Compliance declares a mandatory change that comes from a legal obligation and fixes its date; Shared services management publishes it to the teams, tracks progress and takes requests for a later date (decided 9 December 2026, conflict 13).

This entry states no obligation. Which laws bind the corporation is not recorded in the repository, and nothing here is a statement of US, Canadian or any other law.

## Classification

`application-policy`: a choice about how Durion organizes its obligations, recorded in the domain map and the context map, which a later decision could change. It is not itself a legal requirement.

## Open questions

- The form of the published language for an obligation is not yet a knowledge-catalog entry (Management context map, Next steps, item 2).
- "Versioned in the knowledge catalog" and the candidate capability's "register" are not reconciled: whether the register is the knowledge catalog, a part of it, or a record of its own is not stated.
- Whether point 2 holds for the published conditions of employment when a condition is required by law (Management domain map, open question 8, first item; parked).
- How a new version is made known to those it affects is recorded only for the links the context maps carry; no agreed message reaches Business Support's People Enablement (gap in `bss:journey/framework-or-law-change-realignment`, stage 1).

[^1]: `ontologies/management/domain-models/domain-map.md`, Risk & Compliance, Compliance row.
[^2]: `ontologies/management/domain-models/context-map.md`, section 2, "Between domains", row "Risk & Compliance → all domains" (open host service, published language).
[^3]: `ontologies/product-team/domain-models/context-map.md`, rule 3 ("The team accepts as given only Management-approved standards, Business Support's security and privacy policies, and legal and financial obligations"); `ontologies/business-support/domain-models/context-map.md`, rule 2 ("even those come with an explanation and help to meet them").
