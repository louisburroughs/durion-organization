---
id: bss:catalog/capability/access-provisioning
status: draft
steward: TBD
version: 0.1.0
graph_nodes: [bss:capability/access-provisioning]
sources:
  - ontologies/business-support/domain-models/domain-map.md (including Decisions from review, emergency access)
  - ontologies/business-support/domain-models/context-map.md
  - ontologies/business-support/domain-models/journey-map.md
  - ontologies/management/domain-models/domain-map.md
  - ontologies/management/domain-models/context-map.md
  - ontologies/management/domain-models/journey-map.md
  - mgmt:rag/organizational-operating-model
---

# Access provisioning

Grants access to Durion systems and data on request, in line with access policy.

This entry is written for one journey only: a new employee getting access (`mgmt:journey/new-hire-employment`, stage 8). The other journeys that use the capability (a move between teams, an AI agent or service identity, restricted records, a finance system change) are not covered here.

## Where it sits

Identity & access management subdomain, Data Management & Security domain, Business Support Team. (A subdomain says where the responsibility lives; it does not act.) The access policy the grants follow is set in Security policy & risk, in the same domain.

## Roles

Candidates from the graph; none is agreed.

- Accountable: Access administrator (`bss:role/access-administrator`).
- Contributing: Security risk architect (`bss:role/security-risk-architect`), for the access policy the grants follow.
- In this journey, stage 8 also names the Workplace technology administrator (`mgmt:role/workplace-technology-administrator`, Management Team), who is accountable for the devices and the joiner setup at the same stage.

## How it is done

Candidate. Mode: deterministic, with a secondary mode of AI-led and human-approved. Provider: in-house. Reason given in the graph: standard access follows policy rules by role; requests outside the rules or for privileged access need a role's approval.

## Starts when

Access is requested for a new employee, at the stage "Provision of devices and accounts" of the journey. Open: which role makes the request and what signals it (see Open questions 2 and 3).

## Ends when

The new employee holds the access the access policy sets, or the request has been declined with the policy behind it explained. The journey's outcome is that the person is "equipped, and handed to the team on the first day"; the journey places this stage before the handover to the team for onboarding (stage 9).

## Exceptions

Settled by a recorded decision or the graph:

- A request for emergency (break-glass) access is not granted here: it is held in Workplace technology & support, Management Team ([emergency access is not held in Identity & access management](../policies/emergency-access-not-held-in-identity-access-management.md)).
- A request outside the policy's rules, or for privileged access, needs a role's approval before anything is granted (graph, candidate).
- A request that is not approved is explained, not only refused: Business Support "explains [the policies] and helps teams meet them" (context map), and "If a path is blocked, help find a viable path forward. Do not simply say no." (domain map, Purpose).

Not settled; each is an open question:

- No access policy sets what a new employee's role or responsibilities carry.
- The person has no identity to grant access to.
- The person does not start, or leaves before the first day, after access was granted.

## Rules it depends on

- [Access follows access policy](../policies/access-follows-access-policy.md) (Business Support Team, draft).
- [Emergency access is not held in Identity & access management](../policies/emergency-access-not-held-in-identity-access-management.md) (Business Support Team, draft).
- Context-map design rule (repository `CLAUDE.md`): Business Support's security and privacy policies are among the only constraints a team must accept as they are; interfaces to Product Teams are services or published constraints with help to meet them, never routine approval gates.

## Used by

- `mgmt:journey/new-hire-employment`, stage 8, "Provision of devices and accounts", beside Joiner and leaver setup (`mgmt:capability/joiner-and-leaver-setup`) and Device provisioning and lifecycle (`mgmt:capability/device-provisioning-and-lifecycle`), both Management Team.
- Also, per the graphs and not covered by this entry: `bss:journey/person-access-lifecycle` (stages 2 and 3), `bss:journey/agent-and-service-identity-lifecycle`, `bss:journey/restricted-record-custody`, `bss:journey/records-production`, `bss:journey/business-data-asset-onboarding`, `bss:journey/applicant-record-lifecycle`, `bss:journey/new-member-onboarding`, `mgmt:journey/employee-transfer-between-teams` and `mgmt:journey/finance-system-change`.

## Specification

[`../specifications/access-provisioning.feature`](../specifications/access-provisioning.feature)

## Contract

[`../contracts/access-provisioning.md`](../contracts/access-provisioning.md) (draft)

## Open questions

1. **Accounts and access for a joiner sit in two places.** The Business Support domain map puts "granting, reviewing and revoking access across Durion" in Identity & access management. The Management maps put "staff accounts and access to the billing provider's console" and the platform accounts of the HR/payroll and finance systems in Workplace technology & support, with the reason "staff access to any company system sits in Workplace technology & support"; the graph's Joiner and leaver setup runs "a fixed checklist of devices and accounts". Which accounts the joiner setup creates and which access this capability grants is not recorded. Reported as a cross-team conflict; not resolved here.
2. Who asks for a new employee's access. The Business Support journey "Granting, changing and removing a person's access" records the gap: "Who in a manager-less team asks for or confirms a member's access is a role question, not decided."
3. No context-map row links Identity & access management with the Management Team, so nothing carries a joiner signal or an access request from Talent acquisition, Employment & separation or Workplace technology & support. The rows that exist carry "access requests" with Product Teams and with the Technical Team only.
4. Access is granted to an identity. Identity lifecycle management (`bss:capability/identity-lifecycle-management`) creates it, and is not a capability of this journey's stage 8.
5. The access policy has no content in the repository: what a role's standard access is, and what counts as privileged, are not written.
6. At which moment access may be granted (agreement signed, eligibility verified, employee record open, first day) is not recorded. The journey only orders the stages.
7. What happens to access already granted when the person does not start is not recorded; Access revocation (`bss:capability/access-revocation`) is not a capability of this journey.
8. Whether an AI agent may ask for or grant a person's access is not recorded. The tool design proposes that no agent grants access with no person present.
9. No outside evidence has been gathered for access control (US federal and the states involved first, then Canada); see the run notes, `evidence_needed`.
