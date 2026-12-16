---
id: mgmt:catalog/capability/common-consensus-decision-making
status: accepted
steward: mgmt:role/management-consensus-facilitator
version: 1.0.1
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries); corrected in approval round 5c (B3)"
graph_nodes: [mgmt:capability/common-consensus-decision-making]
sources:
  - ontologies/management/domain-models/domain-map.md
  - ontologies/management/domain-models/journey-map.md
  - ontologies/_schemas/README.md
  - pt:catalog/capability/consensus-decision-making
  - pt:catalog/specification/consensus-decision-making
  - pt:catalog/contract/consensus-decision-making
  - bss:catalog/capability/consensus-decision-making
  - bss:catalog/specification/consensus-decision-making
  - bss:catalog/contract/consensus-decision-making
  - pt:catalog/invariant/consensus-not-voting
  - mgmt:rag/organizational-operating-model
  - ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (tech2-018)
  - ontologies/management/domain-models/decisions-steward-survey.md (Team Management 10)
---

# Consensus decision-making (common)

The team reaches a decision by consensus, never by voting. It is how anything the team decides together becomes a decision.

This is a **slot**: an abstract capability of the common shape *Hiring a team member* (`mgmt:journey/common-member-hiring`). It is written once, for "the team" (any of the four teams). Each team fills it with its own capability (`is_a`) and adds only its bindings and recorded differences (Management domain map, Decisions from review, 4 and 5 December 2026).

## Where it sits

In each team's **Team Management** domain (in the Product Team, the **Management** domain), in the subdomain its filler is `part_of`. A subdomain says where the responsibility sits; it does not act.

## Filled by

| Team | Filler |
| --- | --- |
| Product Team | Consensus decision-making (`pt:capability/consensus-decision-making`) |
| Business Support Team | Consensus decision-making (`bss:capability/consensus-decision-making`) |
| Technical Team | Consensus decision-making (`tech:capability/consensus-decision-making`); binding entry |
| Management Team | Consensus decision-making (`mgmt:capability/consensus-decision-making`); binding entry |

## Roles

No role id is used here; roles are bound per team.

- **Accountable:** the team's consensus role (the role each filler is `owned_by`).
- **Contributing, in the hiring shape:** the team's membership role, at stages 3 and 6.
- **Deciding:** the team's members.

The accountable role is accountable for the decision being reached properly, not for its content. The decision belongs to the members.

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

A slot has no mode and no provider. Each filler carries its own candidate mode in its team's graph. Both fillers with an entry say that nobody, and no AI, agrees for a member.

## Starts when

A matter that the team must decide collectively is raised. In the hiring shape this happens twice:

- Stage 3 (`open`): a membership need has been stated (stage 1) and the planned hire checked against the team budget (stage 2), with a result of "fits", and the team must decide, knowing both, whether to open a vacancy. This is the only consensus before selection: the need is not agreed by a consensus decision of its own. On a result of "does not fit" the decision to open cannot be taken (decision of 5 December 2026; see Exceptions).
- Stage 6 (`selection`): the team has interviewed the candidates and must choose one.

## Ends when

The team has reached consensus and the matter is a decision of the team, or consensus has not been reached and the matter leaves this capability undecided.

Recording the decision is a separate capability in each team, not part of this one.

## Exceptions

