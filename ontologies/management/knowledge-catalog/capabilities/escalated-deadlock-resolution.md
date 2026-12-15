---
id: mgmt:catalog/capability/escalated-deadlock-resolution
status: accepted
steward: mgmt:role/chief-executive-officer
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [mgmt:capability/escalated-deadlock-resolution]
sources:
  - ontologies/management/domain-models/domain-map.md (introduction; Strategy & Governance, Governance; Decisions from review, 5 December 2026, on the route of a hiring decision and on what an escalation's outcome yields)
  - ontologies/management/domain-models/context-map.md (section 3, Product Teams, Business Support Team and Technical Team rows to Governance)
  - ontologies/management/domain-models/journey-map.md
  - ontologies/business-support/domain-models/domain-map.md (Consensus facilitation & escalation support; Decisions from review, "What is shared on escalation?")
  - ontologies/product-team/domain-models/domain-map.md (Consensus decisions & escalation; open question 2)
  - ontologies/management/knowledge-graph/graph.yaml (capability, roles and journeys)
  - mgmt:catalog/policy/escalated-deadlocks-resolved-in-governance
  - mgmt:rag/organizational-operating-model
  - ontologies/management/domain-models/decisions-steward-survey.md (Strategy & Governance 3)
  - ontologies/management/domain-models/decisions-steward-survey.md (Strategy & Governance 6)
  - ontologies/management/domain-models/decisions-steward-survey.md (Strategy & Governance 7)
  - ontologies/management/domain-models/decisions-steward-survey.md (Strategy & Governance 17)
  - ontologies/management/domain-models/decisions-steward-survey.md (Strategy & Governance other 18)
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Service Management 6, Team Management 6)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Management 10, Management other 18)
  - ontologies/management/domain-models/reviews/survey-knock-on/conflicts/OUTCOME.md (conflict 3)
  - ontologies/management/domain-models/reviews/survey-knock-on/conflicts/OUTCOME.md (conflict 4)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (tech-066)
  - ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (pt2-039)
  - ontologies/management/domain-models/reviews/open-register-3/REVISIT.md (E-0 to E-3, 10 December 2026; they supersede tech-066, pt2-039, Strategy & Governance 6 and 7 as far as they set the escalation path and the outcome, confirmation 6, and C-32 as far as it concerns the board's answer binding a team)
  - ontologies/management/domain-models/reviews/open-register-3/CONFIRMATIONS-3.md (K-03, K-04, K-07)
  - ontologies/management/domain-models/reviews/open-register-3/FINAL-SET.md (P-17; R-20)
  - ontologies/management/domain-models/reviews/open-register-4/FINAL-SET.md (tech4-041, mgmt4-035, bss4-043, bss4-059, pt4-038)
  - ontologies/management/domain-models/reviews/open-register-4/BOARD-ANSWERS.md (P-09, P-34, P-35, R-12)
---

# Escalated deadlock resolution

Decides, as the Management Team, a matter that belongs to a team and that the team and Business Support's facilitation could not settle; binding, except on a hiring decision, where it is input (E-0 to E-3, K-03; wording agreed in tech4-041, fourth open register).

## Where it sits

Governance subdomain, Strategy & Governance domain, Management Team. (A subdomain says where the responsibility lives; it does not act.) The domain map lists "resolving escalated deadlocks" in Governance, as reserved authority and not line management. The Management Team's own deadlocks are not handled here: they sit in Consensus decisions & escalation (Management Team), see [Decision conflict handling](decision-conflict-handling.md) and the candidate capability Own-deadlock handling.

## Roles

- Accountable: Chief executive officer (`mgmt:role/chief-executive-officer`), for running the process; the outcome stays the Management Team's (The Board, R-20, 10 December 2026). A CEO or CTO who is party to the matter steps aside.
- Contributing: Management Team consensus facilitator (`mgmt:role/management-consensus-facilitator`): receives the team's escalation, checks that facilitation took place (P-17), frames it for the Management Team's consensus under the conflict-of-interest rule and the executive decision list, and records the decision, and the referral to the board if the Management Team cannot agree (The Board, R-12, 11 December 2026; K-07); Chief technology officer (technical judgement on escalated technical deadlocks); Governance rules steward (checks whether the matter is reserved, R-12, and records the resolution against the operating rules).
- On the other side: in each team the **Consensus facilitator** sends the matter to the Management Team and records the Management Team's decision (The Board, E-3, 10 December 2026; R-40, R-42 and R-55 settle the same way). The journey's stage 3 still names the Team governance liaison (Product Team) and the Business Support consensus steward; the graph change is listed for the steward. The Consensus facilitator and the Conflict coach (Business Support Team) report the steps already taken.

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate. Mode: human-only, with an AI-assisted secondary mode. Provider: in-house. Reason given in the graph: a team accepts a deadlock ruling only from accountable people it trusts; AI at most summarizes the steps already taken.

## Starts when

A Product, Business Support or Technical Team escalates a decision it could not reach by consensus (context map: "escalated deadlocks in" from Product Teams; own hiring decisions "escalated when consensus is still not reached after facilitation" from the Business Support and Technical Teams). Before it escalates, Business Support's consensus facilitation has been tried and has failed: it is the only step Business Support requires or reports as required (conflict 4). The Management Team expects direct discussion; Business Support does not verify it (bss4-043, fourth open register). The Management Team asks the team about it and records it as information, and no escalation is blocked for want of it. Any member may escalate once facilitation has failed; a service complaint between teams uses the same route (Strategy & Governance 7). There is no test of being stuck beyond that: a member may escalate once facilitation was tried and brought no consensus, on the team's own statement, and Business Support checks only that facilitation took place (The Board, P-17, 10 December 2026). The team's Consensus facilitator sends the matter (E-3). The route applies to every team but the Management Team: every Product Team, the Durion Product Team, the Business Support Team and the Technical Team (E-1). In `mgmt:journey/escalated-deadlock-resolution` this is stage 6, after the escalation (stage 3), the consultation on the steps already taken (stage 4) and the check for conflicts of interest (stage 5).

## Ends when

The outcome has been returned to the team that escalated. The outcome is the **Management Team's decision**. It binds the team only on a decision that belongs to the team, after the team and Business Support's facilitation have both failed to reach consensus; on a hiring decision it is input, and the matter goes back to the team, which must still reach consensus itself (The Board, E-0, E-2 and K-03, 10 December 2026; for hiring, the decision of 5 December 2026 and C-32). A matter that does not belong to a team (a reserved matter) is not decided this way. A team never sends a dispute to the board itself: the board weighs in only when the Management Team cannot reach consensus on the matter, and that referral is recorded on the Management side (E-0, E-3). Where the board has answered, the outcome returned is the board's answer. The journey's outcome adds that the matter is recorded; recording is stage 7 ([Team decision recording](team-decision-recording.md) and the team's own decision record, kept by the team's Consensus facilitator, E-3).

## Exceptions

Settled by a recorded decision:

- On escalation the Management Team talks with Business Support first and learns only which earlier steps have been taken, never the content of coaching. Escalated deadlock resolution itself asks Business Support for them (Strategy & Governance 7). A content-free fact of Business Support's suitability check is kept and shown on escalation, and the team supplies the steps Business Support never saw, such as direct discussion (Strategy & Governance other 17).
- Coaching & Advice alone keeps, as process history, that a suitability check was made, on which team and date, and its result (which may be "not the applicable step"), with no person, content or reasons; it is shown here on escalation only. The team and the Management Team keep nothing of it (conflict 3, A).
- A matter is taken up when Business Support's consensus facilitation has been tried and consensus is still not reached; for a hiring decision, after Business Support's consensus facilitation (Strategy & Governance 7). Direct discussion is expected and asked about, never a gate (conflict 4).
- A reserved matter is referred to the Management Team, not escalated as a deadlock (Strategy & Governance 7).
- The resolution is the Management Team's consensus. Before it decides, the Management Team applies the conflict-of-interest check (Strategy & Governance 3); a CEO or CTO who is party to the matter steps aside for the other (Strategy & Governance 6, kept for that point only; K-03 replaces it for the outcome of a team's decision).
- **The outcome binds only on a decision that belongs to the team, and not on hiring** (The Board, E-2 and K-03, 10 December 2026; K-03 replaces Strategy & Governance 6 for team decisions). It binds after the team and Business Support's facilitation have both failed to reach consensus. The team records it as the Management Team's decision, apart from its own consensus. On a hiring decision the outcome is the Management Team's input and the matter goes back to the team, which must still reach consensus itself; no vacancy is opened and nobody is handed over for employment on the outcome alone. This holds for opening a vacancy too: when a team other than the Management Team cannot agree to open a vacancy and facilitation fails, the Management Team's decision is input, and the team must still agree before a vacancy is opened; L-29a (it binds) is the Management Team's own case only (The Board, round 5b, 15 December 2026). A matter that does not belong to a team (a reserved matter) is not decided this way: it is referred, and the board's approval is still needed where the board's reserved set says so.
- **The Management Team cannot agree.** Its own-deadlock route applies ([Own-deadlock handling](own-deadlock-handling.md): Business Support coaching, then the CEO or the CTO), and the escalating team is told when the matter stalls (Strategy & Governance 6). **The board weighs in only here**, when the Management Team cannot reach consensus (E-0). The referral to the board is recorded by the Management Team's Consensus facilitator (`mgmt:role/management-consensus-facilitator`; The Board, K-07, 10 December 2026), and the board's answer on the Management side (E-3): Board reporting puts the matter to the board and brings the answer in, and this capability returns the answer to the team as the outcome. The referral and the board's answer are recorded in Own-deadlock handling's two existing operations, widened with "whose matter" (mgmt4-035 A), and a team's matter goes straight to the board with no CEO-or-CTO step (mgmt4-022). The board's answer binds the team on a decision that belongs to it (C-02), and on a hiring decision it is input (K-03, K-04; C-32's "direction" aligned to K-03, mgmt4-014); the team records it as "The board's answer, given on the Management Team's referral" (bss4-059).
- **The team is told when the matter stalls** (The Board, P-09, 11 December 2026): at once if the Management Team finds it cannot agree, and in any case after 10 working days with no Management Team decision, then every 10 working days; each notice says only that the matter has stalled and which step it is at.
- **The team settles it itself** (pt4-038): the team's consensus stands, its Consensus facilitator withdraws the escalation and the resolution stops; a decision already handed back stands as recorded.
- **A team never sends a dispute to the board itself** (E-0). There is no second escalation from the team and no team-side referral to the board. This supersedes FINAL-SET tech-066, open register 2 pt2-039 and confirmation 6, and the team-to-board half of Q-087 (a team that still could not agree after the outcome sent the matter "to the board with each member's position" through Governance).

Settled (The Board, K-04, 10 December 2026): on a hiring decision still without consensus after the Management Team's input, no vacancy is opened and nobody is handed over until the team agrees; the team may withdraw the need.

Settled in the fourth open register (11 December 2026), formerly open: how long a matter may stall before the team is told (P-09, above); and whether a team's matter passes through the CEO or the CTO before the board (mgmt4-022: it does not; the CEO-or-CTO step belongs only to the Management Team's own matters, E-0 and E-1).

