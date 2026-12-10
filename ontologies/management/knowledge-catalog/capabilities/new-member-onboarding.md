---
id: mgmt:catalog/capability/new-member-onboarding
status: draft
steward: TBD
version: 0.1.0
graph_nodes: [mgmt:capability/new-member-onboarding]
sources:
  - ontologies/management/domain-models/domain-map.md (Team Management; Open questions 2 and 7)
  - ontologies/management/domain-models/context-map.md
  - ontologies/management/domain-models/journey-map.md
  - mgmt:catalog/capability/new-hire-intake
  - mgmt:catalog/capability/team-hiring-within-procedures
  - mgmt:rag/organizational-operating-model
---

# New member onboarding

Bringing a newly hired Management Team member into the team's own work, decisions and ways of working until they can carry their responsibilities.

The capability is a proposal of the domain agent (graph `basis: proposal`): the domain map's Membership & hiring row names selecting, hiring and resignation, not onboarding. It is the Management Team's own-team counterpart of the other teams' onboarding capabilities (`pt:capability/new-member-onboarding`, `bss:capability/new-member-onboarding`, `tech:capability/new-hire-onboarding`).

## Where it sits

Membership & hiring subdomain, Team Management domain, Management Team. (A subdomain says where the responsibility lives; it does not act.)

The graph relates the capability to Responsibilities & TMLUs ("source of the responsibilities the new member takes on"), to Workplace technology & support ("set-up of the joiner's devices and accounts") and to Business Support's People-practice training & materials ("onboarding materials").

## Roles

Candidates from the graph; none is agreed.

- Accountable: Management Team membership steward (`mgmt:role/management-membership-steward`).
- Contributing: Management Team responsibilities steward ("hand-over of the responsibilities the new member takes on"); Management Team work coordinator ("introduction of the new member into the team's planned work").
- From other domains, in `mgmt:journey/mgmt-member-hiring`, stage 7: Workplace technology administrator (Joiner and leaver setup); People-practice trainer, Business Support Team (Onboarding and feedback training and materials).
- In `mgmt:journey/new-hire-employment`, stage 9, the People and pay framework steward hands the employee to the team at [new-hire intake](new-hire-intake.md).

## How it is done

Candidate, from the graph. Mode: AI-assisted. Provider: in-house. Reason given in the graph: "AI can supply records, context and answers, but joining a consensus team means building working relationships with its members."

## Starts when

The person the Management Team selected has been employed and is handed to the team (`mgmt:journey/new-hire-employment`, stage 9, "Handover to the team for onboarding"; outcome of that journey: "handed to the team on the first day").

## Ends when

The new member can carry their responsibilities (graph description). Who judges that, and on what, is not recorded. In `mgmt:journey/mgmt-member-hiring` the allocation of responsibilities to the new member follows as stage 8.

## Exceptions

None is settled by a recorded decision; each is an open question.

- The member's devices and accounts are not ready when the member is handed to the team.
- The member leaves, or employment eligibility is not verified, while onboarding is under way.
- The new member is a C-level executive, whose role the board sets.
- The member cannot carry the responsibilities after onboarding.

## Rules it depends on

No rule about onboarding itself is stated in a domain map, a recorded decision or the catalog. The capability relies on:

- [Only the Management Team ends employment](../invariants/only-management-ends-employment.md) (Management Team, draft): onboarding in the team does not decide whether the employment continues; that sits in Employment & separation.
- [Consensus, never voting](../../../product-team/knowledge-catalog/invariants/consensus-not-voting.md) (Product Team, draft), points 1 and 2, as the rule for the decisions the new member is brought into; linked with the caveat stated in [Team hiring within procedures](team-hiring-within-procedures.md) (its point 3 does not hold for the Management Team).
- Decisions the Management domain map records and no catalog entry yet states: the code of conduct and the conflict-of-interest rule that Governance sets and every team applies; the list Governance keeps of decisions that belong to the CEO or the CTO.

## Used by

- `mgmt:journey/new-hire-employment`, stage 9, "Handover to the team for onboarding".
- `mgmt:journey/mgmt-member-hiring`, stage 7, "Onboarding into the team's work and ways of working" (not taken through phase 5 yet).

## Specification

[`../specifications/new-member-onboarding.feature`](../specifications/new-member-onboarding.feature)

## Contract

[`../contracts/new-member-onboarding.md`](../contracts/new-member-onboarding.md) (draft)

## Open questions

1. **When onboarding ends.** Who judges that the member "can carry their responsibilities", and what follows when the member cannot.
2. **From when the new member takes part in the team's consensus decisions.** No source says; the specification has no scenario on it.
3. *Settled (Coaching & Advice 13; second confirmation cycle, Q-001, 10 December 2026):* Management Team members have TMLUs, agreed in [Member TMLU agreement](member-tmlu-agreement.md); onboarding has no TMLU step of its own. Whether a new member's first TMLU is agreed during onboarding (as `mgmt:journey/mgmt-new-member-onboarding` stage 2 suggests) is not recorded here.
4. **Order of onboarding and allocation.** The graph gives Responsibilities & TMLUs as the source of the responsibilities the member takes on during onboarding; `mgmt:journey/mgmt-member-hiring` puts allocation after onboarding (stage 8). Which comes first is not stated.
5. **No context-map row** carries the employee from Talent acquisition to the Management Team's Membership & hiring, the joiner's set-up from Workplace technology & support, or onboarding materials from Business Support's People-practice training & materials to the Management Team's Membership & hiring (the Business Support row ends in Talent acquisition).
6. **When a person counts as a team member** (signature, start date, first day) is not recorded (new-hire intake entry, open question 7).
7. **Whether the capability is wanted** as a capability of its own: it rests on a proposal, not on the domain map.
8. **Role question, parked:** who holds the Management Team membership steward role (Management domain map, open question 7).
9. **Law.** Whether any onboarding step is required by law (for example notices or training an employer must give a new employee) is not in the RAG: US federal and the states involved first, which are not listed; then Canada by province. Such steps would in any case sit in Human Resources.