- **No consensus.** The matter stays undecided inside the team. A majority does not decide it and nobody breaks the tie. Business Support can coach the team through it and advise it; an unresolved issue goes to the Management Team for a decision, which binds the team only on a decision that belongs to it, after the team and Business Support's facilitation have both failed, and is input on a hiring decision (below; The Board, K-03, 10 December 2026). The team's Consensus facilitator sends it and records the decision; a team never sends a matter to the board of directors, which weighs in only when the Management Team cannot reach consensus (The Board, E-0 to E-3, 10 December 2026, `open-register-3/REVISIT.md`). The Management Team's own matters go to Business Support coaching, then to the CEO or the CTO, then to the board of directors. Asking for that help and escalating are separate capabilities in each team.
- **No consensus on a hiring decision** (to open the vacancy, stage 3, or to select a candidate, stage 6). The route is the same for a Product Team, the Technical Team and the Business Support Team: Business Support's consensus facilitation first (subdomain Consensus facilitation & escalation support; `bss:capability/consensus-facilitation`), then escalation to the Management Team (Governance, which resolves escalated deadlocks; `mgmt:capability/escalated-deadlock-resolution`). For the Management Team's own hires the earlier decision on its own deadlocks stands: Business Support coaches the team through it and, if that does not resolve it, the matter goes to the CEO or the CTO (`mgmt:capability/own-deadlock-handling`). The outcome is not the team's decision: it only returns the matter to the team. The escalation gives direction, and the team must then reach consensus itself before anything proceeds; for the Management Team's own hires, what the CEO or the CTO decides on the team's deadlock is direction to the team, not the team's selection (on opening a vacancy that answer binds the team: The Board, L-29a, 11 December 2026). Decisions: Management domain map, Decisions from review, 5 December 2026 ("When a team other than a Product Team cannot reach consensus on a hiring decision ..., where does it go?" and "When a hiring decision has gone through consensus facilitation and escalation, does the outcome count as the team's own decision?") and "How are the Management Team's own deadlocks resolved?". No vacancy is opened and nobody is selected on the outcome of an escalation alone. For a team other than the Management Team this holds on opening a vacancy too: when it cannot agree to open one and facilitation fails, the Management Team's decision is input, and the team must still agree before a vacancy is opened; L-29a (the answer binds) is the Management Team's own case only (The Board, round 5b, 15 December 2026). How facilitation and escalation work, and what happens if the team still cannot reach consensus, are not set here (open questions 3, 11 and 13).
- **Matter within one member's delegated authority.** Not a collective decision: individuals act independently within agreed delegated authority (operating model, "Consensus, not voting").
- **Matter reserved outside the team.** The team cannot decide it by consensus.
- **Opening a vacancy for a planned hire that does not fit the budget.** The team's consensus to open a vacancy can only be taken on a result of "fits" from its own budget check; a result of "does not fit" stops the vacancy, and the members' agreement to open it anyway does not make it a decision of the team (decision of 5 December 2026, Management domain map, Decisions from review). The check is the team's own and nobody approves or confirms it. What the team does next is not recorded ([Operating budget planning (common)](common-operating-budget-planning.md), open questions 9 to 11).
- **A member has a personal stake.** Anyone may raise a stake; the member declares it and stands aside, and the other members decide by consensus; the handling is judged and recorded only if the stake is disputed. A decision every member deciding it shares in goes ahead with every stake declared (steward survey, 7 December 2026: Team Management 10, one shape for every team (Board answer 9, tech2-012); Management other 18 and Finance 2 for the Product Team). The conflict-of-interest rule itself is Governance's and is not in a catalog.

## Rules it depends on

