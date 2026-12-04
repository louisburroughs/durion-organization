---
id: mgmt:catalog/policy/workplace-technology-within-security-and-access-policies
status: draft
steward: TBD
version: 0.1.0
supersedes:
graph_nodes: [mgmt:subdomain/workplace-technology-support, mgmt:capability/device-provisioning-and-lifecycle, mgmt:capability/joiner-and-leaver-setup]
rule_kind: application-policy
sources:
  - ontologies/management/domain-models/domain-map.md
  - ontologies/management/domain-models/context-map.md
  - ontologies/business-support/domain-models/domain-map.md
---

# Workplace technology stays within Business Support's security and access policies

Draft. Not agreed until the steward approves it.

The corporation's workplace technology is run within Business Support's security and access policies, and what it needs is bought through Procurement.

1. **Within the policies.** Devices, company software and services, and support for the people who use them, sit in Workplace technology & support and are run within Business Support's security and access policies.[^1]
2. **Whose policies they are.** The security policies sit in Business Support's Security policy & risk subdomain; granting, reviewing and revoking access across Durion sits in its Identity & access management subdomain, and access follows policy.[^2] This entry adds nothing to those policies and does not restate them.
3. **Bought through Procurement.** Workplace devices and company software are bought through Procurement.[^3]

## Classification

`application-policy`: a choice recorded in the domain map and its "Decisions from review" table, which a later decision could change.

## Open questions

- The content of Business Support's security and access policies for workplace devices and staff accounts is not in the repository; no catalog entry of either team states it.
- No context-map row carries the security and access policies from Business Support to the Management Team: the Business Support context map sends "security policies" to Product Teams and the Technical Team, and to the Management Team only "security risk".
- Where granting a new employee's access to company systems sits: the Business Support domain map places "granting, reviewing and revoking access across Durion" in Identity & access management, while the Management context map says "staff access to any company system sits in Workplace technology & support". Reported as a cross-team conflict; not resolved here.
- Whether point 3 belongs in this entry or in a Procurement policy of its own.

[^1]: `ontologies/management/domain-models/domain-map.md`, Shared Operations, Workplace technology & support row; Decisions from review, "Who runs workplace technology and buys for the corporation?".
[^2]: `ontologies/business-support/domain-models/domain-map.md`, Security policy & risk and Identity & access management rows; `ontologies/business-support/domain-models/context-map.md`, row Security policy & risk to Identity & access management ("access policies"; "Access follows policy").
[^3]: `ontologies/management/domain-models/context-map.md`, section 1, row Procurement to Workplace technology & support ("Devices and software"; "Workplace technology is bought through Procurement"); domain map, Procurement row.