Governance's direction on a risk treatment the team and Enterprise risk did not agree returns the matter to the team, which agrees the treatment by consensus (Q-030 option A). This is a disagreement between a team and Enterprise risk, not a team that cannot reach consensus, so E-2 is not read as changing it; listed for confirmation.

## Rules it depends on

- [Escalated deadlocks are resolved in Governance](../policies/escalated-deadlocks-resolved-in-governance.md) (Management Team, draft).
- [Code of conduct and conflict-of-interest rule set in Governance](../policies/code-of-conduct-and-conflict-of-interest-rule-set-in-governance.md) (Management Team, draft): every team applies the rule; its content is not recorded.
- [Coaching content stays behind the confidentiality wall](../../../business-support/knowledge-catalog/policies/coaching-content-stays-behind-confidentiality-wall.md) (Business Support Team, draft).
- [Consensus, not voting](../../../product-team/knowledge-catalog/invariants/consensus-not-voting.md) (Product Team, draft): the team's own decision stays a consensus decision.
- [Consensus decision-making (common)](../contracts/common-consensus-decision-making.md), guarantee 8: a hiring decision still unresolved after facilitation is escalated to the Management Team in Governance.
- Context-map design rule: interfaces to Product Teams are never routine approval gates. Only a decision a team itself escalates is taken up.

