---
id: bss:catalog/contract/consensus-decision-making
status: accepted
steward: bss:role/bss-consensus-steward
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: bss:capability/consensus-decision-making
graph_nodes: [bss:capability/consensus-decision-making]
sources:
  - bss:catalog/capability/consensus-decision-making
  - bss:catalog/specification/consensus-decision-making
  - pt:catalog/invariant/consensus-not-voting
  - pt:catalog/contract/consensus-decision-making
  - mgmt:catalog/policy/hiring-within-corporate-procedures
  - bss:catalog/policy/screening-is-advisory
  - mgmt:catalog/policy/code-of-conduct-and-conflict-of-interest-rule-set-in-governance
  - ontologies/business-support/domain-models/domain-map.md
  - ontologies/business-support/domain-models/context-map.md
  - ontologies/business-support/domain-models/journey-map.md
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Team Management 4)
  - ontologies/management/domain-models/decisions-steward-survey.md (Strategy & Governance 6)
  - ontologies/management/domain-models/decisions-steward-survey.md (Strategy & Governance 7)
  - ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (pt2-039)
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Conflict 4)
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Coaching & Advice 1)
  - ontologies/management/domain-models/reviews/open-register-2/CONFIRMATIONS.md (point 16)
  - ontologies/management/domain-models/reviews/open-register-2/confirm-apply/ROUND-2-OUTCOME.md (Q-051, Q-086)
  - ontologies/management/domain-models/reviews/open-register-2/confirm-apply/BOARD-ANSWERS.md (C-02, C-03)
  - ontologies/management/domain-models/reviews/open-register-3/REVISIT.md (E-0 to E-3)
---

# Consensus decision-making: capability contract

Promises whoever brings a collective matter to the Business Support Team that it ends in one of two ways only: a decision the team reached by consensus, or no decision. Never a vote, never a tie-breaker. It sits in **Consensus decisions & escalation** (Business Support Team, Team Management). `bss:journey/member-hiring` uses it twice: the consensus to open a vacancy (stage 3) and the choice of candidate (stage 6). It is the own-team counterpart of the Product Team's contract of the same name; the grouping of inputs and outputs is *Proposed*.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The matter to decide | A question the team must decide collectively | Any Team Management subdomain (journey `bss:journey/consensus-decision`) | depends on the matter | always |
| The staffing need | The skills and roles the team lacks, with its wording confirmed by the accountable role (not an approval for the team; steward survey, Team Management 4) | Membership & hiring (Staffing needs identification) | no | at stage 3 of the hiring journey |
| The result of the budget check | Whether the planned vacancy fits the team's operating budget (fits / does not fit). The team's own check, which it weighs in this decision; not an approval and not a budget confirmation (decision of 5 December 2026, Management domain map, Decisions from review). Its result binds: the decision to open a vacancy can only be taken on "fits" (precondition 5) | Team budget & profit-share allocation (Operating budget management) | no | at stage 3 of the hiring journey |
| The candidates for the vacancy | Who the candidates are and what the team learned of them | Membership & hiring (Member selection) | yes; held in the team's own records, in Membership & hiring | at stage 6 of the hiring journey |
| Each member's position on the matter | Agreement or not | The team's members | yes; held by the team | always |
| The code of conduct and the conflict-of-interest rule | The rule the team applies; content not in a catalog | Governance, Management Team (context map, "Code of conduct and conflict-of-interest rule", into Business Support; cross-domain contract `mgmt:catalog/contract/governance-to-bss-consensus-decisions-escalation-code-of-conduct-and-conflict-of-interest-rule`; received when a matter is brought to the team, Q-051 common ground 1) | no | *Proposed:* Open: how it changes a decision |
| The Management Team's decision | The Management Team's decision on a matter the team escalated, as recorded by `bss:operation/escalation-to-management-team/record-escalation-outcome` (The Board, E-0 to E-3, 10 December 2026) | Consensus decisions & escalation (`bss:capability/escalation-to-management-team`), from Governance, Management Team | depends on the matter | when the Management Team has decided |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| A decision of the team | What the team decided | The subdomain that raised the matter; recording is a separate candidate capability (`bss:capability/team-decision-log`) | depends on the matter |
| The decision to open a vacancy | That the team has agreed to open a vacancy for the staffing need | Membership & hiring (Vacancy definition) | no |
| The team's selection | The selected person's identity | Membership & hiring (Member selection) | yes; held in Membership & hiring |
| No decision | That the matter is undecided | The subdomain that raised the matter | no |
| The Management Team's decision, as recorded | The Management Team's decision, recorded as its own outcome kind and never as "What the team decided"; it binds the team only on a decision that belongs to the team, and only after the team and facilitation have both failed to reach consensus (on a hiring decision it is input only, and the matter goes back to the team, which must still reach consensus itself) (guarantee 9) | The subdomain that raised the matter; recording in `bss:capability/team-decision-log` | depends on the matter |

