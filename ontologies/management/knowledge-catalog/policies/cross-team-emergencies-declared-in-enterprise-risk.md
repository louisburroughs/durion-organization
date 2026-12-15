---
id: mgmt:catalog/policy/cross-team-emergencies-declared-in-enterprise-risk
status: accepted
steward: mgmt:role/continuity-and-emergency-coordinator
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5a (policies and invariants)"
supersedes:
graph_nodes: [mgmt:capability/emergency-declaration-and-coordination, mgmt:subdomain/enterprise-risk]
rule_kind: application-policy
sources:
  - ontologies/management/domain-models/domain-map.md
  - ontologies/management/domain-models/context-map.md
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/business-support/domain-models/context-map.md
  - ontologies/technical/domain-models/context-map.md
  - mgmt:rag/organizational-operating-model
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (mgmt-087)
---

# Emergencies that cross teams are declared and coordinated in Enterprise risk

It states, from the Management Team's side, the same decisions that Business Support's [security incidents are coordinated below the level of a declared emergency](../../../business-support/knowledge-catalog/policies/security-incidents-coordinated-below-declared-emergency.md) states from its side.

1. **Reserved authority.** An emergency that crosses teams or cannot wait for consensus is declared and coordinated by the Management Team as a reserved authority, which makes the binding decisions until it is closed.[^1] Where the emergency cannot wait for the Management Team's consensus, the CEO or the CTO takes them, by the emergency's domain, for its duration only; if one is unavailable the other acts; the decisions are reviewed afterwards. When an emergency touches both domains, each decides the part in their own domain and they decide the shared part together by consensus; if they cannot agree in the time allowed it goes to the board, and Governance tells the board at once. Enterprise risk still declares, coordinates and closes the emergency.[^6]
2. **In Enterprise risk.** Within the Management Team, declaring and coordinating such an emergency sits in Enterprise risk (Risk & Compliance), alongside the corporate continuity plan.[^2]
3. **Below that level, the teams.** Product Teams keep handling their own product incidents, and Business Support its security incidents, below the level of a declared emergency. A team refers an incident that crosses that level; the declaration and coordination come back to it.[^3]
4. **What is said outside sits elsewhere.** During a declared emergency, what Durion says outside is coordinated and approved in Brand & corporate communications, as [communications in the corporation's name](outside-communications-in-the-corporations-name.md) point 3 states; a Product Team still delivers to its own customers.[^4]
5. **Emergency access sits elsewhere.** Emergency (break-glass) access to critical accounts is held in Workplace technology & support, not in Enterprise risk.[^5]

## Classification

`application-policy`: recorded decisions about where a responsibility sits, which a later decision could change. Point 1 rests on the operating model's statement that the Management Team holds reserved authority (`mgmt:rag/organizational-operating-model`, section on the Management Team) and on the decision that applies it to emergencies. No law is stated: the RAG holds no source on any duty to declare, report or notify in an emergency (US federal, Delaware, the states involved, which are not listed; Canada).

## Open questions

- The criteria for "crosses teams or cannot wait for consensus" are not set (gap in `mgmt:journey/cross-team-emergency`, stage 2; gap in `bss:journey/security-incident-response`, stage 4).
- How an emergency is closed is not defined beyond the decision that Enterprise risk closes it and its decisions are reviewed afterwards (gap in `mgmt:journey/cross-team-emergency`, stage 6).
- What the binding decisions may cover, and how they sit with a team's consensus and autonomy, is not recorded.

[^1]: `ontologies/management/domain-models/domain-map.md`, Decisions from review, "Who declares and coordinates an emergency that crosses teams or cannot wait for consensus, and makes the binding decisions?" ("The **Management Team**, as a reserved authority"); Risk & Compliance, Enterprise risk row.
[^2]: Same domain map, Decisions from review, "Which Management subdomain declares and coordinates an emergency?" ("**Enterprise risk**, alongside the corporate continuity plan").
[^3]: Same decision as note 1 ("Product Teams and Business Support keep handling their own product and security incidents below that level"); `ontologies/management/domain-models/context-map.md`, section 3, rows Product Teams, Business Support Team and Technical Team with Enterprise risk ("Emergency referrals in; emergency declaration and coordination out", two-way); the matching rows in `ontologies/product-team/domain-models/context-map.md` and `ontologies/technical/domain-models/context-map.md` (Consensus decisions & escalation) and `ontologies/business-support/domain-models/context-map.md` (Security operations & incident response).
[^4]: Same domain map, Decisions from review, "Who coordinates and approves what Durion says outside during a declared emergency?"; `ontologies/management/domain-models/context-map.md`, section 1, Enterprise risk to Brand & corporate communications ("Declared emergencies").
[^5]: Same domain map, Decisions from review, "Who holds emergency (break-glass) access to critical accounts held by one person or one team?".
[^6]: Same domain map, Decisions from review, "In an emergency that cannot wait for the Management Team's consensus, who takes the binding decisions?" (Risk & Compliance 1); `ontologies/management/domain-models/reviews/open-register/FINAL-SET.md` (mgmt-087).
