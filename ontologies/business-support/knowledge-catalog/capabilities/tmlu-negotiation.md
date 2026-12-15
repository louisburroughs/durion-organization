---
id: bss:catalog/capability/tmlu-negotiation
status: accepted
steward: bss:role/bss-tmlu-record-keeper
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [bss:capability/tmlu-negotiation]
sources:
  - mgmt:rag/organizational-operating-model
  - ontologies/business-support/domain-models/domain-map.md (Team Management; Coaching & Advice, "TMLU facilitation"; Decisions from review, "Who keeps TMLU records?")
  - ontologies/business-support/domain-models/context-map.md
  - ontologies/business-support/domain-models/journey-map.md
  - ontologies/business-support/knowledge-graph/graph.yaml
  - ontologies/technical/domain-models/journey-map.md
  - ontologies/management/domain-models/domain-map.md (Decisions from review, "Who owns the TMLU procedures?")
  - bss:catalog/contract/new-member-onboarding
  - bss:catalog/contract/tmlu-commitment-negotiation-support
  - bss:catalog/policy/tmlu-facilitation-holds-no-tmlu-record
  - pt:catalog/policy/team-keeps-its-own-tmlu-records
  - tech:catalog/contract/member-transfer-handover
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Team Management 5)
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Team Management 6)
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Team Management 7)
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Team Management 16)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (bss-118)
  - ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (bss2-001)
  - ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (tech2-017)
  - ontologies/management/domain-models/reviews/open-register-2/CONFIRMATIONS.md (point 16)
  - ontologies/management/domain-models/reviews/open-register-3/REVISIT.md (E-0 to E-3)
  - ontologies/management/domain-models/reviews/open-register-3/CONFIRMATIONS-3.md (K-05)
  - ontologies/management/domain-models/reviews/open-register-3/FINAL-SET.md (bss3-012, bss3-017)
  - mgmt:catalog/contract/governance-to-bss-responsibilities-tmlus-tmlu-procedures
---

# TMLU negotiation

Negotiating each member's Team Member Letter of Understanding (TMLU) with the rest of the team. In the journey *Transferring a member to the Business Support Team* it is where the member who has moved from the Technical Team negotiates a first TMLU with the Business Support Team.

## Where it sits

Subdomain **Responsibilities & TMLUs**, in the Business Support Team's **Team Management** domain ("Allocating responsibilities and negotiating, recording and reviewing each member's TMLU. The team keeps its own TMLU records", domain map). A subdomain says where the responsibility sits; it does not act.

The graph relates the capability to:

- TMLU facilitation (Coaching & Advice, Business Support Team): "facilitation of negotiation when asked".
- Governance (Management Team, Strategy & Governance): "the TMLU procedures".

Both now reach the team's own Responsibilities & TMLUs. The internal row "TMLU facilitation | Responsibilities & TMLUs | TMLU needs, negotiation and reviews for the team's own members, by a member not party" carries facilitation (Business Support context map). The row "Responsibilities & TMLUs | The TMLU procedures in force and their changes, from Governance" carries the procedures (Q-051 option B), realized by [`governance-to-bss-responsibilities-tmlus-tmlu-procedures`](../../../management/knowledge-catalog/contracts/governance-to-bss-responsibilities-tmlus-tmlu-procedures.md) (third open register, bss3-012 and bss3-017; open questions 3 and 4).

## Roles

- **Accountable:** Business Support TMLU record keeper (`bss:role/bss-tmlu-record-keeper`).
- **Contributing:** none recorded in the graph.
- **In `tech:journey/transfer-to-business-support`, stage 6:** Business Support membership coordinator (`bss:role/bss-membership-coordinator`) and Business Support TMLU record keeper.
- **In the Business Support journeys that use it:** the TMLU facilitator (`bss:role/tmlu-facilitator`) is named beside the record keeper; the role supports teams "without holding any TMLU record" (graph).

The member whose TMLU is negotiated and the rest of the team are Business Support Team members; no role in the graph stands for "a member", so none is named.

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate, from the graph: mode **human-only**; provider **in-house**. Reason given there: "A TMLU is a personal commitment negotiated between members; trust and confidentiality need people on both sides."

## Starts when

One of, from the journeys that use it:

- A new member has joined the Business Support Team and has been passed on from onboarding for the first TMLU (`bss:journey/new-member-onboarding`, stage 5, after the identification of needs at stage 3 and the allocation of first responsibilities at stage 4; open register 2, bss2-001; [New member onboarding](new-member-onboarding.md), "Ends when"). In `tech:journey/transfer-to-business-support`, stage 6, "Onboarding into the Business Support Team", the new member is one who has moved from the Technical Team with a handover.
- A review shows commitments that no longer fit (`bss:journey/tmlu-review-cycle`, stage 4).
- A commitment that is not being met is to be renegotiated (`bss:journey/unfulfilled-commitment-resolution`, stage 2), only after a TMLU review of it has been held (steward survey, Team Management 7, 7 December 2026).
- A member is to cover a responsibility (`bss:journey/key-person-cover-planning`, stage 2), or responsibilities have been reallocated after a change in services (`bss:journey/responsibility-reallocation`, stage 3).

## Ends when

The member and the rest of the team have negotiated the member's commitments, the team has agreed them by consensus, and the agreed commitments have been passed to TMLU record keeping (`bss:capability/tmlu-record-keeping`) to be recorded in the team's own TMLU records (`bss:journey/new-member-onboarding`, stage 5, "Negotiation and recording of the first TMLU"; outcome "a recorded first TMLU").

For a first TMLU, of a new or transferred member, the order is decided: first responsibilities are allocated by the team's consensus, then the first TMLU is negotiated and agreed by consensus, then recorded, all in Responsibilities & TMLUs (steward survey, Team Management 5, 7 December 2026). The Business Support journeys still put negotiation and recording in one stage, with no separate agreement stage (listed for the graph).

## Exceptions

Settled by a source:

- **No AI agent takes part.** The mode is human-only (graph, candidate). The operating model, as evidence only, says "AI must not make consequential personnel decisions".
- **The negotiation is not held in onboarding.** Onboarding "never allocates responsibilities and never negotiates, records or holds the content of a TMLU" (`bss:catalog/contract/new-member-onboarding`, guarantee 2).
- **The content of a TMLU stays in the team's own TMLU records.** "Each team keeps its own" (domain map, Decisions from review, "Who keeps TMLU records?"). Other capabilities learn only a fact about the negotiation.
- **Facilitation is never a condition of a TMLU.** The member and the team may negotiate without it (`bss:catalog/contract/tmlu-commitment-negotiation-support`, guarantee 5, promised to every team).
- **The procedures are not the team's.** The TMLU procedures sit in Governance, Management Team (Management domain map, Decisions from review, "Who owns the TMLU procedures?"). No catalog entry holds them.

Settled by the steward survey (7 December 2026):

- **A first TMLU is agreed by the team's consensus before it is recorded,** after the first responsibilities have been allocated by consensus, for a transferred member too (Team Management 5).
- **A transferred member's first TMLU the member and the team cannot agree does not undo the transfer.** The transfer stands; the TMLU goes to facilitation by a Coaching & Advice member who steps outside the debate, then to the Management Team for a decision, which cannot stand in for the member's own agreement: the TMLU is not agreed until the member agrees (K-05) (The Board, E-0 and E-2, 10 December 2026, replacing "Governance for a new perspective, then back to the team, which must agree it itself"); the transfer is reported with the TMLU marked pending (Team Management 6).
- **Renegotiation follows a held review.** A commitment missed by its agreed date is renegotiated only after a TMLU review of it has been held (Team Management 7).
- **A renegotiation after a held review needs the consensus of the member and the team,** as the first TMLU does, and is recorded in Responsibilities & TMLUs. If they cannot agree, the route is facilitation by a Coaching & Advice member who steps outside the debate, then the Management Team for a decision, which cannot stand in for the member's own agreement: the TMLU is not agreed until the member agrees (K-05); the consensus steward sends it and records the decision (open register, bss-118, as changed by The Board, E-0 to E-3, 10 December 2026).
- **Business Support may facilitate its own team's negotiation,** by a Coaching & Advice member not party to the matter, when the team asks; facilitation is still never a condition (Team Management 16).
- **A new hire's first TMLU the member and the team cannot agree follows the same route** and is not recorded until the matter is settled: facilitation by a Coaching & Advice member who steps outside the debate, then the Management Team for a decision; the TMLU is not agreed until the member agrees (K-05) (E-0 to E-3, which replace "then Governance, then back to the team"). Team Management 6 and bss-118 gave the route; the Business Support context map carries it for "a first TMLU" without limiting it to a transfer (internal row to Consensus facilitation & escalation support; Management Team row to Governance). Confirmed for `bss.undecided.own-tmlu-negotiation-not-concluded`, which is retired (open register 2, confirmation point 16). This rule is the Business Support Team's for its own members; Conflict 20 applies to the other teams, and the Technical Team keeps its own rule (The Board, answer 8, 10 December 2026; open register 2, tech2-017).

Not settled; each is an open question:

- What becomes of a transferred member's earlier TMLU with the Technical Team, and whether anything of it comes with the member.

## Rules it depends on

No new rule is written for this capability. It depends on:

- The decision "Who keeps TMLU records?" (Business Support domain map, Decisions from review) and "The same TMLU framework applies to every team" (domain map, Team Management). No catalog entry states the rule for the Business Support Team; the Product Team's is [The team keeps its own TMLU records](../../../product-team/knowledge-catalog/policies/team-keeps-its-own-tmlu-records.md) (draft), linked for comparison (parked).
- [TMLU facilitation holds no TMLU record](../policies/tmlu-facilitation-holds-no-tmlu-record.md) (Business Support Team, draft): it governs the facilitation side, should the team's own negotiation be facilitated.
- The TMLU procedures, in Governance (Management domain map); no catalog entry yet.
- [Transfer needs selection by the receiving team](../../../technical/knowledge-catalog/policies/transfer-needs-selection-by-the-receiving-team.md) (Technical Team, draft): a member arrives by transfer only when the Business Support Team has selected the member.

The operating model's section "Accountability through the TMLU" is evidence, not policy.

## Used by

- `tech:journey/transfer-to-business-support`, "Transferring a member to the Business Support Team", stage 6, Onboarding into the Business Support Team.
- Not taken through phase 5 yet: `bss:journey/new-member-onboarding` (stage 5), `bss:journey/tmlu-review-cycle` (4), `bss:journey/unfulfilled-commitment-resolution` (2), `bss:journey/key-person-cover-planning` (2), `bss:journey/responsibility-reallocation` (3), `bss:journey/tmlu-establishment-for-new-member` (3).

## Specification

[`../specifications/tmlu-negotiation.feature`](../specifications/tmlu-negotiation.feature)

## Contract

[`../contracts/tmlu-negotiation.md`](../contracts/tmlu-negotiation.md) (draft)

## Personal data

A member's TMLU, the commitments proposed and negotiated, and what is said in the negotiation are personal to the member and confidential to the team. They are held in the team's own TMLU records, in Responsibilities & TMLUs. What the Technical Team hands over about a transferred member (skills and remaining development needs) is held by the receiving team's Membership & hiring once handed over (`tech:catalog/contract/member-transfer-handover`). None is stored in this repository, and no individual TMLU is ever recorded here.

## Open questions

1. **What becomes of a transferred member's earlier TMLU.** No source says whether the member's TMLU with the Technical Team ends, stays closed in that team's records, or informs the first TMLU here. The Technical Team's contracts leave the same point open (membership change handling, open question 8).
2. Settled; no longer open: a transferred member's first responsibilities are allocated by the team's consensus before the first TMLU (steward survey, Team Management 5). `tech:journey/transfer-to-business-support`, stage 6, still uses no allocation capability (listed for the Technical Team's graph).
3. Settled; no longer open: Business Support may facilitate its own team's negotiation by a member not party to the matter (steward survey, Team Management 16), and the internal row "TMLU facilitation | Responsibilities & TMLUs" carries it (Business Support context map; third open register, bss3-017).
4. **The TMLU procedures.** They now reach Responsibilities & TMLUs on their own row and contract (`mgmt:catalog/contract/governance-to-bss-responsibilities-tmlus-tmlu-procedures`; Q-051 option B; bss3-012), but their content is not in a catalog. What they require of a negotiation (who takes part, how commitments are accepted, the review cadence) is Open.
5. **With whom the member negotiates.** The graph says "with the rest of the team"; the operating model says "with affected colleagues". Settled for a first TMLU: the team agrees it by consensus (steward survey, Team Management 5). Settled for a renegotiated TMLU too: it needs the consensus of the member and the team and is recorded in Responsibilities & TMLUs (open register, bss-118).
6. **What happens when the member and the rest of the team do not reach negotiated commitments.** Settled for a transferred member's first TMLU (steward survey, Team Management 6; Exceptions) and for a renegotiation (the same route; open register, bss-118). Settled since for a new hire's first TMLU (Exceptions; open register 2, confirmation point 16).
7. **Whether the handover of a transferred member's skills and remaining development needs bears on the commitments.** It reaches Membership & hiring, not Responsibilities & TMLUs; no source says it is used in the negotiation.
8. **Which law applies to a TMLU as an employment record**, and whether negotiated commitments bear on the employment agreement when an employee moves between teams: none is stated. US federal law first, then the states involved, which are not listed; Canada differs by province. The RAG holds no source.
9. **Role question, parked:** who holds the Business Support TMLU record keeper role is a role question for the Management domain map's open questions.