## Preconditions

1. The matter is one the team must decide collectively (specification, Background). A matter within one member's agreed delegated authority is not handled here (`pt:catalog/invariant/consensus-not-voting`, point 4, from the operating model).
2. The matter is not reserved to the Management Team (entry, Exceptions; context map, Management Team: "holds reserved decisions").
3. Stage 3: a staffing need has been stated and the team knows the result of the check of the planned hire against its budget (scenario "The team agrees by consensus to open a vacancy"; made true by `bss:capability/staffing-needs-identification` and `bss:capability/operating-budget-management`). The need is not agreed by a consensus decision of its own; this is the only consensus before selection (decision of 5 December 2026, Management domain map, Decisions from review). The check has been made and its result is known to the team; no role and no other team confirms or approves the budget for the hire, and the team weighs the result in this decision (same decision). What the result must be is precondition 5.
4. Stage 6: the team has candidates for its vacancy (scenario "The team selects a candidate by consensus"; made true in `bss:capability/member-selection`).
5. Stage 3: the result of the team's own check of the planned hire against its existing operating budget is "fits" (scenarios "The team agrees by consensus to open a vacancy" and "The team cannot agree to open a vacancy for a hire that does not fit its budget"; made true by `bss:capability/operating-budget-management`). The consensus to open the vacancy can only be taken on that result; a result of "does not fit" stops the vacancy (decision of 5 December 2026, Management domain map, Decisions from review, "When a team's own check says a planned hire does not fit its operating budget, what can the team do?"). It is a condition on the result of the team's own check, not a confirmation or an approval by anyone. It applies to the decision to open a vacancy only, not to other matters the team decides.

## Guarantees

1. A matter is a decision of the team only when the team has reached consensus on it ("The team decides a matter by consensus").
2. A majority never decides, and no vote or tie-breaker settles a matter ("A majority does not decide for the team").
3. A matter without consensus stays undecided; an unresolved issue goes to the Management Team ("An unresolved matter leaves the team undecided, not outvoted").
4. Opening a vacancy is a decision of the team only by consensus; no vacancy is defined or opened while consensus is not reached ("The team agrees by consensus to open a vacancy").
5. One candidate is the team's selection only by consensus; no candidate is selected while consensus is not reached ("The team selects a candidate by consensus").
6. The capability carries the decision being reached properly, not its content; nobody, and no AI, agrees for a member (entry, Roles and How it is done; no scenario).
7. Opening a vacancy for a planned hire whose budget check gave "does not fit" is never a decision of the team: the members' agreement to open it anyway does not make it one, and no vacancy is defined or opened on it ("The team cannot agree to open a vacancy for a hire that does not fit its budget"; decision of 5 December 2026). It promises nothing about what the team does next.
8. A hiring decision (to open the vacancy, stage 3, or to select a candidate, stage 6) that the team cannot reach by consensus goes the same route as a Product Team's: Business Support's consensus facilitation first (subdomain Consensus facilitation & escalation support), then escalation to the Management Team (Governance, which resolves escalated deadlocks) ("A hiring decision without consensus goes to consensus facilitation first, then to the Management Team"; decision of 5 December 2026, Management domain map, Decisions from review, "When a team other than a Product Team cannot reach consensus on a hiring decision ..., where does it go?"). The outcome of that route is not the team's decision: it only returns the matter to the team. The escalation gives input (K-03), and the team must then reach consensus itself before anything proceeds ("The outcome of an escalation returns a hiring decision to the team"; decision of 5 December 2026, same table, "When a hiring decision has gone through consensus facilitation and escalation, does the outcome count as the team's own decision?"). Throughout, guarantees 4 and 5 hold: no vacancy is opened and no candidate is selected on the outcome of an escalation alone, only on the team's own consensus. The same route holds for every other matter the team cannot decide by consensus: direct discussion and facilitation first (Strategy & Governance 7), then the Management Team for a decision, which binds the team only on a decision that belongs to the team, once the team and facilitation have both failed, and never on a hiring decision (The Board, E-0 and E-2, 10 December 2026). The team never sends a matter to the board of directors itself (E-0). The Business Support Team's own disagreement is helped to consensus by a Coaching & Advice member who steps outside the debate (steward survey, Coaching & Advice 6). No criteria for a "persistent deadlock" are needed before escalation: any member may call for escalation once consensus facilitation has failed (steward survey, Conflict 4 and Coaching & Advice 1; Management Strategy & Governance 7; The Board, P-17; open question 2), and the consensus steward sends it (E-3).
9. The Management Team's decision on a matter the team escalated binds the team only on a decision that belongs to the team, and only after the team and facilitation have both failed to reach consensus (The Board, E-2, 10 December 2026; K-01 to K-04). The consensus steward records it as its own outcome kind, "the Management Team's decision", kept apart from the team's own consensus and never recorded as "What the team decided" (E-3). It is not a vote or a tie-breaker inside the team: guarantees 1 and 2 still govern every decision the team makes itself. Except on a hiring decision (E-2): there it is input (K-03), the matter goes back to the team, the team must still reach consensus itself, and nobody is handed over on it alone (the decision of 5 December 2026 stands). This replaces the earlier guarantee on the board's answer (C-02 A; Q-086 option B; C-32 as far as it concerns the board's answer binding a team): the team puts nothing to the board (E-0, E-3). Scenario "The Management Team's decision binds the team and is recorded as its own".

