---
id: tech:catalog/capability/tmlu-review
status: accepted
steward: tech:role/tmlu-steward
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [tech:capability/tmlu-review]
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
  - bss:catalog/policy/tmlu-facilitation-holds-no-tmlu-record
  - mgmt:catalog/policy/published-roles-and-base-pay
  - tech:catalog/contract/tmlu-record-keeping
  - tech:catalog/contract/tmlu-negotiation
  - tech:catalog/contract/responsibility-allocation
  - ontologies/technical/domain-models/decisions-steward-survey.md (Team Management 6)
  - ontologies/technical/domain-models/decisions-steward-survey.md (Team Management 9)
  - ontologies/technical/domain-models/decisions-steward-survey.md (Team Management 10)
  - ontologies/technical/domain-models/decisions-steward-survey.md (Team Management 12)
  - ontologies/technical/domain-models/decisions-steward-survey.md (Talent Development other 12)
  - ontologies/management/domain-models/reviews/survey-knock-on/conflicts/OUTCOME.md (conflict 20)
  - ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (tech2-017)
  - ontologies/technical/domain-models/decisions-steward-survey.md (Talent Development 1)
  - ontologies/management/domain-models/reviews/open-register-2/CONFIRMATIONS.md (16)
  - ontologies/management/domain-models/reviews/open-register-2/CONFIRMATIONS.md (19)
---

# TMLU review

Reviewing each member's Team Member Letter of Understanding (TMLU) against what was agreed and revising it when responsibilities change. In *Advancing a member within the Technical Team* it is where the TMLU of a member whose advancement has been recognised is reviewed against the responsibilities the member now holds.

## Where it sits

Subdomain **Responsibilities & TMLUs**, in the Technical Team's **Team Management** domain ("negotiating, recording and reviewing each member's TMLU. The team keeps its own TMLU records", Technical domain map). The subdomain says where the responsibility sits; it does not act.

The graph gives the capability no relation to another subdomain. The Technical Team context map says the five Team Management subdomains have no recorded links inside the team yet; inside one domain the subdomains may share a model (context map, "Team Management: Partnership").

## Roles

- **Accountable:** TMLU steward (`tech:role/tmlu-steward`).
- **Contributing:** Work coordinator (`tech:role/work-coordinator`): "Evidence of delivered work against members' commitments".
- **In `tech:journey/member-advancement`, stage 5:** the stage's only role is the TMLU steward.
- **In other journeys:** Business Support's TMLU facilitator (`bss:role/tmlu-facilitator`) takes part in the review stages of `tech:journey/tmlu-review-cycle`, supporting teams "without holding any TMLU record" (Business Support graph).

The member whose TMLU is reviewed, and the colleagues who take part in the review, are Technical Team members; no role in the graph stands for "a member", so none is named.

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate, from the graph: mode **AI-assisted**; provider **in-house**. Reason given there: "Reviewing a member against their commitments is a confidential conversation between people; AI can only gather evidence of what was agreed."

## Starts when

One of, from the journeys that use it:

- A scheduled TMLU review falls due, or a member's responsibilities change (`tech:journey/tmlu-review-cycle`, trigger).
- In `tech:journey/member-advancement` (stage 5, "Update of responsibilities and TMLU"): a member's advancement has been recognised, reported to the Management Team and followed by the pay and reward decision (stages 2 to 4), and the member's responsibilities are being updated in [Responsibility allocation](responsibility-allocation.md), in the same stage.
- A member or the team finds that TMLU commitments are not being met or are disputed (`tech:journey/tmlu-commitment-shortfall`, stage 1).
- A member's long absence or return, a cover arrangement, or a member taking on mentoring (`tech:journey/long-absence-cover`, stages 4 and 6; `tech:journey/single-holder-cover-review`, stage 2; `tech:journey/mentor-development`, stage 1).

## Ends when

*Proposed:* the review has a result, reached by people in the review conversation. The journeys give two results ("Each reviewed TMLU is confirmed or revised, agreed and recorded", `tech:journey/tmlu-review-cycle`, outcome):

- **Confirmed:** the member's current TMLU stands as it is.
- **Revision needed:** the member's TMLU no longer matches what was agreed or the responsibilities the member now holds, and it is to be revised.

In `tech:journey/tmlu-review-cycle` a revision is then negotiated ([TMLU negotiation](tmlu-negotiation.md), stage 3), agreed by the team ([Consensus decision-making](consensus-decision-making.md), stage 4) and recorded ([TMLU record keeping](tmlu-record-keeping.md), stage 4). `tech:journey/member-advancement` has none of those three capabilities in stage 5 or after it (Open questions 1).

