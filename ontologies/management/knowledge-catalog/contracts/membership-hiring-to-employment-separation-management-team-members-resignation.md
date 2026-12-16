---
id: mgmt:catalog/contract/membership-hiring-to-employment-separation-management-team-members-resignation
status: accepted
steward: mgmt:role/management-membership-steward
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: cross-domain
context_map_link:
  from: mgmt:subdomain/membership-hiring
  to: mgmt:subdomain/employment-separation
  carries: A Management Team member's resignation
  maps: [ontologies/management/domain-models/context-map.md]
graph_nodes: [mgmt:subdomain/membership-hiring, mgmt:subdomain/employment-separation]
sources: [ontologies/management/domain-models/context-map.md, ontologies/management/domain-models/domain-map.md, mgmt:catalog/capability/member-resignation-intake, mgmt:catalog/specification/member-resignation-intake, mgmt:catalog/contract/member-resignation-intake, mgmt:catalog/contract/offboarding, mgmt:catalog/invariant/only-management-ends-employment, ontologies/management/domain-models/decisions-steward-survey.md (Human Resources 2)]
---

# Membership & hiring to Employment & separation, a Management Team member's resignation: cross-domain contract

Promises Employment & separation (Human Resources) that a Management Team member's resignation, received in the team, is passed on to it for the employment side; and leaves the employment side to it. Both subdomains are in the Management Team, in different domains (Team Management and Human Resources), so only this agreed message crosses.

## Context-map link realized

Management Team context map, section 1: "Membership & hiring | Employment & separation | A Management Team member's resignation | A resignation starts in the team and the employment side sits in Employment & separation" (`ontologies/management/domain-models/context-map.md`).

The link is inside one team, so one map shows it. The same map has a row for each other team ("A team member's resignation, passed on for the employment side"); this contract covers the Management Team's own row only. The Technical Team's row has its own contract (`tech:catalog/contract/membership-hiring-to-employment-separation-team-members-resignation`), which this one follows in shape.

## Owner

Membership & hiring (Management Team, Team Management) owns what is exposed: the resignation as the team received it. Employment & separation (Management Team, Human Resources) receives it and owns everything of the employment side that follows. (A subdomain says where the responsibility lives; the accountable role is a separate question.)

## Exposed

| What | Kind of fact | Personal data | When it is available |
| --- | --- | --- | --- |
| The member's resignation | That a Management Team member has told the team the member is resigning. A retirement crosses as a resignation does (Human Resources 2). What else it holds is Open (open question 1) | yes; held in Membership & hiring, and in Employment & separation once passed on | Once the resignation has been received in the team. Any time limit is Open (open question 2) |

## Required

| What | Kind of fact | Personal data | When it is needed |
| --- | --- | --- | --- |
| *Proposed.* Nothing recorded | No source says the team needs anything back from Employment & separation to pass a resignation on. What the team is told afterwards (for instance when the employment ends) is Open (open question 3) | Open | Open |

## Permitted interactions

This is an **agreed message** between two domains of the Management Team. It is not an approval: Employment & separation does not approve or decline a resignation through it, and the team asks no permission to pass it on.

| Who (subdomain or role) | May | May not |
| --- | --- | --- |
| Membership & hiring (Management Team) | Receive the member's resignation; pass it to Employment & separation; tell Responsibilities & TMLUs that the member's responsibilities need reallocating | End, settle or change anything of the member's employment; pass on as a resignation anything that is not the member's own act, such as a removal from the team (`mgmt:catalog/invariant/only-management-ends-employment`; Decisions from review, "Where is a team member's resignation handled?") |
| Employment & separation (Management Team) | Take the resignation and handle the employment side, from Offboarding on (`mgmt:catalog/contract/offboarding`, input "A team member's resignation, passed on for the employment side") | *Proposed:* Open: nothing recorded |

## Shared meaning

| Term | Glossary | Note |
| --- | --- | --- |
| Resignation (of a team member) | Management Team | The invariant's wording: "A resignation is the member's own act" |
| Employment side | Management Team | In the Management glossary. The decision's wording: "passes to Employment & separation for the employment side" |
| Departure | Management Team | In the Management glossary: a resignation counts as a departure once "passed on by the member's team" |

## Error behaviour

| When | Code | What the other side does next |
| --- | --- | --- |
| A resignation is to be passed on and none has been received in the team | `mgmt.not-ready.resignation-not-received` | Nothing; nothing is passed. Offboarding's own code for this is `mgmt.not-ready.departure-not-established` |
| The team is asked to handle the employment side | `mgmt.not-permitted.employment-side-outside-membership-hiring` | Employment & separation handles it |
| *Proposed.* The member withdraws a resignation that has been passed on | `mgmt.withdrawn.resignation-withdrawn-by-member` | Open: the handling is not recorded (open question 4) |
| *Proposed.* What the resignation passed on holds, or within what time, has to be known | `mgmt.undecided.resignation-content-and-timing` | Takes the fact of the resignation only; raises the open question |

## Links

- Capability contracts on each side: [`member-resignation-intake.md`](member-resignation-intake.md); [`offboarding.md`](offboarding.md).
- Specifications: [`../specifications/member-resignation-intake.feature`](../specifications/member-resignation-intake.feature); [`../specifications/offboarding.feature`](../specifications/offboarding.feature) ("A resignation reaches offboarding from the member's own team").
- Rules: [`../invariants/only-management-ends-employment.md`](../invariants/only-management-ends-employment.md)
- Decisions: Management domain map, Decisions from review, "Where is a team member's resignation handled?"

## Open questions

1. What a resignation passed on holds, and whether the member's reasons are ever passed on.
2. Any time within which a resignation is passed on. None is recorded.
3. What Employment & separation tells the team afterwards. No row carries anything back.
4. A resignation withdrawn after it has been passed on.
5. *Settled (steward survey decision, Human Resources 2):* a retirement follows the resignation route and crosses on this row.
6. Whether the four teams' rows (Product Team, Business Support, Technical, Management) should be one contract written once. The Product Team and Business Support rows are with those teams' agents.
7. *Settled (Human Resources 2, as amended in review):* a C-suite member's resignation, a founder's included, starts in the team and crosses on this row; for the CEO and CTO founder roles Governance also takes it to the board. How it reaches Governance is open.
8. Law on resignation: none is stated. US federal law first, then the states involved, which are not listed; Canada differs federally and by province. The RAG holds no source.
