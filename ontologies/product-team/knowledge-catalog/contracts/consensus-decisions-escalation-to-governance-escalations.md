---
id: pt:catalog/contract/consensus-decisions-escalation-to-governance-escalations
status: accepted
steward: pt:role/consensus-facilitator
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: cross-domain
context_map_link:
  from: pt:subdomain/consensus-decisions-escalation
  to: mgmt:subdomain/governance
  carries: "limits, contract signature; a matter the team still cannot agree after Business Support's facilitation, for the Management Team's decision, with the team's withdrawal of the escalation, and the decision back, with the board of directors' answer on the Management Team's referral (E-0 to E-3)"
  maps: [ontologies/product-team/domain-models/context-map.md, ontologies/management/domain-models/context-map.md]
graph_nodes: [pt:subdomain/consensus-decisions-escalation, mgmt:subdomain/governance, pt:capability/deadlock-escalation, mgmt:capability/escalated-deadlock-resolution]
sources: [ontologies/product-team/domain-models/context-map.md, ontologies/management/domain-models/context-map.md, ontologies/product-team/domain-models/domain-map.md, ontologies/management/domain-models/domain-map.md, ontologies/business-support/domain-models/domain-map.md, pt:catalog/capability/deadlock-escalation, pt:catalog/specification/deadlock-escalation, pt:catalog/contract/deadlock-escalation, pt:catalog/contract/consensus-decision-making, bss:catalog/policy/coaching-content-stays-behind-confidentiality-wall, "ontologies/management/domain-models/decisions-steward-survey.md (Strategy & Governance 6)", "ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (pt2-039)", "ontologies/management/domain-models/decisions-steward-survey.md (Strategy & Governance 7)", "ontologies/management/domain-models/reviews/open-register-2/CONFIRMATIONS.md (points 6, 15 and 16)", "ontologies/management/domain-models/reviews/open-register-3/REVISIT.md (E-0 to E-3)", "ontologies/management/domain-models/reviews/open-register-4/FINAL-SET.md (pt4-038, bss4-059, C54)", "ontologies/management/domain-models/reviews/open-register-4/BOARD-ANSWERS.md (P-09, P-35, R-12)", "ontologies/management/domain-models/reviews/open-register-5/FINAL-SET.md (pt5-042, mgmt5-006, X23, tech5-035)"]
---

# Consensus decisions & escalation to Governance, escalations: cross-domain contract

Promises Governance (Management Team) that an issue of a Product Team reaches it only on a member's decision to escalate, and only after Business Support's consensus facilitation (a Coaching & Advice member outside the debate helps the team reach consensus, K-01) has failed (any matter; Strategy & Governance 7); and promises the team that the Management Team's decision comes back on this row: it binds the team only on a decision that belongs to the team, after the team and facilitation have both failed, and on a hiring decision is input that returns the matter to the team (The Board, E-0 to E-3, 10 December 2026). The team never sends a matter to the board of directors; where the Management Team referred a matter to the board of directors, the board's answer comes back on this same row (bss4-059; C54). Here "the board" is always Durion's board of directors (The Board, 11 December 2026). The team may withdraw an escalation once it reaches consensus itself (pt4-038), and Governance tells the team when a matter stalls (P-09). It covers the **escalations** part of the link only; limits and contract signature, which the same row carries, are not covered here.

## Context-map link realized

