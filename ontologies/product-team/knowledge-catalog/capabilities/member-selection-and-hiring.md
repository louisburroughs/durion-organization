---
id: pt:catalog/capability/member-selection-and-hiring
status: draft
steward: TBD
version: 0.1.0
graph_nodes: [pt:capability/member-selection-and-hiring]
sources:
  - mgmt:rag/organizational-operating-model
  - ontologies/product-team/domain-models/domain-map.md
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/product-team/domain-models/journey-map.md
  - ontologies/management/domain-models/domain-map.md
  - ontologies/business-support/domain-models/domain-map.md
  - bss:rag/research-note-selection-and-applicant-records
---

# Member selection and hiring

Selecting and hiring new members within corporate personnel and budget procedures. The team chooses who joins it; the selected person is then employed by Durion through the Management Team.

## Where it sits

Subdomain **Membership & hiring**, in the Product Team's **Management** domain. The subdomain says where the responsibility sits; it does not act.

The graph relates the capability to: Talent acquisition in the Management Team (hiring procedures; destination of hires), Candidate screening support in the Business Support Team (source of screened candidates), and the Product Team's own Team budget & P&L (budget the hire must fit). The context map also records the external party **Candidates** (applications, interviews, two-way), which reaches the team through an anti-corruption layer.

## Roles

All candidates from the graph; none is agreed.

- **Accountable:** Membership coordinator (`pt:role/membership-coordinator`).
- **Contributing:** Team finance steward (check of the planned hire against the team's operating budget); Consensus facilitator (facilitation of the team's selection decision).
- **In the hiring journey, stage 5, from another team:** People-practice trainer (Business Support Team), through Hiring and interviewing training and materials.

The coordinator is accountable for the selection being carried through; the choice is the team's.

## How it is done

Candidate, from the graph: mode **AI-assisted**, provider **in-house**. Reason given there: "The team chooses who it will work with; AI helps prepare and compare, and automated hiring decisions may be restricted by law (jurisdiction to check)." The legal point is unverified; see Open questions.

## Starts when

In the hiring journey, at stage 5: a vacancy has been opened within corporate hiring procedures (stage 3) and candidates are available to the team, with or without Business Support's preliminary screening (stage 4).

The graph description also covers "hiring" more widely than stage 5; see Open questions on where the capability's boundary lies.

## Ends when

The team has selected a candidate by consensus and the selected hire is handed over to the Management Team for employment (journey stage 6: New-hire intake and Employment agreements), or the team has selected nobody.

The journey's outcome, "the selected person is employed by Durion and is a member of the team", is reached after this capability ends and depends on Management Team capabilities.

## Exceptions

- **No consensus on a candidate.** Nobody is selected ([`../invariants/consensus-not-voting.md`](../invariants/consensus-not-voting.md)). What the team does next (keep looking, ask Business Support for facilitation, escalate) is not recorded for hiring specifically.
- **Business Support's screening and the team's view differ.** Screening is preliminary and at the team's request; the team makes the hiring decision.
- **The hire does not fit corporate personnel and budget procedures.** The delegation holds only within those procedures. They are not yet defined (domain map, open question 3), so what happens is undecided.
- **The member comes from the Technical Team or by exchange.** Not this capability: see the candidate capabilities Technical Team member selection and Member exchange.
- **A new team's first members, or a team that has lost most of its people.** Not this capability: Product portfolio management forms or rebuilds the membership (domain map, Decisions from review).

## Rules it depends on

- [`../policies/team-selects-its-own-members.md`](../policies/team-selects-its-own-members.md)
- [`../invariants/consensus-not-voting.md`](../invariants/consensus-not-voting.md)
- Management Team: [`hiring-within-corporate-procedures`](../../../management/knowledge-catalog/policies/hiring-within-corporate-procedures.md), [`published-roles-and-base-pay`](../../../management/knowledge-catalog/policies/published-roles-and-base-pay.md), [`only-management-ends-employment`](../../../management/knowledge-catalog/invariants/only-management-ends-employment.md) (the limit of what the team's delegation covers)
- Business Support Team: [`screening-is-advisory`](../../../business-support/knowledge-catalog/policies/screening-is-advisory.md)

## Used by

- `pt:journey/member-hiring`, "Hiring a team member", stage 5, Interviewing and selection of the candidate by the team.
- `pt:journey/key-person-dependency-reduction`, stage 5 (not taken through phase 5 yet).

## Specification

[`../specifications/member-selection-and-hiring.feature`](../specifications/member-selection-and-hiring.feature)

## Contract

[`../contracts/member-selection-and-hiring.md`](../contracts/member-selection-and-hiring.md) (draft)

## Evidence

Outside evidence gathered on 4 December 2026 (how-to step 17), at US federal and Canadian federal level only. Evidence is not policy: nothing below is a rule for Durion until a catalog entry states it.

- [`bss:rag/research-note-selection-and-applicant-records`](../../../business-support/rag/sources/research-notes/selection-and-applicant-records.md): research note on selection of candidates and applicant records, with its sources listed in the Business Support RAG manifest.

Still missing: the US states and Canadian provinces involved, so no state, provincial or local rule is covered.

## Open questions

1. **Corporate personnel and budget procedures are not defined** (domain map, open question 3). No scenario covers a hire that does not fit them, or who says that it does not.
2. **Boundary of the capability.** The graph description says "selecting and hiring", but the journey uses it only at stage 5; the offer, the employment agreement and intake sit with the Management Team (stage 6). Does "hiring" here mean more than the selection decision and the hand-over? In particular, who makes the offer to the selected candidate? *Decided (4 December 2026):* the Management Team makes the offer, in Talent acquisition, on the team's selection (Product Team domain map, Decisions from review; `mgmt:capability/offer-of-employment`, candidate). *Decided (4 December 2026):* the Management Team may decline to employ a person the team has selected only where a published condition of employment is not met ([hire approval on published conditions only](../../../management/knowledge-catalog/policies/hire-approval-on-published-conditions.md)).
3. **Who interviews.** No source says whether every member, or members the team chooses, interview candidates, or what record of the interviews the team keeps and for how long. Retention of candidate records depends on Business Support's Records management & retention and on law (see the missing-evidence notes).
4. **AI assistance in comparing candidates.** The graph's mode reason says automated hiring decisions "may be restricted by law (jurisdiction to check)". No source is in the RAG. Until checked, the specification keeps the decision with the members and says nothing about what AI may do.
5. **Lawful selection criteria.** Anti-discrimination and related employment law binds the team's selection; no external constraint is recorded in any catalog yet, and which US states apply is unknown.
6. **Pay.** Whether the team has any say in a new member's pay beyond the published role and base pay is not recorded; that sits with the Management Team.
7. **Unsuccessful candidates.** The journey's stage 7 gives disposal of their records to Business Support; who tells them the outcome is not recorded.
8. **Role question, parked:** who holds the Membership coordinator role is a role question for the Management domain map's open questions.
