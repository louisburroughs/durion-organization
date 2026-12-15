---
id: bss:catalog/policy/emergency-access-not-held-in-identity-access-management
status: accepted
steward: bss:role/access-administrator
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5a (policies and invariants)"
supersedes:
graph_nodes: [bss:subdomain/identity-access-management, bss:capability/access-provisioning]
rule_kind: application-policy
sources: [ontologies/business-support/domain-models/domain-map.md, ontologies/management/domain-models/domain-map.md]
---

# Emergency access is not held in Identity & access management

Emergency (break-glass) access to critical accounts held by one person or one team is held by the Management Team, in Workplace technology & support. Identity & access management does not hold it, and so does not grant it as part of access provisioning.

## Where the rule is recorded

- Business Support domain map, Decisions from review: "Does Identity & access management hold emergency (break-glass) access?" "No. The Management Team holds it, in Workplace technology & support." (`ontologies/business-support/domain-models/domain-map.md`).
- Management domain map, Decisions from review: "Who holds emergency (break-glass) access to critical accounts held by one person or one team?" "The Management Team, in Workplace technology & support." (`ontologies/management/domain-models/domain-map.md`).
- Graph (candidate): `mgmt:capability/break-glass-access-custody` relates to Identity & access management as "the access policy the emergency access works within".

## Why it is a policy, not an invariant

It is a recorded decision about where a responsibility sits. A later decision could move it. It is classified `application-policy`.

## Related rules

- [Access follows access policy](access-follows-access-policy.md) (Business Support Team): the emergency access held in Workplace technology & support still works within the access policy (graph, candidate).

## Open questions

1. No context-map row carries anything between Identity & access management and Workplace technology & support, so how a request for emergency access that reaches Identity & access management is passed on is not recorded.
