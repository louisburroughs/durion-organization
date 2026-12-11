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
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Management 1)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Management 2)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Management 3)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Management 4)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (pt-124)
  - ontologies/management/domain-models/reviews/open-register-2/confirm-apply/BOARD-ANSWERS.md (C-02, C-06, C-32)
---

# Member selection and hiring

Selecting and hiring new members within corporate personnel and budget procedures. The team chooses who joins it; the selected person is then employed by Durion through the Management Team.

## Where it sits

Subdomain **Membership & hiring**, in the Product Team's **Management** domain. The subdomain says where the responsibility sits; it does not act.

The graph relates the capability to: Talent acquisition in the Management Team (hiring procedures; destination of hires), Candidate screening support in the Business Support Team (source of screened candidates), and the Product Team's own Team budget & P&L (budget the hire must fit). The context map also records the external party **Candidates** (applications, interviews, two-way), which reaches the team through an anti-corruption layer.

## Roles

All candidates from the graph; none is agreed.

- **Accountable:** Membership coordinator (`pt:role/membership-coordinator`).
- **Contributing:** Consensus facilitator (facilitation of the team's selection decision). The graph also lists the Team finance steward (check of the planned hire against the team's operating budget); that check is the team's own, made at stage 2 in Operating budget planning before the vacancy is opened, and is no condition of the selection or of the hand-over: there is no budget confirmation (decision of 5 December 2026, Management domain map, Decisions from review).
- **In the hiring journey, stage 6, from another team:** People-practice trainer (Business Support Team), through Hiring and interviewing training and materials.

The coordinator is accountable for the selection being carried through; the choice is the team's. The selection is always collective: it is never delegated to one member, the coordinator included (steward survey, Management 1, 7 December 2026).

Business Support equips the team before each hiring stage (aligned materials, training, preliminary screening, recruiting-partner sourcing) and takes no part in the selection; its roles are not roles of the selection. Recruiting-partner services reach the team in Membership & hiring: the team reads the fitting partners Business Support hands back, with both check results, for its own consensus on whether to use one, and buys a chosen partner through Outside service contracting (fourth open register, pt4-041). Any reference check the team makes is part of its own selection, not of Business Support's screening (steward survey, Management 4).

## How it is done

Candidate, from the graph: mode **AI-assisted**, provider **in-house**. Reason given there: "The team chooses who it will work with; AI helps prepare and compare, and automated hiring decisions may be restricted by law (jurisdiction to check)." The legal point is unverified; see Open questions.

## Starts when

In the hiring journey, at stage 6: a vacancy the team agreed by consensus to open has been opened within corporate hiring procedures (stage 3) and candidates are available to the team (stage 4), with or without Business Support's preliminary screening (stage 5). The consensus to open the vacancy is the only consensus before the selection; the need is not agreed by a consensus decision of its own (decision of 5 December 2026, Management domain map, Decisions from review).

The capability is used at two stages and fills two slots of the common shape: the selection (stage 6; [Member selection (common)](../../../management/knowledge-catalog/capabilities/common-member-selection.md)) and the hand-over of the selected hire for employment (stage 7; [Hiring within corporate procedures (common)](../../../management/knowledge-catalog/capabilities/common-hiring-within-corporate-procedures.md)). See Open questions on where the capability's boundary lies.

## Ends when

The team has selected a candidate by consensus and the selected hire is handed over to the Management Team for employment (journey stage 7: New-hire intake and Employment agreements), or the team has selected nobody. There is no budget condition on the hand-over (decision of 5 December 2026).

The hand-over carries no applicant record. It triggers a direct transfer of the selected person's applicant record from Business Support's Candidate screening support to Human Resources in the Management Team; the record never passes through the team's hand-over (steward survey, Management 3, 7 December 2026). Nothing crosses to Talent acquisition earlier, when the vacancy opens.

The journey's outcome, "the selected person is employed by Durion and is a member of the team", is reached after this capability ends and depends on Management Team capabilities.

## Exceptions

- **No consensus on a candidate.** Nobody is selected ([`../invariants/consensus-not-voting.md`](../invariants/consensus-not-voting.md)). The matter then goes first to Business Support's consensus facilitation and then, if still unresolved, by escalation to the Management Team (Governance). The outcome is not the team's selection: it only returns the matter to the team, as input, and the team must then reach consensus on a candidate itself before anyone is handed over for employment (decisions of 5 December 2026, Management domain map, Decisions from review; [Consensus decision-making](consensus-decision-making.md), Exceptions). How facilitation and escalation work, what happens if the team still cannot reach consensus, and whether the team may keep looking instead, are not recorded.
- **Business Support's screening and the team's view differ.** Screening is preliminary and at the team's request; the team makes the hiring decision. The team's request for screening or training is its own message (`request-screening`, `request-training`; open register 2, Q-112), and Candidate screening support is told, with the vacancy only, when the hiring has ended (`record-hiring-ended`; Q-113, confirmed by The Board on 10 December 2026, C-06).
- **The selected hire is declined at intake, or withdraws.** The journey returns to the selection (stage 6), and to sourcing (stage 4) if no candidate is left. Corporate personnel procedures bind at intake only once published as conditions of employment, so a decline at intake rests only on a published condition (steward survey, Management 2, 7 December 2026; decision of 4 December 2026). A result of "does not fit" from the team's budget check is not this capability's: it ends the hiring journey before the vacancy is opened, and the team may start again from the need.
- **The member comes from the Technical Team or by exchange.** Not this capability: see the candidate capabilities Technical Team member selection and Member exchange.
- **A new team's first members, or a team that has lost most of its people.** Not this capability: Product portfolio management forms or rebuilds the membership (domain map, Decisions from review).

