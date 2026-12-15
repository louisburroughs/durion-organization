---
id: tech:catalog/capability/member-transfer-handover
status: accepted
steward: tech:role/mentor
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [tech:capability/member-transfer-handover]
sources:
  - ontologies/technical/domain-models/domain-map.md (Talent Development; Decisions from review, "Who decides a transfer?")
  - ontologies/technical/domain-models/context-map.md
  - ontologies/technical/domain-models/journey-map.md
  - ontologies/technical/domain-models/role-map.md
  - ontologies/management/domain-models/journey-map.md (Moving an employee between teams)
  - ontologies/management/domain-models/context-map.md
  - ontologies/product-team/domain-models/journey-map.md (Technical Team member selection)
  - ontologies/business-support/domain-models/journey-map.md
  - tech:catalog/policy/transfer-needs-selection-by-the-receiving-team
  - mgmt:catalog/invariant/only-management-ends-employment
  - pt:catalog/contract/technical-team-member-selection
  - mgmt:rag/organizational-operating-model
  - ontologies/technical/domain-models/decisions-steward-survey.md (Talent Development 4)
  - ontologies/technical/domain-models/decisions-steward-survey.md (Talent Development 5)
  - ontologies/management/domain-models/reviews/open-register-2/confirm-apply/ROUND-3-OUTCOME.md (Q-126, Hand-over)
  - ontologies/management/domain-models/reviews/open-register-2/confirm-apply/BOARD-ANSWERS.md (C-29)
  - ontologies/management/domain-models/reviews/open-register-4/FINAL-SET.md (tech4-069, tech4-070, tech4-071, pt4-037)
  - ontologies/management/domain-models/reviews/open-register-4/BOARD-ANSWERS.md (R-03)
---

# Member transfer handover

Supports a selected member's move out of the Technical Team by handing over, with the member, what the receiving team needs to know about the member's skills and remaining development needs. It hands over knowledge about the member; it decides no transfer and changes nobody's membership, role, pay, employment record or access.

## Where it sits

Subdomain **Advancement & transfer pathways**, in the Technical Team's **Talent Development** domain. The subdomain says where the responsibility sits; it does not act.

The graph relates the capability to:

- **Membership & hiring** of a Product Team and of the Business Support Team: "selection of the member and intake into the team".
- **Membership & hiring** of the Technical Team (Team Management domain): "adjustment of the Technical Team's membership after the move".

The two-way Product Team row "Advancement & transfer pathways" is widened to carry the hand-over for a member the team has selected and who consents (fourth open register, tech4-070), with a cross-domain contract. The Management row (K-26) is widened to two-way and carries the hand-over and the decline on its own cross-domain contract (tech5-045, fifth open register, 11 December 2026). The Business Support row is to be widened the same way (C50). Other rows that touch the subdomain carry "members available for selection", "advancement & transfer outcomes" out to the Management Team (Talent retention) and "readiness" in from Mentoring & skill growth. See Open questions 2.

## Roles

- **Accountable:** Mentor (`tech:role/mentor`).
- **Contributing:** Capability assessor (`tech:role/capability-assessor`): "Summary of assessed skills and remaining development needs". Talent pathway steward (`tech:role/talent-pathway-steward`): "Coordination with the selecting team". Management membership steward (`mgmt:role/management-membership-steward`): receives the hand-over for a move into the Management Team (R-03).
- **The member concerned** takes part: the hand-over is done "with the member" (graph description and mode reason). No role in the graph stands for a member.
- **On the receiving side:** Membership coordinator (`pt:role/membership-coordinator`) for a Product Team (Product Team journey map, *Technical Team member selection*, stage 3); Business Support membership coordinator (`bss:role/bss-membership-coordinator`) for the Business Support Team (Technical journey map, *Transferring a member to the Business Support Team*, stage 6); Management membership steward (`mgmt:role/management-membership-steward`, accountable, with the Management consensus facilitator contributing) for a move into the Management Team (R-03, The Board, 11 December 2026).
- **In `mgmt:journey/employee-transfer-between-teams`, stage 1:** the stage's roles are the Talent pathway steward, the Membership coordinator of the Product Team, the Membership coordinator of the Technical Team (`tech:role/membership-coordinator`), the Reward and retention specialist (`mgmt:role/reward-and-retention-specialist`) and the Mentor.

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate, from the graph: mode **AI-assisted**; provider **in-house**. Reason given there: "Handover is done with the member and the receiving team and involves confidential development needs; AI can draft the summary."

## Starts when

