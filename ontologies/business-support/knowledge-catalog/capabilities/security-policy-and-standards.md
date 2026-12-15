---
id: bss:catalog/capability/security-policy-and-standards
status: accepted
steward: bss:role/security-risk-architect
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [bss:capability/security-policy-and-standards]
sources: [ontologies/business-support/domain-models/domain-map.md, ontologies/business-support/domain-models/context-map.md, ontologies/business-support/domain-models/journey-map.md, ontologies/management/domain-models/journey-map.md, ontologies/management/domain-models/domain-map.md, ontologies/product-team/domain-models/context-map.md, ontologies/technical/domain-models/context-map.md, ontologies/business-support/knowledge-graph/graph.yaml, ontologies/management/rag/sources/Durion_Organizational_Operating_Model_Rev8.md, bss:catalog/policy/security-policies-published-once-for-every-team, bss:catalog/policy/access-follows-access-policy, bss:catalog/policy/retention-schedule-and-legal-holds-reach-everything, mgmt:catalog/policy/workplace-technology-within-security-and-access-policies, bss:catalog/capability/security-awareness-guidance, "ontologies/business-support/domain-models/decisions-steward-survey.md (Data Management & Security 10)", "ontologies/business-support/domain-models/decisions-steward-survey.md (Data Management & Security 11)", "ontologies/product-team/domain-models/decisions-steward-survey.md (Product Development 15)", "ontologies/product-team/domain-models/decisions-steward-survey.md (Product Ontology 9)", "ontologies/management/domain-models/reviews/survey-knock-on/conflicts/OUTCOME.md (conflict 24)", "ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (pt-014)", "ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (tech-042)", "ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (tech-076)"]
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

- Accountable: Security risk architect (`bss:role/security-risk-architect`).
- Contributing: Access administrator (`bss:role/access-administrator`), "operational input to the access-control policy".
- Beside it at stage 5 of the device journey: the Workplace technology administrator (`mgmt:role/workplace-technology-administrator`, Management Team), who removes company data under Equipment disposal, and the Records manager (`bss:role/records-manager`), for legal holds.

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate, from the graph: **AI-led and human-approved**, **in-house**. "AI can draft and maintain policies against recognised standards; a role approves what every team must accept." It was decided on 7 December 2026 (Business Support decisions from the steward survey, Data Management & Security 10) that the Security risk architect role signs a policy off.

## Starts when

- "A risk assessment, incident lesson, new obligation or team request shows a security policy is needed or out of date" (`bss:journey/security-policy-lifecycle`, trigger).
- In the device journey, stage 5: a device is to be disposed of after a refresh decision (stage 4), and company data must be removed from it. The capability supplies the published policy the removal follows; it is not started for each device.

## Ends when

- A current security policy is published, built into technical standards where relevant, and teams have help to meet it (`bss:journey/security-policy-lifecycle`, outcome), or a policy is revised or retired (same journey, stage 7).
- In the device journey: the policy that governs removing company data from a device is available to Workplace technology & support. Whether such a policy exists is not recorded (open question 2).

## Exceptions

Settled by a recorded source:

- **No policy is published until the Security risk architect has signed it off** (graph, mode reason; Data Management & Security 10).
- **A security policy binds teams on publication** (Data Management & Security 10). It does not wait for the Management Team's Standards; Standards incorporates it into a technical standard only where one is needed. Whether Standards approval is by consensus or by the CEO or the CTO stays with `mgmt-shared-operations`.
- **Exceptions sit in Security policy & risk** (Data Management & Security 11): the owning team may accept a security risk instead of meeting a policy only within the risk appetite and where the policy allows, in writing and time-limited, and the acceptance is recorded here; nobody accepts above the appetite. A team that does not follow the agreed path goes to consensus facilitation, then to the Management Team for a decision (E-0 to E-3, 10 December 2026), and the policy keeps binding meanwhile (handled in [Policy non-conformance handling](policy-non-conformance-handling.md)).
- **A sandbox or research repository holds customer or production personal data only by an exception recorded here** (Product Development 15, decided 7 December 2026): a Product Team's sandboxes receive synthetic or masked data only, and usability session material may sit in the one product research repository, held by Product design & UX, under consent, restricted access, only aggregates leaving it, and retention under the retention schedule (conflict 24); anything else needs an exception in Security policy & risk. Whether masked data is still personal data is not recorded (open question 7).
- **A provisional exposure of a capability to a product's AI agent is checked against published policies** (Product Ontology 9): the check is against Business Support's published security and privacy policies, never a draft. Who runs the check is not stated by the decision.
- **A published security policy applies to every team, is published once and is accepted as it is, with an explanation and help to meet it** ([policy](../policies/security-policies-published-once-for-every-team.md)).
- **The capability removes no data, disposes of nothing and grants no access.** Removing company data from equipment and disposing of it sit in Workplace technology & support (Management domain map, Decisions from review, "Who plans the company's internal (non-product) systems and disposes of old equipment?"); granting access sits in Identity & access management ([policy](../policies/access-follows-access-policy.md)).
- **A security policy does not override a legal hold.** The retention schedule and legal holds reach everything Durion holds, devices included, and whoever holds the record carries them out ([policy](../policies/retention-schedule-and-legal-holds-reach-everything.md)); the device journey uses Legal hold handling beside this capability at stage 5.
- **Explaining a policy is Security awareness guidance**, not this capability ([entry](security-awareness-guidance.md)).

