---
id: bss:catalog/capability/access-provisioning
status: accepted
steward: bss:role/access-administrator
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [bss:capability/access-provisioning]
sources:
  - ontologies/business-support/domain-models/domain-map.md (including Decisions from review, emergency access, and where granting a new employee's access sits, 4 December 2026)
  - ontologies/business-support/domain-models/context-map.md
  - ontologies/business-support/domain-models/journey-map.md
  - ontologies/management/domain-models/domain-map.md
  - ontologies/management/domain-models/context-map.md
  - ontologies/management/domain-models/journey-map.md
  - mgmt:rag/organizational-operating-model
  - ontologies/management/domain-models/decisions-steward-survey.md (Shared Operations 13)
  - ontologies/management/domain-models/decisions-steward-survey.md (Human Resources 6)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Product Evolution 15)
  - ontologies/technical/domain-models/decisions-steward-survey.md (Talent Development other 14)
---

# Access provisioning

Grants access to Durion systems and data on request, in line with access policy.

This entry is written for one journey only: a new employee getting access (`mgmt:journey/new-hire-employment`, stage 8). The other journeys that use the capability (a move between teams, an AI agent or service identity, restricted records, a finance system change) are not covered here.

## Where it sits

Identity & access management subdomain, Data Management & Security domain, Business Support Team. (A subdomain says where the responsibility lives; it does not act.) The access policy the grants follow is set in Security policy & risk, in the same domain.

Decided on 4 December 2026 (Business Support domain map, Decisions from review, "Where does granting a new employee's access to company systems sit"): **split**. Identity & access management grants, reviews and revokes access under the access policy (this capability); the policy is set in Security policy & risk, as before. The Management Team's Workplace technology & support creates the accounts and issues the device as part of joiner setup, and joiner setup triggers access provisioning.

## Roles

- Accountable: Access administrator (`bss:role/access-administrator`).
- Contributing: Security risk architect (`bss:role/security-risk-architect`), for the access policy the grants follow.
- In this journey, stage 8 also names the Workplace technology administrator (`mgmt:role/workplace-technology-administrator`, Management Team), who is accountable for the devices and the joiner setup at the same stage.

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate. Mode: deterministic, with a secondary mode of AI-led and human-approved. Provider: in-house. Reason given in the graph: standard access follows policy rules by role; requests outside the rules or for privileged access need a role's approval.

## Starts when

Joiner setup (`mgmt:capability/joiner-and-leaver-setup`, Workplace technology & support, Management Team) triggers it for a new employee, at the stage "Provision of devices and accounts" of the journey (Decisions from review, 4 December 2026). Open: what the trigger carries and by what hand-over it arrives, and which role asks for any access beyond what the trigger starts (see Open questions 2 and 3).

## Ends when

The new employee holds the access the access policy sets, or the request has been declined with the policy behind it explained. The journey's outcome is that the person is "equipped, and handed to the team on the first day"; the journey places this stage before the handover to the team for onboarding (stage 9).

## Exceptions

Settled by a recorded decision or the graph:

- A request for emergency (break-glass) access is not granted here: it is held in Workplace technology & support, Management Team ([emergency access is not held in Identity & access management](../policies/emergency-access-not-held-in-identity-access-management.md)).
- A request outside the policy's rules, or for privileged access, needs a role's approval before anything is granted (graph, candidate).
- A request that is not approved is explained, not only refused: Business Support "explains [the policies] and helps teams meet them" (context map), and "If a path is blocked, help find a viable path forward. Do not simply say no." (domain map, Purpose).
- For a new joiner, the standard software bundle that joiner setup installs needs no per-joiner approval; only payroll, finance or billing access needs approval, and it is granted here (Management steward survey, Shared Operations 13). **Who approves** (The Board, 10 December 2026, R-16, mgmt3-093, confirmed against mgmt-081 as K-08 the same day): the owning function's role approves a change to payroll, finance or billing access, and the Access administrator checks it against the access policy. Identity & access management still checks and grants as a separate step, so the grant stays here (K-08); the Workplace technology administrator makes no approval (conflict A3).
- The joiner signal goes on signing and access follows by rule (Management steward survey, Human Resources 6).
- On a transfer between teams, both teams hold access for an overlap; Identity & access management grants the receiving team's access and revokes the sending team's under Business Support's policy (Product Team steward survey, Product Evolution 15).
- A product's customers' own user accounts are not granted here. They are created at setup in the Product Team's Customer environment and data migration (DevOps), under Business Support's security policy; Identity & access management covers only Durion people's access (pt4-060, fourth open register, 11 December 2026).
- Giving a newly placed Technical Team person access to the lab sits here: the person joins an existing tools-development sandbox, and the request is part of Sandbox provisioning (Technical steward survey, Talent Development other 14).
- A hire that does not go ahead: Joiner and leaver setup triggers Access revocation (Data Management & Security 8).

