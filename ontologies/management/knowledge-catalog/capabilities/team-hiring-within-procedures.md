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
  - ontologies/management/domain-models/decisions-steward-survey.md (Team Management 14)
  - ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (mgmt2-011)
  - ontologies/management/domain-models/reviews/open-register-2/CONFIRMATIONS.md (point 1)
---

# Team hiring within procedures

Hiring the Management Team's selected members within corporate personnel and budget procedures. The team has chosen the person (see Member selection, a separate candidate capability of the same subdomain); this capability carries the team's side of the hire: the hand-over of the selected person to be employed by the corporation. It confirms no budget: the check of the planned hire against the team's own operating budget is the team's own check at stage 2 of its hiring journey (Operating budget planning), and there is no budget confirmation (decision of 5 December 2026, Management domain map, Decisions from review).

It fills the slot [Hiring within corporate procedures (common)](common-hiring-within-corporate-procedures.md) of the common shape *Hiring a team member*; where this entry and the common one differ, the difference is listed there.

It is the Management Team's own-team counterpart of the Product Team's [Member selection and hiring](../../../product-team/knowledge-catalog/capabilities/member-selection-and-hiring.md). There, selection and hiring are one capability; in the Management graph they are two (see Open questions).

## Where it sits

Membership & hiring subdomain, Team Management domain, Management Team. (A subdomain says where the responsibility lives; it does not act.)

The graph relates the capability to Talent acquisition ("publication of hiring procedures; taking-on of selected people") and to Team budget & profit-share allocation ("confirmation that the hire fits the team budget"). The second relation predates the decision of 5 December 2026 that there is no budget confirmation; this entry no longer rests on it, and the graph is to be corrected (see Open questions, 4). Talent acquisition is in another domain of the same team, Human Resources; no context-map row links Membership & hiring to it (see Open questions).

## Roles

Candidates from the graph; none is agreed.

- Accountable: Management Team membership steward (`mgmt:role/management-membership-steward`).
- Contributing: none. The graph still relates the Management Team budget steward (`mgmt:role/management-budget-steward`) to this capability for "confirmation of the hire's fit with the team budget"; by the decision of 5 December 2026 there is no budget confirmation and no role confirms or approves the budget for a hire, so the team's budget role does not contribute to the hand-over (common entry, Roles). The graph relation is to be corrected.
- In `mgmt:journey/new-hire-employment`, stage 1, the People and pay framework steward receives the selected hire at [new-hire intake](new-hire-intake.md).

The steward is accountable for the hire being carried through; the choice of person is the team's.

## How it is done

Candidate, from the graph. Mode: AI-assisted, with a deterministic secondary mode. Provider: in-house. Reason given in the graph: "Procedure and budget checks are programmable, but a member carries the offer and the conversation with the candidate." The second half of that reason predates the decision of 4 December 2026 on who makes the offer; see Open questions. Its mention of budget checks predates the decision of 5 December 2026: no budget check or confirmation is part of this capability.

## Starts when

The Management Team has selected a person by consensus (`mgmt:journey/mgmt-member-hiring`, stage 6) and the selected hire is to be handed over for employment (same journey, stage 7).

## Ends when

The selected hire has been passed to Talent acquisition to be taken on (`mgmt:journey/new-hire-employment`, stage 1, "Receipt of the selected hire from the team"; `mgmt:journey/mgmt-member-hiring`, stage 7). Employment itself, and the hand-back of the person as an employee, are reached afterwards in Human Resources; the team then onboards the member ([New member onboarding](new-member-onboarding.md)).

## Exceptions

Settled by a source:

- **No selection by consensus.** Nobody is handed over: the Management Team makes its own collective decisions by consensus (Management domain map, Consensus decisions & escalation). A selection the team cannot reach by consensus goes to Business Support's coaching and then to the CEO or the CTO; what the CEO or the CTO decides is direction to the team, not its selection, and nobody is handed over on it alone: the team must first reach consensus on a person itself (decisions of 5 December 2026, Management domain map, Decisions from review). What happens if the team still cannot reach consensus is not recorded.
- **No budget confirmation.** None is a condition of the hand-over. The team's own check of the planned hire against its operating budget is made at stage 2, its result binds at the opening of the vacancy (stage 3: no vacancy is opened unless the hire fits the existing budget), and nobody confirms or approves it (decisions of 5 December 2026, same table).
- **A published condition of employment is not met.** The hire is declined at intake on that condition and on no other ground ([hire approval on published conditions only](../policies/hire-approval-on-published-conditions.md); the decision speaks of "the hire a team has selected"). What the team then does with its vacancy is open.
- **The role to be filled is a C-level role** (steward survey decision, Team Management 14, as corrected by Board answer 1, open register mgmt2-011, 10 December 2026). **A founder is not hired** ("We can't hire a founder. Founders found the company."). When a founder leaves, the board appoints the successor CEO or CTO; the appointment sits in Governance. The Management Team assists through its own hiring journey: it states the need, describes the role, and screens and proposes candidates, giving its view by consensus; the board chooses and appoints (Governance); the appointee then joins through the usual new-hire intake (Confirmation 1 of the second open register, 10 December 2026). `mgmt:journey/mgmt-member-hiring` has no founder-role branch, variant or deviation. This capability does not pass the appointee to intake: Board reporting (Governance) does, only for a successor CEO or CTO appointed by the board (second confirmation cycle, Q-018, 10 December 2026). For that case the team's budget check is information in its view to the board, not a gate, the role is described through Vacancy definition, and the team opens no vacancy on its own consensus (Q-019). For any other C-suite role, held as a regular team member, the team runs this hiring journey as for any member, within the role the board has set.

