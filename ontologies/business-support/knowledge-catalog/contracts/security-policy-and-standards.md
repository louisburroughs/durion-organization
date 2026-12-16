---
id: bss:catalog/contract/security-policy-and-standards
status: accepted
steward: bss:role/security-risk-architect
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: bss:capability/security-policy-and-standards
graph_nodes: [bss:capability/security-policy-and-standards]
sources: [bss:catalog/capability/security-policy-and-standards, bss:catalog/specification/security-policy-and-standards, bss:catalog/policy/security-policies-published-once-for-every-team, bss:catalog/policy/one-exception-route-for-security-and-privacy-policies, bss:catalog/policy/access-follows-access-policy, bss:catalog/policy/retention-schedule-and-legal-holds-reach-everything, mgmt:catalog/policy/workplace-technology-within-security-and-access-policies, ontologies/business-support/domain-models/domain-map.md, ontologies/business-support/domain-models/context-map.md, ontologies/business-support/domain-models/journey-map.md, ontologies/management/domain-models/journey-map.md, "ontologies/business-support/domain-models/decisions-steward-survey.md (Data Management & Security 10)", "ontologies/business-support/domain-models/decisions-steward-survey.md (Data Management & Security 11)", "ontologies/product-team/domain-models/decisions-steward-survey.md (Product Development 15)", "ontologies/product-team/domain-models/decisions-steward-survey.md (Product Ontology 9)"]
---

# Security policy and standards: capability contract

Promises every team, including the Technical Team, approved security policies and standards, published once, with help to meet them; and promises the other subdomains of Data Management & Security the policies they enforce and apply. It sits in Security policy & risk. It writes and publishes policy; it removes no data, disposes of nothing, grants no access and handles no incident.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The need for a policy or a change | What shows a policy is needed or out of date: a risk assessment, an incident lesson, a new obligation or a team request | Security policy & risk (security risk assessment); Security operations & incident response (post-incident review; same domain). Open: no context-map row carries a new obligation from Legal, or a request from a team, to Security policy & risk (open question 1) | no | always |
| Operational input to the access-control policy | What granting and reviewing access shows about the access policy | Access administrator, Identity & access management (graph; same domain) | no | when an access policy is drafted or changed |
| *Proposed.* The affected teams' views | What the teams a draft affects say about it | Open: how teams are consulted is not described (open question 3) | no | open |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The published security policy | A security policy or standard every team must meet, with its explanation | Product engineering (each Product Team) and Technical standards (Technical Team), by the "security policies" rows; Security operations & incident response, Identity & access management (access policies) and Vendor management advice (through vendor security requirements), inside Business Support. Open: Workplace technology & support, Management Team (no row; open question 2) | no |
| Notice of a revision or retirement | That a published policy has been revised or retired, and what replaces it | The same as the published policy | no |
| *Proposed.* The record of the approval | That the Security risk architect signed the policy off before publication | Security policy & risk | no |
| The record of an exception | That an owning team accepted a security risk instead of meeting a policy, in writing and time-limited, within the risk appetite and where the policy allows (Data Management & Security 11), kept in the one exception record: reason, recorded decision, owner, and review or expiry date (`bss:catalog/policy/one-exception-route-for-security-and-privacy-policies`, point 2) | Held in Security policy & risk | no |

## Preconditions

1. A need for a policy or a change has been identified (entry, Starts when). A team's request is an input fact, never something this capability approves.
2. The draft has been signed off by the Security risk architect before it is published (scenario "A security policy is published for every team once the Security risk architect has signed it off"; Data Management & Security 10).
3. *Proposed.* To record an exception: the policy allows one, the risk is within the appetite, and the owning team's acceptance is in writing and time-limited (scenario "An exception is accepted by the owning team only within the risk appetite and recorded in Security policy & risk"; Data Management & Security 11).

## Guarantees

