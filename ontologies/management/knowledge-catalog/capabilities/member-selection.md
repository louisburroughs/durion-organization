---
id: mgmt:catalog/capability/member-selection
status: accepted
steward: mgmt:role/management-membership-steward
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [mgmt:capability/member-selection]
sources:
  - ontologies/management/knowledge-graph/graph.yaml
  - ontologies/management/domain-models/domain-map.md
  - ontologies/management/domain-models/context-map.md
  - ontologies/management/domain-models/journey-map.md
  - mgmt:catalog/capability/common-member-selection
  - mgmt:catalog/specification/common-member-selection
  - mgmt:catalog/contract/common-member-selection
  - ontologies/management/domain-models/decisions-steward-survey.md (Team Management 14)
  - ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (mgmt2-011)
  - ontologies/management/domain-models/reviews/open-register-2/CONFIRMATIONS.md (point 1)
  - ontologies/management/domain-models/reviews/open-register-3/FINAL-SET.md (bss3-028, tech3-037, A9, P-28)
  - ontologies/management/domain-models/reviews/open-register-4/FINAL-SET.md (mgmt4-043, tech4-069, R-03)
---

# Member selection

Selecting who joins the Management Team as one of its own members. The team chooses the person; the selected person is then handed over to be employed by the corporation ([Team hiring within procedures](team-hiring-within-procedures.md)).

This is a **binding entry**. The capability fills a slot of the common shape *Hiring a team member* (`mgmt:journey/common-member-hiring`); the slot's files govern, and this entry adds only what is the Management Team's own.

## Where it sits

Subdomain **Membership & hiring**, in the Management Team's **Team Management** domain. The subdomain says where the responsibility sits; it does not act.

The graph relates the capability to one other subdomain: **Candidate screening support** (Business Support Team), "preliminary candidate screening".

## Roles

- **Accountable:** Management Team membership steward (`mgmt:role/management-membership-steward`).
- **Contributing:** Management Team consensus facilitator (`mgmt:role/management-consensus-facilitator`): "Facilitation of the team's consensus decision on the selected member".
- **In the hiring journey, stage 6:** the same two roles are the stage's roles.

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate, from the graph: mode **human-only**; provider **in-house**. Reason given there: "Choosing a peer who will share consensus authority is a trust judgement; automated selection may also be restricted by law (jurisdiction to check)."

The mode is the filler's, not the slot's: a slot has no mode. The law the reason points to is not in the RAG and is not stated here (open question 3).

## Fills the slot

`mgmt:capability/member-selection` `is_a` `mgmt:capability/common-member-selection`. These govern:

- Entry: [Member selection (common)](common-member-selection.md)
- Specification: [`common-member-selection.feature`](../specifications/common-member-selection.feature)
- Contract: [`common-member-selection.md`](../contracts/common-member-selection.md) (draft)

This capability has no specification or contract of its own. It has one tool design of its own, [`member-selection.yaml`](../../tools/operations/member-selection.yaml), holding only the two requests for screening and training (fourth open register mgmt4-043). The slot's starts, ends, exceptions and rules are not restated here.

## This team's bindings

| In the slot | In the Management Team |
| --- | --- |
| "The team" | The Management Team, selecting one of its own members. |
| The team's membership role (accountable) | Management Team membership steward (`mgmt:role/management-membership-steward`), which the graph has this capability `owned_by`. |
| The team's consensus role (contributing) | Management Team consensus facilitator (`mgmt:role/management-consensus-facilitator`), which `relates_to` this capability. |
| The team's members (deciding) | The members of the Management Team. No graph role stands for "a member". |
| "The team's selection" | *Team's selection* (Management glossary). |
| The roles behind preliminary screening, on request | Business Support's Candidate screening support (`bss:subdomain/candidate-screening-support`); the journey's stage 5 lists the Candidate screener (`bss:role/candidate-screener`). |
| Where a selection without consensus goes | As the slot states for the Management Team's own hires: Own-deadlock handling (`mgmt:capability/own-deadlock-handling`), in Consensus decisions & escalation. |
| The next slot (the hand-over for employment) | Team hiring within procedures (`mgmt:capability/team-hiring-within-procedures`), same subdomain. The Management graph keeps selection and hand-over as two capabilities, as the shape has two slots. |
| Stage 6 (`selection`) | `mgmt:journey/mgmt-member-hiring`, stage 6, "Selection of the new member by consensus". |

