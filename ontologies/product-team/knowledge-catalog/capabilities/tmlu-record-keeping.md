---
id: pt:catalog/capability/tmlu-record-keeping
status: accepted
steward: pt:role/tmlu-steward
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [pt:capability/tmlu-record-keeping]
sources:
  - ontologies/product-team/knowledge-graph/graph.yaml
  - ontologies/product-team/domain-models/domain-map.md (Management, "Responsibilities & TMLUs"; Decisions from review, "How far do legal holds and the retention schedule reach?")
  - ontologies/product-team/domain-models/context-map.md (design principle 5)
  - ontologies/product-team/domain-models/journey-map.md
  - ontologies/business-support/domain-models/journey-map.md
  - ontologies/management/domain-models/domain-map.md (Decisions from review, "Who owns the TMLU procedures?")
  - ontologies/management/domain-models/journey-map.md (Terminating employment, stage 2)
  - pt:catalog/policy/team-keeps-its-own-tmlu-records
  - bss:catalog/policy/retention-schedule-and-legal-holds-reach-everything
  - mgmt:catalog/policy/tmlu-procedures-and-originals-sit-in-governance
  - pt:catalog/contract/tmlu-negotiation
  - mgmt:rag/organizational-operating-model
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Management 8)
  - ontologies/management/domain-models/reviews/open-register-2/CONFIRMATIONS.md (point 2)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Management 9)
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Coaching & Advice 12)
  - ontologies/management/domain-models/reviews/open-register-2/confirm-apply/BOARD-ANSWERS.md (C-01)
---

# TMLU record keeping

Keeping the team's own TMLU records within the team and carrying out the retention rules and legal holds that apply to them.

It is the keeping only: the commitments are negotiated in [TMLU negotiation](tmlu-negotiation.md), reviewed in TMLU review, and agreed by the team's consensus, with the member as a decider (Consensus decision-making; steward survey, Management 8). No individual TMLU is ever recorded in this repository.

## Where it sits

Subdomain **Responsibilities & TMLUs**, in the Product Team's **Management** domain (the team's own self-management, not the Management Team): "Allocating responsibilities and negotiating, recording and reviewing each member's TMLU. The team keeps its own TMLU records" (domain map). A subdomain says where the responsibility sits; it does not act.

The graph relates the capability to Records management & retention (Business Support Team, Data Management & Security): "the retention rules and legal holds the team carries out on its own records". No context-map row carries those rules or a hold to Responsibilities & TMLUs (open question 1).

## Roles

- **Accountable:** TMLU steward (`pt:role/tmlu-steward`).
- **Contributing:** none recorded in the graph.
- **In the journeys, from other teams:** Governance rules steward (Management Team; `pt:journey/tmlu-agreement`, stage 4); Records manager and Legal hold requester (Business Support Team; `pt:journey/tmlu-record-retention`).

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate, from the graph: mode **deterministic**; provider **in-house**. Reason given there: "Storage, access, retention periods and legal holds follow set rules; a role owns the rules and the records stay within the team."

The set rules themselves (what a record holds, who in the team may see it, how long it is kept) are not recorded anywhere yet (open questions 2 to 4), so most of what a deterministic capability would run on is still open.

## Starts when

One of, from the journeys that use it:

- A member's commitments have been negotiated with the team and passed on to be recorded: a first TMLU (`bss:journey/tmlu-establishment-for-new-member`, stage 4; `pt:journey/tmlu-agreement`, stage 4, after the team's agreement at stage 3), or a reviewed or revised one (`pt:journey/tmlu-review`, stage 5; `pt:journey/responsibility-reallocation`, stage 3).
- A legal hold is placed on, or lifted from, records the team keeps, a record is to be produced, or a record reaches the end of its retention period (`pt:journey/tmlu-record-retention`, stages 2 to 4).

## Ends when

The commitments are held as the member's current TMLU in the team's own TMLU records (`pt:journey/tmlu-agreement`, outcome: "held in the team's own records"); or the team's TMLU records are "held, produced, preserved or disposed of as the rules require" (`pt:journey/tmlu-record-retention`, outcome).

## Exceptions

Settled by a source:

- **The records are the team's.** "The team keeps its own TMLU records" (domain map; [policy](../policies/team-keeps-its-own-tmlu-records.md)).
- **The content does not leave the team's records.** Another capability handles a TMLU only as a fact about it (same policy, point 4, *Proposed* there). Business Support's facilitators support the negotiation "without holding any TMLU record" (Business Support graph).
- **The team sets no retention rule and no hold.** Records management & retention sets the rules "and whoever holds the record carries them out" (domain map, Decisions from review; [Business Support policy](../../../business-support/knowledge-catalog/policies/retention-schedule-and-legal-holds-reach-everything.md)).
- **The original for a termination case is the Management Team's to hold**, in Governance ([Management policy](../../../management/knowledge-catalog/policies/tmlu-procedures-and-originals-sit-in-governance.md); Management domain map, Decisions from review).
- **Not in this repository.** No individual TMLU, and nothing of its content, is recorded here.
- **Recorded only after agreement.** A first or revised TMLU is recorded only after the team has agreed it by consensus, with the member as a decider (steward survey, Management 8, 7 December 2026).
- **Business Support is told the fact only.** When a first TMLU whose negotiation Business Support's TMLU facilitation supported is recorded, the facilitation is sent a fact-only event that it was recorded, never its content (steward survey, Management 9).

