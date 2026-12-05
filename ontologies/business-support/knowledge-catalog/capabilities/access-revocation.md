---
id: bss:catalog/capability/access-revocation
status: draft
steward: TBD
version: 0.1.0
graph_nodes: [bss:capability/access-revocation]
sources:
  - ontologies/business-support/domain-models/domain-map.md (Data Management & Security; Decisions from review, emergency access, and where granting a new employee's access sits, 4 December 2026)
  - ontologies/business-support/domain-models/context-map.md
  - ontologies/business-support/domain-models/journey-map.md (Granting, changing and removing a person's access, stage 3)
  - ontologies/management/domain-models/journey-map.md (Moving an employee between teams, stage 5)
  - ontologies/management/domain-models/context-map.md
  - ontologies/business-support/knowledge-graph/graph.yaml
  - bss:catalog/policy/access-follows-access-policy
  - bss:catalog/policy/emergency-access-not-held-in-identity-access-management
  - mgmt:catalog/capability/joiner-and-leaver-setup
---

# Access revocation

Removes access promptly when a role changes, a person leaves or a risk is found.

This entry is written for one journey only: an employee who moves from one team to another (`mgmt:journey/employee-transfer-between-teams`, stage 5, "Change of access for the new team"). That is the "role changes" case. The other two cases (a person leaves; a risk is found) and the other journeys that use the capability are not covered here.

## Where it sits

Identity & access management subdomain, Data Management & Security domain, Business Support Team: "Granting, reviewing and revoking access across Durion" (Business Support domain map). (A subdomain says where the responsibility lives; it does not act.) The access policy that says which access a role carries is set in Security policy & risk, in the same domain.

The decision of 4 December 2026 (Business Support domain map, Decisions from review, "Where does granting a new employee's access to company systems sit") was taken for a new employee and names revoking too: Identity & access management "grants, reviews and revokes access under the access policy"; the Management Team's Workplace technology & support creates the accounts. The Management catalog reads it as: the accounts and their administration sit in Workplace technology & support, and what an account may reach is granted in Identity & access management ([Joiner and leaver setup](../../../management/knowledge-catalog/capabilities/joiner-and-leaver-setup.md)). No decision says how that split applies to a move between teams (Open question 4).

## Roles

Candidates from the graph; none is agreed.

- Accountable: Access administrator (`bss:role/access-administrator`).
- Contributing, per the graph: Security incident responder (`bss:role/security-incident-responder`), for "revocation triggers from security findings". That is the risk case, outside this entry.
- In this journey, stage 5 also names the Workplace technology administrator (`mgmt:role/workplace-technology-administrator`, Management Team), who is accountable for Joiner and leaver setup at the same stage.

## How it is done

Candidate. Mode: deterministic. Provider: in-house. Reason given in the graph: revocation triggers on role change, departure or a risk flag and runs by rule; speed matters more than judgement.

## Starts when

Open. The journey's trigger is "Two teams agree that an employee moves from one to the other", and this capability is used at its last stage, after the role, pay and agreement are updated (stage 2) and the employee record and payroll are updated (stage 4). No source says which fact starts the removal or which role or subdomain gives it: the Business Support journey "Granting, changing and removing a person's access" records the gap "No signal from a team to Identity & access management when responsibilities move is described" (stage 3), and the Management journey records that "No HR capability receives a transfer explicitly" (stage 1). See Open questions 1 and 2.

## Ends when

The employee no longer holds access that the access policy does not set for their role in the new team. The journey's outcome is that "the employee's role, pay, profit-share eligibility, record and access match the new team"; the Business Support journey's outcome is that "the person holds exactly the access their responsibilities need". The granting side of that outcome is [Access provisioning](access-provisioning.md), used at the same stage.

## Exceptions

Settled by a recorded decision or the graph:

- Access the access policy sets for the employee's role in the new team is not removed: revocation is "under the access policy" (Decisions from review, 4 December 2026), and the outcome is access that matches the new team.
- The removal runs by rule and waits for no role's approval (graph mode and reason, candidate).
- Emergency (break-glass) access is not held in Identity & access management, so it is not removed here; it is held in Workplace technology & support, Management Team ([emergency access is not held in Identity & access management](../policies/emergency-access-not-held-in-identity-access-management.md)).
- The employee's accounts are not closed here: the person has not left, and accounts and their administration sit in Workplace technology & support (Decisions from review, 4 December 2026, as read in the Management catalog). Open: what Joiner and leaver setup does at this stage on a move (Open question 4).

Not settled; each is an open question:

- No access policy says which access a role in either team carries, so there is no rule to remove by.
- Whether access to the former team's systems and data is removed before, together with or after the access for the new team is granted, and whether the two may overlap for a time.
- What "promptly" means: no period is recorded.
- A member exchange, where the move may not be lasting.
- The agreed move does not go ahead, or is reversed, after access was removed.

## Rules it depends on

- [Access follows access policy](../policies/access-follows-access-policy.md) (Business Support Team, draft). Its text speaks of grants and says Identity & access management "grants, reviews and revokes access across Durion; it applies the access policy and does not set it".
- [Emergency access is not held in Identity & access management](../policies/emergency-access-not-held-in-identity-access-management.md) (Business Support Team, draft).
- [Workplace technology stays within Business Support's security and access policies](../../../management/knowledge-catalog/policies/workplace-technology-within-security-and-access-policies.md) (Management Team, draft).
- Context-map design rule (repository `CLAUDE.md`): Business Support's security and privacy policies are among the only constraints a team must accept as they are.

No rule in a catalog states that access must be removed on a move, or within what time; the graph description is the only source, and it is a candidate (Open question 3).

## Used by

- `mgmt:journey/employee-transfer-between-teams`, stage 5, "Change of access for the new team", beside Access provisioning (`bss:capability/access-provisioning`) and Joiner and leaver setup (`mgmt:capability/joiner-and-leaver-setup`, Management Team).
- Also, per the graphs and not covered by this entry: `bss:journey/person-access-lifecycle` (stages 3 and 5), `bss:journey/access-review-cycle`, `bss:journey/security-incident-response`, `bss:journey/agent-and-service-identity-lifecycle`, `bss:journey/records-production`, `bss:journey/subscription-end-data-disposition`, `bss:journey/member-resignation`, `bss:journey/member-departure-other-separation`, `mgmt:journey/voluntary-separation`, `mgmt:journey/death-in-service`, `mgmt:journey/workplace-leaver-recovery`, `mgmt:journey/lost-or-stolen-device`, `mgmt:journey/corporate-system-access-request`, `pt:journey/security-incident-product-side`, `pt:journey/customer-environment-closure` and `pt:journey/production-access`.

## Specification

[`../specifications/access-revocation.feature`](../specifications/access-revocation.feature)

## Contract

[`../contracts/access-revocation.md`](../contracts/access-revocation.md) (draft)

## Open questions

1. **What starts the removal on a move, and where it comes from.** No signal from a team, from Human Resources or from Workplace technology & support to Identity & access management is described for a move. The context maps carry "access requests" between Identity & access management and Product Teams and the Technical Team (two-way), and "the joiner signal and the accounts created" from Workplace technology & support; none of them names a move between teams. The graph relates this capability to Employment & separation as "source of leaver signals", which is the leaver case.
2. **Which fact confirms the move.** The agreement of the two teams (trigger), the updated agreement (stage 2), the updated employee record (stage 4) or the day the person starts in the new team: not recorded. The journey only orders the stages.
3. **The access policy has no content in the repository**, so which access is to be removed is not defined, nor whether the rules go by published role, by the responsibilities the team allocates, or both. "Promptly" has no period.
4. **The split on a move.** The decision of 4 December 2026 was taken for a new employee. What Joiner and leaver setup does at stage 5 of this journey (accounts changed, devices or software changed, nothing) is not written; its entry covers the joiner side only. Whether it triggers this capability on a move, as joiner setup triggers access provisioning for a new employee, is not recorded.
5. **Order with access provisioning.** Both are used at stage 5 and no source orders them. Removing first may leave the employee unable to work or to hand work over; granting first leaves them, for a time, with the access of both teams.
6. **Member exchange.** Whether an exchange is lasting, and what happens to access when a member returns, is not recorded (the graph says only "Arranging exchanges of members with other teams").
7. **A move from the Technical Team into a Product Team.** The Technical Team runs nothing in production; whether access to a product's production systems follows this capability or the Product Team's own journey (`pt:journey/production-access`) is not recorded.
8. **Who is told** that the access was removed (the employee, the former team, the new team, Human Resources), and whether the journey's end waits for it.
9. **Privileged access and shared secrets.** Whether removing privileged access on a move updates the Privileged access register (`bss:capability/privileged-access-register`), and what happens to shared secrets the employee knows, are not recorded; the register is not a capability of this journey.
10. **Whether an AI agent may remove a person's access with no person present** is not recorded. The tool design proposes that it may when the removal follows the rule, because the graph's mode is deterministic and gives speed as the reason.
11. **A move that does not go ahead or is reversed** after access was removed: nothing says how the access is restored other than by a new access request.
12. The overlap recorded in the review of `mgmt:journey/new-hire-employment`: the Management graph has Joiner and leaver setup "closing accounts when they leave" and this capability "removes access promptly when ... a person leaves". It is on the leaver side and changes nothing here.
13. No outside evidence has been gathered for removing access on a change of role (US federal and the states involved first, then Canada); see the run notes, `evidence_needed`.
