---
id: bss:catalog/policy/access-follows-access-policy
status: draft
steward: TBD
version: 0.1.0
supersedes:
graph_nodes: [bss:subdomain/identity-access-management, bss:subdomain/security-policy-risk, bss:capability/access-provisioning]
rule_kind: application-policy
sources: [ontologies/business-support/domain-models/domain-map.md, ontologies/business-support/domain-models/context-map.md, ontologies/management/domain-models/domain-map.md]
---

# Access follows access policy

Draft. Not agreed until a steward approves it.

Access to Durion systems and data is granted in line with the access policies set in Security policy & risk. Identity & access management grants, reviews and revokes access across Durion; it applies the access policy and does not set it.

Two things follow from the recorded sources:

1. **Policy first.** A grant of access rests on an access policy. The policy is set in Security policy & risk and handed to Identity & access management inside the Data Management & Security domain (one shared model).
2. **The same policy binds workplace technology.** The Management Team's Workplace technology & support works "within Business Support's security and access policies".

This entry states where access policy comes from and that grants follow it. It does not state what the access policy says: no access policy has been written into the repository (see Open questions).

## Where the rule is recorded

- Context map, subdomain links: Security policy & risk to Identity & access management, what flows "access policies", why "Access follows policy" (`ontologies/business-support/domain-models/context-map.md`, section 1).
- Domain map, Data Management & Security: Identity & access management, "Granting, reviewing and revoking access across Durion"; Security policy & risk, "Security policies, standards and security risk assessment" (`ontologies/business-support/domain-models/domain-map.md`).
- Context map, domain coupling: Data Management & Security to other domains, "Security and data policies are published once and used by every domain"; to Product Teams, "Security and privacy policies are non-negotiable. Business Support explains them and helps teams meet them." (same file, section 2).
- Management domain map, Workplace technology & support: "... within Business Support's security and access policies" (`ontologies/management/domain-models/domain-map.md`, Shared Operations).
- Graph (candidate): `bss:capability/access-provisioning`, "Grants access to Durion systems and data on request, in line with access policy."

## Why it is a policy, not an invariant

It is a choice about how Durion divides setting access rules from granting access, recorded in domain and context maps that are `status: draft`. A decision could change it. It is classified `application-policy`.

## Related rules

- [Emergency access is not held in Identity & access management](emergency-access-not-held-in-identity-access-management.md) (Business Support Team, draft).

## Open questions

1. The access policy itself (which access a role or a responsibility carries, what counts as privileged access, who may ask for access) is not written anywhere in the repository. Until it is, a grant has nothing to follow.
2. The Management context map says "staff access to any company system sits in Workplace technology & support" (row on the billing provider's console), while the Business Support domain map puts "granting, reviewing and revoking access across Durion" in Identity & access management. The two are not reconciled; see the capability entry [Access provisioning](../capabilities/access-provisioning.md), open question 1.