Where a review shows commitments that are not met, the cycle journey leads to `tech:journey/tmlu-commitment-shortfall`.

## Exceptions

Settled by a source:

- **What an AI agent gathers is not a review.** "AI can only gather evidence of what was agreed"; the review is "a confidential conversation between people" (graph mode reason, candidate). The operating model, as evidence only, says "AI must not make consequential personnel decisions".
- **The review by itself changes no TMLU.** Nothing is recorded as a member's TMLU that the team has not agreed, and a current TMLU stands until an agreed one replaces it (`tech:catalog/contract/tmlu-record-keeping`, guarantee 2).
- **The content stays in the team's own records** ([The team keeps its own TMLU records](../../../product-team/knowledge-catalog/policies/team-keeps-its-own-tmlu-records.md); Technical domain map). Another capability learns only a fact about the review, never what was said or what the TMLU holds.
- **The review decides no advancement and sets no role and no pay.** In the journey the advancement decision is stage 2 and the pay and reward decision is the Management Team's, in Talent retention (stage 4; [Published roles and base pay](../../../management/knowledge-catalog/policies/published-roles-and-base-pay.md)).
- **Facilitation holds no record.** Where Business Support's TMLU facilitator supports a review, the record stays with the team ([TMLU facilitation supports the process and holds no TMLU record](../../../business-support/knowledge-catalog/policies/tmlu-facilitation-holds-no-tmlu-record.md)).
- **The procedures are not the team's.** The TMLU procedures sit in Governance, Management Team (Management domain map, Decisions from review, "Who owns the TMLU procedures?"). No catalog entry holds them; "the review interval is set by Management's TMLU procedures and is not stated here" (`tech:journey/tmlu-review-cycle`, stage 1, gap).
- **A renegotiation after a held review: the Technical Team keeps its own rule.** It needs the agreement of those affected (the member and affected colleagues), recorded in TMLU record keeping, with whole-team consensus only for a dispute; a dispute the team cannot settle follows the Technical route: Business Support's consensus facilitation (a Coaching & Advice member, outside the debate, helps the team reach consensus), then the Management Team for a decision, which binds the team only on a decision that belongs to it, once facilitation has also failed (The Board, K-03); the decision cannot stand in for a member's own agreement to a TMLU, which is not agreed until the member agrees (K-05); the team never sends the matter to the board of directors itself (The Board's escalation answers E-0 to E-3, 10 December 2026, `open-register-3/REVISIT.md`, which supersede the route's last steps in open register 2, tech2-017, and open register tech-066; conflict 20; Team Management 1 and 3). Business Support's rule for its own members (bss-118) does not apply here (Board answer 8).

Not settled; each is an open question:

- Where a revision that follows an advancement is negotiated, agreed and recorded (Open questions 1).
- Whether the review may itself revise a TMLU (Open questions 3).
- Who takes part in the review conversation, and how its result is reached.
- What follows when the member disagrees with the result (parked as open by The Board, open register 2, confirmation 19).

Settled since (open register 2, confirmation 16): an advancement counts as recognised once the Technical Team has decided it by consensus (Talent Development 1); an AI agent gathering evidence gets no content of a TMLU, because only the member, the affected colleagues and whoever holds the record read it (Talent Development other 12).

## Rules it depends on

No rule in the Technical Team's catalog governs this capability, and none was written.

- [The team keeps its own TMLU records](../../../product-team/knowledge-catalog/policies/team-keeps-its-own-tmlu-records.md) (Product Team catalog; the Technical domain map states the same for this team). Its point 4 names TMLU review as one of the three capabilities that handle a TMLU's content.
- [TMLU facilitation supports the process and holds no TMLU record](../../../business-support/knowledge-catalog/policies/tmlu-facilitation-holds-no-tmlu-record.md) (Business Support catalog).
- [Published roles and base pay](../../../management/knowledge-catalog/policies/published-roles-and-base-pay.md) (Management catalog): the review sets no role and no pay.
- The TMLU procedures, in Governance (Management domain map); no catalog entry yet.
- Consensus, for the team's agreement of a revised TMLU: the slot's files govern, [Consensus decision-making (common)](../../../management/knowledge-catalog/capabilities/common-consensus-decision-making.md).

The operating model's "Review and revise: Use outcomes and peer feedback to improve commitments; revise when circumstances change" and its "proposed implementation: quarterly reviews, amendments as needed" are evidence, not policy.

## Used by