Not settled; each is an open question:

- How long a TMLU record is kept; who in the team may see its content.
- What becomes of the record when a member leaves or is removed from the team, or transfers.
- Settled: the team keeps the originals; an original goes to Governance only when a termination case starts, from the member's team, and the person covering the governance role stores it (open register, confirmation 2, 9 December 2026; contract guarantee 9). Settled 10 December 2026: the team keeps a copy, marked as a copy, never sent elsewhere (open register 2, Q-033; contract guarantee 10); Employment & separation tells the team that the case has started, after the member has been told, and Governance sends no routine request (Q-036; The Board's answer C-01). Settled (P-44, third open register, 10 December 2026): the copy is kept exactly as long as the TMLU record it belongs to, under the same schedule and legal-hold check, and disposed of with it. The Corporate secretary covers the role keeping originals when its holder is the member concerned (R-41).
- How a record is produced for a case without exposing other members' records.

## Rules it depends on

- [The team keeps its own TMLU records](../policies/team-keeps-its-own-tmlu-records.md) (Product Team, draft).
- [The retention schedule and legal holds reach everything Durion holds](../../../business-support/knowledge-catalog/policies/retention-schedule-and-legal-holds-reach-everything.md) (Business Support Team, draft).
- [The TMLU procedures and the originals sit in Governance](../../../management/knowledge-catalog/policies/tmlu-procedures-and-originals-sit-in-governance.md) (Management Team, draft). The content of the procedures is not recorded.

The operating model's section "Accountability through the TMLU" is evidence, not policy.

## Used by

- `bss:journey/tmlu-establishment-for-new-member`, "Facilitating a new member's first TMLU", stage 4.
- `pt:journey/tmlu-agreement`, "Agreeing a member's TMLU", stage 4, Recording of the TMLU.
- Not taken through phase 5 yet: `pt:journey/tmlu-review` (stage 5), `pt:journey/responsibility-reallocation` (3), `pt:journey/tmlu-record-retention` (1 to 4).

## Specification

[`../specifications/tmlu-record-keeping.feature`](../specifications/tmlu-record-keeping.feature)

## Contract

[`../contracts/tmlu-record-keeping.md`](../contracts/tmlu-record-keeping.md) (draft)

## Personal data

A member's TMLU and everything in it are personal to the member and held in the team's own TMLU records, in Responsibilities & TMLUs. None is stored in this repository. Other capabilities learn only a fact about a record (that one exists, when it was last recorded).

## Open questions

1. **No context-map row** carries the retention schedule or a legal hold from Records management & retention to Responsibilities & TMLUs, a confirmation back, the TMLU procedures in from Governance, or an original out to Governance. The graph relation, the journeys and the recorded decisions show them.
2. **How long a TMLU record is kept**, from when the period runs, and whether earlier versions follow it. No period is recorded.
3. **Who in the team may see the content** of a member's TMLU, and whether an AI agent may read TMLU records at all.
4. **What the TMLU procedures require of a record.** Governance owns them; their content is not recorded.
5. Settled; no longer open: **the team agrees a TMLU by consensus before it is recorded** (steward survey, Management 8). Still open: `bss:journey/tmlu-establishment-for-new-member` goes from negotiation to recording with no consensus stage (listed for the graph).
6. **What becomes of a record when the member leaves the team** (resignation, removal, transfer, exchange), and whether closing is a step of its own.
7. Settled, mostly: **custody of the original in a termination case.** Each team keeps its originals; Governance receives one only when a termination case starts, from the member's team, and the person covering the governance role stores it (open register, confirmation 2, 9 December 2026). The hand-over is now an operation of this capability (contract guarantee 9). Settled 10 December 2026: the team keeps a marked copy (Q-033), and Employment & separation tells the team that a case has started, after the member (Q-036; C-01). P-44 sets how long the copy is kept, and R-41 names the Corporate secretary as cover.
8. **Settled: applying a legal hold needs no approval from the TMLU steward.** Records management & retention sets hold rules and the holder carries them out (Business Support steward survey, Coaching & Advice 12, 7 December 2026). A TMLU is recorded only after the team's consensus (same decision; Management 8).
9. **Law on a TMLU as an employment record** (how long it must be kept, a member's right to see it): none is stated. US federal law first, then the states involved, which are not listed; Canada differs by province. The RAG holds no source.
10. **Role question, parked:** who holds the TMLU steward role, and whether "member" needs a role of its own, are role questions for the Management domain map's open questions.
