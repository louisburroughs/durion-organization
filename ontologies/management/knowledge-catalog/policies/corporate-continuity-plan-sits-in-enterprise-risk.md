---
id: mgmt:catalog/policy/corporate-continuity-plan-sits-in-enterprise-risk
status: accepted
steward: mgmt:role/continuity-and-emergency-coordinator
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5a (policies and invariants)"
supersedes:
graph_nodes: [mgmt:capability/corporate-continuity-planning, mgmt:subdomain/enterprise-risk, mgmt:subdomain/standards]
rule_kind: application-policy
sources:
  - ontologies/management/domain-models/domain-map.md
---

# The corporate continuity plan sits in Enterprise risk

Business continuity is split in two: the corporation's own continuity plan, and each product's backup and recovery.

1. **The corporation's own plan.** The corporation's own continuity plan sits in Enterprise risk (Risk & Compliance, Management Team).[^1]
2. **Products' backup and recovery.** Product backup and recovery requirements follow the standards path: the Technical Team proposes them and Standards approves them. Each Product Team meets them in its own product. They are not set in the corporate continuity plan.[^2]
3. **Emergencies beside the plan.** Declaring and coordinating an emergency that crosses teams or cannot wait for consensus also sits in Enterprise risk, alongside the corporate continuity plan.[^3]

## Classification

`application-policy`: a choice about where a responsibility sits, recorded in the Management domain map's Decisions from review, which a later decision could change. It is not written as an external constraint: the RAG holds no source on any law or standard that requires a continuity plan (US federal and state, Canada), and none is stated.

## Open questions

- Who approves the corporate continuity plan is not recorded (gap, *Keeping the corporate continuity plan ready*, stage 3).
- What the plan must hold, and how often it is reviewed, is not recorded.
- Whether any law, insurer or customer contract requires Durion to keep a continuity plan of a given form is not in the RAG (US federal and the states involved, which are not listed; Canada).

[^1]: `ontologies/management/domain-models/domain-map.md`, Risk & Compliance, Enterprise risk row ("Also the corporation's own continuity plan"); Decisions from review, "Who owns business continuity?" ("The corporation's own continuity plan sits with **Enterprise risk**").
[^2]: `ontologies/management/domain-models/domain-map.md`, Decisions from review, "Who owns business continuity?" ("Product backup and recovery requirements follow the standards path (the Technical Team proposes, **Standards** approves) and each Product Team meets them").
[^3]: `ontologies/management/domain-models/domain-map.md`, Decisions from review, "Which Management subdomain declares and coordinates an emergency?" ("**Enterprise risk**, alongside the corporate continuity plan").