Other Management Team capabilities it meets, from the graph (same journey stage; the graph's one typed edge is Decision conflict handling `parallel_with` this capability):

- **Consensus decision-making** (`mgmt:capability/consensus-decision-making`), stage 6: the team's decision on the candidates.
- **Decision conflict handling** (`mgmt:capability/decision-conflict-handling`), stage 6: see Recorded differences.
- **Vacancy definition** (`mgmt:capability/vacancy-definition`), stage 3, before it; **Team hiring within procedures**, stage 7, after it.

## Recorded differences

None in the journey's `props.deviations` is a difference of this capability: the slot is filled as written.

One recorded difference touches the stage it is used in:

- **Stage 6 adds Decision conflict handling** (`mgmt:capability/decision-conflict-handling`). Reason: "The team's own capability, used in this stage alongside the shape's." Decision: "Deliberate difference: Management domain map, Decisions from review, 5 December 2026." A member's personal stake in a candidate is handled there ([Decision conflict handling](decision-conflict-handling.md)); the slot leaves that case open (slot entry, open question 4).

## Used by

- `mgmt:journey/mgmt-member-hiring`, "Hiring a Management Team member", stage 6, Selection of the new member by consensus.

## Personal data

As the slot's entry says: who the candidates are, what the team learned of them and who was selected are personal data, held in the team's own records in Membership & hiring. Nothing about a person is stored in this repository.

## Open questions

The slot's open questions apply and are not repeated. The Management Team's own:

1. *Settled (Team Management 14, as corrected by Board answer 1, open register mgmt2-011, 10 December 2026):* a founder is not hired. When a founder leaves, the board appoints the successor CEO or CTO (in Governance); the Management Team assists through this hiring journey and gives the board its view, and the board, not the team, makes the appointment. The journey has no founder-role branch, variant or deviation. For any other C-suite role, held as a regular team member, the team selects by consensus as for any member, within a role the board has set. Confirmed on 10 December 2026 (second open register, Confirmation 1): screening and proposing candidates is one of the assisting steps; the team proposes candidates to the board and gives its view by consensus, and that proposal is the hand-over; the board chooses and appoints (Governance). To be checked against the founding documents once they are in the RAG.
2. *Decided (third open register bss3-028, 10 December 2026):* as in the Product Team (Q-112), the team asks for screening and for training from its own selection capability, with its own events (`request-screening`, `request-training`), on new rows from Membership & hiring to Business Support's Candidate screening support and to People-practice training & materials; Business Support approves nothing about the request, and screening stays advisory. Carried through (fourth open register mgmt4-043 (a)): `member-selection.yaml` holds `mgmt:operation/member-selection/request-screening` and `request-training`, caller the Management Team membership steward, mode and provider the filler's (human-only, in-house). The proposed events `mgmt:event/member-selection/screening-requested` and `training-requested` are written once Business Support's cross-domain contracts for the two rows exist (W row bss4-014).
3. **Law on automated selection.** The graph's mode reason says automated selection "may also be restricted by law (jurisdiction to check)". No source for it is in the RAG (United States: federal law and the states involved, which are not listed; Canada differs by province). Evidence needed; no law is stated here.
4. **Who gives direction on a deadlocked selection:** the CEO or the CTO; which of them is not set for a hire ([Consensus decision-making](consensus-decision-making.md), open question 4). Weight no longer decides whether a matter is referred: every matter coaching did not resolve may be (The Board, P-28, 10 December 2026).
5. **Role question, parked:** who holds the Management Team membership steward role (Management domain map, open question 7).
6. **Hiring decision still without consensus after direction.** On the Management Team's own matters, a matter still without consensus after the CEO's or the CTO's direction goes to Durion's board of directors (D-02, kept by The Board's escalation answers E-1 and E-3, 10 December 2026); on a hiring decision the board's answer is direction only (C-32). *Settled (fifth open register mgmt5-021):* if the team still cannot agree, the matter stays with the team: no candidate is selected or handed over until it agrees, and it may withdraw the need ([Own-deadlock handling](own-deadlock-handling.md), guarantee 17). A hiring decision is the choice of a candidate for a vacancy that already exists; the decision to open the vacancy is a separate decision, blocked by its own lack of consensus (The Board, L-29, 11 December 2026).
7. **A move into the Management Team** (third open register tech3-037 and conflict A9, 10 December 2026): where such a move is agreed, the receiver of a Technical Team member's move is this team's Membership & hiring, and the move is this team's own selection with the member's consent (C-29). Settled (The Board, K-26, 10 December 2026): a Technical Team member may move into the Management Team, through the Management Team's own hiring like any other candidate. *Settled (The Board, R-03, mgmt4-075, 11 December 2026):* the Management Team membership steward is accountable for receiving the Technical Team's hand-over, as a candidate for Member selection; the Management Team consensus facilitator contributes (the team's consensus on the selection). After selection and the member's consent, the hand-over of skills and remaining development needs is read in [New member onboarding](new-member-onboarding.md) (fourth open register tech4-069).