1. A published security policy is published once and applies to every team, including the Technical Team, as a constraint accepted as it is and with help to meet it (scenario "A security policy is published for every team once it has been approved"; `bss:catalog/policy/security-policies-published-once-for-every-team`).
2. No draft is published or presented as a policy a team must meet until it has been approved (scenario "A draft policy that is not approved binds nobody").
3. When a policy is revised or retired, teams are given the revised policy and not the earlier one, and a retired policy is no longer given as binding (scenario "A revised policy replaces the earlier one, and a retired policy no longer binds").
4. The capability removes no data, disposes of no equipment, sets aside no legal hold and grants no access; removing company data from a device is done in Workplace technology & support within the published policy (scenario "Removing company data from a device to be disposed of follows the published policy and is done where the device is held"; `bss:catalog/policy/access-follows-access-policy`; `bss:catalog/policy/retention-schedule-and-legal-holds-reach-everything`).
5. A published policy binds every team from its publication; it does not of itself become a Management-approved technical standard, and Standards incorporates it into one only where one is needed ("A published security policy binds on publication"; "Standards incorporates a security policy into a technical standard only where one is needed"; Data Management & Security 10).
6. *Proposed.* An exception is recorded only for an owning team's written, time-limited acceptance within the risk appetite and where the policy allows; none is recorded above the appetite, and the policy keeps binding a team that does not follow the agreed path ("An exception is accepted by the owning team only within the risk appetite and recorded in Security policy & risk"; Data Management & Security 11).
7. Customer or production personal data in a Product Team's sandbox or research repository, beyond masked or synthetic data (sandbox) and usability session material (research repository), is allowed only with an exception recorded in Security policy & risk (scenario "Customer or production personal data beyond masked data in a team's sandbox needs an exception in Security policy & risk"; Product Development 15).
8. A check of a provisional exposure to a product's AI agent is made against published security and privacy policies, never a draft (scenario "A check against Business Support's security policies for a provisional exposure uses published policies only"; Product Ontology 9).

