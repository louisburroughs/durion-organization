---
id: mgmt:catalog/contract/board-reporting
status: accepted
steward: mgmt:role/corporate-secretary
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: mgmt:capability/board-reporting
graph_nodes: [mgmt:capability/board-reporting]
sources:
  - mgmt:catalog/capability/board-reporting
  - mgmt:catalog/specification/board-reporting
  - mgmt:catalog/policy/profit-participation-rules-set-by-management-applied-by-business-support
  - mgmt:catalog/contract/capital-allocation
  - ontologies/management/domain-models/domain-map.md
  - ontologies/management/domain-models/context-map.md
  - ontologies/management/domain-models/journey-map.md
  - ontologies/management/knowledge-graph/graph.yaml
  - ontologies/management/domain-models/decisions-steward-survey.md (Strategy & Governance 1)
  - ontologies/management/domain-models/decisions-steward-survey.md (Strategy & Governance 8)
  - ontologies/management/domain-models/decisions-steward-survey.md (Finance & Investor Relations 2)
  - ontologies/management/domain-models/decisions-steward-survey.md (Shared Operations 9)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (mgmt-087)
  - ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (mgmt2-031)
  - ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (mgmt2-042)
  - ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (mgmt2-043)
  - ontologies/management/domain-models/reviews/open-register-2/CONFIRMATIONS.md (1, 4, 20)
  - ontologies/management/domain-models/reviews/open-register-2/confirm-apply/BOARD-ANSWERS.md (C-02, C-06)
  - ontologies/management/domain-models/reviews/open-register-2/confirm-apply/ROUND-2-OUTCOME.md (Q-018, Q-019, Q-086, Q-087)
  - ontologies/management/domain-models/reviews/open-register-3/REVISIT.md (E-0 to E-3)
  - ontologies/management/domain-models/reviews/open-register-3/FINAL-SET.md (P-39, P-42, R-23, R-33)
  - ontologies/management/domain-models/reviews/open-register-3/CONFIRMATIONS-3.md (K-03, K-04, K-07)
  - ontologies/management/domain-models/reviews/open-register-2/confirm-apply/BOARD-ANSWERS.md (C-32)
  - ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (mgmt2-032)
  - ontologies/management/domain-models/reviews/open-register-3/FINAL-SET.md (mgmt3-026)
  - ontologies/management/domain-models/reviews/open-register-4/FINAL-SET.md (mgmt4-014)
  - ontologies/management/domain-models/reviews/open-register-5/FINAL-SET.md (mgmt5-082)
---

# Board reporting: capability contract