## Used by

- `mgmt:journey/escalated-deadlock-resolution`, stage 6, "Resolution of the deadlock by the Management Team".
- Also, in the graphs, not taken through phase 5 here: `bss:journey/escalation-support` (stages 2 and 5), `bss:journey/unresolved-issue-escalation` (stage 3), `bss:journey/service-complaint-resolution` (stage 4), `bss:journey/unfulfilled-commitment-resolution` (stage 4) and `tech:journey/unresolved-issue-escalation` (stage 3).

## Specification

[`../specifications/escalated-deadlock-resolution.feature`](../specifications/escalated-deadlock-resolution.feature)

## Contract

[`../contracts/escalated-deadlock-resolution.md`](../contracts/escalated-deadlock-resolution.md) (draft)

## Open questions

Settled on 7 December 2026: the resolution is the Management Team's consensus (Strategy & Governance 6); the steps required before escalation and who may escalate (Strategy & Governance 7); the conflict-of-interest check comes before the resolution (Strategy & Governance 3); a service complaint between teams uses this route (Strategy & Governance 7). Settled on 10 December 2026 (The Board, E-0 to E-3, superseding Strategy & Governance 6 on the outcome): the outcome binds the team only on a decision that belongs to it, after the team and Business Support's facilitation both failed (K-03, 10 December 2026), and on a hiring decision it is input; the board weighs in only when the Management Team cannot agree, and the Management Team's Consensus facilitator records the referral (K-07).