- [Consensus, never voting](../../../product-team/knowledge-catalog/invariants/consensus-not-voting.md) (worded for a Product Team; the other teams' domain maps and the operating model extend it to them. Whether one entry should state it for every team is parked).
- At stage 6: [Hiring within corporate procedures](../policies/hiring-within-corporate-procedures.md) (every team selects its own members) and, for a Product Team, [The team selects its own members](../../../product-team/knowledge-catalog/policies/team-selects-its-own-members.md).

## Used by

- `mgmt:journey/common-member-hiring`, "Hiring a team member (common shape)":
  - stage 3 (`open`), Consensus to open, and opening of the vacancy within corporate hiring procedures
  - stage 6 (`selection`), Interviewing and selection of the candidate by the team
- Through its fillers: each team's own hiring journey and many other journeys.

## Specification

[`../specifications/common-consensus-decision-making.feature`](../specifications/common-consensus-decision-making.feature)

## Contract

[`../contracts/common-consensus-decision-making.md`](../contracts/common-consensus-decision-making.md) (draft)

## Differences between the teams' versions

Where the versions differ the Product Team's wording is kept, except where the shape itself (decided 5 December 2026) says otherwise. Nothing here is decided, except item 1 and, for hiring decisions, item 2.

1. **What the first hiring decision is, and when.** Settled by the decision of 5 December 2026 (Management domain map, Decisions from review): the first hiring decision is the consensus to open the vacancy, at stage 3, after the need is stated (stage 1) and the planned hire is checked against the budget (stage 2); the need is not agreed by a consensus decision of its own. The two fillers' versions, written earlier, differed from it (Product Team: the team agreed that it needed a new member at its stage 1, before the budget check; Business Support: the team agreed to open a vacancy, and the budget was confirmed afterwards); both were brought into line on 5 December 2026. By the same day's decision the budget check is the team's own check, not an approval: the team weighs its result in this consensus and there is no budget confirmation by any role or team. The Business Support, Technical and Management versions carried a budget confirmation; their catalog files were brought into line on 5 December 2026 (the graphs no longer carry a confirmation). By a further decision of the same day the result binds: the consensus to open the vacancy can only be taken on a result of "fits", and a result of "does not fit" stops the vacancy; opening anyway by consensus was put to the steward and not chosen. Both fillers' versions were brought into line on 5 December 2026 and now carry this condition (precondition 5 and guarantee 7 of each contract).
2. **Coaching and advice when consensus fails.** Product Team: the team can ask Business Support to coach and advise it. Business Support: facilitation of its own decisions by its own Coaching & Advice domain is open, and its specification omits it. The Product Team's wording is kept. **Settled for hiring decisions** by the decision of 5 December 2026 (Management domain map, Decisions from review): a team other than a Product Team that cannot reach consensus on a hiring decision (to open the vacancy, or to select a candidate) takes the same route as a Product Team, Business Support's consensus facilitation first and then escalation to the Management Team (Governance). It holds for the Technical Team and for Business Support's own hires; for the Management Team's own hires the earlier decision on its own deadlocks stands (Business Support coaches the team through it; if that does not resolve it, the matter goes to the CEO or the CTO). By a further decision of the same day the outcome of that route does not count as the team's own decision: it only returns the matter to the team, as direction, and the team must then reach consensus itself before anything proceeds (for the Management Team's own hires, what the CEO or the CTO decides is direction to the team, except on opening a vacancy, where it binds, L-29a). The teams' versions, written earlier, were brought into line on 5 December 2026: the Business Support Team's (its consensus contract, guarantee 8, and its Member selection and Hiring under corporate procedures versions), the Product Team's Member selection and hiring version, and the Management Team's own hand-over version (`team-hiring-within-procedures`) now state the route and that its outcome only returns the matter to the team. What the Business Support version still leaves unrecorded is facilitation of its own decisions on matters other than hiring. The Technical Team's filler has a binding entry only. Parked, not decided: that Business Support would be facilitating its own disagreement (open question 11). For matters other than hiring decisions the difference stands as it was.
3. **Delegated authority.** The Product Team's contract makes it a precondition; Business Support's also gives it an error row. The common contract has both.
4. **"Reserved outside the team" (Product Team) or "reserved to the Management Team" (Business Support).** The Product Team's wording is kept. What is reserved from the non-Product teams' own decisions is not set out in their domain maps.
5. **Stage 6 input.** Product Team: candidates the team has interviewed. Business Support: candidates for its vacancy (whether the team interviews is open there).
6. **The decision record.** Team decision record (Product Team) and Team decision log (Business Support) are separate capabilities; Business Support's journey adds the log at this stage as a proposed difference.
7. **Who facilitates.** Consensus facilitator (Product Team), consensus steward (Business Support): a binding, not a difference in meaning.

## Open questions

