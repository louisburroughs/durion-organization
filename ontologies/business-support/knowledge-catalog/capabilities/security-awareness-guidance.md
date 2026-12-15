---
id: bss:catalog/capability/security-awareness-guidance
status: accepted
steward: bss:role/security-risk-architect
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [bss:capability/security-awareness-guidance]
sources:
  - ontologies/business-support/domain-models/domain-map.md (Data Management & Security, Security policy & risk)
  - ontologies/business-support/domain-models/context-map.md (section 2, Data Management & Security to other domains and to Product Teams; section 4, Security policy & risk, security policies)
  - ontologies/management/domain-models/domain-map.md (Shared Operations, Workplace technology & support)
  - ontologies/management/domain-models/journey-map.md (Equipping a new joiner, stage 6)
  - ontologies/business-support/knowledge-graph/graph.yaml
  - mgmt:catalog/policy/workplace-technology-within-security-and-access-policies
  - bss:catalog/policy/access-follows-access-policy
---

# Security awareness guidance

Explains the security policies to teams through guidance and awareness material so they can meet them.

This entry is written for one journey only: equipping a new joiner (`mgmt:journey/workplace-joiner-equipping`, stage 6, "First-day support"). There the person who needs the explanation is a newly hired person on the first day with a company device, accounts and company software. The other journey that uses the capability is not covered here.

## Where it sits

Security policy & risk subdomain, Data Management & Security domain, Business Support Team: "Security policies, standards and security risk assessment" (Business Support domain map). (A subdomain says where the responsibility lives; it does not act.)

The context map states the kind of interface: "Security and data policies are published once and used by every domain" and, towards Product Teams, "Security and privacy policies are non-negotiable. Business Support explains them and helps teams meet them" (Business Support context map, section 2). The explaining is this capability; writing and approving the policies is Security policy and standards (`bss:capability/security-policy-and-standards`).

The joiner's device, accounts and first-day support sit in the Management Team's Workplace technology & support, which is run within Business Support's security and access policies ([policy](../../../management/knowledge-catalog/policies/workplace-technology-within-security-and-access-policies.md)).

## Roles

- Accountable: Security risk architect (`bss:role/security-risk-architect`).
- Contributing: Security incident responder (`bss:role/security-incident-responder`), for "lessons from incidents for awareness material".
- The journey's stage 6 names only the Workplace support agent (`mgmt:role/workplace-support-agent`, Management Team), who is accountable for Workplace user support at the same stage. No Business Support role is named at the stage (Open question 2).

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate. Mode: AI-autonomous, with AI-led and human-approved as a secondary mode. Provider: in-house. Reason given in the graph: AI can explain approved policy and answer team questions unattended; a role approves new awareness material and reviews outcomes.

## Starts when

For this journey: a new joiner is in first-day support and needs the security policies explained, or asks a question about one (journey map, stage 6). Whether the guidance is offered to every joiner as a matter of course or only when a question is asked is not recorded (Open question 1).

## Ends when

The joiner has an explanation of the published security policies that bear on the question or on the joiner's work, drawn from approved policy and approved awareness material, so that the joiner can meet them. What a joiner has to be told, and whether the guidance has an end that anyone records, are not defined (Open questions 1 and 4).

## Exceptions

Settled by a domain map, a context map or the graph:

- Guidance explains approved policy only. It sets, changes and waives no security policy; the policies are non-negotiable and are written in Security policy and standards (context map, section 2; graph).
- New awareness material is used only once the Security risk architect has approved it (graph mode reason, candidate).
- Guidance grants no access. Access is granted under the access policy in Identity & access management ([Access follows access policy](../policies/access-follows-access-policy.md)).
- Guidance is help to meet a published constraint, not an approval: nothing in the sources makes it a condition of the joiner's device, accounts or access (context-map design rules; Business Support "enables rather than gates").

Not settled; each is an open question:

- What the security policies say beyond the accepted policies in the catalog (runtime access, data sent to a hosted AI provider, AI agent logs, data classes, the exception route).
- What a new joiner must be told on the first day.
- Whether any record is kept that a named person received guidance.
- A question that no published policy covers.

## Rules it depends on

- [Workplace technology stays within Business Support's security and access policies](../../../management/knowledge-catalog/policies/workplace-technology-within-security-and-access-policies.md) (Management Team, draft).
- [Access follows access policy](../policies/access-follows-access-policy.md) (Business Support Team, draft).
- Context-map coupling "Data Management & Security → Product Teams: Conformist" and "→ other domains: Open host service, published language" (Business Support context map, section 2), stated as points 4 and 5 of [Security policies are published once, for every team](../policies/security-policies-published-once-for-every-team.md).

## Used by

- `mgmt:journey/workplace-joiner-equipping`, stage 6, "First-day support", beside Workplace user support (`mgmt:capability/workplace-user-support`, Management Team).
- Also, per the graph and not covered by this entry: `bss:journey/security-policy-lifecycle`, stage 5.

## Specification

[`../specifications/security-awareness-guidance.feature`](../specifications/security-awareness-guidance.feature)

## Contract

[`../contracts/security-awareness-guidance.md`](../contracts/security-awareness-guidance.md) (draft)

## Open questions

1. **What stage 6 uses this capability for.** A set explanation given to every joiner on the first day, or answers to the questions a joiner happens to ask. The first needs a defined content; the second needs none. Not recorded.
2. **Who gives the guidance at the stage.** The stage names only the Workplace support agent (Management Team). Whether that role passes Business Support's guidance on, or the joiner receives it from Security policy & risk directly, is not recorded. A role question; parked in the Management domain map's open questions.
3. **No context-map row carries security policies or guidance to the Management Team.** The Business Support context map sends "security policies" to Product Teams and the Technical Team, and to the Management Team only "security risk". A joiner of the Management Team or of Business Support, and Workplace technology & support itself, are reached by no row. The Management catalog records the same gap. Needs agreement from `mgmt-shared-operations`.
4. **Whether anything is recorded about a person.** A record that a named person received or completed guidance would be personal data; no source says one is kept, where, or for how long.
5. **What the security policies say beyond the accepted policies in the catalog** (runtime access, data sent to a hosted AI provider, AI agent logs, data classes, the exception route) is not in the repository, so no other guidance content can be stated.
6. **A question no published policy covers**: the sources say only that approved policy is explained. Where the question goes next (Security policy and standards is the likely place) is not recorded.
7. **Whether any law or customer commitment requires security awareness training** for staff (US federal and the states involved; Canada) is not in the RAG. No requirement is stated here.
8. **What the Security risk architect's review of outcomes covers and how often** (graph mode reason) is not recorded.