1. *Settled* (The Board, R-20, 10 December 2026): the CEO is accountable for running the process; the outcome stays the Management Team's.
2. *Settled* for the test (The Board, P-17; P-34: no separate test of persistence): failed facilitation on the team's own statement is the whole test. *Settled* (P-09): the stall notice goes at once when the Management Team cannot agree, and after 10 working days with no decision, then every 10 working days. Settled (mgmt5-006 A, fifth open register, 11 December 2026): `issue-stall-notice` sends it as `mgmt:event/escalated-deadlock-resolution/escalation-stalled` (agreed name `send-stall-notice`; the renaming to an accepted verb is to be confirmed).
3. *Settled* (The Board, P-35, 11 December 2026): an escalation holds six items, in order (contract, Inputs); a candidate is named only by applicant reference and nothing about health, family or other protected matters is included. Still open: how a matter that rests on a member's TMLU is put without TMLU content.
4. *Settled* (The Board, P-27 and P-40, K-24, 10 December 2026: P-40 governs the meeting and P-27 the record, and both apply in every team; [Conflict-of-interest rule setting](conflict-of-interest-rule-setting.md)): a member with a stake may give facts when asked, then leaves the discussion and takes no part in consensus, and the record notes in one line that and why. The rule's text is not yet published.
5. *Settled* (pt4-038, fourth open register): when the team resolves the matter itself after escalating, it withdraws the escalation and the resolution stops; a decision already handed back stands. Settled (K-04): on a hiring decision still without consensus after the Management Team's input, no vacancy is opened and nobody is handed over until the team agrees; the team may withdraw the need.
6. The outcome goes back as `management-decision-returned` or `board-answer-returned` (pt5-042 A, X23, tech5-037 A, fifth open register), on the escalation rows made two-way; the cartographer redraws them. No context-map row yet carries the outcome back to any team, and none carries the escalation of a Business Support or Technical Team matter that is not a hiring decision. Reported as hand-overs with no row.
7. Whether an unfulfilled commitment (a Business Support journey) is an escalated deadlock is not recorded.
8. Whether the operating model's "action to protect team autonomy and performance" after repeated deadlock is part of this capability or of Product portfolio management (team failure determination) is not recorded.