Not settled; each is an open question:

- No access policy sets what a new employee's role or responsibilities carry.
- No identity exists when joiner setup triggers access, although Identity & access management creates it at or before the new-hire account stage (Data Management & Security 2).

## Rules it depends on

- [Access follows access policy](../policies/access-follows-access-policy.md) (Business Support Team, draft).
- [Emergency access is not held in Identity & access management](../policies/emergency-access-not-held-in-identity-access-management.md) (Business Support Team, draft).
- Context-map design rule (repository `CLAUDE.md`): Business Support's security and privacy policies are among the only constraints a team must accept as they are; interfaces to Product Teams are services or published constraints with help to meet them, never routine approval gates.

## Used by

- `mgmt:journey/new-hire-employment`, stage 8, "Provision of devices and accounts", triggered by Joiner and leaver setup (`mgmt:capability/joiner-and-leaver-setup`) and beside Device provisioning and lifecycle (`mgmt:capability/device-provisioning-and-lifecycle`), both Management Team.
- Also, per the graphs and not covered by this entry: `bss:journey/person-access-lifecycle` (stages 2 and 3), `bss:journey/agent-and-service-identity-lifecycle`, `bss:journey/restricted-record-custody`, `bss:journey/records-production`, `bss:journey/business-data-asset-onboarding`, `bss:journey/applicant-record-lifecycle`, `bss:journey/new-member-onboarding`, `mgmt:journey/employee-transfer-between-teams` and `mgmt:journey/finance-system-change`.

## Specification

[`../specifications/access-provisioning.feature`](../specifications/access-provisioning.feature)

## Contract

[`../contracts/access-provisioning.md`](../contracts/access-provisioning.md) (draft)

## Open questions

1. **Answered (Decisions from review, 4 December 2026): split.** Where granting a new employee's access sits was raised as a cross-team conflict and is no longer open: Identity & access management grants, reviews and revokes access under the access policy; Workplace technology & support (Management Team) creates the accounts and issues the device as part of joiner setup; joiner setup triggers access provisioning. The decision does not list which accounts the joiner setup creates.
2. Who asks for a new employee's access. Settled in part by the decision of 4 December 2026: joiner setup triggers access provisioning, so a new employee's access does not start on a separate request. Still open: which role asks for further access. The Business Support journey "Granting, changing and removing a person's access" records the gap: "Who in a manager-less team asks for or confirms a member's access is a role question, not decided."
3. The hand-over from joiner setup. The decision of 4 December 2026 settles that joiner setup triggers access provisioning; the context-map row exists (Business Support context map, Management Team, row "Identity & access management"). No cross-domain contract is written for it yet, so what the trigger carries is not recorded. No row carries anything from Talent acquisition or Employment & separation.
4. Access is granted to an identity. Identity lifecycle management (`bss:capability/identity-lifecycle-management`) creates it, and is not a capability of this journey's stage 8.
5. The access policy has no content in the repository: what a role's standard access is, and what counts as privileged, are not written.
6. At which moment access may be granted: settled in part (Management steward survey, Human Resources 6): the joiner signal goes on signing and access follows by rule. Whether any access waits for eligibility verification is not recorded.
7. Settled (Data Management & Security 8): a hire that does not go ahead triggers Access revocation through Joiner and leaver setup; Access revocation is not a capability of this journey's stage 8.
8. Whether an AI agent may ask for or grant a person's access is not recorded. The tool design proposes that no agent grants access with no person present.
9. No outside evidence has been gathered for access control (US federal and the states involved first, then Canada); see the run notes, `evidence_needed`.
10. **R-16 against mgmt-081. Settled (The Board, K-08, 10 December 2026):** R-16 stands. mgmt-081 (Management `decisions-steward-survey.md`) puts approval of payroll, finance or billing access in Business Support's Identity & access management. R-16 has the owning function's role approve and the Access administrator check against policy. The owning function's role is a Management role (for example in Payroll & benefits, Accounting & financial reporting or Revenue collection & billing operations), so approval of the need moves out of Identity & access management while the check against policy and the grant stay here. That changes which role approves, not this capability's owner, provided the grant stays here. The grant stays here, so no owner moves (K-08). No role id for the owning function's approver is named.
