---
id: pt:catalog/policy/team-handles-customer-data-loss-without-a-breach
status: accepted
steward: pt:role/site-reliability-engineer
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5a (policies and invariants)"
supersedes:
graph_nodes: [pt:capability/customer-data-loss-handling, pt:subdomain/sre, mgmt:subdomain/enterprise-risk, bss:subdomain/data-governance-stewardship, bss:subdomain/privacy-data-protection]
rule_kind: application-policy
sources:
  - ontologies/product-team/domain-models/domain-map.md
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/business-support/domain-models/domain-map.md
  - ontologies/management/domain-models/domain-map.md
  - ontologies/management/domain-models/context-map.md
---

# The team handles customer data lost or corrupted without a security breach, with Business Support, and reports its actions to Enterprise risk

Point 2 states Business Support's part and point 3 the Management Team's from the Product Team's side: needs agreement from `bss-data-management-security` and `mgmt-risk-compliance`.

## Statement

1. **The team's own.** Customer data lost or corrupted inside a product without a security breach is the Product Team's to handle.[^1]
2. **With Business Support.** Business Support helps: Data governance & stewardship leads its help, and Privacy & data protection joins when personal data is involved.[^2]
3. **The actions are reported to Enterprise risk.** The team reports the actions it has taken back to the Management Team, which receives the report in Enterprise risk.[^3]

## Standing of this entry

A policy, not an invariant: recorded decisions about where responsibilities sit, which a later decision could change. The domain maps cited are themselves `status: draft`. The graph places the handling in SRE as the candidate capability `pt:capability/customer-data-loss-handling`; the context maps carry the report out of SRE and the help into SRE.

## What this entry does not say

- What the report contains, when it is sent, or whether it may identify a customer (`mgmt:catalog/contract/enterprise-risk-register`, Inputs and open question 6).
- Whether affected customers must be told, and on what terms: that depends on the customer contracts and on the US states (and, if relevant, Canadian provinces) involved, which are not listed (gap, `mgmt:journey/customer-data-loss-risk-report`, stage 3). No law is stated; the RAG holds no source on it.
- What happens when a security cause is found behind the loss. Business Support's help then passes the case to Security operations & incident response (`bss:catalog/contract/data-loss-recovery-support`, guarantee 4); this entry does not restate it.
- Who approves a restore (`pt.undecided.restore-approver-in-incident`).

## Related rules

- [Security incidents are coordinated in Business Support below the level of a declared emergency](../../../business-support/knowledge-catalog/policies/security-incidents-coordinated-below-declared-emergency.md) (`bss`, draft): applies instead once a security breach is involved.
- [The retention schedule and legal holds reach everything Durion holds](../../../business-support/knowledge-catalog/policies/retention-schedule-and-legal-holds-reach-everything.md) (`bss`, draft): reaches customer data inside a product and its backups.

## Governs

- [`../capabilities/customer-data-loss-handling.md`](../capabilities/customer-data-loss-handling.md)

[^1]: Product Team domain map, Decisions from review, "Who owns customer data that is lost or corrupted inside a product without a security breach?": "The **Product Team, with Business Support**, reporting the actions taken back to the Management Team." The Business Support and Management domain maps record the same decision.
[^2]: Product Team domain map, Decisions from review, "Which Business Support subdomain helps a Product Team when customer data is lost or corrupted without a security breach?": "**Data governance & stewardship** leads. **Privacy & data protection** joins when personal data is involved." Business Support domain map, same row. Product Team context map, section 4, Business Support Team: "SRE | Help when customer data is lost or corrupted without a security breach | Into the Product Team" and "SRE | Help with a non-breach data loss when personal data is involved | Into the Product Team".
[^3]: Same decision as note 1; Product Team and Management domain maps, Decisions from review, "Which Management subdomain receives the report after customer data is lost or corrupted without a security breach?": "**Enterprise risk.**" Product Team context map, section 4, Management Team: "SRE | Report of actions taken after customer data is lost or corrupted without a security breach | Out to the Management Team"; Management context map, section 3: "Product Teams | Enterprise risk | Report of actions taken after customer data is lost or corrupted without a security breach | Into the Management Team".
