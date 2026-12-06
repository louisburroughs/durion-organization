---
id: bss:catalog/policy/security-incidents-coordinated-below-declared-emergency
status: draft
steward: TBD
version: 0.1.0
supersedes:
graph_nodes: [bss:subdomain/security-operations-incident-response, bss:capability/security-incident-response, bss:capability/security-incident-escalation, mgmt:subdomain/enterprise-risk]
rule_kind: application-policy
sources: [ontologies/business-support/domain-models/domain-map.md, ontologies/management/domain-models/domain-map.md, ontologies/business-support/domain-models/context-map.md, ontologies/business-support/knowledge-graph/graph.yaml]
---

# Security incidents are coordinated in Business Support below the level of a declared emergency

Draft. Not agreed until a steward approves it. Point 2 states a Management Team responsibility from its side: needs agreement from `mgmt-risk-compliance`.

1. **Below a declared emergency.** Business Support keeps coordinating security incidents, in Security operations & incident response; Product Teams keep handling their own product incidents.[^1]
2. **A declared emergency.** An emergency that crosses teams or cannot wait for consensus is declared and coordinated by the Management Team, in Enterprise risk, which makes the binding decisions. Business Support does not lead it.[^2]
3. **The referral.** Security operations & incident response refers such an incident to the Management Team, and the Management Team's declaration and coordination come back (context-map row, two-way). In the graph the referral sits in Security incident escalation, which "keeps running the security response under that coordination".[^3]

## Why it is a policy, not an invariant

It records decisions about where responsibilities sit, which a later decision could change. It is classified `application-policy`.

## Related rules

- [Emergency access is not held in Identity & access management](emergency-access-not-held-in-identity-access-management.md) (Business Support Team, draft): break-glass access during an incident is held in the Management Team's Workplace technology & support.
- [Communications in the corporation's name sit in Brand & corporate communications](../../../management/knowledge-catalog/policies/outside-communications-in-the-corporations-name.md) (Management Team, draft), point 3: during a declared emergency, what Durion says outside is coordinated and approved there.

## Open questions

1. The criteria for "crosses teams or cannot wait for consensus" are not set (gap in `bss:journey/security-incident-response`, stage 4).
2. How an event is classified as a security incident and rated for severity is not defined (same journey, stage 2).

[^1]: `ontologies/business-support/domain-models/domain-map.md`, Decisions from review, "Does Business Support lead emergencies that cross teams?": "No. The Management Team declares and coordinates them and makes the binding decisions. Business Support keeps coordinating security incidents below that level." `ontologies/management/domain-models/domain-map.md`, Decisions from review, "Who declares and coordinates an emergency that crosses teams or cannot wait for consensus, and makes the binding decisions?": "Product Teams and Business Support keep handling their own product and security incidents below that level."
[^2]: Same decisions; Management domain map, Decisions from review, "Which Management subdomain declares and coordinates an emergency?": "Enterprise risk".
[^3]: `ontologies/business-support/domain-models/context-map.md`, section 4, Management Team: "Security operations & incident response | Emergency referrals to the Management Team; its emergency declaration and coordination back | Two-way". Graph description of `bss:capability/security-incident-escalation` (candidate).
