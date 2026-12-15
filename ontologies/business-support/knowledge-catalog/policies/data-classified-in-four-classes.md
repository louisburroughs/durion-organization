---
id: bss:catalog/policy/data-classified-in-four-classes
status: accepted
steward: bss:role/data-steward
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5a (policies and invariants)"
supersedes:
graph_nodes: [bss:subdomain/data-governance-stewardship, bss:subdomain/privacy-data-protection, bss:capability/data-classification]
rule_kind: application-policy
sources:
  - ontologies/business-support/domain-models/domain-map.md (Decisions from review, "How are data classified, and do security policies other than runtime access have an exception route? (15 December 2026)")
  - ontologies/technical/domain-models/domain-map.md (Decisions from review, "What do the engineering principles leave for The Board? (15 December 2026)", point 4)
---

# Data is classified in four classes: Public, Internal, Confidential and Restricted

The Board decided on 15 December 2026, on questions from the engineering principles, that Business Support adopts a four-class data classification.

## Statement

1. **Four classes.** The classes are Public, Internal, Confidential and Restricted.
2. **Card data is outside the scale.** Card data is held only by the payment provider.
3. **Where it is written.** Data Management & Security writes the classes into its data classification policy.

## Not settled by this rule

- What each class means and what handling each class requires: the decision names the classes only, and no source in the repository defines them.
- Which fields or kinds of data belong in which class.

## Classification

`application-policy`: a choice Durion has recorded. It is not a legal requirement and states no law.

## Related rules

- [Security policies are published once, for every team, with help to meet them](security-policies-published-once-for-every-team.md) (Business Support Team), point 6: no payment card data.
- [One exception route for every security and privacy policy](one-exception-route-for-security-and-privacy-policies.md) (Business Support Team).
