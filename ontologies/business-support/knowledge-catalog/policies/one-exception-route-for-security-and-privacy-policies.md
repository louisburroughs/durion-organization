---
id: bss:catalog/policy/one-exception-route-for-security-and-privacy-policies
status: accepted
steward: bss:role/security-risk-architect
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5a (policies and invariants)"
supersedes:
graph_nodes: [bss:subdomain/security-policy-risk, bss:subdomain/privacy-data-protection, bss:capability/policy-non-conformance-handling]
rule_kind: application-policy
sources:
  - ontologies/business-support/domain-models/domain-map.md (Decisions from review, "How are data classified, and do security policies other than runtime access have an exception route? (15 December 2026)")
  - ontologies/technical/domain-models/domain-map.md (Decisions from review, "What do the engineering principles leave for The Board? (15 December 2026)", point 6)
---

# Every security and privacy policy has one exception route

The Board decided on 15 December 2026, on questions from the engineering principles, that every security and privacy policy has one exception route.

## Statement

1. **Who decides.** Security policy & risk decides an exception to any security or privacy policy.
2. **One record.** It uses one exception record: reason, recorded decision, owner, and review or expiry date.
3. **Standards is told.** Where an exception touches an approved standard, Standards is told.

## Not settled by this rule

- How a team asks for an exception, and how long a decision may take: the decision does not say.
- What review or expiry period applies: the decision names the date as a field, not a length.

## Classification

`application-policy`: a choice Durion has recorded, not a legal requirement.

## Related rules

- [Access to a published ontology at run time](runtime-access-to-a-published-ontology.md) (Business Support Team), rule 9: the exception route first set for runtime access.
- [Security policies are published once, for every team, with help to meet them](security-policies-published-once-for-every-team.md) (Business Support Team), open question 1.
- [Data is classified in four classes](data-classified-in-four-classes.md) (Business Support Team).
