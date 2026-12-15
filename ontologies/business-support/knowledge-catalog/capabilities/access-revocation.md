---
id: bss:catalog/capability/access-revocation
status: accepted
steward: bss:role/access-administrator
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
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
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Data Management & Security 8)
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Data Management & Security 9)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Product Evolution 15)
  - ontologies/management/domain-models/decisions-steward-survey.md (Human Resources 2)
  - ontologies/management/domain-models/decisions-steward-survey.md (Shared Operations 14)
  - ontologies/management/domain-models/reviews/survey-knock-on/conflicts/OUTCOME.md (conflict 1)
  - ontologies/management/domain-models/reviews/survey-knock-on/conflicts/OUTCOME.md (conflict 2)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (bss-003)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (pt-074)
---

# Access revocation

Removes access promptly when a role changes, a person leaves or a risk is found.

This entry was written for one journey: an employee who moves from one team to another (`mgmt:journey/employee-transfer-between-teams`, stage 5, "Change of access for the new team"). That is the "role changes" case. The decisions of 7 December 2026 (Business Support decisions from the steward survey, Data Management & Security 8 and 9) settle what triggers revocation in every case, what comes before and after it, and the change of shared secrets; they are carried in below. The other journeys that use the capability are not otherwise covered.

## Where it sits

Identity & access management subdomain, Data Management & Security domain, Business Support Team: "Granting, reviewing and revoking access across Durion" (Business Support domain map). (A subdomain says where the responsibility lives; it does not act.) The access policy that says which access a role carries is set in Security policy & risk, in the same domain.

The decision of 4 December 2026 (Business Support domain map, Decisions from review, "Where does granting a new employee's access to company systems sit") was taken for a new employee and names revoking too: Identity & access management "grants, reviews and revokes access under the access policy"; the Management Team's Workplace technology & support creates the accounts. The Management catalog reads it as: the accounts and their administration sit in Workplace technology & support, and what an account may reach is granted in Identity & access management ([Joiner and leaver setup](../../../management/knowledge-catalog/capabilities/joiner-and-leaver-setup.md)). No decision says how that split applies to a move between teams (Open question 4).

## Roles

- Accountable: Access administrator (`bss:role/access-administrator`).
- Contributing, per the graph: Security incident responder (`bss:role/security-incident-responder`), for "revocation triggers from security findings". That is the risk case, outside this entry.
- In this journey, stage 5 also names the Workplace technology administrator (`mgmt:role/workplace-technology-administrator`, Management Team), who is accountable for Joiner and leaver setup at the same stage.

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate. Mode: deterministic. Provider: in-house. Reason given in the graph: revocation triggers on role change, departure or a risk flag and runs by rule; speed matters more than judgement.

## Starts when

Decided 7 December 2026 (Data Management & Security 8):

- **Joiner and leaver setup** in the Management Team's Workplace technology & support triggers revocation for a leaver, for a move between teams and for a hire that does not go ahead.
- **Review findings and system retirement** use revocation directly, without a signal from Joiner and leaver setup.
- **The team's handover is planned to finish first**, then revocation, unless the departure is already effective (conflict 2, below).
- For a leaver, the signal is the one Offboarding sends, through Joiner and leaver setup (Management steward survey, Human Resources 2, decided 7 December 2026). Identity & access management has one sender, Joiner and leaver setup in Workplace technology & support: Employment & separation and Talent acquisition publish the fact to it, and it sends the one signal on. No direct row or edge from Human Resources to this capability is drawn, and the identity-before-accounts order is kept (conflict 1, confirmed 9 December 2026).
- On a departure, access is revoked when the departure takes effect; neither the handover nor the legal hold check delays it. No account is closed, licence released or device wiped until the legal hold check clears, and a sole-held account goes into break-glass custody in Workplace technology & support first (Management steward survey, Shared Operations 14). The handover is planned to finish before that moment; if it is unfinished, it continues from preserved records and break-glass custody (conflict 2, confirmed 9 December 2026).

In the transfer journey the capability is used at the last stage, after the role, pay and agreement are updated (stage 2) and the employee record and payroll are updated (stage 4). The signal comes from Joiner and leaver setup on the context-map row to Identity & access management (Open question 1, closed); which fact it sends for a move is not yet recorded (Open question 2).

## Ends when

The employee no longer holds access that the access policy does not set for their role in the new team. The journey's outcome is that "the employee's role, pay, profit-share eligibility, record and access match the new team"; the Business Support journey's outcome is that "the person holds exactly the access their responsibilities need". The granting side of that outcome is [Access provisioning](access-provisioning.md), used at the same stage.

## Exceptions

Settled by a recorded decision or the graph:

- Access the access policy sets for the employee's role in the new team is not removed: revocation is "under the access policy" (Decisions from review, 4 December 2026), and the outcome is access that matches the new team.
- The removal runs by rule and waits for no role's approval (graph mode and reason, candidate).
- Emergency (break-glass) access is not held in Identity & access management, so it is not removed here; it is held in Workplace technology & support, Management Team ([emergency access is not held in Identity & access management](../policies/emergency-access-not-held-in-identity-access-management.md)).
- The employee's accounts are not closed here: the person has not left, and accounts and their administration sit in Workplace technology & support (Decisions from review, 4 December 2026, as read in the Management catalog).
- Revocation follows the team's handover, unless the departure is already effective: then it does not wait for the handover (Data Management & Security 8; conflict 2).
- Identity retirement requires revocation: the identity of a person who leaves is retired in [Identity lifecycle management](identity-lifecycle-management.md) only after revocation (Data Management & Security 8).
- Shared secrets the person knew, named by the team in its handover, are changed in Identity & access management at revocation (Data Management & Security 9).
- The team reallocates the person's responsibilities by consensus and records the membership change in Membership & hiring; neither happens here (Data Management & Security 8).
- On a transfer, both teams hold access for an overlap: the access for the new team is granted first in [Access provisioning](access-provisioning.md), and the former team's access is revoked here when the overlap ends, under Business Support's policy (Product Team steward survey, Product Evolution 15). How long the overlap lasts is not recorded.
- **What "promptly" means** (The Board, 10 December 2026, P-10, bss3-057; access policy content, draft): no later than the moment a departure takes effect; within one working day on a role change; within one hour of the signal when a risk is found or the departure is involuntary. The figures are this domain's Proposal, which The Board accepted; the evidence behind them is not in the repository (marked "needs evidence").

Not settled; each is an open question:

- No access policy says which access a role in either team carries, so there is no rule to remove by.
- A member exchange, where the move may not be lasting.
- The agreed move is reversed after access was removed.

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

1. **What starts the removal on a move, and where it comes from.** Decided (Data Management & Security 8): Joiner and leaver setup triggers it, for a move as for a leaver and a hire that does not go ahead (needs agreement from `bss-team-management` and `mgmt-shared-operations`). **Closed** (open register bss-003, decided 9 December 2026, following Conflicts 1 and 2): Human Resources publishes to Joiner and leaver setup, which sends the one signal; the Business Support context-map row "Identity & access management" carries the joiner, leaver, move and hire-not-going-ahead signal. The team's own side: the team's handover (`pt:capability/member-departure-handling` and its counterparts) precedes revocation (open register pt-074); the team sends no leaver signal.
2. **Which fact confirms the move.** Partly decided: the signal comes from Joiner and leaver setup, after the team's handover. Which of the journey's facts (updated agreement, updated record, start in the new team) Joiner and leaver setup acts on is not recorded.
3. **The access policy has no content in the repository**, so which access is to be removed is not defined, nor whether the rules go by published role, by the responsibilities the team allocates, or both. "Promptly" is set by P-10 (The Board, 10 December 2026; see Exceptions); its evidence is still needed.
4. **The split on a move.** Decided (Data Management & Security 8): Joiner and leaver setup triggers this capability on a move, as joiner setup triggers access provisioning for a new employee. What else Joiner and leaver setup does at stage 5 of this journey (accounts changed, devices or software changed, nothing) is not written.
5. **Order with access provisioning.** Decided (Product Team steward survey, Product Evolution 15): during a transfer both teams hold access for an overlap, so the new access is granted first and the former team's is revoked after. The length of the overlap is not recorded.
6. **Member exchange.** Whether an exchange is lasting, and what happens to access when a member returns, is not recorded (the graph says only "Arranging exchanges of members with other teams").
7. **A move from the Technical Team into a Product Team.** The Technical Team runs nothing in production; whether access to a product's production systems follows this capability or the Product Team's own journey (`pt:journey/production-access`) is not recorded.
8. **Who is told** that the access was removed (the employee, the former team, the new team, Human Resources), and whether the journey's end waits for it.
9. **Privileged access and shared secrets.** Decided (Data Management & Security 9): the team names sole-held access and shared secrets in its handover and finds a second holder before removal; Identity & access management changes shared secrets at revocation. Still open: whether removing privileged access on a move updates the Privileged access register (`bss:capability/privileged-access-register`), which is not a capability of this journey.
10. **Whether an AI agent may remove a person's access with no person present** is not recorded. The tool design proposes that it may when the removal follows the rule, because the graph's mode is deterministic and gives speed as the reason.
11. **A move that is reversed** after access was removed: nothing says how the access is restored other than by a new access request. A hire that does not go ahead triggers revocation (Data Management & Security 8).
12. The overlap recorded in the review of `mgmt:journey/new-hire-employment`: the Management graph has Joiner and leaver setup "closing accounts when they leave" and this capability "removes access promptly when ... a person leaves". It is on the leaver side and changes nothing here.
13. No outside evidence has been gathered for removing access on a change of role (US federal and the states involved first, then Canada); see the run notes, `evidence_needed`.
