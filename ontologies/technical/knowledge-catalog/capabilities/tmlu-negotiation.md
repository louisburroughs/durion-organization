---
id: tech:catalog/capability/tmlu-negotiation
status: draft
steward: TBD
version: 0.1.0
graph_nodes: [tech:capability/tmlu-negotiation]
sources:
  - mgmt:rag/organizational-operating-model
  - ontologies/technical/domain-models/domain-map.md
  - ontologies/technical/domain-models/context-map.md
  - ontologies/technical/domain-models/journey-map.md
  - ontologies/technical/knowledge-graph/graph.yaml
  - ontologies/business-support/domain-models/domain-map.md
  - ontologies/business-support/domain-models/context-map.md
  - ontologies/management/domain-models/domain-map.md
  - pt:catalog/policy/team-keeps-its-own-tmlu-records
  - mgmt:catalog/capability/common-consensus-decision-making
  - ontologies/technical/domain-models/decisions-steward-survey.md (Team Management 1)
  - ontologies/technical/domain-models/decisions-steward-survey.md (Team Management 9)
  - ontologies/technical/domain-models/decisions-steward-survey.md (Team Management 10)
  - ontologies/technical/domain-models/decisions-steward-survey.md (Talent Development 7)
  - ontologies/technical/domain-models/decisions-steward-survey.md (Talent Development 9)
  - ontologies/technical/domain-models/decisions-steward-survey.md (Talent Development other 12)
  - ontologies/management/domain-models/reviews/survey-knock-on/conflicts/OUTCOME.md (conflict 20)
  - ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (tech2-017)
---

# TMLU negotiation

Negotiating each member's Team Member Letter of Understanding (TMLU) with the team. In *Onboarding and assessing a new hire placed in the Technical Team* it is where the new member's first TMLU is negotiated, once the member's first responsibilities are allocated.

## Where it sits

Subdomain **Responsibilities & TMLUs**, in the Technical Team's **Team Management** domain ("negotiating, recording and reviewing each member's TMLU. The team keeps its own TMLU records", Technical domain map). The subdomain says where the responsibility sits; it does not act.

The graph relates the capability to Business Support's TMLU facilitation: "facilitation of TMLU conversations on request". The Technical Team context map has no row for it, and the Business Support context map lists "TMLU negotiation & reviews" with Product Teams only (Open questions 3).

## Roles

All candidates from the graph; none is agreed.

- **Accountable:** TMLU steward (`tech:role/tmlu-steward`).
- **Contributing:** Consensus facilitator (`tech:role/consensus-facilitator`): "Facilitation of the team's side of each negotiation".
- **In `tech:journey/new-hire-onboarding-and-assessment`, stage 7:** TMLU steward and Business Support's TMLU facilitator (`bss:role/tmlu-facilitator`), who supports teams "without holding any TMLU record" (Business Support graph).

The member whose TMLU is negotiated, and the colleagues the commitments affect, are Technical Team members; no role in the graph stands for "a member", so none is named.

## How it is done

Candidate, from the graph: mode **human-only**; provider **in-house**. Reason given there: "A TMLU is a personal commitment negotiated between a member and the team; it needs trust and confidentiality between people."

## Starts when

One of, from the journeys that use it:

- A person joins the Technical Team as a member (`tech:journey/first-tmlu-agreement`, trigger). In `tech:journey/new-hire-onboarding-and-assessment` (stage 7, "First responsibilities and TMLU") it starts when the new member's first responsibilities have been allocated.
- A review shows that a member's responsibilities have changed (`tech:journey/tmlu-review-cycle`, stage 3).
- A commitment is to be renegotiated after a shortfall (`tech:journey/tmlu-commitment-shortfall`, stage 4).

## Ends when

The member and the team have negotiated the commitments of the member's TMLU, and the negotiated commitments are ready for the team's agreement. The team's agreement and the recording of the TMLU are separate capabilities, used after it in `tech:journey/first-tmlu-agreement`: [Consensus decision-making](consensus-decision-making.md) (stage 3, "Team agreement of the TMLU") and TMLU record keeping (`tech:capability/tmlu-record-keeping`, stage 4). Neither is a stage of the onboarding journey, which hands on to "Technical Team Team Management: responsibilities and TMLU journey".

*Proposed:* "ready for the team's agreement" as the end point; it is the shape the two journeys give, and no source states it in one sentence.

## Exceptions

Settled by a source:

- **No AI agent takes part.** The mode is human-only (graph, candidate). The operating model, as evidence only, says "AI must not make consequential personnel decisions".
- **Facilitation is on request, and the record stays with the team.** Business Support's TMLU facilitation supports the conversation when the team asks (graph relation) and holds no TMLU record ("Teams keep their own TMLU records; Business Support does not hold them", Business Support domain map).
- **The content of a TMLU stays in the team's own records** ([The team keeps its own TMLU records](../../../product-team/knowledge-catalog/policies/team-keeps-its-own-tmlu-records.md); Technical domain map). Other capabilities learn only a fact about the negotiation, never its content.
- **The procedures are not the team's.** The TMLU procedures sit in Governance, Management Team (Management domain map, Decisions from review, "Who owns the TMLU procedures?"). No catalog entry holds them yet; the operating model's template says "review cadence and acceptance procedures to be ratified". Governance will record them in the Management catalog and tell the team's Responsibilities & TMLUs directly; it has no part in a first TMLU (Technical decisions from the steward survey, Team Management 10).
- **First TMLUs now.** The team may agree and record first TMLUs before the procedures are in force, with Business Support's TMLU facilitation when it asks; a TMLU agreed now stands and is reviewed against the procedures at its next review (Team Management 9).
- **Who agrees.** A TMLU needs the agreement of those affected (the member and affected colleagues); whole-team consensus in Consensus decisions & escalation is kept for a dispute (Team Management 1). Allocation comes first; a TMLU or commitment change is negotiated with the member and affected colleagues and then recorded in Responsibilities & TMLUs (Talent Development other 12).
- **A placed person is a member once admitted.** A person the Management Team places is a member, and has a TMLU negotiated, only once the Technical Team has admitted the person by consensus (Talent Development 7).
- **The development plan is an input to the first TMLU.** The member and affected colleagues weigh the plan's goals, which limit the first commitments; the matched mentor may advise; the stage requires the plan and mentor matching (Talent Development 9).
- **No negotiated commitments, and renegotiation: the Technical Team keeps its own rule.** A renegotiation after a held TMLU review needs the agreement of those affected (the member and affected colleagues), recorded in TMLU record keeping, with whole-team consensus only for a dispute. When the member and the team do not reach negotiated commitments, nothing stands as the member's TMLU; a dispute the team cannot settle follows the Technical route: Business Support's consensus facilitation (a Coaching & Advice member, outside the debate, helps the team reach consensus), then the Management Team for a decision, which binds the team only on a decision that belongs to it, once facilitation has also failed (The Board, K-03); the decision cannot stand in for a member's own agreement to a TMLU, which is not agreed until the member agrees (K-05); the team never sends the matter to the board of directors itself (The Board's escalation answers E-0 to E-3, 10 December 2026, `open-register-3/REVISIT.md`, which supersede the route's last steps in open register 2, tech2-017, and open register tech-066; conflict 20; Team Management 1 and 3). Business Support's rule for its own members (bss-118) does not apply here (Board answer 8).

## Rules it depends on

No rule in the Technical Team's catalog governs this capability, and none was written.

- [The team keeps its own TMLU records](../../../product-team/knowledge-catalog/policies/team-keeps-its-own-tmlu-records.md) (Product Team catalog). The Technical domain map states the same for this team; whether the Technical Team needs its own entry is parked (Open questions 8).
- The TMLU procedures, in Governance (Management domain map); no catalog entry yet.
- Consensus, for the team's agreement that follows: the slot's files govern, [Consensus decision-making (common)](../../../management/knowledge-catalog/capabilities/common-consensus-decision-making.md).

The operating model's section "Accountability through the TMLU" ("Members propose what they will contribute and agree expectations with affected colleagues") is evidence, not policy.

## Used by

- `tech:journey/new-hire-onboarding-and-assessment`, "Onboarding and assessing a new hire placed in the Technical Team", stage 7, First responsibilities and TMLU.
- Other journeys in the graph, not taken through phase 5 yet: `tech:journey/first-tmlu-agreement` (stage 2), `tech:journey/tmlu-review-cycle` (3), `tech:journey/tmlu-commitment-shortfall` (4); Business Support's `bss:journey/tmlu-establishment-for-new-member` (3). The full list is in [`../../domain-models/journey-map.md`](../../domain-models/journey-map.md).

## Specification

[`../specifications/tmlu-negotiation.feature`](../specifications/tmlu-negotiation.feature)

## Contract

[`../contracts/tmlu-negotiation.md`](../contracts/tmlu-negotiation.md) (draft)

## Personal data

A member's TMLU, the commitments proposed and negotiated, and what is said in the negotiation are personal to the member and confidential to the team. They are held in the team's own TMLU records, in Responsibilities & TMLUs; none is stored in this repository, and no individual TMLU is ever recorded here.

## Open questions

1. *Closed (Talent Development 7):* a placed new hire is a member only once the Technical Team admits the person by consensus. Which Membership & hiring capability records the admission is still to be named in the graph.
2. *Closed (Talent Development 9):* the development plan is an input to the first TMLU; its goals limit the first commitments and the mentor may advise. Whether a person in development has a full TMLU from the start is not stated.
3. **No context-map row carries Business Support's facilitation to the Technical Team yet.** Decided (Team Management 9): a row in both teams' maps; it waits for pass 2. No cross-domain contract was written.
4. *Closed (Team Management 1, 7 December 2026):* the member and affected colleagues agree a TMLU; whole-team consensus only for a dispute. `tech:journey/first-tmlu-agreement` still has a separate "Team agreement of the TMLU" stage, which this changes (see the survey knock-on notes).
5. *Closed (open register 2, tech2-017):* when the member and the team do not reach negotiated commitments, a dispute goes to the team's consensus and, if the team cannot settle it, follows the Technical route (Business Support's consensus facilitation, then the Management Team for a decision, which binds the team only on a decision that belongs to it, once facilitation has also failed (The Board, K-03); E-0 to E-3, 10 December 2026); see Exceptions.
6. **Where the journey's stage 7 ends.** The onboarding journey uses allocation and negotiation only; agreement and recording are in `tech:journey/first-tmlu-agreement`. The two journeys overlap at this stage.
7. **Which law applies to a TMLU as an employment record**, and whether negotiated commitments bear on the employment agreement: none is stated. US federal law first, then the states involved, which are not listed; Canada differs by province. The RAG holds no source.
8. **Whether "the team keeps its own TMLU records" gets a Technical Team catalog entry**, or one entry for every team in the Management catalog.
9. **Role question, parked:** who holds the TMLU steward role is a role question for the Management domain map's open questions.