- Product Team context map, Management Team: "Consensus decisions & escalation | limits, contract signature; a matter the team still cannot agree after Business Support's facilitation, by a Coaching & Advice member outside the debate who helps the team reach consensus, for the Management Team's decision, with the team's withdrawal of the escalation when it reaches consensus itself (binding only on a decision that belongs to the team, once the team and Business Support's facilitation have both failed to reach consensus; on a hiring decision it is input, and the matter goes back to the team, which must still reach consensus), and the decision back, with the board of directors' answer on the Management Team's referral (The Board, E-0 to E-3, 10 December 2026) | Two-way" (`ontologies/product-team/domain-models/context-map.md`).
- Management Team context map, Product Teams: "Product Teams | Governance | Pricing, spending, outside-buying and signature limits out; contracts above delegated limits, above-limit purchases (decided in Governance by Above-limit purchase decision as a recorded exception, or declined: Board answer C-15) and budget items, requests for a price outside the team pricing limit, and a matter the team still cannot agree after Business Support's facilitation, by a Coaching & Advice member outside the debate who helps the team reach consensus, for the Management Team's decision, and the team's withdrawal of the escalation when it reaches consensus itself, in; the signature result (the signed contract or the reasons), the answer, the Management Team's decision on such a matter (binding only on a decision that belongs to the team, once the team and Business Support's facilitation have both failed to reach consensus; on a hiring decision it is input, and the matter goes back to the team, which must still reach consensus), with notice that a matter has stalled, the board of directors' answer on the Management Team's referral, and direction on a risk treatment the team and Enterprise risk did not agree, returned to the team (Q-030), back | Two-way" (`ontologies/management/domain-models/context-map.md`).

The row mixes three flows; this contract is written for one of them (open question 2).

## Owner

Consensus decisions & escalation (Product Team, Management domain) owns what is exposed: the issue as the team escalates it. Governance (Management Team) receives it and owns its resolution (Management domain map: "It resolves issues escalated when teams cannot reach consensus"). (A subdomain says where the responsibility lives; the accountable role is a separate question.)

## Exposed

| What | Kind of fact | Personal data | When it is available |
| --- | --- | --- | --- |
| The escalated issue | Event `pt:event/deadlock-escalation/issue-escalated`, emitted by `pt:operation/deadlock-escalation/hand-over-escalation`. P-35's six items, in order: (1) the decision needed, the options and the date needed; (2) why it belongs to the team and is not a reserved matter; (3) the steps taken (next row); (4) the positions on the matter, without naming members unless a member asks to be named; (5) whether it is a hiring decision, so the outcome is input (K-03); (6) only the personal data the matter needs (The Board, P-35, 11 December 2026) | Only what the matter needs: a candidate by applicant reference only, a member named only at the member's request, nothing about health, family or other protected matters (P-35 item 6) | Once a member has decided to escalate; any member may, once facilitation has failed (Strategy & Governance 7) |
| The steps already taken | Which steps the team has taken to resolve the issue, including that facilitation was held and has ended (date of the help-ended notice); never the content of coaching or facilitation (P-35 item 3) | no | With the escalated issue |
| That consensus facilitation has been tried | That Business Support's consensus facilitation was tried and has ended and consensus is still not reached; that is what makes a deadlock persistent, with no separate test (P-34) | no | With every escalated issue (Strategy & Governance 7) |
| The withdrawal | Event `pt:event/deadlock-escalation/escalation-withdrawn`, emitted by `pt:operation/deadlock-escalation/withdraw-escalation`: that the escalated matter is settled in the team, and when; nothing of the team's decision (pt4-038) | no | When the team reaches consensus itself before the Management Team's decision comes back |

## Required

| What | Kind of fact | Personal data | When it is needed |
| --- | --- | --- | --- |
| The Management Team's decision | The decision on the escalated matter, reached by Management Team consensus; it binds the team only on a decision that belongs to the team, after the team and facilitation have both failed, and on a hiring decision is input that returns the matter to the team (E-2; decisions of 5 December 2026). Sent by `mgmt:operation/escalated-deadlock-resolution/hand-over-outcome` as event `mgmt:event/escalated-deadlock-resolution/management-decision-returned`, which says whether it binds or, on a hiring decision, is input only (pt5-042, fifth open register); consumed by `pt:operation/deadlock-escalation/record-escalation-outcome` | depends on the matter | Before the team takes the matter up again |
| The board's answer, given on the Management Team's referral | Where the Management Team could not reach consensus and referred the matter (K-07), the board of directors' answer, passed on by `hand-over-outcome` (mgmt4-035) as event `mgmt:event/escalated-deadlock-resolution/board-answer-returned` (pt5-042). The team records it as "the board's answer, given on the Management Team's referral", apart from its own consensus; it binds the team on a decision that belongs to it, and on a hiring decision it is input (bss4-059; C54; K-03, K-04). The referral itself is recorded on the Management side (E-3) | depends on the matter | When the Management Team referred the matter |
| A stall notice | That the matter has stalled, and at which step: at once if the Management Team finds it cannot agree, and in any case after 10 working days with no Management decision and again every 10 working days (The Board, P-09, 11 December 2026). Event `mgmt:event/escalated-deadlock-resolution/escalation-stalled`, from the Management side's stall-notice operation (pt5-042, mgmt5-006) | no | When the matter stalls |

