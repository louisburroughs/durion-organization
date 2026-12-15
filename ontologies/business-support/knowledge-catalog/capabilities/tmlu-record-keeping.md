---
id: bss:catalog/capability/tmlu-record-keeping
status: accepted
steward: bss:role/bss-tmlu-record-keeper
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [bss:capability/tmlu-record-keeping]
sources:
  - mgmt:rag/organizational-operating-model
  - ontologies/business-support/domain-models/domain-map.md (Team Management, "Responsibilities & TMLUs"; "Records management & retention"; Decisions from review, "Who keeps TMLU records?", "How far do legal holds and the retention schedule reach?", "Who may request a legal hold?")
  - ontologies/business-support/domain-models/context-map.md
  - ontologies/business-support/domain-models/journey-map.md
  - ontologies/business-support/knowledge-graph/graph.yaml
  - ontologies/management/domain-models/domain-map.md (Decisions from review, "Who owns the TMLU procedures?")
  - ontologies/management/domain-models/journey-map.md
  - bss:catalog/policy/business-support-team-keeps-its-own-tmlu-records
  - bss:catalog/policy/retention-schedule-and-legal-holds-reach-everything
  - bss:catalog/policy/tmlu-facilitation-holds-no-tmlu-record
  - bss:catalog/contract/tmlu-negotiation
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Team Management 5)
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Team Management 8)
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Coaching & Advice 12)
  - ontologies/management/domain-models/reviews/survey-knock-on/conflicts/OUTCOME.md (conflict 20)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (bss-118)
  - ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (tech2-017)
  - ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (bss2-060)
  - ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (bss2-001)
  - ontologies/management/domain-models/reviews/open-register-2/CONFIRMATIONS.md (points 2 and 16)
  - ontologies/management/domain-models/reviews/open-register-2/confirm-apply/ROUND-2-OUTCOME.md (Q-033, Q-038)
  - ontologies/management/domain-models/reviews/open-register-2/confirm-apply/ROUND-3-OUTCOME.md (Q-036)
  - ontologies/management/domain-models/reviews/open-register-2/confirm-apply/BOARD-ANSWERS.md (C-01, C-05)
  - ontologies/management/domain-models/reviews/open-register-3/CONFIRMATIONS-3.md (K-05)
  - ontologies/management/domain-models/reviews/open-register-4/BOARD-ANSWERS.md (P-20)
  - ontologies/management/domain-models/reviews/open-register-5/BOARD-ANSWERS.md (P-17, R-07)
  - ontologies/management/domain-models/reviews/open-register-4/FINAL-SET.md (tech4-043)
---

# TMLU record keeping

Keeping the Business Support Team's own TMLU records, outside this repository, and carrying out the retention rules and legal holds that apply to them. In the journey *Onboarding a new Business Support Team member* it is where the new member's first TMLU is recorded once it has been negotiated.

## Where it sits

Subdomain **Responsibilities & TMLUs**, in the Business Support Team's **Team Management** domain ("Allocating responsibilities and negotiating, recording and reviewing each member's TMLU. The team keeps its own TMLU records", domain map). A subdomain says where the responsibility sits; it does not act.

The graph relates the capability to:

- Governance (Management Team, Strategy & Governance): "originals held for termination cases".
- Records management & retention (Data Management & Security, Business Support Team): "the retention rules and legal holds the team carries out on its own TMLU records".

The original out to Governance has a context-map row; nothing from Records management & retention has one (open question 1).

## Roles

- **Accountable:** Business Support TMLU record keeper (`bss:role/bss-tmlu-record-keeper`). The role is held by a member the team chooses by consensus, rotating at the quarterly TMLU review (The Board, R-12, 10 December 2026; bss3-080). The keeper never keeps their own TMLU record alone (option A as worded in `open-register-3/CHOICES.md`, which The Board accepted). Nobody keeps the record of their own TMLU: when the holder of the role keeping TMLU originals is the member concerned, the Corporate secretary covers, and if one person holds both roles, the team names another member by consensus (R-41, applied to every team by the fourth open register, tech4-043).
- **Contributing:** none recorded in the graph.
- **In `bss:journey/new-member-onboarding`, stage 5:** Business Support TMLU record keeper and TMLU facilitator (`bss:role/tmlu-facilitator`); the facilitator supports "without holding any TMLU record" (graph).
- **In `bss:journey/team-records-retention-and-hold`:** the Records manager (`bss:role/records-manager`) is named beside the record keeper.

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate, from the graph: mode **deterministic**, with an **AI-led and human-approved** secondary mode; provider **in-house**. Reason given there: "Storage, access and retention follow fixed rules; applying or lifting a legal hold needs a role holder's approval." The second half is superseded: a legal hold needs no approval in the team (steward survey, Coaching & Advice 12).

How long a record is kept is now set (P-20, below). What a record holds and who may see it are not recorded yet (open questions 3 and 4).

## Starts when

One of, from the journeys that use it:

- The member and the rest of the team have negotiated the member's commitments and passed them on to be recorded: a first TMLU (`bss:journey/new-member-onboarding`, stage 5; `bss:catalog/contract/tmlu-negotiation`, guarantee 1), a reviewed or renegotiated one (`bss:journey/tmlu-review-cycle`, stage 5; `bss:journey/responsibility-reallocation`, stage 3), or the outcome of an unfulfilled commitment (`bss:journey/unfulfilled-commitment-resolution`, stage 5).
- A member leaves the team and the member's TMLU record is to be closed (`bss:journey/member-resignation`, stage 4; `bss:journey/member-departure-other-separation`, stage 3).
- A retention period ends, or a legal hold is placed on or lifted from records the team keeps (`bss:journey/team-records-retention-and-hold`, stages 2 and 3; `bss:journey/legal-hold`, stage 4).
- The Management Team needs the original in a case that leads to termination (`mgmt:journey/termination-tmlu-custody`, stage 2).

## Ends when

The negotiated commitments are held as the member's current TMLU in the team's own TMLU records (`bss:journey/new-member-onboarding`, outcome: "a recorded first TMLU"); or the record is closed; or the team's TMLU records are kept, held or disposed of in line with the retention rules and any hold (`bss:journey/team-records-retention-and-hold`, outcome).

## Exceptions

Settled by a source:

- **The records are the team's.** "Each team keeps its own" (domain map, Decisions from review, "Who keeps TMLU records?"; [policy](../policies/business-support-team-keeps-its-own-tmlu-records.md)).
- **Not in TMLU facilitation.** Business Support's TMLU facilitation holds no TMLU record ([policy](../policies/tmlu-facilitation-holds-no-tmlu-record.md)); the team's own records are kept here, in Team Management.
- **Not in this repository.** No individual TMLU is ever recorded here (graph description: "outside this repository").
- **The team sets no retention rule and no hold.** Records management & retention sets the rules and whoever holds the record carries them out ([policy](../policies/retention-schedule-and-legal-holds-reach-everything.md)). Legal, Disputes & claims and Compliance may each request a hold from Records management & retention (domain map, Decisions from review).
- **A legal hold needs no approval in the team.** Records management & retention sets hold rules and the team, as holder, carries them out; no role in the team approves or can withhold a hold (steward survey, Coaching & Advice 12, 7 December 2026). The graph's mode reason, which asks for a role holder's approval, states the old position.
- **The team keeps its originals; Governance receives one only when a termination case starts.** Each team keeps its own originals; Governance receives an original only when a termination case starts, from the member's team, and the person covering the governance role stores it; Business Support follows the same rule (The Board, open register 2, confirmation point 2, 10 December 2026). The domain map's "The Management Team holds the original copy for cases that lead to termination" is read this way: Governance holds the original from the start of the case. The team learns that a case has started from Employment & separation, after the member has been told, in its own message that names no grounds; Governance sends no routine request (The Board, C-01 A, 10 December 2026; Q-036).
- **The team keeps a marked copy.** When it hands an original to Governance, the team keeps a copy in its own TMLU records, marked as a copy, with the fact and date of the hand-over; the copy is never sent elsewhere, a termination case never rests on it, and it is never offered in place of the original (Q-033, confirmed by The Board on 10 December 2026). It is kept exactly as long as the team's TMLU record it belongs to, under the same schedule and hold check, and disposed of together with it (The Board, P-44, 10 December 2026).
- **A TMLU is agreed by consensus before it is recorded.** For the Business Support Team's own members, first responsibilities are allocated by consensus, then the first TMLU is negotiated and agreed by the team's consensus, then recorded (steward survey, Team Management 5, 7 December 2026); a renegotiation after a held TMLU review needs the consensus of the member and the team (open register, bss-118). Conflict 20 (agreement of those affected, whole-team consensus only for a dispute) applies to the other teams' TMLUs, not to these records (The Board, answer 8, 10 December 2026; open register 2, tech2-017).
- **Matching receives commitment facts only.** Work-to-commitment matching, in Project management, receives capacity, availability and the names of the team responsibilities the member holds or covers (names only, never what was committed or how well; The Board, P-09, 10 December 2026), never the content of a TMLU; evidence of delivered work comes to the Business Support TMLU record keeper (steward survey, Team Management 8). An AI agent proposing matches reads only those facts, through `read-commitment-facts`, under an access grant limited to that operation and recorded in Identity & access management (open register 2, bss2-060).

- **How long a record is kept.** A TMLU record is kept 3 years after the member leaves or a new TMLU replaces it, then disposed of with the approval of the TMLU record keeper's role, unless a legal hold applies; the marked copy follows it (The Board, P-20, option A, 11 December 2026, the same as P-29 for the Management Team; P-44). Marked "needs evidence": no state or provincial employment-record or contract-claim law has been checked (E-02, parked).
- **A Management Team decision does not agree a TMLU for the member.** Where a TMLU the team could not agree is escalated, the Management Team's decision cannot stand in for the member's own agreement; nothing is recorded until the member agrees (The Board, K-05).