Not settled; each is an open question:

- How affected teams are consulted before publication (gap, same journey, stage 2).
- What the risk appetite is.

## Rules it depends on

- [Security policies are published once, for every team, with help to meet them](../policies/security-policies-published-once-for-every-team.md) (Business Support Team, draft; written with this entry).
- [Access follows access policy](../policies/access-follows-access-policy.md) (Business Support Team, draft): access policies are written here and applied in Identity & access management.
- [The retention schedule and legal holds reach everything Durion holds](../policies/retention-schedule-and-legal-holds-reach-everything.md) (Business Support Team, draft): data removal before disposal must respect holds and the schedule.
- [Workplace technology stays within Business Support's security and access policies](../../../management/knowledge-catalog/policies/workplace-technology-within-security-and-access-policies.md) (Management Team, draft): the Management Team's side.
- No rule in any catalog says what a security policy must contain, or how company data is removed from a device. None was written: no domain map, decision or operating-model text states one.

## Used by

- `mgmt:journey/device-lifecycle-and-disposal`, stage 5, "Data removal"
- `bss:journey/security-policy-lifecycle`, stages 2, 3 and 7
- `tech:journey/mcp-generator-release`, stage 3 (stays, confirmed by The Board on 10 December 2026, C-30 item 3; Q-119 option B): it supplies the published security policies only, never a draft; it does not check the permission mapping, approve the generator version or sign off a release. The Security risk architect stays at the stage as a contributor who advises on the policy, not an approver. No `requires` or `precedes` edge goes to this capability from the generator's capabilities.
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
2. **Whether a policy on removing company data from equipment before disposal exists or is planned.** No policy on removing company data from equipment is in the repository; until one is published, data removal at stage 5 has nothing to follow.
3. **How affected teams are consulted** before a policy is published (gap, same journey, stage 2), and whether the Management Team is consulted on a policy that binds its workplace technology.
4. **Security standards and Management-approved standards.** Decided (Data Management & Security 10): a Business Support security policy binds on publication; Standards incorporates it into a technical standard only where one is needed, so stage 4 of `bss:journey/security-policy-lifecycle` applies only then. Whether Standards approval is by consensus or by the CEO or the CTO stays with `mgmt-shared-operations` (Management open question 6).
5. **Interim exceptions.** Decided (Data Management & Security 11): exceptions sit in Security policy & risk; the owning team accepts within the risk appetite and where the policy allows, in writing and time-limited. Every security and privacy policy has one exception route here, with one exception record (The Board, 15 December 2026). Still open: the appetite.
6. **Where policies are published** (the service catalog, the knowledge catalog or a record of their own) and how a revision is made known.
7. **Whether masked data is still personal data.** Partly closed (open register pt-014, decided 9 December 2026): masked data stays flagged as personal data unless Privacy & data protection's recorded review says it is de-identified; a flag on test or sandbox data is set false only after that review records it as synthetic or fully de-identified. What de-identification legally requires is not recorded (evidence, `bss-legal`; states not listed), so until then only synthetic data may be set false.
8. **Two reviews of Technical Team drafts** (open register tech-042 and tech-076, decided 9 December 2026). The Technical Team's backup and recovery requirements are drafted in Reliability & observability practices and reviewed here and in Records management & retention for security and retention before they go to Standards. Security policy & risk publishes the security-event format as a constraint to the Technical Team's Reliability & observability practices (content owned with Security operations & incident response), on a row to Security operations & incident response; Technical tooling forwards no security events at run time, each holder's own observability forwards them, and triage stays in Security operations & incident response.
9. **Which laws and standards a data-removal policy must meet.** E-waste rules vary by US state and which states apply is open (device journey, stage 6 gap); rules on disposing of records that hold personal information are not in the RAG for the US or Canada.
