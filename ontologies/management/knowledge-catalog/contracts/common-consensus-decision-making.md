---
id: mgmt:catalog/contract/common-consensus-decision-making
status: draft
steward: TBD
version: 0.1.0
supersedes:
contract_kind: capability
capability: mgmt:capability/common-consensus-decision-making
graph_nodes: [mgmt:capability/common-consensus-decision-making]
sources:
  - mgmt:catalog/capability/common-consensus-decision-making
  - mgmt:catalog/specification/common-consensus-decision-making
  - pt:catalog/contract/consensus-decision-making
  - bss:catalog/contract/consensus-decision-making
  - pt:catalog/invariant/consensus-not-voting
  - mgmt:catalog/policy/hiring-within-corporate-procedures
  - ontologies/management/domain-models/domain-map.md
  - ontologies/management/domain-models/journey-map.md
  - ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (tech2-018)
---

# Consensus decision-making (common): capability contract

Promises whoever brings a collective matter to the team that it ends in one of two ways only: a decision the team reached by consensus, or no decision. Never a vote, never a tie-breaker. A slot's contract: written once for "the team"; each team's filler binds its own subdomain and roles and records its differences. `mgmt:journey/common-member-hiring` uses it twice: the consensus to open a vacancy (stage 3) and the choice of candidate (stage 6). The grouping of inputs and outputs is *Proposed*.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The matter to decide | A question the team must decide collectively | Any of the team's domains (bound per team) | depends on the matter | always |
| The membership need | What the team lacks and what a new member is needed for | The team's Membership & hiring subdomain (Need identification (common)) | no | at stage 3 of the hiring shape |
| The result of the budget check | Whether the planned hire fits the team's operating budget (fits, or does not fit, with what would have to change). The team's own check, which it weighs in this decision; not an approval and not a budget confirmation (decision of 5 December 2026, Management domain map, Decisions from review). Its result binds: the decision to open a vacancy can only be taken on "fits" (precondition 5) | The team's budget subdomain (Operating budget planning (common)) | no | at stage 3 of the hiring shape |
| The candidates the team has interviewed | Who the candidates are and what the team learned of them | The team's Membership & hiring subdomain (Member selection (common)) | yes; held in the team's own records, in Membership & hiring | at stage 6 of the hiring shape |
| Each member's position on the matter | Agreement or not | The team's members | yes; held by the team | always |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| A decision of the team | What the team decided | The subdomain that raised the matter; recording is a separate capability in each team | depends on the matter |
| The decision to open a vacancy | That the team has agreed to open a vacancy for the membership need | The team's Membership & hiring subdomain (Vacancy definition (common)) | no |
| The team's selection | The selected person's identity | The team's Membership & hiring subdomain (Member selection (common)) | yes; held in Membership & hiring |
| No decision | That the matter is undecided | The subdomain that raised the matter | no |

## Preconditions