## Error behaviour

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| The team has not reached consensus | `bss.declined.own-consensus-not-reached` | The matter is not a decision of the team; no option stands | Keep working on it, or take an unresolved issue to the Management Team (`bss:capability/escalation-to-management-team`). For a hiring decision (to open the vacancy, or to select a candidate) the order is set (guarantee 8; decision of 5 December 2026): Business Support's consensus facilitation first (`bss:capability/consensus-facilitation`), then escalation to the Management Team (`mgmt:capability/escalated-deadlock-resolution`). On a hiring decision the Management Team's decision is input (K-03), and the team must then reach consensus itself before a vacancy is opened or a candidate is selected. The same order holds for every other matter, where the Management Team's decision binds the team; nothing goes from the team to the board of directors (The Board, E-0 to E-3, 10 December 2026). The team's own disagreement is helped to consensus by a Coaching & Advice member who steps outside the debate (Coaching & Advice 6) |
| A vote or tie-breaker is proposed to settle the matter | `bss.declined.own-vote-or-tie-breaker` | The matter is not decided | Return to seeking consensus |
| The matter is within one member's agreed delegated authority | `bss.declined.own-matter-within-delegated-authority` | The team makes no collective decision on it | The member acts within the delegated authority |
| The matter is reserved to the Management Team | `bss.not-permitted.own-matter-reserved-to-management` | The team makes no decision on it | Take it to the Management Team |
| A decision on opening a vacancy is asked for and no staffing need has been put to the team | `bss.not-ready.staffing-need-not-put-to-team` | No decision on a vacancy is made | State the need (`bss:capability/staffing-needs-identification`) and check the planned hire against the team budget (`bss:capability/operating-budget-management`), then bring the matter to the team |
| *Proposed.* A decision on opening a vacancy is asked for and the result of the budget check is not known to the team | Open: no code is defined | No decision on a vacancy is made | Check the planned hire against the team budget (`bss:capability/operating-budget-management`), then bring the matter to the team |
| A decision on opening a vacancy is asked for and the result of the budget check is "does not fit" | `bss.declined.own-hire-does-not-fit-budget` | Opening the vacancy is not a decision of the team, whatever the members' positions; no vacancy is defined or opened (guarantee 7) | Do not open the vacancy. The decision can be taken only when the team's own check gives "fits" against the existing budget; what the team does to get there is not recorded (Operating budget management contract, open question 3) |
| A selection is asked for and the team has no candidates for its vacancy | `bss.not-ready.own-no-candidates-for-vacancy` | Nobody is selected | See the Member selection contract |
| A member has a personal stake in the matter | `bss.undecided.own-personal-stake-in-decision` | The member declares the stake and stands aside, and the others decide by consensus. A stake every decider shares does not stop the decision (`mgmt:catalog/policy/code-of-conduct-and-conflict-of-interest-rule-set-in-governance`, points 4 and 5) | *Proposed:* for a candidate for membership, stops and raises the open question |

