---
id: pt:catalog/capability/technical-team-member-selection
status: accepted
steward: pt:role/membership-coordinator
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [pt:capability/technical-team-member-selection]
sources:
  - ontologies/product-team/knowledge-graph/graph.yaml
  - ontologies/product-team/domain-models/domain-map.md
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/product-team/domain-models/journey-map.md
  - ontologies/technical/domain-models/domain-map.md
  - ontologies/technical/domain-models/context-map.md
  - ontologies/technical/domain-models/journey-map.md
  - ontologies/management/domain-models/journey-map.md
  - ontologies/business-support/domain-models/journey-map.md
  - mgmt:rag/organizational-operating-model
---

# Technical Team member selection

Selecting members from those the Technical Team makes available for transfer. The team chooses; the person is already an employee of Durion, so nobody is hired.

## Where it sits

Subdomain **Membership & hiring**, in the Product Team's **Management** domain (the team's own self-management, not the Management Team). The subdomain says where the responsibility sits; it does not act.

The graph relates the capability to Advancement & transfer pathways in the Technical Team (source of members available for selection). The context map carries that as "members available for selection", into the Product Team.

## Roles

- **Accountable:** Membership coordinator (`pt:role/membership-coordinator`).
- **Contributing:** Consensus facilitator (`pt:role/consensus-facilitator`; facilitation of the team's selection decision).
- **From the Technical Team, in the journeys:** Talent pathway steward (`tech:role/talent-pathway-steward`), who makes members available and carries the transfer hand-over.

The coordinator is accountable for the selection being carried through; the choice is the team's.

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate, from the graph: mode **AI-assisted**, provider **in-house**. Reason given there: "Choosing a colleague from available transfers is a judgement of fit by members; AI can summarize skills and needs."

## Starts when

The team needs a member and the Technical Team has people available for transfer (trigger of `pt:journey/technical-team-member-selection`).

## Ends when

The team has selected, by consensus, one of the people made available, and the Technical Team has been told so that the transfer hand-over can start (`pt:journey/technical-team-member-selection`, stage 3: Member transfer handover, Technical Team); or the team has selected nobody.

The journey's outcome, "the transferred person is a member of the team", is reached after this capability ends: the hand-over sits in the Technical Team, and the person is brought into the team through [New member onboarding](new-member-onboarding.md).

## Exceptions

Settled by a recorded rule or decision:

- **No consensus on a person.** Nobody is selected and nobody moves; the matter stays undecided inside the team, Business Support can coach and advise, and an unresolved issue goes to the Management Team ([consensus, never voting](../invariants/consensus-not-voting.md), point 3). Selecting a Technical Team member is a hiring decision (fourth open register, pt4-037, 11 December 2026): consensus facilitation first, then escalation, and the Management Team's decision is input that returns the selection to the team; nothing is handed over until the team reaches consensus (K-03, K-04), and the member must also consent (C-29).
- **The selected member declines the move.** The team is told only that, with no reasons; the selection ends, nobody moves, and the team may select someone else (fourth open register, tech4-071).
- **A person the Technical Team has not made available.** Not selected through this capability: it selects "from those the Technical Team makes available".
- **A member made available whom no team selects.** The member stays in the Technical Team: moving needs a team to select the member (Technical Team domain map, Decisions from review, "Who decides a transfer?").
- **The member comes from outside Durion, or by exchange.** Not this capability: see [Member selection and hiring](member-selection-and-hiring.md) and the candidate capability Member exchange.
- **A new team's first members, or a team being rebuilt.** The members are chosen in Product portfolio management: see [Team rebuild cooperation](team-rebuild-cooperation.md).

Not settled; each is an open question:

- Two teams select the same member, or the Technical Team withdraws the member's availability.
- The transfer does not fit a transfer procedure, a published role or the team's budget.

## Rules it depends on

- [The team selects members from the Technical Team](../policies/team-selects-members-from-the-technical-team.md) (Product Team, draft; written with this entry).
- [Consensus, never voting](../invariants/consensus-not-voting.md) (Product Team, draft).
- [The team selects its own members](../policies/team-selects-its-own-members.md) (Product Team, draft): the same delegation, for a hire.
- [Only the Management Team ends employment](../../../management/knowledge-catalog/invariants/only-management-ends-employment.md) (Management Team, draft): a selection, or its absence, changes nobody's employment.

## Used by

- `bss:journey/new-team-hiring-readiness`, "Equipping a new or rebuilding team to hire", stage 5, Hiring decisions by the team.
- `pt:journey/technical-team-member-selection`, "Selecting a member from the Technical Team", stage 1 (Review of people available for transfer) and stage 2 (Selection of the member by the team).
- `tech:journey/transfer-to-product-team`, stage 3, Selection by the Product Team.
- `tech:journey/candidate-request-from-receiving-team`, stage 1, Receipt of the team's need.
- `tech:journey/advancement-criteria-setting`, stage 2, Consultation with selecting teams.
- `tech:journey/membership-adjustment-after-transfer`, stage 1, Notice of the selection.
- `mgmt:journey/employee-transfer-between-teams`, stage 1, Receipt of the agreed move.

## Specification

[`../specifications/technical-team-member-selection.feature`](../specifications/technical-team-member-selection.feature)

## Contract

[`../contracts/technical-team-member-selection.md`](../contracts/technical-team-member-selection.md) (draft)

## Open questions

1. **How a team selects a member from the Technical Team is not yet defined** (Product Team domain map, open question 3; gap on stage 1 of `pt:journey/technical-team-member-selection`). In particular: whether a stated membership need, a vacancy, a published role or the team's own budget check is a condition of the selection. The decisions of 5 December 2026 on the budget check and the vacancy speak of a hire.
2. **The member's own agreement.** Settled: the member must consent to the move (C-29) and may decline it (tech4-071, fourth open register). Whether the member takes part in the team's choice is not recorded; the Technical Team's hand-over is done "with the member".
3. **Settled: where a failed consensus goes** (pt4-037, fourth open register, 11 December 2026). A transfer selection is a hiring decision; see Exceptions.
4. **What the team is told about an available member**, what it may keep, and for how long. The Technical Team's hand-over "involves confidential development needs" (its graph); no agreed message says what reaches the selecting team before selection. No legal point is stated here: no source is in the RAG for an internal transfer (US federal law first, then the states involved, not listed; Canada differs by province).
5. **Role, pay and the employment record.** "Whether a transfer changes the member's role and pay, and how the Management Team records the change of team, is not stated" (gap in `tech:journey/transfer-to-product-team`, stage 7); no Human Resources capability receives a transfer explicitly (gap in `mgmt:journey/employee-transfer-between-teams`, stage 1).
6. **How the selection reaches the Technical Team.** The context-map row "members available for selection" runs into the Product Team only; nothing carries the selection back.
7. **What AI may do.** The graph has AI summarize skills and needs; no rule in a catalog says what AI may do in comparing people. The specification keeps the decision with the members.
8. **A new team with too few members to reach consensus:** who decides is not decided (gap on stage 5 of `bss:journey/new-team-hiring-readiness`).
9. **Role question, parked:** who holds the Membership coordinator role is a role question for the Management domain map's open questions.