Not settled; each is an open question:

- Who in the team may see the content of a member's TMLU.
- What closing a record does, and whether the record of a member who transfers moves with the member.
- How the team's records are produced for a case without exposing other members' records (journey gap).

## Rules it depends on

- [The Business Support Team keeps its own TMLU records](../policies/business-support-team-keeps-its-own-tmlu-records.md) (draft; written with this entry from the domain map's decision).
- [The retention schedule and legal holds reach everything Durion holds](../policies/retention-schedule-and-legal-holds-reach-everything.md) (draft).
- [TMLU facilitation holds no TMLU record](../policies/tmlu-facilitation-holds-no-tmlu-record.md) (draft).
- The TMLU procedures, in Governance (Management domain map, Decisions from review, "Who owns the TMLU procedures?"); no catalog entry yet.

The operating model's section "Accountability through the TMLU" is evidence, not policy.

## Used by

- `bss:journey/new-member-onboarding`, "Onboarding a new Business Support Team member", stage 5, Negotiation and recording of the first TMLU.
- Not taken through phase 5 yet: `bss:journey/tmlu-review-cycle` (stage 5), `bss:journey/unfulfilled-commitment-resolution` (5), `bss:journey/responsibility-reallocation` (3), `bss:journey/member-resignation` (4), `bss:journey/member-departure-other-separation` (3), `bss:journey/team-records-retention-and-hold` (2 and 3), `bss:journey/legal-hold` (4), `bss:journey/tmlu-establishment-for-new-member` (4), `mgmt:journey/termination-tmlu-custody` (2).

## Specification

[`../specifications/tmlu-record-keeping.feature`](../specifications/tmlu-record-keeping.feature)

## Contract

[`../contracts/tmlu-record-keeping.md`](../contracts/tmlu-record-keeping.md) (draft)

## Personal data

A member's TMLU and everything in it are personal to the member and confidential to the team. The records are held in the team's own TMLU records, in Responsibilities & TMLUs; none is stored in this repository and no individual TMLU is ever recorded here. Other capabilities learn only a fact about a record (that one exists, that it was revised, that it is closed).

## Open questions

1. **No context-map row** carries the retention schedule or a legal hold from Records management & retention to the team's own Responsibilities & TMLUs, or a confirmation back. The original out to Governance has a row; the case notice from Employment & separation has a row and a contract, `mgmt:catalog/contract/employment-separation-to-bss-responsibilities-tmlus-case-start-notice` (Q-036; bss3-015); the TMLU procedures come in on Governance's contract for Responsibilities & TMLUs (Q-051 B; bss3-012).
2. Settled in part: a record is kept 3 years after the member leaves or a new TMLU replaces it (The Board, P-20, fourth open register; "needs evidence"). Settled since: A revision starts the period for the version it replaces; the current version's period starts only when it is itself replaced or the member leaves, and a revision never restarts the period of versions already replaced (The Board, P-17, option A, fifth open register). Still open: state or provincial law, which is not checked (E-02 and E-03, parked).
3. **Who in the team may see the content** of a member's TMLU, and whether an AI agent may read TMLU content at all. (An AI agent proposing matches reads commitment facts only, never content: open register 2, bss2-060.)
4. **What the TMLU procedures require of a record.** Not in a catalog.
5. Settled; no longer open: a first TMLU is agreed by the team's consensus (steward survey, Team Management 5, 7 December 2026) and a renegotiation after a held review by the consensus of the member and the team (open register, bss-118) before it is recorded. Conflict 20 applies to the other teams, not to the Business Support Team's own records (The Board, answer 8; open register 2, tech2-017).
6. **What closing a record does**, and what becomes of the record of a member who transfers to another team.
7. Settled; no longer open: **custody of the original in a termination case.** The team hands the original to Governance only when a termination case starts, once Employment & separation has told it so (after the member), and the person covering the governance role stores it (open register 2, confirmation point 2; The Board, C-01 A; operation `hand-over-tmlu-original`, kept as a draft Proposal, C-05 A); the team keeps a marked copy (Q-033). The stage 5 gap of `bss:journey/unfulfilled-commitment-resolution` is listed for the graph. The copy is kept as long as the record it belongs to (The Board, P-44).
8. Settled; no longer open: a legal hold needs no approval in the team and cannot be withheld (steward survey, Coaching & Advice 12, 7 December 2026).
9. **Records and holds inside one team.** Records management & retention is a subdomain of the same team as the records' holder; no source says whether that changes anything.
10. **Employment-record law for a TMLU** (how long it must be kept, a member's right to see it): none is stated. US federal law first, then the states involved, which are not listed; Canada differs by province. The RAG holds no source on TMLUs as records.
11. Settled; no longer open: the Business Support TMLU record keeper is held by a member the team chooses by consensus, rotating at the quarterly TMLU review (The Board, R-12, 10 December 2026); nobody keeps the record of their own TMLU, and the cover for the role keeping originals is the Corporate secretary or a member the team names (tech4-043, fourth open register).