## Rules enforced

- `pt:catalog/invariant/consensus-not-voting` (as extended to this team; entry, Rules): guarantees 1 to 3, precondition 1 and the first three error rows.
- Precondition 5 and guarantees 7 and 8 rest on the decisions of 5 December 2026 (Management domain map, Decisions from review); no policy or invariant in a catalog states them yet. Guarantee 9, and the route for other matters in guarantee 8, rest on The Board's escalation answers E-0 to E-3 (10 December 2026; `open-register-3/REVISIT.md`), which replace C-02 A and Q-086 option B for this team.
- `mgmt:catalog/policy/hiring-within-corporate-procedures` (point 1): the selection at stage 6 is the team's; guarantee 5.
- `bss:catalog/policy/screening-is-advisory`: a screening result is an input to the members' deliberation at stage 6 and never the decision; guarantee 5.

## Related capabilities

Edges to capabilities of `bss:journey/member-hiring`. The last two rows are the exception: they rest on the decision of 5 December 2026 (guarantee 8), and their targets are not stages of the journey.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| Operating budget management (`bss:capability/operating-budget-management`) | precedes | Consensus decision-making | Stage 2 before stage 3: the team decides on opening the vacancy knowing the need and the result of the budget check, and only on a result of "fits" (preconditions 3 and 5; decisions of 5 December 2026). Not `requires`: that would have to hold in every journey that uses this capability, and preconditions 3 and 5 hold for the decision to open a vacancy only. The dependency on the result is carried by the `requires` edge from Vacancy definition to Operating budget management |
| Consensus decision-making | triggers | Team decision log (`bss:capability/team-decision-log`) | Stage 3 lists both; the log records "the team's collective decisions and their status" (graph). Written by another run; its contract may state the edge from its side |
| Vacancy definition (`bss:capability/vacancy-definition`) | requires | Consensus decision-making | Same stage 3, the consensus first; guarantee 4 and that contract's precondition 1. Replaces the earlier `precedes` edge (Decided by The Board, 13 December 2026 (contract-table review, G1-030)) |
| Member selection (`bss:capability/member-selection`) | requires | Consensus decision-making | Its outcome is this capability's stage 6 decision (guarantee 5) |
| Consensus decision-making | precedes | Consensus facilitation (`bss:capability/consensus-facilitation`) | Guarantee 8: a hiring decision the team cannot reach by consensus goes first to Business Support's consensus facilitation. Only when consensus fails, so `precedes` and not `requires` or `triggers`. Business Support's own disagreement is facilitated by a Coaching & Advice member not party to it (Coaching & Advice 6) |
| Consensus facilitation (`bss:capability/consensus-facilitation`) | precedes | Escalated deadlock resolution (`mgmt:capability/escalated-deadlock-resolution`) | Guarantee 8: a hiring decision still unresolved after facilitation is escalated to the Management Team (Governance). Mere order; any member may escalate once facilitation has failed, so no persistent-deadlock criteria are needed (open question 2). The team's own capability for escalating is `bss:capability/escalation-to-management-team` |

Removed by the decision of 5 December 2026: the row in which Staffing needs identification `triggers` this capability (the stated need goes to the budget check first; that capability now `precedes` Operating budget management), and the row in which Operating budget management `requires` this capability (the check no longer starts from a consensus decision).

## Links