- `tech:journey/member-advancement`, "Advancing a member within the Technical Team", stage 5, Update of responsibilities and TMLU.
- Other journeys in the graph, not taken through phase 5 for this capability: `tech:journey/tmlu-review-cycle` (stages 1 and 2), `tech:journey/tmlu-commitment-shortfall` (1), `tech:journey/long-absence-cover` (4, 6), `tech:journey/single-holder-cover-review` (2), `tech:journey/mentor-development` (1); Business Support's `bss:journey/quarterly-tmlu-review` (2). The full list is in [`../../domain-models/journey-map.md`](../../domain-models/journey-map.md).

## Specification

[`../specifications/tmlu-review.feature`](../specifications/tmlu-review.feature)

## Contract

[`../contracts/tmlu-review.md`](../contracts/tmlu-review.md) (draft)

## Personal data

A member's TMLU, the evidence of delivered work set against the member's commitments, what is said in the review and its result are personal to the member and confidential to the team. They are held in the team's own TMLU records, in Responsibilities & TMLUs; none is stored in this repository, and no individual TMLU or review is ever recorded here.

## Open questions

1. **Where is the revised TMLU negotiated, agreed and recorded after an advancement?** Stage 5 of `tech:journey/member-advancement` uses Responsibility allocation and TMLU review only. `tech:journey/tmlu-review-cycle` follows a review with TMLU negotiation, the team's agreement and TMLU record keeping; the advancement journey has none of them and does not lead to the cycle. Until it is decided, the journey's outcome ("reflected in their responsibilities") can be met for the allocation and not for the TMLU.
2. *Closed (Talent Development 1; open register 2, confirmation 16):* the Technical Team decides each member's advancement by consensus; the Management Team is informed by report.
3. **Does the review itself revise a TMLU?** The graph description says "revising it when responsibilities change". The cycle journey puts the revision in TMLU negotiation; `tech:journey/long-absence-cover` stage 4 ("Temporary revision of affected TMLUs") uses TMLU review and TMLU record keeping with no negotiation and no team agreement. The TMLU record keeping contract records only an agreed TMLU.
4. **Does the review wait for the pay and reward decision?** Stage 4 comes before stage 5; no source says the review depends on it.
5. **Who takes part in the review conversation, and how is its result reached?** The graph says "between people"; the operating model says "outcomes and peer feedback" and "peer evaluation should be evidence-based and allow a fair response" (evidence only). It is for the TMLU procedures (Governance), which are not in a catalog.
6. **What follows when the member disagrees with the result, or the review shows commitments not met?** `tech:journey/tmlu-commitment-shortfall` is a candidate journey that itself starts with this capability; no rule says when a review becomes a shortfall. Settled (Team Management 12, 7 December 2026): a shortfall is raised by a member or the team, the review then takes evidence of delivered work from Project management, and if the recorded status behind that evidence later proves wrong the review is reopened and the member told. Settled too (open register 2, tech2-017): a dispute in the renegotiation that follows a held review goes to whole-team consensus and then the Technical route (see Exceptions). Whether a member's disagreement with the result itself counts as such a dispute is not stated; The Board parked it as open (open register 2, confirmation 19).
7. **The review interval** is set by Management's TMLU procedures and is not stated; "quarterly" is the operating model's proposal and the name of Business Support's facilitation capability, not a recorded decision for this team.
8. **What an AI agent may read to gather evidence.** TMLUs are confidential to the team. Who in the team reads the content of a member's TMLU is settled (Talent Development other 12): only the member, the affected colleagues and whoever holds the TMLU record in Responsibilities & TMLUs (role parked, Management open question 7). *Closed (open register 2, confirmation 16):* an AI agent is none of these readers and gets no content of the TMLU (TMLU record keeping contract, open question 3).
9. **No context-map row carries Business Support's review facilitation to the Technical Team**, nor the TMLU procedures from Governance, nor a recognised advancement from Advancement & transfer pathways into Responsibilities & TMLUs. Decided, not yet on the maps: Business Support's TMLU facilitation serves the Technical Team, with a row in both teams' maps (Team Management 9), and Governance tells each team's Responsibilities & TMLUs directly of the TMLU procedures and their changes (Team Management 10). A TMLU agreed before the procedures are in force stands and is reviewed against them at its next review (Team Management 9). The row for a recognised advancement is still open.
10. **How the new development plan (stage 6) and the revised TMLU relate.** Decided in part (Team Management 6): a new development plan requires the review's result. The same question is open for a first TMLU (`tech:journey/new-hire-onboarding-and-assessment`, stage 7, gap).
11. **Which law applies to a TMLU review as an employment record** (for example a record of performance): none is stated. US federal law first, then the states involved, which are not listed; Canada differs by province. The RAG holds no source.
12. **Role question, parked:** who holds the TMLU steward role is a role question for the Management domain map's open questions.
