---
id: bss:catalog/policy/access-follows-access-policy
status: accepted
steward: bss:role/access-administrator
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5a (policies and invariants)"
supersedes:
graph_nodes: [bss:subdomain/identity-access-management, bss:subdomain/security-policy-risk, bss:capability/access-provisioning]
rule_kind: application-policy
sources: [ontologies/business-support/domain-models/domain-map.md, ontologies/business-support/domain-models/context-map.md, ontologies/management/domain-models/domain-map.md, ontologies/business-support/domain-models/reviews/runtime-policies/OUTCOME.md]
---

# Access follows access policy

Access to Durion systems and data is granted in line with the access policies set in Security policy & risk. Identity & access management grants, reviews and revokes access across Durion; it applies the access policy and does not set it.

Two things follow from the recorded sources:

1. **Policy first.** A grant of access rests on an access policy. The policy is set in Security policy & risk and handed to Identity & access management inside the Data Management & Security domain (one shared model).
2. **The same policy binds workplace technology.** The Management Team's Workplace technology & support works "within Business Support's security and access policies". For a new employee, Identity & access management grants, reviews and revokes access; Workplace technology & support creates the accounts, and joiner setup triggers access provisioning (Business Support domain map, Decisions from review, "Where does granting a new employee's access to company systems sit", 4 December 2026: split).

This entry states where access policy comes from and that grants follow it. The first part of the access policy is now written: [Access to a published ontology at run time](runtime-access-to-a-published-ontology.md) (The Board, 14 December 2026), covering runtime reads, checks at each boundary, AI agents, unattended operations and exceptions. The rest of the access policy is not yet written (see Open questions).

## Where the rule is recorded

- Context map, subdomain links: Security policy & risk to Identity & access management, what flows "access policies", why "Access follows policy" (`ontologies/business-support/domain-models/context-map.md`, section 1).
- Domain map, Data Management & Security: Identity & access management, "Granting, reviewing and revoking access across Durion"; Security policy & risk, "Security policies, standards and security risk assessment" (`ontologies/business-support/domain-models/domain-map.md`).
- Context map, domain coupling: Data Management & Security to other domains, "Security and data policies are published once and used by every domain"; to Product Teams, "Security and privacy policies are non-negotiable. Business Support explains them and helps teams meet them." (same file, section 2).
- Management domain map, Workplace technology & support: "... within Business Support's security and access policies" (`ontologies/management/domain-models/domain-map.md`, Shared Operations).
- Graph (candidate): `bss:capability/access-provisioning`, "Grants access to Durion systems and data on request, in line with access policy."

## Why it is a policy, not an invariant

It is a choice about how Durion divides setting access rules from granting access, recorded in domain and context maps that are `status: draft`. A decision could change it. It is classified `application-policy`.

## Related rules

- [Emergency access is not held in Identity & access management](emergency-access-not-held-in-identity-access-management.md) (Business Support Team).
- [Access to a published ontology at run time](runtime-access-to-a-published-ontology.md) (Business Support Team): the access policy for runtimes and AI agents, with exceptions granted by Security policy & risk.

## Open questions

1. **Settled in part (The Board, 14 December 2026).** Access at run time is written in [Access to a published ontology at run time](runtime-access-to-a-published-ontology.md). The rest of the access policy (which access a role or a responsibility carries, what counts as privileged access, who may ask for access) is still not written.