1. **What counts as consensus?** No source defines it: every member's stated agreement, or no member's reasoned objection (consent)? The specification avoids depending on the answer.
2. **Who must take part** for a decision to stand, and how a member's absence is treated.
3. **Escalation procedure** is still to define. The decision of 5 December 2026 on where a failed hiring consensus goes and The Board's escalation answers of 10 December 2026 (E-0 to E-3, `open-register-3/REVISIT.md`) set the route, not the procedure. No criteria for persistent deadlock are needed: any member may escalate once facilitation has failed (Q-045; third open register, mgmt3-012).
4. **Time limits.** None is recorded for any decision, hiring included.
5. *Settled (Team Management 10; corrected in approval round 5c, B3, The Board, 15 December 2026):* a member with a personal stake declares it and stands aside (Exceptions). What Governance's conflict-of-interest rule adds is not in a catalog.
6. **May the team delegate the opening of a vacancy or the selection to one member** under agreed delegated authority? No source says.
7. Settled; no longer open (difference 1). The number is kept so that references to the questions below still hold.
8. Settled; no longer open: an unresolved matter of the Management Team itself goes first to Business Support, which coaches the team through it; if that does not resolve it, the CEO or the CTO decides, depending on the domain the matter belongs to (there is no weight test: P-28, P-10) (Management domain map, Decisions from review, "How are the Management Team's own deadlocks resolved?"; confirmed for its own hires by the decision of 5 December 2026; Exceptions). For a hiring decision, what the CEO or the CTO decides is direction returned to the team, not the team's decision (question 12). The number is kept so that references to the questions still hold.
9. **Role question, parked:** who holds each team's consensus role, and whether it rotates, is a role question for the Management domain map's open questions.
10. Settled; no longer open: the team may not agree to open a vacancy when the result of the budget check is "does not fit"; the consensus to open can only be taken on a result of "fits" (decision of 5 December 2026, Management domain map, Decisions from review; Exceptions; difference 1). The number is kept so that references to the questions still hold. What the team does after such a result is open in [Operating budget planning (common)](common-operating-budget-planning.md), open questions 9 to 11.
11. **Parked, not decided (decision of 5 December 2026):** for the Business Support Team's own hires the decided route has Business Support facilitating its own disagreement. Whether that stands, and who facilitates, is not decided.
12. Settled; no longer open: what the resolution yields. The outcome of consensus facilitation and escalation does not count as the team's own decision: it only returns the matter to the team. The escalation gives direction; the team must then reach consensus itself before anything proceeds, and no vacancy is opened and nobody is handed over for employment on the outcome of an escalation alone. The same holds for the Management Team's own hires: for a hiring decision, what the CEO or the CTO decides on the team's deadlock is direction to the team, not the team's selection (on opening a vacancy that answer binds the team: The Board, L-29a, 11 December 2026) (decision of 5 December 2026, Management domain map, Decisions from review, "When a hiring decision has gone through consensus facilitation and escalation, does the outcome count as the team's own decision?"; Exceptions). The number is kept so that references to the questions still hold.
13. *Partly superseded (The Board, E-0 to E-3, 10 December 2026, `open-register-3/REVISIT.md`):* the Management Team's decision binds a team on every matter but a hiring decision, and on opening a vacancy it is input too (The Board, round 5b, 15 December 2026), so this question remains only for a hiring decision returned with direction. As far as open register tech-066 (carried by tech2-018) still stands: if the team still cannot reach consensus after a hiring decision has returned to it, nothing is decided for the team and the status quo stands, and Business Support's consensus facilitation may be offered again. Superseded: the team no longer sends the matter to the board of directors; a team never does, and the board weighs in only when the Management Team cannot reach consensus. Whether the team may take the hiring decision to the Management Team again is not decided. Settled for the Management Team's own hiring decision in the fifth open register (mgmt5-021 option B, 11 December 2026): if it is still without consensus after the board's or an executive's input, the matter stays with the Management Team; without consensus on the hiring decision (the choice of a candidate for a vacancy that already exists) nobody is selected or handed over until the team agrees, and the team may withdraw the need. Opening a vacancy is a separate decision, blocked by its own lack of consensus: no vacancy is opened without the team's consensus, and when the team cannot agree the CEO's or the CTO's answer, or the board's, binds it (The Board, L-29 and L-29a, 11 December 2026). (Earlier wording: "What if the team still cannot reach consensus after the matter has returned to it with direction? Not recorded.")
