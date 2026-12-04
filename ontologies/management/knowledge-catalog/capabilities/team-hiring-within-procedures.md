---
id: mgmt:catalog/capability/team-hiring-within-procedures
status: draft
steward: TBD
version: 0.1.0
graph_nodes: [mgmt:capability/team-hiring-within-procedures]
sources:
  - ontologies/management/domain-models/domain-map.md (Team Management, Membership & hiring; Decisions from review of 4 December 2026)
  - ontologies/management/domain-models/context-map.md
  - ontologies/management/domain-models/journey-map.md
  - mgmt:catalog/policy/hiring-within-corporate-procedures
  - mgmt:catalog/capability/new-hire-intake
  - pt:catalog/capability/member-selection-and-hiring
  - mgmt:rag/organizational-operating-model
---

# Team hiring within procedures

Hiring the Management Team's selected members within corporate personnel and budget procedures. The team has chosen the person (see Member selection, a separate candidate capability of the same subdomain); this capability carries the team's side of the hire: the fit with the team's own budget, and the hand-over of the selected person to be employed by the corporation.

It is the Management Team's own-team counterpart of the Product Team's [Member selection and hiring](../../../product-team/knowledge-catalog/capabilities/member-selection-and-hiring.md). There, selection and hiring are one capability; in the Management graph they are two (see Open questions).

## Where it sits

Membership & hiring subdomain, Team Management domain, Management Team. (A subdomain says where the responsibility lives; it does not act.)

The graph relates the capability to Talent acquisition ("publication of hiring procedures; taking-on of selected people") and to Team budget & profit-share allocation ("confirmation that the hire fits the team budget"). Talent acquisition is in another domain of the same team, Human Resources; no context-map row links Membership & hiring to it (see Open questions).

## Roles

Candidates from the graph; none is agreed.

- Accountable: Management Team membership steward (`mgmt:role/management-membership-steward`).
- Contributing: Management Team budget steward (`mgmt:role/management-budget-steward`), "confirmation of the hire's fit with the team budget".
- In `mgmt:journey/new-hire-employment`, stage 1, the People and pay framework steward receives the selected hire at [new-hire intake](new-hire-intake.md).

The steward is accountable for the hire being carried through; the choice of person is the team's.

## How it is done

Candidate, from the graph. Mode: AI-assisted, with a deterministic secondary mode. Provider: in-house. Reason given in the graph: "Procedure and budget checks are programmable, but a member carries the offer and the conversation with the candidate." The second half of that reason predates the decision of 4 December 2026 on who makes the offer; see Open questions.

## Starts when

The Management Team plans to hire a member and the fit of the hire with the team's own budget is to be confirmed (`mgmt:journey/mgmt-member-hiring`, stage 2). The hand-over part starts when the team has selected a person by consensus (same journey, stage 5).

## Ends when

The selected hire has been passed to Talent acquisition to be taken on (`mgmt:journey/new-hire-employment`, stage 1, "Receipt of the selected hire from the team"; `mgmt:journey/mgmt-member-hiring`, stage 6). Employment itself, and the hand-back of the person as an employee, are reached afterwards in Human Resources; the team then onboards the member ([New member onboarding](new-member-onboarding.md)).

## Exceptions

Settled by a source:

- **No selection by consensus.** Nobody is handed over: the Management Team makes its own collective decisions by consensus (Management domain map, Consensus decisions & escalation).
- **A published condition of employment is not met.** The hire is declined at intake on that condition and on no other ground ([hire approval on published conditions only](../policies/hire-approval-on-published-conditions.md); the decision speaks of "the hire a team has selected"). What the team then does with its vacancy is open.

Not settled; each is an open question:

- The hire does not fit the team's budget, the hiring procedures or a published role and rate.
- The role to be filled is a C-level role. The board sets the C-level roles (Decisions from review); how a board-level search joins the team's own hiring is not modelled (gap in `mgmt:journey/mgmt-member-hiring`, stage 3).
- The selected person withdraws, or the team changes its selection after hand-over.

## Rules it depends on

- [Hiring within corporate procedures](../policies/hiring-within-corporate-procedures.md) (Management Team, draft): point 1 names the Management Team's own Membership & hiring.
- [Published roles and base pay](../policies/published-roles-and-base-pay.md) (Management Team, draft).
- [Hire approval on published conditions only](../policies/hire-approval-on-published-conditions.md) (Management Team, draft).
- [Only the Management Team ends employment](../invariants/only-management-ends-employment.md) (Management Team, draft).
- [Consensus, never voting](../../../product-team/knowledge-catalog/invariants/consensus-not-voting.md) (Product Team, draft). Linked, not copied. The entry is written for a Product Team; the operating-model sentence it rests on speaks of "teams", and the Management domain map says the Management Team decides by consensus. Its point 3 does **not** hold for the Management Team, whose deadlocks go to Business Support's coaching and then to the CEO or the CTO (Decisions from review). No Management Team entry states this yet; see Open questions.

## Used by

- `mgmt:journey/new-hire-employment`, stage 1, "Receipt of the selected hire from the team".
- `mgmt:journey/mgmt-member-hiring`, stage 2, "Confirmation that the hire fits the team budget", and stage 6, "Hiring and employment of the selected person" (not taken through phase 5 yet).

## Specification

[`../specifications/team-hiring-within-procedures.feature`](../specifications/team-hiring-within-procedures.feature)

## Contract

[`../contracts/team-hiring-within-procedures.md`](../contracts/team-hiring-within-procedures.md) (draft)

## Open questions

1. **Who makes the offer to a person the Management Team has selected for itself.** The decision of 4 December 2026 puts the offer in Talent acquisition "on the team's selection", for "the person a team has selected"; the graph's mode reason for this capability still says "a member carries the offer". This entry follows the decision and gives the capability no offer. To confirm, and the graph's reason to be corrected.
2. **Approving the team's own hire.** At intake the Management Team approves a hire the Management Team itself selected. Whether the people who hold the intake roles may act on a hire of their own team, and how Governance's conflict-of-interest rule applies, is not recorded.
3. **C-level roles.** How the board's setting of C-level roles joins this capability is not modelled.
4. **Budget fit.** What "fits the team budget" means, and what happens when the hire does not fit, is not recorded. Corporate personnel and budget procedures are not defined (Product Team domain map, open question 3).
5. **Boundary with Member selection.** The Management graph splits selection (`mgmt:capability/member-selection`, human-only) from hiring (this capability); the Product Team has one capability for both. Whether the split is intended is not stated.
6. **No context-map row** carries the selected hire from Membership & hiring (Team Management) to Talent acquisition (Human Resources), nor the budget confirmation from Team budget & profit-share allocation. The first crosses a domain boundary, where only agreed messages cross; the existing cross-domain contract covers Product Teams only.
7. **What is handed over** beyond the selected person's identity and the published role (new-hire intake entry, open question 4).
8. **Consensus rule for the Management Team.** No Management Team catalog entry states it; the Product Team invariant is linked with the caveat above.
9. **Role question, parked:** who holds the Management Team membership steward role (Management domain map, open question 7).
10. **Law.** Selection and hiring law (US federal first, then the states involved, which are not listed; Canada differs by province) is not restated here; evidence so far is in `bss:rag/research-note-selection-and-applicant-records`, at federal level only.