- Capability entry: [`../capabilities/consensus-decision-making.md`](../capabilities/consensus-decision-making.md)
- Specification: [`../specifications/consensus-decision-making.feature`](../specifications/consensus-decision-making.feature)
- Rules: [`consensus-not-voting`](../../../product-team/knowledge-catalog/invariants/consensus-not-voting.md), [`hiring-within-corporate-procedures`](../../../management/knowledge-catalog/policies/hiring-within-corporate-procedures.md), [`screening-is-advisory`](../policies/screening-is-advisory.md)
- Decisions: Business Support domain map, Decisions from review, "How does Business Support run itself?"; Team Management row "Consensus decisions & escalation"; Management domain map, Decisions from review, 5 December 2026 (the need is not a consensus decision of its own before the budget check; there is no budget confirmation; the vacancy cannot be opened until the hire fits the existing budget; where a non-Product team's failed consensus on a hiring decision goes; the outcome of consensus facilitation and escalation only returns the matter to the team).
- Common version: [`common-consensus-decision-making`](../../../management/knowledge-catalog/contracts/common-consensus-decision-making.md) (Management catalog), the slot this capability fills.
- Cross-domain contracts it relies on: the context map carries the route of guarantee 8: the team's own failed consensus to Consensus facilitation & escalation support ("Consensus decisions & escalation | Consensus facilitation & escalation support | the team's own failed consensus on any matter, for consensus facilitation"), and "Business Support's own unresolved matters (hiring decisions and any other), sent on to Governance" (Two-way), realized by [`consensus-decisions-escalation-to-governance-escalated-matters`](consensus-decisions-escalation-to-governance-escalated-matters.md) and [`consensus-decisions-escalation-to-governance-own-hiring-decisions-escalated`](consensus-decisions-escalation-to-governance-own-hiring-decisions-escalated.md). The context-map row "Consensus decisions & escalation | Code of conduct and conflict-of-interest rule | Into Business Support" is owned on the Management Team's side (Governance) and realized by [`governance-to-bss-consensus-decisions-escalation-code-of-conduct-and-conflict-of-interest-rule`](../../../management/knowledge-catalog/contracts/governance-to-bss-consensus-decisions-escalation-code-of-conduct-and-conflict-of-interest-rule.md); `request-team-decision` consumes its two events (Q-051). The board's answer no longer comes to the team (E-0, E-3). The Product Team counterpart is [`consensus-decision-making`](../../../product-team/knowledge-catalog/contracts/consensus-decision-making.md).

## Open questions

1. What counts as consensus, and who must take part for a decision to stand, are not defined. Guarantee 1 cannot be checked more closely until they are.
2. Settled; no longer open: the steps before escalation are settled for every matter (direct discussion and consensus facilitation; Management Strategy & Governance 7; open register 2, pt2-039), and any member may escalate once facilitation has failed (steward survey, Conflict 4 and Coaching & Advice 1), so no criteria for a "persistent deadlock" are needed. `bss.undecided.own-persistent-deadlock-criteria` is no longer used here and is retired (open register 2, confirmation point 16).
3. Whether a member with a personal stake takes part in the decision; the conflict-of-interest rule is not in a catalog. Settled in part (The Board, K-24, 10 December 2026): at the meeting a member with a personal stake gives facts when asked, then leaves (P-40); what is recorded follows P-27; both apply in every team. Governance's conflict-of-interest rule itself is still not in a catalog. `bss.undecided.own-personal-stake-in-decision` stays, parked with `mgmt.undecided.personal-stake-in-decision` (The Board, C-03 A, 10 December 2026); the two are kept or retired together.
4. Whether the team may delegate opening a vacancy or the selection to one member under agreed delegated authority.
5. No time limit is recorded for any decision.
6. Settled for hiring decisions; no longer open there: a hiring decision the team cannot reach by consensus goes to Business Support's consensus facilitation first, then by escalation to the Management Team (guarantee 8; decision of 5 December 2026), and the context map has a row for each. Settled since: Business Support's own disagreement is facilitated by a Coaching & Advice member not party to it (steward survey, Coaching & Advice 6), and the same route holds for matters other than hiring decisions (Management Strategy & Governance 7; open register 2, pt2-039).
7. Guarantee 6 and the rows for delegated authority and reserved matters have no scenario in the specification. What is reserved from the Business Support Team's own decisions is not set out in its domain map.
8. Settled; no longer open: the context-map row to Governance carries the team's unresolved matters, hiring and any other (E-0 to E-3); the hand-over belongs to `bss:capability/escalation-to-management-team`.
9. Settled; no longer open: what an escalation's outcome yields for a hiring decision. It does not count as the team's own decision: it only returns the matter to the team, as input (K-03); the team must then reach consensus itself (if it cannot, nothing proceeds until it agrees, and it may withdraw the need; K-04), and no vacancy is opened and nobody is handed over for employment on the outcome of an escalation alone (guarantee 8; decision of 5 December 2026).
10. Settled; no longer open: the Management Team decides an escalated matter; its decision binds the team only on a decision that belongs to the team, and only after the team and facilitation have both failed to reach consensus (on a hiring decision it is input only, and the matter goes back to the team, which must still reach consensus itself), and the team sends nothing to the board of directors (guarantee 9; The Board, E-0 to E-3, 10 December 2026, which replace Strategy & Governance 6, pt2-039, C-02 A and Q-086 option B for this team).
11. No error code is defined for a decision on opening a vacancy asked for before the result of the budget check is known (the same gap as in the common contract, open question 7).