## Error behaviour

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| A draft is to be published or relied on and it has not been approved | `bss.not-ready.security-policy-not-approved` | Nothing is published (guarantee 2) | Waits for the approval |
| *Proposed.* The approving role declines a draft | `bss.declined.security-policy-draft-not-accepted` | Nothing is published; the earlier policy, if any, stands | Revises the draft and proposes it again |
| *Proposed.* A draft is to be published and it must be known how affected teams are consulted | `bss.undecided.security-policy-consultation` | Open | Stops and raises the open question (entry, open question 4) |
| *Proposed.* A team asks which policy covers a matter (for example removing company data from a device) and no published policy covers it | `bss.not-found.no-security-policy-covers-question` | No rule is stated that has not been published | Takes the need to the Security risk architect as a need for a policy |
| *Proposed.* A policy is to reach a team or subdomain that no context-map row links to Security policy & risk for it (the Management Team's Workplace technology & support) | `bss.undecided.security-policy-handover-message` | Open | Stops and raises the open question (entry, open question 1) |
| *Proposed.* A team asks for an exception and the risk appetite is not set | `mgmt.undecided.risk-appetite-not-set` (Management Team; replaces `bss.undecided.security-policy-exception-route`, whose question Data Management & Security 11 settles) | The policy stands as published (guarantee 1); nothing is measured against an assumed appetite | Raises the open question with Enterprise risk; where exceptions sit and who accepts is decided (entry, open question 6) |
| An exception is to be recorded above the risk appetite, not in writing or not time-limited | `bss.declined.security-risk-acceptance-outside-appetite` (also Vulnerability tracking) | No exception is recorded; the policy stands (guarantee 6) | The team meets the policy, or makes a valid acceptance |
| A policy is asked to remove data, dispose of equipment, set aside a legal hold or grant access | `bss.declined.security-policy-sets-rules-only` | Nothing is removed, disposed of, released or granted (guarantee 4) | Takes the action to Workplace technology & support, Records management & retention or Identity & access management |

## Rules enforced

- `bss:catalog/policy/security-policies-published-once-for-every-team`: guarantee 1.
- `bss:catalog/policy/access-follows-access-policy`: guarantee 4 (access policies are written here; access is granted elsewhere).
- `bss:catalog/policy/retention-schedule-and-legal-holds-reach-everything`: guarantee 4 (a policy sets aside no hold; the holder carries the rules out).
- `mgmt:catalog/policy/workplace-technology-within-security-and-access-policies`: guarantee 4 (data removal is done in Workplace technology & support, within the policy).
- Graph mode reason ("a role approves what every team must accept"; candidate) and Data Management & Security 10 (the Security risk architect signs off; a policy binds on publication): precondition 2 and guarantees 2 and 5. A recorded decision, not a catalog rule.
- Data Management & Security 11 (exceptions in Security policy & risk; acceptance within appetite): precondition 3 and guarantee 6.
- `bss:catalog/policy/one-exception-route-for-security-and-privacy-policies`: precondition 3 and guarantee 6.

## Related capabilities

Only edges to capabilities of `mgmt:journey/device-lifecycle-and-disposal`.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| `mgmt:capability/equipment-disposal` | requires | `bss:capability/security-policy-and-standards` | Company data is removed from equipment within the published security policies (graph edge "removal of company data from equipment disposed of there"; Management domain map, Workplace technology & support). No row carries the policy there (entry, open question 1) |
| `bss:capability/security-policy-and-standards` | parallel_with | `bss:capability/legal-hold-handling` | Both at stage 5 (data removal); a hold is carried out by the holder whatever the policy says (`bss:catalog/policy/retention-schedule-and-legal-holds-reach-everything`) |

## Links

- Capability entry: [`../capabilities/security-policy-and-standards.md`](../capabilities/security-policy-and-standards.md)
- Specification: [`../specifications/security-policy-and-standards.feature`](../specifications/security-policy-and-standards.feature)
- Rules: [`../policies/security-policies-published-once-for-every-team.md`](../policies/security-policies-published-once-for-every-team.md), [`../policies/one-exception-route-for-security-and-privacy-policies.md`](../policies/one-exception-route-for-security-and-privacy-policies.md), [`../policies/access-follows-access-policy.md`](../policies/access-follows-access-policy.md), [`../policies/retention-schedule-and-legal-holds-reach-everything.md`](../policies/retention-schedule-and-legal-holds-reach-everything.md), [`../../../management/knowledge-catalog/policies/workplace-technology-within-security-and-access-policies.md`](../../../management/knowledge-catalog/policies/workplace-technology-within-security-and-access-policies.md)
- Decisions: Business Support domain map, Scope decisions, "Data management & security"; Management domain map, Decisions from review, "Who plans the company's internal (non-product) systems and disposes of old equipment?".
- Cross-domain contracts it relies on: [`security-policy-risk-to-product-engineering-security-policies.md`](security-policy-risk-to-product-engineering-security-policies.md) and [`security-policy-risk-to-technical-standards-security-policies.md`](security-policy-risk-to-technical-standards-security-policies.md), written with this contract. None towards the Management Team: no row carries security policies there.

## Open questions

1. No context-map row carries a new obligation from Legal, or a team's request, to Security policy & risk (entry, Starts when).
2. No context-map row carries the security policies to the Management Team's Workplace technology & support (entry, open question 1).
3. Settled (Data Management & Security 10): the Security risk architect signs off.
4. How affected teams are consulted before publication (entry, open question 4).
5. Settled (Data Management & Security 10): a security policy binds on publication; whether Standards approval is by consensus or by the CEO or the CTO stays with `mgmt-shared-operations`.
6. The risk appetite, and which policies allow an exception; where exceptions sit and who accepts is decided (Data Management & Security 11; entry, open question 6). `bss.undecided.security-policy-exception-route` is retired (10 December 2026, The Board's point 16); until the appetite is set, `mgmt.undecided.risk-appetite-not-set` is raised. Whether a given policy allows an exception is read from the published policy.
7. What a policy on removing company data from equipment says, and which laws it must meet: US federal and the states involved (not listed; e-waste rules vary by state), then Canada, federal and provincial. The RAG holds nothing on it (entry, open questions 2 and 8).
