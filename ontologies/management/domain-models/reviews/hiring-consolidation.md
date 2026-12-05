---
id: mgmt:domain-model/review/hiring-consolidation
status: draft
owner: Management Team (Governance)
version: 0.1.0
---

# Hiring: bringing the teams' own files into line with the decisions of 5 December 2026

The shape *Hiring a team member* (`mgmt:journey/common-member-hiring`) and its six slots were changed as each decision was made. The four teams' own capabilities that fill the slots were written before those decisions. This note records what was changed in them afterwards, what was read into the decisions, and what was left. Everything is `status: draft`; nothing is agreed and nothing is implemented.

## The decisions applied

All are in the Management domain map's "Decisions from review" table, dated 5 December 2026.

1. The only consensus before selection is the one to open the vacancy, and it comes after the budget check.
2. There is no budget confirmation. The team checks the hire against its own budget; it is a check, not an approval.
3. The vacancy cannot be opened until the hire fits the existing budget. The result of the team's own check binds.
4. A hiring decision a team cannot reach by consensus follows the Product Team route in every team: Business Support's consensus facilitation, then escalation to Governance (for the Management Team's own hires: Business Support's coaching, then the CEO or the CTO).
5. The outcome of an escalation only returns the hiring decision to the team, which must then reach consensus itself.
6. Hiring ends where the shape ends, and every team fills every slot.

## What was changed

| Team | Capabilities | Change |
| --- | --- | --- |
| Product Team | *Operating budget planning*, *Consensus decision-making*, *Member selection and hiring* | The budget check no longer waits for a consensus and gives a result that binds; the consensus to open the vacancy follows it; selection requires an opened vacancy. Codes added for "does not fit", "need not stated", "need not put to the team" and "member not selected". |
| Business Support Team | The six Team Management hiring capabilities | The two operations that recorded a budget confirmation were removed; need, budget, consensus and vacancy run in that order; the hand-over has no budget condition of its own. |
| Technical Team | *Hiring within corporate procedures* | The operation that recorded a budget confirmation was removed; the hand-over no longer requires the budget; stage 2 of the journey is named for the check. |
| Management Team | *Team hiring within procedures*; the statements about fillers in the slots' entries | The operation that recorded the budget fit was removed; stage 2 of the journey is named for the check; the slots' entries name the fillers added on 5 December. |

In the graphs, the typed edges between each team's hiring capabilities now run need `precedes` budget check `precedes` consensus `precedes` vacancy definition, and vacancy definition `requires` the budget check. The edges that had a consensus trigger or require the budget check, and the ones that had the hand-over require the budget, were removed. Four access capabilities whose only basis was a budget confirmation were deleted.

## Readings to confirm

These were read into the decisions when they were applied. Each is a reading, not a decision.

1. Changing the budget first so that a hire then fits is not part of hiring: the team's "propose a budget change" operations are kept, but nothing in hiring leads to them.
2. The four capabilities added so that every team fills every slot copy Business Support's mode (AI-led and human-approved, in-house) and are owned by each team's membership role, until that team's domain agent reviews them.
3. The Management Team's onboarding and responsibilities stages are one new journey (`mgmt:journey/mgmt-new-member-onboarding`), not two.
4. Decision 4 names teams, not subdomains. The links were drawn to *Governance* (Management) and *Consensus facilitation & escalation support* (Business Support), the subdomains the capability graph uses.
5. Decision 5 qualifies, for hiring only, what the CEO or the CTO decides on a Management Team deadlock: it is direction to the team, which then decides.

## Left as it is

- Business Support's *Budget planning advice* contract still guarantees that advice that a hire does not fit does not stop the team. Under decision 3 the team's own check stops it; the advice still does not. The wording needs the Financial Advisory agent.
- *Consensus facilitation*, *Team decision log* and the six cross-domain contracts were not checked against the decisions.
- The Technical Team's membership coordinator still approves the hand-over. Whether that approval stays is a question for the steward.
- The glossary terms for a budget confirmation (`bss:term/budget-confirmation-for-a-hire`, `bss:term/budget-confirmation-for-a-vacancy`, `mgmt:term/budget-confirmation-of-a-hire`, `tech:term/confirmation-of-budget-for-the-hire`) are still in the glossaries and the graphs. Whether each is retired or reworded as the check is for the team's domain agent.
- Differences 3 and 9 in the slot entry *Operating budget planning* may still describe Business Support's earlier stage order.
- No error code says "the result of the budget check is not known".
- `mgmt.undecided.hire-outside-procedures-budget-or-rate` still mentions the team budget in its meaning.
- The Management and Technical hand-over contracts have no precondition that the vacancy was opened.
- The shared code `mgmt.not-ready.membership-need-not-agreed` kept its name with the meaning "not stated"; the Product Team's code is named `-not-stated`.
- The domain-coupling tables have no row for Business Support's Team Management and its Coaching & Advice domain.
- The competency-question files and the earlier review notes still describe the budget confirmation in places; they record a test and a review as they were run and were not rewritten.
- The teams' entries for capabilities that fill a slot are not merged into the slots' entries. The tool designs depend on the teams' contracts.
- The Product, Technical and Management Teams' hiring journeys have capabilities with nothing written yet (`python3 scripts/journey.py next`).

## Open questions

Parked as procedure rather than structure:

- What a team does after a result of "does not fit".
- What happens if a team still cannot reach consensus after an escalation returns the matter to it.
- Business Support facilitating its own disagreement.