Promises the board that what it receives as its reporting has been approved by the accountable role holder and carries the corporate measures, the risk appetite reporting and the audit and control findings; and promises the subdomain that puts a matter to the board that the board's oversight and approval come back as the board gave them, and never as an approval the board has not given. The grouping of inputs and outputs is *Proposed*.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The corporate performance measures | The corporate measures for the reporting cycle (graph: "source of the corporate performance measures") | Strategy (same domain) | no | for the board's reporting |
| The risk appetite reporting | Reporting against the risk appetite (context map: "Risk appetite reporting") | Enterprise risk | no | for the board's reporting |
| The audit and control findings | Findings on controls (graph: "source of audit and control findings"). On the row Compliance to Governance ("control status, for the board") | Compliance | no | for the board's reporting |
| The outside auditor's findings | Audit findings and management letters (context map, External auditors and Governance; "findings reported to the board") | Outside auditor (external party, through an anti-corruption layer) | no | when the auditor has reported |
| *Proposed.* Technology reporting | Open: what it covers (graph, candidate role edge only) | Chief technology officer | no | Open |
| A matter for the board's approval | What the board is asked to approve, and where the matter sits. Only a matter in the board's reserved set (Strategy & Governance 1): signatories and the bank mandate, company-level transactions, a product sale or spin-off, appointing the outside auditor, rules defining reserved authority (the executive decision list among them), the risk appetite, the profit rules the Management Team is paid under, larger capital spending, the C-level roles, changes to the board's own membership, and capital allocation for the portfolio, borrowing and capital-raise terms (Finance & Investor Relations 2), plus any a later recorded decision adds. Each comes after the Management Team's consensus. "Larger capital spending" means anything outside the board-approved annual budget, any single commitment above 5% of the annual operating budget, and any commitment longer than 12 months; items in that budget are routine (The Board, P-39, 10 December 2026; the 5% is `mgmt-shared-operations`' proposal, accepted). The Management Team's share of corporate profits is a percentage of distributable profit that the Management Team proposes yearly and the board sets; no percentage is proposed until profit definitions are agreed (P-42); the budget steward prepares it and the Financial controller supplies the figures (R-23). *Proposed:* Open: how each reaches Governance (open question 3) | The subdomain where the matter sits: Team budget & profit-share allocation (larger items of the corporation's own capital spending; the team's profit share), Accounting & financial reporting (the profit rules the Management Team is paid under), Capital planning (capital allocation, borrowing, capital-raise terms), Governance and Product portfolio management for their own reserved matters; Membership & hiring (the Management Team's view, given by consensus, with the candidates it has screened and proposes for a successor CEO or CTO; the board chooses and appoints; Confirmation 1 of the second open register, 10 December 2026) | no for these; yes for a matter about a person (a complaint about a C-level executive, a C-level role, candidates for a successor CEO or CTO), held in Governance | when a matter is put |
| A team's matter the Management Team could not agree, for the board's answer | A team's escalated matter on which the Management Team could not reach consensus, with the steps already taken, referred to the board from the Management side (The Board, E-0 and E-3, 10 December 2026). Not a matter of the reserved set: the board is the last step for it. A team never sends one itself | Governance (`mgmt:capability/escalated-deadlock-resolution`) or Consensus decisions & escalation (Management Team; `mgmt:capability/own-deadlock-handling`): the Management Team's Consensus facilitator records the referral (The Board, K-07, 10 December 2026); *Proposed:* which of the two capabilities holds the operation is still open (that contract's open question 7) | depends on the matter; held in Governance | when the Management Team cannot agree on a team's matter |
| The approval of the board pack | That the accountable role holder has approved the assembled pack | Corporate secretary | no | always, before anything passes to the board |
| Notice that an outside fraud investigation is open | That an outside investigation of a suspected fraud implicating anyone in Accounting & financial reporting (the Financial controller among them) is open; not the findings. Governance is told whenever anyone in Accounting & financial reporting is investigated (open register 2, mgmt2-031, mgmt2-032; Confirmations 4 and 20, 10 December 2026) | Compliance | no (named by kind; the person is not named here) | when such an investigation opens |
| The result of a closed outside fraud investigation | The established loss and the control failures found, for the board (mgmt2-031). Governance reports it and acts on none of it | Compliance | no | when the investigation closes |
| The result of the later review of binding emergency decisions | The result of the review that sits in Enterprise risk (`mgmt:capability/emergency-declaration-and-coordination`, operation `record-binding-decision-review`), for the board (mgmt2-042) | Enterprise risk, over row 42 | no | after an emergency is closed and its binding decisions reviewed |
| A shared emergency part the executives cannot agree | That Enterprise risk has declared an emergency touching both the CEO's and the CTO's domains and that the CEO and the CTO cannot agree the shared part in the time it allows (open register mgmt-087; mgmt2-043) | Chief executive officer or Chief technology officer; the declared emergency from Enterprise risk | no | when the shared part goes to the board |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The board pack | The board's reporting and the matters put for approval, as approved by the accountable role holder | Board of directors & advisors (external party, through an anti-corruption layer; context map: "board reporting") | depends on the matters; none in the capital allocation journey |
| The board's oversight and approvals, brought back | What the board decided on a matter, as the board gave it (graph description; context map: "Oversight, approvals") | The subdomain where the matter sits. Team budget & profit-share allocation is on the map; Capital planning for capital allocation, borrowing and raise terms (Finance & Investor Relations 2); Procurement, for a recorded decision on a larger capital item before Corporate purchasing buys (Shared Operations 9); *Proposed:* for the others no context-map row carries it (Open) | depends on the matter |
| The board's decisions, for the corporate record | What is to be minuted and recorded as resolutions (`mgmt:journey/board-reporting-cycle`, stage 5) | Governance (Corporate records keeping; same subdomain) | depends on the matter |
| The board's answer on a team's matter the Management Team could not agree | What the board answered; it binds the team (C-02), except on a hiring decision, where it is input and the team must still reach consensus (K-03, K-04; C-32's "direction" read as input, mgmt4-014; mgmt5-082) | Governance (`mgmt:capability/escalated-deadlock-resolution`, operation `hand-over-outcome`, which returns it to the team; Q-086 option B) | depends on the matter |
| The board's appointment of a successor CEO or CTO | That the board has chosen and appointed the person, for new-hire intake (Confirmation 1; Q-018) | Talent acquisition (`mgmt:capability/new-hire-intake`), on drawn row 168 (Governance to Talent acquisition), *Proposed:* event `mgmt:event/board-reporting/successor-appointed` (draft name given by Governance), under [`governance-to-talent-acquisition-board-appointees`](governance-to-talent-acquisition-board-appointees.md) | yes |
| Notice to the board of a shared emergency decision | That the shared part of a declared emergency is the board's to decide, because the CEO and the CTO cannot agree it in time; sent at once, outside the board-pack cycle (operation `issue-shared-emergency-notice`; mgmt2-043) | Board of directors & advisors (external party, through an anti-corruption layer) | no |

## Preconditions

1. A board meeting is due, or a matter needs the board's approval between meetings (trigger of `mgmt:journey/board-reporting-cycle`; entry, Starts when).
2. For the board's reporting: the corporate performance measures, the risk appetite reporting and the audit and control findings have been supplied by Strategy, Enterprise risk and Compliance (graph edges of this capability; `mgmt:journey/board-reporting-cycle`, stage 1; specification, "The board receives its reporting").
3. For a matter for approval: the matter has been put by the subdomain where it sits after the Management Team's consensus, and it is in the board's reserved set (Strategy & Governance 1; Finance & Investor Relations 2). For a team's matter: the team escalated it, the Management Team could not reach consensus on it, and the referral was made and recorded on the Management side (E-0, E-3).
4. For a notice of a shared emergency decision: Enterprise risk has declared the emergency, it touches both the CEO's and the CTO's domains, and the CEO and the CTO have said they cannot agree the shared part in the time the emergency allows (open register mgmt-087; mgmt2-043).

## Guarantees

1. The board receives the corporate performance measures, the risk appetite reporting and the audit and control findings as its reporting ("The board receives its reporting").
2. *Proposed.* Nothing passes to the board as the board pack until the accountable role holder has approved it; an assembled pack decides and reports nothing by itself ("A board pack is not passed to the board until a role holder has approved it"; rests on the capability's candidate mode).
3. The board's oversight and approval of a matter are brought back to where the matter sits, as the board gave them ("The board's approval of a matter reserved to it is brought back").
4. A matter the board has not approved is never brought back as approved ("A matter the board has not approved is not brought back as approved").
5. The outside auditor's findings reach the board ("The outside auditor's findings reach the board"; domain map, Decisions from review, "an outside auditor who reports to the board").
6. Board reporting decides nothing: it does not take the board's decision, and it does not take or change the decision of the subdomain that puts the matter (graph description, "reports ... and brings back"; entry, How it is done; no scenario).
7. A matter outside the board's reserved set is never put to the board for approval; it is decided by the Management Team's consensus and the board oversees it through its reporting ("A matter outside the reserved set is reported for oversight, not put for approval"; Strategy & Governance 1).
8. Governance tells the board at once, through board reporting, when an emergency touches both the CEO's and the CTO's domains and the shared part goes to the board because the executives cannot agree it in the time the emergency allows ("A shared emergency decision the executives cannot agree goes to the board", executive decision list specification; open register mgmt-087). Board reporting only tells the board; the shared part is the board's to decide. The notice is its own operation, `issue-shared-emergency-notice`, made by a person and approved before it is sent (open register 2, mgmt2-043).
9. Whenever Compliance's outside investigation of a suspected fraud implicating anyone in Accounting & financial reporting is open, Governance is told (Confirmation 20), and when it closes the result (the established loss and the control failures found) goes to the board through the board pack. Governance receives it to report it to the board and acts on none of it; it neither investigates nor decides any outcome (open register 2, mgmt2-031; "The result of an outside fraud investigation reaches the board").
10. The result of the later review of the binding decisions of a closed emergency, which sits in Enterprise risk, reaches the board through the board pack after it comes to Governance over row 42 (open register 2, mgmt2-042; "The review of an emergency's binding decisions reaches the board"). Board reporting does not review the decisions.
11. A founder is not hired. When a founder in the CEO or CTO role leaves, the Management Team states the need, describes the role, and screens and proposes candidates, giving its view by consensus; that proposal is the hand-over to the board and reaches it through the board pack; the board chooses and appoints, and Governance records the appointment; the appointee then joins through the usual new-hire intake ("The board appoints a successor CEO or CTO on the Management Team's proposal"; Confirmation 1 of the second open register, 10 December 2026; to be checked against the founding documents once they are in the RAG). Board reporting passes the appointment to new-hire intake only for a successor CEO or CTO appointed by the board (Q-018). The team's budget check is information in its view to the board, not a gate, and a result of "does not fit" does not bind the board's choice; the role description and the stated need go to the board with the team's proposal (Q-019). The board sets the successor's base pay at appointment, on a proposal benchmarked to the South Carolina market, and the Corporate secretary records it (The Board, R-33, 10 December 2026).
12. A team's matter the Management Team could not reach consensus on (guarantee 13 of `escalated-deadlock-resolution`) is put to the board for its answer through the board pack, as Governance's step; it is not a reserved-set approval, so guarantee 7 and `mgmt.not-permitted.matter-not-reserved-to-board` do not stop it. Governance adds nothing to the matter and decides nothing on it. A matter a team sends to the board itself is not put: a team never sends a dispute to the board (`mgmt.not-permitted.board-referral-from-team`) ("A team's matter the Management Team could not agree is put to the board by Governance"; The Board, E-0 and E-3, 10 December 2026, superseding the team-to-board route of Q-087 and confirmation 6).
13. The board's answer on such a matter is brought back to Governance as the board gave it, for `escalated-deadlock-resolution` to return to the team on the row that carried the matter out; it binds the team ("The board's answer on a team's matter comes back through Governance"; C-02; Q-086 option B). On a hiring decision the board's answer is input and does not bind (K-03; mgmt5-082): the team must still reach consensus itself, and nobody is handed over on the board's answer alone (C-32, kept by E-2; the decision of 5 December 2026 stands).

## Error behaviour

Codes are defined in the Management Team's [`errors.md`](errors.md).

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| *Proposed.* The board pack is to be passed to the board and the accountable role holder has not approved it | `mgmt.not-ready.board-pack-not-approved` | Nothing passes to the board (guarantee 2) | Take the pack to approval |
| *Proposed.* The accountable role holder declines the assembled pack | `mgmt.declined.board-pack-not-approved` | The pack does not stand and nothing passes to the board | Change the pack and propose it again |
| *Proposed.* The pack is due and measures or findings for the cycle have not been supplied | `mgmt.undecided.board-pack-with-reporting-missing` | Open: no rule says whether a pack may go to the board without them | Stops and raises the open question (entry, Exceptions) |
| The outcome of a matter is asked for and the board has not decided it | `mgmt.not-ready.board-decision-not-given` | Nothing is brought back as approved (guarantee 4) | Wait for the board's decision. *Proposed:* Open: a matter between meetings (entry, open question 5) |
| *Proposed.* The board does not approve a matter put to it | `mgmt.declined.board-approval-not-given` | The matter is brought back as not approved (guarantees 3 and 4). Open: what the subdomain may then do | Open (entry, open question 4) |
| *Proposed.* The outcome is asked for a matter that was never put to the board | `mgmt.not-found.board-decision-not-found` | Nothing is returned as a decision of the board | Check with the subdomain where the matter sits whether it was put |
| A matter is put for the board's approval and it is not in the board's reserved set | `mgmt.not-permitted.matter-not-reserved-to-board` | The matter is not put for approval; it may be reported for oversight (guarantee 7) | Takes the matter to the Management Team's consensus |
| A team, rather than the Management Team, sends a matter to the board | `mgmt.not-permitted.board-referral-from-team` (from the `escalated-deadlock-resolution` contract) | Nothing is put to the board (guarantee 12; E-0) | The team's Consensus facilitator takes the matter to the Management Team |
| *Proposed.* The pack is to be passed and no rule says whether it passes the disclosure gate, or what the gate tests | `mgmt.undecided.board-pack-disclosure-gate` | Open | Stops and raises the open question (entry, open question 6) |
| A notice of a shared emergency decision is asked for and the emergency is not declared | `mgmt.not-found.declared-emergency-not-found` | Nothing is sent to the board as a shared emergency decision | Check the emergency with Enterprise risk |
| A notice of a shared emergency decision is asked for and the CEO and the CTO have not said they cannot agree the shared part | `mgmt.not-ready.shared-emergency-part-not-referred` (open register 2 notes) | Nothing is sent to the board; the shared part stays with the CEO and the CTO (precondition 4) | Wait until the executives agree the shared part or say they cannot |

Other journeys' own codes for the same kind of gap (for example `mgmt.undecided.strategy-board-approval`, `mgmt.undecided.corporate-transaction-approval`, `mgmt.undecided.product-sale-decision-authority`) stay with the contracts that raise them.

## Rules enforced

- `mgmt:catalog/policy/profit-participation-rules-set-by-management-applied-by-business-support` (point 3): precondition 3 and guarantees 3 and 4 for the profit rules the Management Team is paid under.
- Management domain map, Decisions from review (no catalog entry yet): the board's approval of larger items of the corporation's own capital spending and of the Management Team's profit share; the board setting the C-level roles; the outside auditor reporting to the board (guarantee 5).
- Management context map, External parties (no catalog entry yet): the board connects through an anti-corruption layer; the disclosure gate (open).

## Related capabilities

Edges inside the journey *Allocating capital and funding envelopes across the product portfolio* (rows 1 and 2) and outside it (rows 3 and 4).

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| Capital allocation (`mgmt:capability/capital-allocation`) | requires | Board reporting | The allocation and envelopes are drafted at stage 4 and approved by the board at stage 5 (journey map). After consensus, the board approves the allocation through Board reporting (Finance & Investor Relations 2; the graph's edge). Retyped from "precedes" (contract-tables review, 13 December 2026) |
| Board reporting | precedes | Funding envelope accounting (`mgmt:capability/funding-envelope-accounting`) | Order only: approval at stage 5, recording of the envelopes in the books at stage 6 (journey map) |
| Board reporting | precedes | New-hire intake (`mgmt:capability/new-hire-intake`) | Condition "only for a successor CEO or CTO appointed by the board"; not `requires` (Q-018) |
| Board reporting | precedes | Escalated deadlock resolution (`mgmt:capability/escalated-deadlock-resolution`) | Only for the board's answer on a team's matter the Management Team could not reach consensus on: the answer comes in here before `hand-over-outcome` returns it (guarantee 13; mgmt3-026, condition reworded under E-0 and E-3). Same subdomain |

No edge is reported between Board reporting and Consensus decision-making (`mgmt:capability/consensus-decision-making`), which share stage 5: the stage's gap leaves open whether one, the other or both apply, so neither `parallel_with` nor an order is shown by the sources.

## Links

- Capability entry: [`../capabilities/board-reporting.md`](../capabilities/board-reporting.md)
- Specification: [`../specifications/board-reporting.feature`](../specifications/board-reporting.feature)
- Rules: [`../policies/profit-participation-rules-set-by-management-applied-by-business-support.md`](../policies/profit-participation-rules-set-by-management-applied-by-business-support.md), [`../policies/portfolio-capital-apart-from-corporate-own-spending.md`](../policies/portfolio-capital-apart-from-corporate-own-spending.md)
- Decisions: Management domain map, Decisions from review: "The Management Team sets the profit rules it is paid under. Is there a check?"; "Where does approval of the corporation's own capital spending sit?"; "Who sets the C-level roles?"; "Is there an independent audit of Durion's books and controls?"; "Are the board member, the outside auditor and the registered agent roles?"
- Cross-domain contracts it relies on: [`governance-to-talent-acquisition-board-appointees`](governance-to-talent-acquisition-board-appointees.md) (row 168; Q-018). No team's contract carries a matter to the board any more (E-0); the Product Team's `pt:catalog/contract/consensus-decisions-escalation-to-governance-escalations` carries the escalation to the Management Team only. The row "Enterprise risk to Governance, Risk appetite reporting" is for Enterprise risk to write, as the owner of what is exposed. The board is an external party, not a domain; no cross-domain contract was written for it (open question 2).

## Open questions

1. *Settled* (Finance & Investor Relations 2): capital allocation, borrowing and capital-raise terms are agreed by the Management Team's consensus and approved by the board through Board reporting. `mgmt.undecided.capital-allocation-approval-not-defined` is no longer raised here.
2. Whether the link with the Board of directors & advisors (an external party) should have a contract of its own, and of which kind: the template allows an external party as one end of a cross-domain contract, but the standing brief covers hand-overs to another domain only.
3. No context-map row carries a matter for approval to Governance from Capital planning, Accounting & financial reporting or Team budget & profit-share allocation, or the board's decision back; and the map connects the board straight to Team budget & profit-share allocation as well as to Governance (entry, open question 3). The inputs and outputs for those matters are Open.
4. The row Compliance to Governance ("control status, for the board") carries the audit and control findings, and the notice that an outside fraud investigation is open and its result (guarantee 9; open register 2, mgmt2-031).
5. Corporate performance measures come from Strategy, in the same domain (shared kernel), so no cross-domain contract is needed for them; the term is in no glossary.
6. What the board must be given and what must be minuted depends on Delaware law and the corporate documents, which are not in the RAG (entry, open question 8). No guarantee here rests on a legal rule.