1. The matter is one the team must decide collectively (specification, Background). A matter within one member's agreed delegated authority is not handled here (`pt:catalog/invariant/consensus-not-voting`, point 4).
2. The matter is not reserved outside the team (entry, Exceptions).
3. Stage 3: a membership need has been stated and the team knows the result of the check of the planned hire against its budget (scenario "The team agrees by consensus to open a vacancy"; made true by the team's fillers of `mgmt:capability/common-need-identification` and `mgmt:capability/common-operating-budget-planning`). The need is not agreed by a consensus decision of its own; this is the only consensus before selection (decision of 5 December 2026, Management domain map, Decisions from review). The check has been made and its result is known to the team; no role and no other team confirms or approves the budget for the hire, and the team weighs the result in this decision (same decision). What the result must be is precondition 5.
4. Stage 6: the team has interviewed the candidates for a vacancy (scenario "The team selects a candidate by consensus"; made true in the team's filler of `mgmt:capability/common-member-selection`).
5. Stage 3: the result of the team's own check of the planned hire against its existing operating budget is "fits" (scenarios "The team agrees by consensus to open a vacancy" and "The team cannot agree to open a vacancy for a hire that does not fit its budget"; made true by the team's filler of `mgmt:capability/common-operating-budget-planning`). The consensus to open the vacancy can only be taken on that result; a result of "does not fit" stops the vacancy (decision of 5 December 2026, Management domain map, Decisions from review, "When a team's own check says a planned hire does not fit its operating budget, what can the team do?"). It is a condition on the result of the team's own check, not a confirmation or an approval by anyone. It applies to the decision to open a vacancy only, not to other matters the team decides.

## Guarantees

1. A matter is a decision of the team only when the team has reached consensus on it ("The team decides a matter by consensus").
2. A majority never decides, and no vote or tie-breaker settles a matter ("A majority does not decide for the team").
3. A matter without consensus stays undecided; the team can ask Business Support to coach and advise it, and a matter that stays unresolved goes to the Management Team for a decision, which binds the team except on a hiring decision (guarantee 8) ("An unresolved matter leaves the team undecided, not outvoted"). A team never sends a matter to The Board itself; The Board weighs in only when the Management Team cannot reach consensus. The Management Team's own unresolved matters go to Business Support coaching, then to the CEO or the CTO, then to The Board (The Board, E-0 to E-3, 10 December 2026, `open-register-3/REVISIT.md`).
4. Opening a vacancy is a decision of the team only by consensus; no vacancy is defined or opened while consensus is not reached ("The team agrees by consensus to open a vacancy").
5. One candidate is the team's selection only by consensus; no candidate is selected while consensus is not reached ("The team selects a candidate by consensus").
6. The capability carries the decision being reached properly, not its content; nobody consents for a member (entry, Roles and How it is done; no scenario).
7. Opening a vacancy for a planned hire whose budget check gave "does not fit" is never a decision of the team: the members' agreement to open it anyway does not make it one, and no vacancy is defined or opened on it ("The team cannot agree to open a vacancy for a hire that does not fit its budget"; decision of 5 December 2026). It promises nothing about what the team does next.
8. A hiring decision (to open the vacancy, stage 3, or to select a candidate, stage 6) that the team cannot reach by consensus goes the same route for a Product Team, the Technical Team and the Business Support Team: Business Support's consensus facilitation first (subdomain Consensus facilitation & escalation support), then escalation to the Management Team (Governance, which resolves escalated deadlocks). For the Management Team's own hires the earlier decision on its own deadlocks stands: Business Support coaches the team through it and, if that does not resolve it, the matter goes to the CEO or the CTO ("A hiring decision without consensus goes to consensus facilitation first, then to the Management Team"; "The Management Team's own hiring decision without consensus goes to coaching, then to the CEO or the CTO"; decision of 5 December 2026, Management domain map, Decisions from review, "When a team other than a Product Team cannot reach consensus on a hiring decision ..., where does it go?" and "How are the Management Team's own deadlocks resolved?"). The outcome of that route is not the team's decision: it only returns the matter to the team. The escalation gives direction, and the team must then reach consensus itself before anything proceeds; for the Management Team's own hires, what the CEO or the CTO decides on the team's deadlock is direction to the team, not the team's decision to open or its selection ("The outcome of an escalation returns a hiring decision to the team"; decision of 5 December 2026, same table, "When a hiring decision has gone through consensus facilitation and escalation, does the outcome count as the team's own decision?"). Throughout, guarantees 4 and 5 hold: no vacancy is opened and no candidate is selected on the outcome of an escalation alone, only on the team's own consensus. This hiring exception is kept by The Board's escalation answers of 10 December 2026 (E-2: the Management Team's decision binds a team except on a hiring decision, where it is direction); in each team other than the Management Team the Consensus facilitator sends the matter to the Management Team and records its decision (E-3). No criteria for a persistent deadlock are needed: any member may escalate once facilitation has failed (Q-045). It promises nothing about how facilitation or escalation works, or what happens if the team still cannot reach consensus after a hiring decision has returned to it (open questions 2, 10 and 12).

## Error behaviour

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| The team has not reached consensus | `mgmt.declined.consensus-not-reached` | The matter is not a decision of the team; no option stands | Keep working on it, ask Business Support for coaching and advice, or escalate an unresolved issue to the Management Team (separate capabilities in each team). For a hiring decision (to open the vacancy, or to select a candidate) the order is set (guarantee 8; decision of 5 December 2026): Business Support's consensus facilitation first (`bss:capability/consensus-facilitation`), then escalation to the Management Team (`mgmt:capability/escalated-deadlock-resolution`); this holds for a Product Team, the Technical Team and the Business Support Team. For the Management Team's own hires: Business Support coaches the team through it and, if that does not resolve it, the matter goes to the CEO or the CTO (`mgmt:capability/own-deadlock-handling`). In every team the outcome only returns the matter to the team: it is direction (for the Management Team's own hires, what the CEO or the CTO decides is direction to the team), and the team must then reach consensus itself before a vacancy is opened or a candidate is selected (guarantee 8; decision of 5 December 2026). How facilitation and escalation work, and what happens if the team still cannot reach consensus, are not set here (open questions 2 and 12) |
| A vote or tie-breaker is proposed to settle the matter | `mgmt.declined.vote-or-tie-breaker` | The matter is not decided | Return to seeking consensus |
| The matter is within one member's agreed delegated authority | `mgmt.declined.matter-within-delegated-authority` | The team makes no collective decision on it | The member acts within the delegated authority |
| The matter is reserved outside the team | `mgmt.not-permitted.matter-reserved-outside-team` | The team makes no decision on it | Take it to where it is reserved |
| A decision on opening a vacancy is asked for and no membership need has been put to the team | `mgmt.not-ready.membership-need-not-put-to-team` | No decision on a vacancy is made | State the need (Need identification (common)), then bring it to the team |
| A decision on opening a vacancy is asked for and the result of the budget check is not known to the team | Open: no code is defined | No decision on a vacancy is made | Check the planned hire against the team budget (Operating budget planning (common)), then bring the matter to the team |
| A decision on opening a vacancy is asked for and the result of the budget check is "does not fit" | `mgmt.declined.hire-does-not-fit-budget` | Opening the vacancy is not a decision of the team, whatever the members' positions; no vacancy is defined or opened (guarantee 7) | Do not open the vacancy. The decision can be taken only when the team's own check gives "fits" against the existing budget; what the team does to get there is not recorded (Operating budget planning (common), open questions 9 to 11) |
| A selection is asked for and the team has no candidates for its vacancy | `mgmt.not-ready.no-candidates-for-vacancy` | Nobody is selected | See the Member selection (common) contract |
| A member, or a candidate for membership, has a personal stake in the matter | `mgmt.undecided.personal-stake-in-decision` | Open: no source says how this changes the decision | Stop and raise the open question (the conflict-of-interest rule comes from Governance and is not in a catalog) |

## Rules enforced

- `pt:catalog/invariant/consensus-not-voting` (as far as the sources extend it to every team): guarantees 1 to 3, precondition 1 and the first three error rows.
- Precondition 5 and guarantee 7 rest on the decision of 5 December 2026 (Management domain map, Decisions from review); no policy or invariant in a catalog states it yet.
- Guarantee 8 rests on three decisions in the same table (5 December 2026, where a non-Product team's failed consensus on a hiring decision goes; 5 December 2026, the outcome of facilitation and escalation only returns the matter to the team; and "How are the Management Team's own deadlocks resolved?"); no policy or invariant in a catalog states it yet.
- `mgmt:catalog/policy/hiring-within-corporate-procedures` (every team selects its own members): the selection at stage 6 is the team's; guarantee 5. For a Product Team also `pt:catalog/policy/team-selects-its-own-members` (point 3).

## Related capabilities

Edges to capabilities of `mgmt:journey/common-member-hiring` only, and only where a filler's contract shows them. The last two rows are the exception: they rest on the decision of 5 December 2026 (guarantee 8), not on a filler's contract, and their targets are not stages of the shape. Both edges are now in the graphs (the first in the Management graph, the second in the Business Support graph).

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| Operating budget planning (common) (`mgmt:capability/common-operating-budget-planning`) | precedes | Consensus decision-making (common) | Stage 2 before stage 3: the team decides on opening the vacancy knowing the need and the result of the budget check, and only on a result of "fits" (preconditions 3 and 5; decisions of 5 December 2026). Not `requires`: that would have to hold in every journey, and preconditions 3 and 5 hold for the decision to open a vacancy only. The dependency on the result is carried by the `requires` edge from Vacancy definition (common) to Operating budget planning (common) (those slots' contracts). Need identification (common) `precedes` the budget check (that slot's contract) and no longer `triggers` this capability |
| Consensus decision-making (common) | precedes | Vacancy definition (common) (`mgmt:capability/common-vacancy-definition`) | Guarantee 4: no vacancy is defined before the consensus to open (`bss:catalog/contract/consensus-decision-making`) |
| Member selection (common) (`mgmt:capability/common-member-selection`) | requires | Consensus decision-making (common) | Its outcome is this capability's stage 6 decision (guarantee 5; both fillers' contracts) |
| Consensus decision-making (common) | precedes | Consensus facilitation (`bss:capability/consensus-facilitation`) | Guarantee 8: a hiring decision the team cannot reach by consensus goes first to Business Support's consensus facilitation. Only when consensus fails, so `precedes` and not `requires` or `triggers`. Holds for a Product Team, the Technical Team and the Business Support Team (for the last, see open question 10). For the Management Team's own hires the next step is Own-deadlock handling (`mgmt:capability/own-deadlock-handling`) instead, a difference of that filler |
| Consensus facilitation (`bss:capability/consensus-facilitation`) | precedes | Escalated deadlock resolution (`mgmt:capability/escalated-deadlock-resolution`) | Guarantee 8: a hiring decision still unresolved after facilitation is escalated to the Management Team (Governance). Mere order; the escalation procedure is not defined, and no criteria for persistent deadlock are needed (open question 2). Each team's own capability for asking and for escalating (`pt:capability/facilitation-and-mediation-requests`, `pt:capability/deadlock-escalation`, `bss:capability/escalation-to-management-team`, `tech:capability/escalation-to-management`) is a binding of the filler, not an edge of the slot. Not for the Management Team's own hires |

Not carried over: both fillers' contracts say the budget capability `requires` this one (the budget check starts from the consensus decision). The shape puts the budget check (stage 2) before the consensus (stage 3), and the decision of 5 December 2026 settled that no consensus on the need comes before the check, so that edge does not hold for the hiring check; see the entry, difference 1.

## Links

- Capability entry: [`../capabilities/common-consensus-decision-making.md`](../capabilities/common-consensus-decision-making.md)
- Specification: [`../specifications/common-consensus-decision-making.feature`](../specifications/common-consensus-decision-making.feature)
- Rules: [`consensus-not-voting`](../../../product-team/knowledge-catalog/invariants/consensus-not-voting.md), [`hiring-within-corporate-procedures`](../policies/hiring-within-corporate-procedures.md), [`team-selects-its-own-members`](../../../product-team/knowledge-catalog/policies/team-selects-its-own-members.md)
- Decisions: Management domain map, Decisions from review, 4 and 5 December 2026 (abstract and concrete journeys; a slot's entry, specification and contract are written once; the vacancy cannot be opened until the hire fits the existing budget; where a non-Product team's failed consensus on a hiring decision goes; the outcome of consensus facilitation and escalation only returns the matter to the team); "How are the Management Team's own deadlocks resolved?"; "How do the Management, Business Support and Technical Teams run themselves?".
- Fillers' contracts: [Product Team](../../../product-team/knowledge-catalog/contracts/consensus-decision-making.md), [Business Support Team](../../../business-support/knowledge-catalog/contracts/consensus-decision-making.md). The Technical and Management Teams' fillers have none yet.
- Cross-domain contracts it relies on: none written. Coaching and escalation cross to Business Support and the Management Team through separate capabilities (`bss:capability/consensus-facilitation`, `mgmt:capability/escalated-deadlock-resolution`; guarantee 8).

## Open questions

1. What counts as consensus, and who must take part for a decision to stand, are not defined. Guarantee 1 cannot be checked more closely until they are.
2. The escalation procedure is still to define. The decision of 5 December 2026 on where a failed hiring consensus goes (guarantee 8) and The Board's escalation answers of 10 December 2026 (E-0 to E-3) set the route and who sends the matter, not the procedure. Criteria for persistent deadlock: closed, none are needed (Q-045); `mgmt.undecided.persistent-deadlock-criteria` is no longer cited here and is to be retired (third open register, mgmt3-012).
3. Whether a member with a personal stake, or a candidate for membership, takes part in the decision.
4. Whether the team may delegate opening a vacancy or the selection to one member under agreed delegated authority.
5. No time limit is recorded for any decision, hiring included.
6. Guarantee 6 and the rows for delegated authority and reserved matters have no scenario.
7. Settled; no longer open (precondition 3). The number is kept so that references to the questions below still hold. Still open here: no error code is defined for a decision on opening a vacancy asked for before the budget result is known.
8. Settled; no longer open: a hiring decision that a team other than a Product Team cannot reach by consensus goes the same route as a Product Team's, Business Support's consensus facilitation first and then escalation to the Management Team; this holds for the Technical Team and for Business Support's own hires. For the Management Team's own decisions, hires included, Business Support coaches the team through it and, if that does not resolve it, the CEO or the CTO decides; for a hiring decision that is direction returned to the team, not the team's decision (question 11) (guarantee 8; decisions in the Management domain map, Decisions from review, 5 December 2026 and "How are the Management Team's own deadlocks resolved?"; entry, difference 2 and open question 8). The number is kept so that references to the questions still hold. Still open here: guarantee 3 keeps the Product Team's wording for matters other than hiring decisions, and the decision of 5 December 2026 speaks of hiring decisions only; and question 10.
9. Settled; no longer open: the team may not agree to open a vacancy when the result of the budget check is "does not fit" (precondition 5, guarantee 7; decision of 5 December 2026; entry, open question 10). The number is kept so that references to the questions still hold. What the team does after such a result is open in the Operating budget planning (common) contract, open questions 9 to 11.
10. Parked, not decided (decision of 5 December 2026): for the Business Support Team's own hires the route of guarantee 8 has Business Support facilitating its own disagreement. Whether that stands, and who facilitates, is not decided.
11. Settled; no longer open: what the resolution yields. The outcome of consensus facilitation and escalation does not count as the team's own decision: it only returns the matter to the team. The escalation gives direction; the team must then reach consensus itself before anything proceeds, and no vacancy is opened and nobody is handed over for employment on the outcome of an escalation alone. The same holds for the Management Team's own hires: for a hiring decision, what the CEO or the CTO decides on the team's deadlock is direction to the team, not the team's decision to open or its selection (guarantee 8; decision of 5 December 2026, Management domain map, Decisions from review, "When a hiring decision has gone through consensus facilitation and escalation, does the outcome count as the team's own decision?"). The number is kept so that references to the questions still hold.
12. *Partly superseded (The Board, E-0 to E-3, 10 December 2026, `open-register-3/REVISIT.md`):* the Management Team's decision now binds a team on every matter but a hiring decision, so this question remains only for a hiring decision returned with direction. As far as open register tech-066 (carried by tech2-018) still stands: if the team still cannot reach consensus after a hiring decision has returned to it, nothing is decided for the team and the status quo stands, and Business Support's consensus facilitation may be offered again. Superseded: the team no longer sends the matter to The Board with each member's position; a team never sends a matter to The Board, which weighs in only when the Management Team cannot reach consensus. Whether the team may then take the hiring decision to the Management Team again is not decided. For the Management Team's own hires the route is Business Support coaching, then the CEO or the CTO, then The Board.
