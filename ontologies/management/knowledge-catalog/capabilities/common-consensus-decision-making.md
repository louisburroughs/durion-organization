---
id: mgmt:catalog/capability/common-consensus-decision-making
status: draft
steward: TBD
version: 0.1.0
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
| Technical Team | Consensus decision-making (`tech:capability/consensus-decision-making`); no catalog entry yet |
| Management Team | Consensus decision-making (`mgmt:capability/consensus-decision-making`); no catalog entry yet |

## Roles

No role id is used here; roles are bound per team.

- **Accountable:** the team's consensus role (the role each filler is `owned_by`).
- **Contributing, in the hiring shape:** the team's membership role, at stages 3 and 6.
- **Deciding:** the team's members.

The accountable role is accountable for the decision being reached properly, not for its content. The decision belongs to the members.

## How it is done

A slot has no mode and no provider. Each filler carries its own candidate mode in its team's graph. Both fillers with an entry say that nobody, and no AI, agrees for a member.

## Starts when

A matter that the team must decide collectively is raised. In the hiring shape this happens twice:

- Stage 3 (`open`): a membership need has been stated (stage 1) and the planned hire checked against the team budget (stage 2), with a result of "fits", and the team must decide, knowing both, whether to open a vacancy. This is the only consensus before selection: the need is not agreed by a consensus decision of its own. On a result of "does not fit" the decision to open cannot be taken (decision of 5 December 2026; see Exceptions).
- Stage 6 (`selection`): the team has interviewed the candidates and must choose one.

## Ends when

The team has reached consensus and the matter is a decision of the team, or consensus has not been reached and the matter leaves this capability undecided.

Recording the decision is a separate capability in each team, not part of this one.

## Exceptions

- **No consensus.** The matter stays undecided inside the team. A majority does not decide it and nobody breaks the tie. Business Support can coach the team through it and advise it; an unresolved issue goes to the Management Team. Asking for that help and escalating are separate capabilities in each team.
- **Matter within one member's delegated authority.** Not a collective decision: individuals act independently within agreed delegated authority (operating model, "Consensus, not voting").
- **Matter reserved outside the team.** The team cannot decide it by consensus.
- **Opening a vacancy for a planned hire that does not fit the budget.** The team's consensus to open a vacancy can only be taken on a result of "fits" from its own budget check; a result of "does not fit" stops the vacancy, and the members' agreement to open it anyway does not make it a decision of the team (decision of 5 December 2026, Management domain map, Decisions from review). The check is the team's own and nobody approves or confirms it. What the team does next is not recorded ([Operating budget planning (common)](common-operating-budget-planning.md), open questions 9 to 11).
- **A member has a personal stake.** The rule comes from the Management Team (Governance: code of conduct and conflict-of-interest rule) and is not in a catalog. How it changes a consensus decision is not recorded.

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

Where the versions differ the Product Team's wording is kept, except where the shape itself (decided 5 December 2026) says otherwise. Nothing here is decided, except item 1.

1. **What the first hiring decision is, and when.** Settled by the decision of 5 December 2026 (Management domain map, Decisions from review): the first hiring decision is the consensus to open the vacancy, at stage 3, after the need is stated (stage 1) and the planned hire is checked against the budget (stage 2); the need is not agreed by a consensus decision of its own. The two fillers' versions, written earlier, still differ from it (Product Team: the team agrees that it needs a new member at its stage 1, before the budget check; Business Support: the team agrees to open a vacancy, and the budget is confirmed afterwards). By the same day's decision the budget check is the team's own check, not an approval: the team weighs its result in this consensus and there is no budget confirmation by any role or team. The Business Support, Technical and Management versions still carry a budget confirmation and are to be brought into line. By a further decision of the same day the result binds: the consensus to open the vacancy can only be taken on a result of "fits", and a result of "does not fit" stops the vacancy; opening anyway by consensus was put to the steward and not chosen. Neither filler's version has this condition (in the Product Team's, the team decides after the alternatives Business Support sets out; the Business Support Team's own version leaves the case open); both are to be brought into line.
2. **Coaching and advice when consensus fails.** Product Team: the team can ask Business Support to coach and advise it. Business Support: facilitation of its own decisions by its own Coaching & Advice domain is open, and its specification omits it. The Product Team's wording is kept.
3. **Delegated authority.** The Product Team's contract makes it a precondition; Business Support's also gives it an error row. The common contract has both.
4. **"Reserved outside the team" (Product Team) or "reserved to the Management Team" (Business Support).** The Product Team's wording is kept. What is reserved from the non-Product teams' own decisions is not set out in their domain maps.
5. **Stage 6 input.** Product Team: candidates the team has interviewed. Business Support: candidates for its vacancy (whether the team interviews is open there).
6. **The decision record.** Team decision record (Product Team) and Team decision log (Business Support) are separate capabilities; Business Support's journey adds the log at this stage as a proposed difference.
7. **Who facilitates.** Consensus facilitator (Product Team), consensus steward (Business Support): a binding, not a difference in meaning.

## Open questions

1. **What counts as consensus?** No source defines it: every member's stated agreement, or no member's reasoned objection (consent)? The specification avoids depending on the answer.
2. **Who must take part** for a decision to stand, and how a member's absence is treated.
3. **Escalation procedure and the criteria for persistent deadlock** are still to define. No scenario states when a failed consensus becomes a deadlock.
4. **Time limits.** None is recorded for any decision, hiring included.
5. **Does a member with a personal stake take part?** Depends on the Management Team's conflict-of-interest rule, which is not in a catalog.
6. **May the team delegate the opening of a vacancy or the selection to one member** under agreed delegated authority? No source says.
7. Settled; no longer open (difference 1). The number is kept so that references to the questions below still hold.
8. **Where does an unresolved matter of the Management Team itself go?** The exception reads "goes to the Management Team"; no source says what that means for that team's own decisions.
9. **Role question, parked:** who holds each team's consensus role, and whether it rotates, is a role question for the Management domain map's open questions.
10. Settled; no longer open: the team may not agree to open a vacancy when the result of the budget check is "does not fit"; the consensus to open can only be taken on a result of "fits" (decision of 5 December 2026, Management domain map, Decisions from review; Exceptions; difference 1). The number is kept so that references to the questions still hold. What the team does after such a result is open in [Operating budget planning (common)](common-operating-budget-planning.md), open questions 9 to 11.
