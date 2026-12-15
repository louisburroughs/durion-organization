---
id: bss:catalog/capability/identity-lifecycle-management
status: accepted
steward: bss:role/access-administrator
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [bss:capability/identity-lifecycle-management]
sources:
  - ontologies/business-support/domain-models/domain-map.md (Data Management & Security; Decisions from review, emergency access, and where granting a new employee's access sits, 4 December 2026)
  - ontologies/business-support/domain-models/context-map.md (Management Team, Identity & access management row; Identity & access management to Records management & retention)
  - ontologies/business-support/domain-models/journey-map.md (Granting, changing and removing a person's access, stages 1 and 6)
  - ontologies/management/domain-models/context-map.md
  - ontologies/business-support/knowledge-graph/graph.yaml
  - bss:catalog/policy/access-follows-access-policy
  - bss:catalog/capability/access-provisioning
  - bss:catalog/capability/access-revocation
  - mgmt:catalog/capability/joiner-and-leaver-setup
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Data Management & Security 2)
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Data Management & Security 3)
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Data Management & Security 8)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (bss-003)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (tech-052)
---

# Identity lifecycle management

Creates, maintains and retires the identities of people, services and agents that access is granted to.

This entry was written for one journey: a person who joins Durion and later leaves (`bss:journey/person-access-lifecycle`, stage 1, "Joiner signal and identity creation", and stage 6, "Retirement of the identity and handover of shared secrets"). It was decided on 7 December 2026 (Data Management & Security 2) that an identity is the one durable record of who or what acts, a person, an AI agent or a service, under one specification; so the rules below hold for all three, and the suspension of an AI agent's identity in an incident (Data Management & Security 3) is added. The stages of `bss:journey/agent-and-service-identity-lifecycle` and what "maintains" means when a person's responsibilities change are not otherwise covered here.

The Business Support domain map places it in Identity & access management: "Creating and retiring the identity of each person, AI agent and service sits here."

## Where it sits

Identity & access management subdomain, Data Management & Security domain, Business Support Team: "Granting, reviewing and revoking access across Durion" (Business Support domain map). (A subdomain says where the responsibility lives; it does not act.) "Identity" is part of the model the domain's subdomains share (Business Support context map, domain coupling: "Data asset, classification, control, identity").

The decision of 4 December 2026 (Business Support domain map, Decisions from review) splits a new employee's access: the Management Team's Workplace technology & support "creates the accounts and issues the device as part of joiner setup", and Identity & access management "grants, reviews and revokes access under the access policy". It was decided on 7 December 2026 (Business Support decisions from the steward survey, Data Management & Security 2) that an identity is something other than an account: the one durable record of who or what acts, a person, an AI agent or a service, under one specification. Identity & access management creates and retires it; Workplace technology & support creates the accounts linked to it, at or before the new-hire account stage (needs agreement from `mgmt-shared-operations`).

## Roles

- Accountable: Access administrator (`bss:role/access-administrator`).
- Contributing: Records manager (`bss:role/records-manager`), for "identity requirements for access to restricted records".
- The journey's stage 1 also names the Employment and separation officer and the Workplace technology administrator (Management Team), who are accountable for New-hire intake and Joiner and leaver setup at the same stage.

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate. Mode: deterministic. Provider: in-house. Reason given in the graph: identities for people, services and agents are created and retired by rules driven from membership and system events.

## Starts when

- **Creation.** The joiner signal reaches Identity & access management from Workplace technology & support (Business Support context map, Management Team: "The joiner signal and the accounts created in the Management Team's Workplace technology & support, so that access is granted, reviewed and revoked under the access policy", into Business Support). The accounts are linked to the identity, so the identity is created at or before the new-hire account stage, not after the accounts (Data Management & Security 2). Which facts the signal carries is not decided (Management glossary, "Joiner signal").
- **Retirement.** The person's access has been revoked: identity retirement requires access revocation (Data Management & Security 8). Revocation for a leaver is triggered by Joiner and leaver setup in Workplace technology & support, after the team's handover (same decision).
- **Suspension of an AI agent's identity.** Triage in Security operations & incident response confirms a security incident involving the agent, after the owning team's halt control has already stopped it (Data Management & Security 3).

## Ends when

- **Creation.** The person has an identity to which access can be granted; [Access provisioning](access-provisioning.md) needs it before it grants anything (its contract, precondition 3).
- **Retirement.** The identity of the person who left is retired, and no access is granted to it again. The journey's outcome is that the person holds "none once they leave".
- **Suspension.** The agent's identity is suspended and acts nowhere until the owning team restores the agent, once the Security incident responder agrees (Data Management & Security 3).

## Exceptions

Settled by a recorded decision or the graph:

- Creating an identity grants no access. Access is granted in Access provisioning, under the access policy ([Access follows access policy](../policies/access-follows-access-policy.md)).
- No account is created or closed here. Accounts are created in Workplace technology & support as part of joiner setup (Decisions from review, 4 December 2026); the Management graph has Joiner and leaver setup "closing accounts when they leave".
- Creation and retirement run by rule and wait for no role's approval (graph mode and reason, candidate).
- No access is removed here. Access is removed in [Access revocation](access-revocation.md).
- An identity is not an account: it is the one durable record of who or what acts, for persons, AI agents and services alike, and the accounts Workplace technology & support creates are linked to it (Data Management & Security 2).
- An identity is not retired while it still holds access: retirement requires access revocation (Data Management & Security 8).
- In a security incident, the owning team's halt control stops an AI agent first; the agent's identity is suspended here only once triage confirms an incident; the owning team restores the agent once the Security incident responder agrees. Corporate agents are treated the same as Product Team agents (Data Management & Security 3).

Not settled; each is an open question:

- What is kept of a retired identity, and for how long.
- A person who is selected and does not start, after an identity was created.
- A person who leaves and later returns.

## Rules it depends on

- [Access follows access policy](../policies/access-follows-access-policy.md) (Business Support Team, draft).
- [Emergency access is not held in Identity & access management](../policies/emergency-access-not-held-in-identity-access-management.md) (Business Support Team, draft).
- [Workplace technology stays within Business Support's security and access policies](../../../management/knowledge-catalog/policies/workplace-technology-within-security-and-access-policies.md) (Management Team, draft).
- [The retention schedule and legal holds reach everything Durion holds](../policies/retention-schedule-and-legal-holds-reach-everything.md) (Business Support Team, draft): it reaches the record of a retired identity; no period is set.

No rule in a catalog says when an identity is created or retired, or what an identity must hold; the graph description is the only source, and it is a candidate.

## Used by

- `bss:journey/person-access-lifecycle`, stage 1, "Joiner signal and identity creation", beside New-hire intake and Joiner and leaver setup (Management Team); and stage 6, "Retirement of the identity and handover of shared secrets", beside [Privileged access register](privileged-access-register.md) and Member departure handover (Business Support Team and Management Team).
- Also, per the graph and not covered by this entry: `bss:journey/agent-and-service-identity-lifecycle` (stages 1 and 6).

## Specification

[`../specifications/identity-lifecycle-management.feature`](../specifications/identity-lifecycle-management.feature)

## Contract

[`../contracts/identity-lifecycle-management.md`](../contracts/identity-lifecycle-management.md) (draft)

## Open questions

1. **Identity and account.** Decided 7 December 2026 (Data Management & Security 2): an identity is the one durable record of who or what acts; Identity & access management creates and retires it; Workplace technology & support creates the accounts linked to it, at or before the new-hire account stage. Settled by Conflict 1 (The Board, 9 December 2026): the identity-before-accounts order is kept, and the context-map row is reworded.
2. **What starts retirement.** Decided (Data Management & Security 8): retirement requires access revocation, which Joiner and leaver setup triggers for a leaver. Closed by the open register (bss-003, decided 9 December 2026): the leaver signal comes from Joiner and leaver setup on the context-map row to Identity & access management, Human Resources publishing to it. **Also (tech-052, decided 9 December 2026):** a row from the Technical Team's MCP tool generation to Identity & access management carries `permissions.yaml` and the access capabilities that identity scoping for an AI agent or service reads (`bss:journey/agent-and-service-identity-lifecycle`, stage 2); the cartographer draws it in both maps.
3. **Order with access revocation.** Decided (Data Management & Security 8): retirement requires revocation, so stage 5 must end before stage 6 retires the identity.
4. **What is kept of a retired identity, and for how long.** The retention schedule reaches it (Decisions from review); no period is set. Stage 6 names the Records manager; what that role does at this stage beyond the graph's "identity requirements for access to restricted records" is not recorded.
5. **Maintenance.** What "maintains" covers when a person changes team or responsibilities (stage 3 uses provisioning and revocation, not this capability) is not recorded.
6. **A hire that does not go ahead** after an identity was created, and **a person who returns**: a hire that does not go ahead triggers access revocation (Data Management & Security 8); whether its identity is then retired is not recorded, nor is a person who returns.
7. **Which facts an identity holds** about a person, and which privacy requirements apply to them, are not written. Flagged as personal data, held in Identity & access management.
8. **Who is told** that an identity was created or retired, and whether stage 6 ends on the retirement or on the handover of shared secrets, is not recorded.
9. **Whether an AI agent may create or retire a person's identity with no person present** is not recorded. The tool design proposes that it may when the rule is met, because the graph's mode is deterministic.
10. No outside evidence has been gathered on keeping or deleting the identity record of a former employee (US federal and the states involved first, then Canada); see the run notes, `evidence_needed`.
