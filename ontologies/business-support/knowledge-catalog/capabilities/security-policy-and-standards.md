---
id: bss:catalog/capability/security-policy-and-standards
status: draft
steward: TBD
version: 0.1.0
graph_nodes: [bss:capability/security-policy-and-standards]
sources: [ontologies/business-support/domain-models/domain-map.md, ontologies/business-support/domain-models/context-map.md, ontologies/business-support/domain-models/journey-map.md, ontologies/management/domain-models/journey-map.md, ontologies/management/domain-models/domain-map.md, ontologies/product-team/domain-models/context-map.md, ontologies/technical/domain-models/context-map.md, ontologies/business-support/knowledge-graph/graph.yaml, ontologies/management/rag/sources/Durion_Organizational_Operating_Model_Rev8.md, bss:catalog/policy/security-policies-published-once-for-every-team, bss:catalog/policy/access-follows-access-policy, bss:catalog/policy/retention-schedule-and-legal-holds-reach-everything, mgmt:catalog/policy/workplace-technology-within-security-and-access-policies, bss:catalog/capability/security-awareness-guidance]
---

# Security policy and standards

Writes, publishes and maintains the security policies and standards every team must meet, with help to meet them.

This entry is written for the journey *Device from purchase to disposal* (`mgmt:journey/device-lifecycle-and-disposal`, stage 5, "Data removal"). What the capability does in the other journeys that use it is covered only as far as the graph's description and the journey maps reach.

## Where it sits

Security policy & risk, in the Data Management & Security domain of the Business Support Team: "Security policies, standards and security risk assessment" (Business Support domain map). (A subdomain says where the responsibility lives; it does not act.)

Published security policies leave the subdomain by these recorded links:

- Inside the domain (one shared model): to Security operations & incident response, "security policies", "Operations enforce the policies"; to Identity & access management, "access policies", "Access follows policy"; and to Vendor management advice, "vendor security requirements" (Business Support context map, section 1).
- To Product Teams: "Security policy & risk | security policies | Out to the team"; the Product Team map shows it arriving in Product engineering, "Into the Product Team".
- To the Technical Team: the same row; the Technical Team map shows it arriving in Technical standards, "Into the Technical Team".

No row carries the security policies to the Management Team: the Business Support map sends it only "security risk". Yet the Management domain map places workplace technology, including disposing of old equipment, "within Business Support's security and access policies", and the graph relates this capability to Workplace technology & support: "work within the security policies, including removal of company data from equipment disposed of there" (open question 1).

## Roles

Candidates from the graph; none is agreed.

- Accountable: Security risk architect (`bss:role/security-risk-architect`).
- Contributing: Access administrator (`bss:role/access-administrator`), "operational input to the access-control policy".
- Beside it at stage 5 of the device journey: the Workplace technology administrator (`mgmt:role/workplace-technology-administrator`, Management Team), who removes company data under Equipment disposal, and the Records manager (`bss:role/records-manager`), for legal holds.

## How it is done

Candidate, from the graph: **AI-led and human-approved**, **in-house**. "AI can draft and maintain policies against recognised standards; a role approves what every team must accept." Which role signs off a policy before publication is a recorded gap (`bss:journey/security-policy-lifecycle`, stage 3); the graph's owner, the Security risk architect, is used here as the candidate.

## Starts when

- "A risk assessment, incident lesson, new obligation or team request shows a security policy is needed or out of date" (`bss:journey/security-policy-lifecycle`, trigger).
- In the device journey, stage 5: a device is to be disposed of after a refresh decision (stage 4), and company data must be removed from it. The capability supplies the published policy the removal follows; it is not started for each device.

## Ends when

- A current security policy is published, built into technical standards where relevant, and teams have help to meet it (`bss:journey/security-policy-lifecycle`, outcome), or a policy is revised or retired (same journey, stage 7).
- In the device journey: the policy that governs removing company data from a device is available to Workplace technology & support. Whether such a policy exists is not recorded (open question 2).

## Exceptions

Settled by a recorded source:

- **No policy is published until a role has approved it** (graph, mode reason; candidate).
- **A published security policy applies to every team, is published once and is accepted as it is, with an explanation and help to meet it** ([policy](../policies/security-policies-published-once-for-every-team.md)).
- **The capability removes no data, disposes of nothing and grants no access.** Removing company data from equipment and disposing of it sit in Workplace technology & support (Management domain map, Decisions from review, "Who plans the company's internal (non-product) systems and disposes of old equipment?"); granting access sits in Identity & access management ([policy](../policies/access-follows-access-policy.md)).
- **A security policy does not override a legal hold.** The retention schedule and legal holds reach everything Durion holds, devices included, and whoever holds the record carries them out ([policy](../policies/retention-schedule-and-legal-holds-reach-everything.md)); the device journey uses Legal hold handling beside this capability at stage 5.
- **Explaining a policy is Security awareness guidance**, not this capability ([entry](security-awareness-guidance.md)).

Not settled; each is an open question:

- Who signs off a policy before publication (gap, `bss:journey/security-policy-lifecycle`, stage 3).
- How affected teams are consulted before publication (gap, same journey, stage 2).
- Whether an interim exception to a policy can be granted, and by whom (gap, `bss:journey/policy-non-conformance`, stage 3).

## Rules it depends on

- [Security policies are published once, for every team, with help to meet them](../policies/security-policies-published-once-for-every-team.md) (Business Support Team, draft; written with this entry).
- [Access follows access policy](../policies/access-follows-access-policy.md) (Business Support Team, draft): access policies are written here and applied in Identity & access management.
- [The retention schedule and legal holds reach everything Durion holds](../policies/retention-schedule-and-legal-holds-reach-everything.md) (Business Support Team, draft): data removal before disposal must respect holds and the schedule.
- [Workplace technology stays within Business Support's security and access policies](../../../management/knowledge-catalog/policies/workplace-technology-within-security-and-access-policies.md) (Management Team, draft): the Management Team's side.
- No rule in any catalog says what a security policy must contain, or how company data is removed from a device. None was written: no domain map, decision or operating-model text states one.

## Used by

- `mgmt:journey/device-lifecycle-and-disposal`, stage 5, "Data removal"
- `bss:journey/security-policy-lifecycle`, stages 2, 3 and 7
- `bss:journey/legal-obligation-tracking`, stage 4
- Other journeys that use it are listed in the journey maps; only these were read for this entry.

## Specification

[`../specifications/security-policy-and-standards.feature`](../specifications/security-policy-and-standards.feature)

## Contract

[`../contracts/security-policy-and-standards.md`](../contracts/security-policy-and-standards.md) (draft). Cross-domain contracts for the two context-map rows that carry security policies out of the subdomain: [`../contracts/security-policy-risk-to-product-engineering-security-policies.md`](../contracts/security-policy-risk-to-product-engineering-security-policies.md) and [`../contracts/security-policy-risk-to-technical-standards-security-policies.md`](../contracts/security-policy-risk-to-technical-standards-security-policies.md) (draft).

## Evidence

Nothing in the Business Support or Management RAG covers the content of security policies or how company data is removed from equipment before disposal, in any jurisdiction. This entry states no law or standard.

## Open questions

1. **No context-map row carries the security policies to the Management Team** (Workplace technology & support), although its domain map places workplace technology within them and the graph relates this capability to it for data removal. The same point is open in `mgmt:catalog/policy/workplace-technology-within-security-and-access-policies`.
2. **Whether a policy on removing company data from equipment before disposal exists or is planned.** No policy content is in the repository; until one is published, data removal at stage 5 has nothing to follow.
3. **Who signs off a security policy before publication** (gap, `bss:journey/security-policy-lifecycle`, stage 3).
4. **How affected teams are consulted** before a policy is published (gap, same journey, stage 2), and whether the Management Team is consulted on a policy that binds its workplace technology.
5. **Security standards and Management-approved standards.** "Only approved standards bind teams" (Management domain map, Standards). Whether a security standard written here binds as a security policy or only once incorporated into a technical standard the Management Team approves is not reconciled (`bss:journey/security-policy-lifecycle`, stage 4).
6. **Interim exceptions**: whether any exist, and who grants them (gap, `bss:journey/policy-non-conformance`, stage 3).
7. **Where policies are published** (the service catalog, the knowledge catalog or a record of their own) and how a revision is made known.
8. **Which laws and standards a data-removal policy must meet.** E-waste rules vary by US state and which states apply is open (device journey, stage 6 gap); rules on disposing of records that hold personal information are not in the RAG for the US or Canada.