## Permitted interactions

This is an **agreed message** from the team to the Management Team, on the team's own initiative, with the outcome coming back. It is not an approval gate: the Management Team approves no vacancy and no selection through it.

| Who (subdomain or role) | May | May not |
| --- | --- | --- |
| Consensus decisions & escalation (Product Team) | Escalate an issue the team cannot resolve by consensus, once facilitation has failed, on any member's decision, sent by the Consensus facilitator; withdraw it once the team reaches consensus itself (pt4-038); record the Management Team's decision, or the board's answer on a referral, as such and take it back to the team (E-3; bss4-059) | Escalate any matter before consensus facilitation has been tried; escalate a reserved matter, which is referred instead (Strategy & Governance 7); pass on the content of coaching; send a matter to the board of directors (E-0); record the Management Team's decision as the team's own consensus; treat the decision on an escalated hiring decision as the team's decision, open a vacancy on it or hand anybody over for employment on it (Management domain map, Decisions from review, 5 December 2026; E-2) |
| Governance (Management Team) | Receive the escalation through the Management Team's Consensus facilitator, who checks that facilitation took place (P-17) and frames it for the Management Team's consensus (R-12); stop the resolution on a withdrawal, a decision already handed back standing (pt4-038); tell the team when the matter stalls (P-09); decide the escalated matter by Management Team consensus; the decision binds the team only on a decision that belongs to the team, after the team and facilitation have both failed, and on a hiring decision is input that returns the matter to the team (E-2); where the Management Team cannot reach consensus, take it to the board of directors and record that on the Management side (E-0, E-3) | Make the team's decision to open a vacancy or its selection: the outcome "only returns the matter to the team" (5 December 2026, kept by E-2) |

The Management Team learns which earlier steps have been taken from Business Support, never the content of coaching (Business Support domain map, Decisions from review, "What is shared on escalation?"); that is a separate link, not this one.

## Shared meaning

| Term | Glossary | Note |
| --- | --- | --- |
| *Proposed.* Deadlock escalation | Product Team | Proposed term; not yet in a glossary. The Technical Team's glossary has "Escalation (to the Management Team)" |
| Unresolved issue | Technical Team | In the Technical Team's glossary; no Product Team entry yet |
| Steps already taken | Business Support Team | In the Business Support and Technical glossaries |
| Hiring decision | Management Team | "a hiring decision (to open the vacancy, or to select a candidate)" |
| Input (outcome of an escalated hiring decision) | Management Team | The glossary term reads "Direction" ("The escalation gives direction"); under K-03 the Management Team's decision on a hiring decision is input, and on another matter that belongs to the team it binds. The glossary wording is the Management steward's to change (pt4-018) |
| Persistent deadlock | Product Team | In the Product Team glossary (draft; fifth open register, pt5-035): a deadlock is persistent once Business Support's facilitation has been tried and has ended and the team states it still has no consensus; no separate test (P-34) |
| Consensus facilitation | Business Support Team | The service of `bss:capability/consensus-facilitation` |

## Error behaviour