- A receiving team has selected the member: `tech:journey/transfer-to-product-team` and `tech:journey/transfer-to-business-support`, stage 4, "Handover to the receiving team", after stage 3, the selection; `pt:journey/technical-team-member-selection`, stage 3, "Transfer hand-over from the Technical Team".
- In `tech:journey/membership-adjustment-after-transfer`, stage 2, "Agreement of the move date and handover", after the "Notice of the selection".
- In `mgmt:journey/employee-transfer-between-teams`, stage 1, "Receipt of the agreed move": two teams have agreed that an employee moves from one to the other (the journey's trigger). This capability gives the Management Team nothing there: the named transfer outcome reaches it from Advancement and transfer reporting, added to that stage before Advancement outcome intake (Technical steward survey, Talent Development 5).

## Ends when

The receiving team has, from a hand-over the member took part in, what it needs to know about the member's skills and remaining development needs.

Outside this capability: the selection (the receiving team's); making members available (Transfer candidate availability); adjusting the Technical Team's membership and agreeing the move date (Membership change handling); reallocating the member's responsibilities (Responsibility cover planning); the member's TMLU, which ends on the transfer out with its record kept closed in Responsibilities & TMLUs while the receiving team negotiates a new one (Talent Development 4); onboarding in the receiving team; the report of the transfer outcome to the Management Team (Advancement and transfer reporting, received by Advancement outcome intake); role, pay, agreement, profit-share eligibility, the employment record, payroll and access (stages 2 to 5 of `mgmt:journey/employee-transfer-between-teams`).

## Exceptions

Settled by a recorded decision:

- **No hand-over without a selection.** A member moves only when a Product Team or the Business Support Team has selected the member ([policy](../policies/transfer-needs-selection-by-the-receiving-team.md)). Nothing is handed over about a member no receiving team has selected.
- **The hand-over ends no employment and decides no transfer.** The decision to end employment is reserved to the Management Team ([invariant](../../../management/knowledge-catalog/invariants/only-management-ends-employment.md)); the transfer is decided by the receiving team's selection.
- **No TMLU is handed over.** On a transfer out the Technical Team TMLU ends and its record stays closed in Responsibilities & TMLUs; it does not move with the member, and the receiving team negotiates a new one (Technical steward survey, Talent Development 4).
- **The hand-over tells the Management Team nothing.** The named transfer outcome is reported in Advancement and transfer reporting, once the TMLU is closed (Talent Development 4 and 5).
- **Every agreed move the member consents to.** The hand-over runs for every agreed move the member consents to, including a member exchange, a team rebuilt by Product portfolio management and a move to the Management Team where such a move is agreed, and its receiver is the team the member joins (C-29, The Board, 10 December 2026). Nothing is handed over for a move the member has not consented to.
- **Receivers and the source of an exchange** (third open register, tech3-037 and tech3-029, 10 December 2026). In a member exchange the fact of the move comes from `pt:capability/member-exchange`, which comes before the hand-over, and the receiver is the Membership & hiring of the team the member joins. For a move to the Management Team, the receiver is the Management Team's Membership & hiring; such a move is allowed and goes through the Management Team's own hiring (K-26), and the receiving role is the Management membership steward (R-03).
- **A selection is a hiring decision** (fourth open register, pt4-037, 11 December 2026). An escalated selection returns to the selecting team with the Management Team's input, and no hand-over follows until that team reaches consensus (K-03, K-04).
- **A member who declines the move** (tech4-071): nothing is handed over and no move takes place; the member stays and their readiness finding stands until it lapses; the Talent pathway steward tells the selecting team only that the member has declined, with no reasons; the selection ends and the team may select someone else. A decline is not counted, and nothing about it goes into the readiness record or to the Management Team.
- **A member who objects to part of the hand-over** (tech4-071): the member, the Mentor and the Capability assessor go through the summary; what the member still objects to is left out and the member may add a short statement; the rest is handed over. If the receiving team cannot go ahead without what was left out, that is its own decision about its selection, taken by its consensus.

From the graph (candidate), not from a decision:

- **Nothing is handed over without the member taking part,** and a summary an AI agent drafted is a draft, not the hand-over (graph description and mode reason).

Not settled; each is an open question:

- The selection is withdrawn, or the member leaves, before the hand-over (Open questions 7).

## Rules it depends on

- [A transfer needs selection by the receiving team](../policies/transfer-needs-selection-by-the-receiving-team.md) (Technical Team, draft).
- [Only the Management Team ends employment](../../../management/knowledge-catalog/invariants/only-management-ends-employment.md) (Management Team, draft).
- [The team selects members from the Technical Team](../../../product-team/knowledge-catalog/policies/team-selects-members-from-the-technical-team.md) (Product Team, draft): the selection that starts the hand-over is the receiving Product Team's own.

No rule in any catalog says what the receiving team "needs to know", what is held back, who may see it or for how long (Open questions 6). The operating model lists "hiring and transfer procedures" under "To define"; it is evidence, not policy.

## Used by

- `mgmt:journey/employee-transfer-between-teams`, "Moving an employee between teams", stage 1, Receipt of the agreed move. The specification and contract are written for this use and for the transfer journeys it rests on.
- Also, in the graphs, not taken through phase 5: `tech:journey/transfer-to-product-team` (stage 4), `tech:journey/transfer-to-business-support` (stage 4), `tech:journey/membership-adjustment-after-transfer` (stage 2), `pt:journey/technical-team-member-selection` (stage 3), `bss:journey/person-access-lifecycle` (stage 3) and `mgmt:journey/product-team-rebuild` (stage 3).

## Specification

[`../specifications/member-transfer-handover.feature`](../specifications/member-transfer-handover.feature)

## Contract

[`../contracts/member-transfer-handover.md`](../contracts/member-transfer-handover.md) (draft). Cross-domain contract for the hand-over to a Product Team: [`../contracts/advancement-transfer-pathways-to-membership-hiring-member-hand-over.md`](../contracts/advancement-transfer-pathways-to-membership-hiring-member-hand-over.md) (draft, tech4-070). None yet for Business Support or the Management Team (Open questions 2).

## Personal data

That a member has been selected, the summary of assessed skills and the remaining development needs are facts about an identifiable member; the graph calls the development needs confidential. They are held where the work sits, in Advancement & transfer pathways, and never in this repository. The receiving team holds what it is handed once it is handed it; what it may keep, and for how long, is not recorded.

No law is stated here. Which rules apply to passing an employee's assessment and development information between teams of one employer (US federal law first, then the states involved, which are not listed; Canada differs federally and by province) has no source in the RAG.

## Open questions

1. *Closed (Talent Development 5):* the hand-over does not tell the Management Team of the agreed move; Advancement and transfer reporting reports the named transfer outcome, and is added before Advancement outcome intake in stage 1 of `mgmt:journey/employee-transfer-between-teams`. Whether this capability should then leave that stage is for the Management graph.
2. **Rows for the hand-over.** *Partly closed (fourth open register, tech4-069 and tech4-070):* the Product Team row is widened and a cross-domain contract and event are written. *Closed for the Management row (tech5-045, fifth open register, 11 December 2026):* the K-26 row is widened to two-way, with the cross-domain contract `tech:catalog/contract/advancement-transfer-pathways-to-mgmt-membership-hiring-member-hand-over` and the same event ids. A decline is announced by the event `tech:event/member-transfer-handover/member-declined-move` on both contracts (tech5-043). Still open: the Business Support row (C50, to the cartographer, then a contract by Business Support, bss5-022); and any link between Advancement & transfer pathways and the Technical Team's own Membership & hiring.
3. *Closed (fourth open register, tech4-071, 11 December 2026):* **the member's say.** See Exceptions: a decline (`tech.withdrawn.member-declined-move`) and an objection to part of the content (`tech.not-ready.hand-over-content-not-agreed-by-member`); `tech.undecided.member-does-not-agree-to-hand-over` is retired here. The register notes the kind may be policy content; if The Board treats it so, the same text stands as its option A.
4. **The accountable role.** The graph makes the Mentor accountable and gives the Talent pathway steward "Coordination with the selecting team"; the journeys' stage roles name the Talent pathway steward first. Who holds either role is a role question, parked in the Management domain map's open questions.
5. **Moves that are not a selection by a Product Team or the Business Support Team.** *Decided (C-29, 10 December 2026):* a hand-over is made for every agreed move the member consents to (a member exchange; people chosen when Product portfolio management rebuilds a team, `mgmt:journey/product-team-rebuild`, stage 3; a move to the Management Team), and its receiver is the team the member joins; `tech.undecided.hand-over-outside-receiving-teams` is retired. *Settled in the third open register (10 December 2026):* in an exchange the fact comes from `pt:capability/member-exchange`, which `precedes` this capability (tech3-029), and the receiver is the Membership & hiring of the team the member joins; for a move to the Management Team, where such a move is agreed, the receiver is `mgmt:subdomain/membership-hiring` (tech3-037). The Board allowed such a move on 10 December 2026 (K-26, A9): it goes through the Management Team's own hiring, like any other candidate. *Closed (R-03, 11 December 2026):* the receiving role is the Management membership steward. The fact of the move comes back as the approval on the K-26 row.
6. **What is handed over.** What the receiving team "needs to know", whether anything from the member's development record is held back, who in the receiving team may see it and for how long.
7. **A selection withdrawn, or a member who leaves, before the hand-over.** The handling is not recorded.
8. **Order against the membership adjustment.** `tech:journey/transfer-to-product-team` puts the hand-over (stage 4) before Membership change handling (stage 5); `tech:journey/membership-adjustment-after-transfer` and `mgmt:journey/employee-transfer-between-teams` put the two in one stage. Whether the move date is agreed before, with or after the hand-over is not recorded. Decided only that closing the TMLU (stage 5) finishes before the outcome is reported (stage 7) (Talent Development 4).
9. **The Business Support side.** `bss:capability/member-selection` does not mention members made available by the Technical Team (Technical journey map, gap). C50 (fourth open register) is agreed in substance: the Business Support row is widened to two-way, mirroring the Technical row, with the hand-over for a member Business Support has selected and who consents. Not yet drawn; no contract yet.
10. **A signal for the change of access.** `bss:journey/person-access-lifecycle`, stage 3, uses this capability and records the gap "No signal from a team to Identity & access management when responsibilities move is described". No source says this capability gives that signal.