Not settled; each is an open question:

- The hire does not fit the hiring procedures or a published role and rate. The procedures are not defined. (Fit with the team's budget is no longer among these: it is settled above.)
- The selected person withdraws, or the team changes its selection after hand-over.

## Rules it depends on

- [Hiring within corporate procedures](../policies/hiring-within-corporate-procedures.md) (Management Team, draft): point 1 names the Management Team's own Membership & hiring.
- [Published roles and base pay](../policies/published-roles-and-base-pay.md) (Management Team, draft).
- [Hire approval on published conditions only](../policies/hire-approval-on-published-conditions.md) (Management Team, draft).
- [Only the Management Team ends employment](../invariants/only-management-ends-employment.md) (Management Team, draft).
- [Consensus, never voting](../../../product-team/knowledge-catalog/invariants/consensus-not-voting.md) (Product Team, draft). Linked, not copied. The entry is written for a Product Team; the operating-model sentence it rests on speaks of "teams", and the Management domain map says the Management Team decides by consensus. Its point 3 does **not** hold for the Management Team, whose deadlocks go to Business Support's coaching and then to the CEO or the CTO (Decisions from review). For a hiring decision, what the CEO or the CTO then decides is direction to the team; the team must still reach consensus itself (decision of 5 December 2026). The common version is in [Consensus decision-making (common)](common-consensus-decision-making.md); see Open questions.

## Used by

- `mgmt:journey/new-hire-employment`, stage 1, "Receipt of the selected hire from the team".
- `mgmt:journey/mgmt-member-hiring`, stage 7, "Hiring and employment of the selected person" (not taken through phase 5 yet). It is not used at stage 2: the budget check there is Operating budget planning's.
- `mgmt:journey/common-member-hiring`, stage 7 (`employment`), as the Management Team's filler of Hiring within corporate procedures (common).

## Specification

[`../specifications/team-hiring-within-procedures.feature`](../specifications/team-hiring-within-procedures.feature)

## Contract

[`../contracts/team-hiring-within-procedures.md`](../contracts/team-hiring-within-procedures.md) (draft)

## Open questions

1. **Who makes the offer to a person the Management Team has selected for itself.** The decision of 4 December 2026 puts the offer in Talent acquisition "on the team's selection", for "the person a team has selected"; the graph's mode reason for this capability still says "a member carries the offer". This entry follows the decision and gives the capability no offer. To confirm, and the graph's reason to be corrected.
2. **Approving the team's own hire.** At intake the Management Team approves a hire the Management Team itself selected. Whether the people who hold the intake roles may act on a hire of their own team, and how Governance's conflict-of-interest rule applies, is not recorded.
3. *Settled (Team Management 14, as corrected by Board answer 1, open register mgmt2-011):* see Exceptions; a founder is not hired. Confirmed on 10 December 2026 (second open register, Confirmation 1): the assisting steps are stating the need (Membership needs assessment), describing the role (Vacancy definition) and screening and proposing candidates (Member selection, with Business Support's candidate screening support), the team giving its view by consensus; the board chooses and appoints (Governance); the appointee joins through the usual new-hire intake. To be checked against Durion's founding documents once they are in the RAG. *Settled (second confirmation cycle, Q-018 and Q-019, 10 December 2026):* Board reporting passes the appointee to new-hire intake (`mgmt:capability/board-reporting` `precedes` `mgmt:capability/new-hire-intake`, only for a successor CEO or CTO appointed by the board), not this capability; the team's budget check takes part as information in the team's view to the board, not a gate, and a result of "does not fit" does not bind the board's choice; the role description and the stated need go to the board with the team's proposal of candidates (the `board-reporting` input "A matter for the board's approval"). Still open: who sets the base pay of a successor CEO or CTO role (`mgmt-human-resources`).
4. **Budget fit.** Settled; no longer open: there is no budget confirmation, the check of the planned hire against the team's budget is the team's own at stage 2 (Operating budget planning, not this capability), and a result of "does not fit" stops the vacancy, so nothing about the budget is a condition of the hand-over (decisions of 5 December 2026, Management domain map, Decisions from review). Still to be done in the graph: the capability's relation to Team budget & profit-share allocation and the budget steward's relation to the capability, both for a "confirmation", and the mode reason's "budget checks". Still open, and not about the team's budget: corporate personnel and budget procedures are not defined (Product Team domain map, open question 3), so a hire that does not fit them has no outcome.
5. **Boundary with Member selection.** The Management graph splits selection (`mgmt:capability/member-selection`, human-only) from hiring (this capability); the Product Team has one capability for both. Whether the split is intended is not stated.
6. **No context-map row** carries the selected hire from Membership & hiring (Team Management) to Talent acquisition (Human Resources). It crosses a domain boundary, where only agreed messages cross; the existing cross-domain contract covers Product Teams only. Settled; no longer open: the part of this question about a row for a budget confirmation from Team budget & profit-share allocation (there is no budget confirmation; decision of 5 December 2026).
7. **What is handed over** beyond the selected person's identity and the published role (new-hire intake entry, open question 4).
8. **Consensus rule for the Management Team.** No Management Team policy or invariant states it; the Product Team invariant is linked with the caveat above. Settled for hiring decisions (5 December 2026): the route is Business Support's coaching, then the CEO or the CTO, whose decision is direction to the team. Not recorded: what happens if the team still cannot reach consensus on a person after that.
9. **Role question, parked:** who holds the Management Team membership steward role (Management domain map, open question 7).
10. **Law.** Selection and hiring law (US federal first, then the states involved, which are not listed; Canada differs by province) is not restated here; evidence so far is in `bss:rag/research-note-selection-and-applicant-records`, at federal level only.