## Rules it depends on

- [`../policies/team-selects-its-own-members.md`](../policies/team-selects-its-own-members.md)
- [`../invariants/consensus-not-voting.md`](../invariants/consensus-not-voting.md)
- Management Team: [`hiring-within-corporate-procedures`](../../../management/knowledge-catalog/policies/hiring-within-corporate-procedures.md), [`published-roles-and-base-pay`](../../../management/knowledge-catalog/policies/published-roles-and-base-pay.md), [`only-management-ends-employment`](../../../management/knowledge-catalog/invariants/only-management-ends-employment.md) (the limit of what the team's delegation covers)
- Business Support Team: [`screening-is-advisory`](../../../business-support/knowledge-catalog/policies/screening-is-advisory.md)

## Used by

- `pt:journey/member-hiring`, "Hiring a team member":
  - stage 6, Interviewing and selection of the candidate by the team
  - stage 7, Hand-over of the selected hire for employment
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

1. **Corporate personnel and budget procedures are not defined** (domain map, open question 3). Settled for this capability: they bind at intake only once published as conditions, and a decline at intake returns the journey to the selection (steward survey, Management 2). Still open: their content, which is parked as policy content.
2. **Boundary of the capability.** The graph description says "selecting and hiring", and the journey uses it at stage 6 (the selection) and stage 7 (the hand-over); the offer, the employment agreement and intake sit with the Management Team (stage 7). Does "hiring" here mean more than the selection decision and the hand-over? In particular, who makes the offer to the selected candidate? *Decided (4 December 2026):* the Management Team makes the offer, in Talent acquisition, on the team's selection (Product Team domain map, Decisions from review; `mgmt:capability/offer-of-employment`, candidate). *Decided (4 December 2026):* the Management Team may decline to employ a person the team has selected only where a published condition of employment is not met ([hire approval on published conditions only](../../../management/knowledge-catalog/policies/hire-approval-on-published-conditions.md)).
3. **Who interviews.** No source says whether every member, or members the team chooses, interview candidates, or what record of the interviews the team keeps and for how long. Retention of candidate records depends on Business Support's Records management & retention and on law (see the missing-evidence notes).
4. **AI assistance in comparing candidates.** The graph's mode reason says automated hiring decisions "may be restricted by law (jurisdiction to check)". No source is in the RAG. Until checked, the specification keeps the decision with the members and says nothing about what AI may do.
5. **Lawful selection criteria.** Anti-discrimination and related employment law binds the team's selection; no external constraint is recorded in any catalog yet, and which US states apply is unknown.
6. **Pay.** Whether the team has any say in a new member's pay beyond the published role and base pay is not recorded; that sits with the Management Team.
7. **Unsuccessful candidates.** The journey's stage 8 gives disposal of their records to Business Support; who tells them the outcome is not recorded.
8. **Role question, parked:** who holds the Membership coordinator role is a role question for the Management domain map's open questions.
9. Settled; no longer open: where a failed consensus on a candidate goes, and what the outcome yields. Business Support's consensus facilitation first, then escalation to the Management Team; the outcome only returns the matter to the team, as input, and nobody is handed over for employment on the outcome of an escalation alone (decisions of 5 December 2026; Exceptions). Settled 10 December 2026 (The Board, E-0 to E-3, third open register, superseding tech-066, Q-086, Q-087 and C-02 here, and C-32 as far as it concerned the board's answer): the Management Team decides an escalated matter; on a hiring decision its decision is input, not a decision for the team: the team must still reach consensus on the candidate itself, `record-team-selection` records only the team's own consensus, and nobody is handed over on the Management Team's input alone (E-2). A team never sends a matter to the board of directors. Settled (bss3-027): a hiring the team gives up with nobody selected ends with the existing `hiring-ended` event and the reason "given up with nobody selected", sent only once the team's consensus to end the hiring is in its decision record. Settled (K-04, 10 December 2026): no vacancy is opened and nobody is handed over until the team agrees; the team may withdraw the need (contract open question 9).
10. Settled; no longer open: no budget confirmation is a condition of the selection or of the hand-over; the budget check is the team's own check at stage 2 and nobody confirms or approves it (decision of 5 December 2026). Still open: the graph lists the Team finance steward as a contributing role of this capability; whether that stands is for the graph.
