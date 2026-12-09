---
id: mgmt:domain-model/review/survey-responses
status: draft
owner: Management Team (Governance)
---

# Steward survey: the agent teams' responses

The Board asked the agent teams to go through the 544 questions of the [steward survey](../steward-survey.md) and respond, and to check where the documents or principles need updating when a team cannot respond. The run followed the [brief](BRIEF.md), the agent teams in `.claude/teams.yaml` and the `team-consensus` skill. **Everything here is a proposal.** Nothing is a decision until The Board confirms it and it is recorded in a "Decisions from review" table.

## How it ran

| Step | Who | Files | Result |
| --- | --- | --- | --- |
| Round 1: each domain answers its own section | the 29 domain agents | [`round1/`](round1/) | 544 responses |
| Questions that belong to another domain | the owning agents | "Cross-team questions routed to me" in the owners' `round1/` files | 5 questions, all answered |
| Round 2: consent inside each team | the 29 domain agents | [`round2/`](round2/) | 27 objections (Management 12, Business Support 3, Technical 8, Product Team 4), 16 agents with none |
| Facilitation | Business Support's Coaching & Advice (mediating from outside the debate inside Business Support) | [`facilitation.md`](facilitation.md) | a wording for 25 objections; 3 points need The Board; its own objection withdrawn as a position |
| Consent after facilitation | the 19 agents concerned | [`round3/`](round3/) | every wording accepted; no objection left |
| Escalation (Management agents) | the founder agents | [`escalation/`](escalation/) | the 3 points are not settled by the record; both agents send them to The Board |

The Durion Product Team's support agents had no section of the survey and took no part. The round 2 step was run as a workflow of 29 agents.

## Round 1 outcomes

| Outcome | Count |
| --- | --- |
| Answer | 387 |
| Answer (leaning) | 84 |
| Same as another question | 61 |
| Already decided | 3 |
| Cannot respond | 9 |
| **Total** | **544** |

All 9 `Cannot respond` were **other team**: the question sat in a domain that does not own it. None was for a missing principle, and none for a missing document. They come down to five questions, which the owners then answered:

| Question | Owners' answer (proposal) |
| --- | --- |
| How does approved help content reach customers? | Customer onboarding & education writes it once from the approved catalog and publishes it to the help centre and as in-product help (`pt-customer-experience`). |
| Where is usability session material kept? | In the Product Team's own research repository, access restricted, under Research privacy safeguards in Knowledge acquisition & practitioner research (`pt-product-development`; needs agreement from `pt-product-ontology` and `bss-data-management-security`). |
| Are Business Support's licence clearance record and the Technical Team's licence record one record or two? | Two, linked by component: the clearance record (Intellectual property support) is authoritative on the licence, the Component sourcing record on the sourcing decision (`bss-legal` and `tech-architecture-standards` agree). |
| Do agreed sales targets go to Team budget & P&L directly? | No: only through the revenue expectations of Pricing & subscriptions, on the existing row (`pt-go-to-market` and `pt-finance` agree). |
| Should the Technical and Management Teams' membership and TMLU capabilities match the Product Team's? | No (B), for both teams: arrivals stay in hiring and onboarding, member TMLU agreement keeps its own record (`tech-team-management`, `mgmt-team-management`). |

## Do the documents or principles need updating?

The teams could respond to every question from the record. Where they could not agree, the gap was in the **founder's intentions**, not in a document: the three points below all come back to tabled Management open question 6 (which decisions belong to the CEO or the CTO).

**Intentions (for The Board):**

1. **Team Management 2. Answered by The Board on 7 December 2026: C** (recorded in the Management domain map and as founder intention I-11). Was: When the Management Team cannot reach consensus and coaching has not settled it, does the CEO's or the CTO's decision settle the matter (a tie-breaker, I-4) or only give the team direction (principle 10), as already decided for hiring? Both founder agents lean the same way: split by subject, as the draft founders questionnaire does (the decision settles it in a founder's tie-breaker areas, is direction only in the consensus areas, and reserved matters need both). The recorded deadlock row stands until The Board answers; the emergency carve-out holds whatever the answer.
2. **Human Resources 1. Answered by The Board on 7 December 2026: C** (founder intention I-12). Was: Is a termination decision held by a named executive? The founder agents differ: the CEO agent leans to the CEO or the CTO deciding only for Management Team members below C-level; the CTO agent to the CEO and the CTO deciding together by consensus. Both send a C-level executive's termination to the board and keep the case in Employment & separation.
3. **Risk & Compliance 1. Answered by The Board on 7 December 2026: A** (founder intention I-13; who decides when an emergency touches both domains stays open). Was: In an emergency that cannot wait for consensus, does one executive take the binding decisions for its duration? Both founder agents lean to the CEO or the CTO, by the emergency's domain, reviewed afterwards; who decides when it touches both domains is open.

Both founder agents suggest asking question 1 first. Asking them reopens part of open question 6.

**Confirmations tied to these:** Human Resources 8 (the board hires only for the CEO and CTO founder roles; other C-suite roles go through the Management Team's hiring journey) holds only if Team Management 14 is confirmed with it.

**Documents (evidence still needed, not blocking):**

- The corporate documents (certificate of incorporation, bylaws, any stockholders' or investor agreement) are not in the RAG. They are needed to check who elects and changes the board (Finance & Investor Relations other 19) and whether the board must act on a founder's resignation (Human Resources 2).
- Whether Technical Team members may accept evaluation or click-through licence terms without clearance is for `bss-legal` and `mgmt-strategy-governance` (from AI & Agent Engineering 9).

**Principles:** no change needed from this run.

## Confirmed

The Board answered the three intent questions on 7 December 2026 (founder intentions I-11 to I-13) and confirmed every other response the same day. They are recorded in each team's Decisions from review: steward survey ([Management](../../decisions-steward-survey.md), [Business Support](../../../../business-support/domain-models/decisions-steward-survey.md), [Technical](../../../../technical/domain-models/decisions-steward-survey.md), [Product Team](../../../../product-team/domain-models/decisions-steward-survey.md)). Their knock-on effects on catalog entries, specifications, contracts, tool designs and context maps are still to be carried through.