| When | Code | What the other side does next |
| --- | --- | --- |
| No member has decided to escalate (only a draft exists) | `pt.not-ready.escalation-not-decided-by-members` | Nothing; nothing is escalated |
| A matter is to be escalated and consensus facilitation has not been tried | `pt.not-ready.consensus-facilitation-not-tried` | Nothing; nothing is escalated |
| The Management Team's decision on an escalated matter is to be recorded or used as the team's own consensus | `pt.declined.escalation-outcome-not-the-teams-decision` | Nothing; the team records it as the Management Team's decision, and on a hiring decision returns to its own consensus |
| A Management Team decision (or the board's answer) arrives after the team withdrew the escalation because it reached consensus itself | `pt.withdrawn.escalated-issue-resolved-in-team` (meaning reworded, pt4-038) | Nothing; the decision is not recorded on the team's side, and Governance has already stopped on the withdrawal |

## Links

- Capability contracts on each side: [`deadlock-escalation.md`](deadlock-escalation.md); Management Team side: [`escalated-deadlock-resolution`](../../../management/knowledge-catalog/contracts/escalated-deadlock-resolution.md).
- Specifications: [`../specifications/deadlock-escalation.feature`](../specifications/deadlock-escalation.feature)
- Rules: [`../invariants/consensus-not-voting.md`](../invariants/consensus-not-voting.md); [`coaching-content-stays-behind-confidentiality-wall`](../../../business-support/knowledge-catalog/policies/coaching-content-stays-behind-confidentiality-wall.md); [`consensus-decision-making.md`](consensus-decision-making.md), guarantee 8.
- Decisions: Management domain map, Decisions from review, the two rows of 5 December 2026 on the route of a failed hiring consensus and on what the outcome yields; Business Support domain map, Decisions from review, "What is shared on escalation?".

## Open questions

1. Settled (The Board, E-0 to E-3): both context maps now word the flow as a matter the team still cannot agree after Business Support's facilitation, for the Management Team's decision.
2. The row mixes limits, contract signature and escalations. Whether each flow gets a row and a contract of its own is not decided; limits and contract signature are not covered here, and the limits are Governance's to expose.
3. Settled (The Board, P-35, 11 December 2026; pt4-076): an escalated issue holds six items (Exposed). A member is named only at the member's request; a candidate only by applicant reference.
4. Settled (The Board, E-2, 10 December 2026, superseding Strategy & Governance 6 and pt2-039 on this point): on a matter that is not a hiring decision the Management Team's decision binds the team. The row for `pt.undecided.escalation-outcome-for-other-matters` was removed earlier.
5. Settled (Management decisions steward survey, Strategy & Governance 7; second-register confirmations 15 and 16): direct discussion and consensus facilitation come before escalation, any member may escalate once facilitation has failed, and a reserved matter is referred, not escalated. The row for `pt.undecided.escalation-procedure-not-defined` was removed on 10 December 2026.
6. Settled (pt4-038, fourth open register, 11 December 2026): when the team reaches consensus after escalating, it withdraws the escalation and Governance stops. The earlier settlement for a matter it still could not agree after the return (to the board through Governance; tech-066; second-register confirmation 6) is superseded by E-0 to E-3. Settled (K-04): a hiring decision still without consensus after the Management Team's input opens no vacancy and hands nobody over; the team may withdraw the need.
7. Settled (The Board, R-12, 11 December 2026; pt4-085): `mgmt:role/management-consensus-facilitator` receives the escalation and records the decision and any referral to the board of directors; the CEO stays accountable for the process (R-20).
8. Settled (fifth open register, tech5-035, option B, 11 December 2026): one escalated-matters contract per team, with the same content items worded alike. This contract stays the Product Team's.
9. Settled (fifth open register, pt5-042, option A; X23): the Management Team's decision, the board's answer on a referral and the stall notice come back as `management-decision-returned`, `board-answer-returned` and `escalation-stalled` from `mgmt:capability/escalated-deadlock-resolution` (Required). The Management side's tool design names the stall operation `issue-stall-notice`, while the agreed name was `send-stall-notice`; `mgmt-strategy-governance` proposes `issue-stall-notice`; confirmed with the tool designs.
