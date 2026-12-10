---
id: mgmt:catalog/capability/member-selection
status: draft
steward: TBD
version: 0.1.0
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
---

# Member selection

Selecting who joins the Management Team as one of its own members. The team chooses the person; the selected person is then handed over to be employed by the corporation ([Team hiring within procedures](team-hiring-within-procedures.md)).

This is a **binding entry**. The capability fills a slot of the common shape *Hiring a team member* (`mgmt:journey/common-member-hiring`); the slot's files govern, and this entry adds only what is the Management Team's own. Nothing here is agreed until its steward approves it.

## Where it sits

Subdomain **Membership & hiring**, in the Management Team's **Team Management** domain. The subdomain says where the responsibility sits; it does not act.

The graph relates the capability to one other subdomain: **Candidate screening support** (Business Support Team), "preliminary candidate screening".

## Roles

Candidates from the graph; none is agreed.

- **Accountable:** Management Team membership steward (`mgmt:role/management-membership-steward`).
- **Contributing:** Management Team consensus facilitator (`mgmt:role/management-consensus-facilitator`): "Facilitation of the team's consensus decision on the selected member".
- **In the hiring journey, stage 6:** the same two roles are the stage's roles.

## How it is done

Candidate, from the graph: mode **human-only**; provider **in-house**. Reason given there: "Choosing a peer who will share consensus authority is a trust judgement; automated selection may also be restricted by law (jurisdiction to check)."

The mode is the filler's, not the slot's: a slot has no mode. The law the reason points to is not in the RAG and is not stated here (open question 3).

## Fills the slot

`mgmt:capability/member-selection` `is_a` `mgmt:capability/common-member-selection`. These govern:

- Entry: [Member selection (common)](common-member-selection.md)
- Specification: [`common-member-selection.feature`](../specifications/common-member-selection.feature)
- Contract: [`common-member-selection.md`](../contracts/common-member-selection.md) (draft)

This capability has no specification, contract or tool design of its own. The slot's starts, ends, exceptions and rules are not restated here.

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

Other Management Team capabilities it meets, from the graph (same journey stage; the Management graph holds no typed edge from or to this capability):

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
2. **No context-map row** carries candidates, Business Support's preliminary screening or hiring and interviewing training to the Management Team's own Membership & hiring. The existing rows with the Business Support Team name Talent acquisition and Product Teams' hiring decisions.
3. **Law on automated selection.** The graph's mode reason says automated selection "may also be restricted by law (jurisdiction to check)". No source for it is in the RAG (United States: federal law and the states involved, which are not listed; Canada differs by province). Evidence needed; no law is stated here.
4. **Who gives direction on a deadlocked selection:** the CEO or the CTO, by "the domain the matter belongs to and how weighty it is"; neither is set for a hire ([Consensus decision-making](consensus-decision-making.md), open question 4).
5. **Role question, parked:** who holds the Management Team membership steward role (Management domain map, open question 7).
