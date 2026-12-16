---
id: mgmt:catalog/contract/common-member-selection
status: accepted
steward: mgmt:role/management-membership-steward
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: mgmt:capability/common-member-selection
graph_nodes: [mgmt:capability/common-member-selection]
sources:
  - mgmt:catalog/capability/common-member-selection
  - mgmt:catalog/specification/common-member-selection
  - pt:catalog/contract/member-selection-and-hiring
  - bss:catalog/contract/member-selection
  - pt:catalog/invariant/consensus-not-voting
  - bss:catalog/policy/screening-is-advisory
  - mgmt:catalog/policy/hiring-within-corporate-procedures
  - mgmt:catalog/policy/hire-approval-on-published-conditions
  - ontologies/management/domain-models/domain-map.md
  - ontologies/management/domain-models/journey-map.md
  - ontologies/management/domain-models/decisions-steward-survey.md (Team Management 10)
---

# Member selection (common): capability contract

Promises the team that the choice of its new member is its own, made by consensus, and promises Hiring within corporate procedures (common) that a selection reaches it only as the team's consensus decision. A slot's contract: written once for "the team"; each team's filler binds its own subdomain and roles and records its differences. Used at stage 6 of `mgmt:journey/common-member-hiring`. The grouping of inputs and outputs is *Proposed*.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The open vacancy | A vacancy the team agreed by consensus to open, opened within corporate hiring procedures, for a published role | The team's Membership & hiring subdomain (Vacancy definition (common)); the procedures and the published role are kept in Talent acquisition, Management Team | no | always |
| Candidates | Applications and what interviews show | Candidates, an external party, through an anti-corruption layer. A context-map row carries this for a Product Team only | yes; held in the team's own records, in Membership & hiring | always |
| Screened candidates | The result of preliminary screening | Candidate screening support, Business Support Team | yes; held in Candidate screening support, and by the team once handed back | when the team asked for screening |
| Hiring and interviewing training and materials | How to hire and interview | People Enablement, Business Support Team | no | when the team asked for it |
| The team's consensus decision on the candidates | The selected person's identity, or that the matter is undecided | The team's Consensus decisions & escalation subdomain | yes; held in Membership & hiring | always |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The team's selection | The selected person's identity, as the team's consensus decision, and the vacancy (published role) the person was selected for | The team's Membership & hiring subdomain (Hiring within corporate procedures (common)) | yes; held in Membership & hiring |
| No selection | That nobody was selected | The team | no |

## Preconditions

1. A vacancy the team agreed by consensus to open has been opened within corporate hiring procedures, for a published role (specification, Background; made true by the team's fillers of `mgmt:capability/common-consensus-decision-making` and `mgmt:capability/common-vacancy-definition`, and by `mgmt:capability/hiring-procedures`).
2. The team has candidates for the vacancy and has interviewed them (specification, Background and scenarios 1 and 3).
3. Preliminary screening is not a precondition: it happens only at the team's request (`bss:catalog/policy/screening-is-advisory`).

## Guarantees

1. The candidate the team reaches consensus on is the team's selection, and it passes to the hand-over of the selected hire for employment ("The team selects its new member").
2. The selection is the team's decision; a screening result never decides it ("The hiring decision stays with the team after preliminary screening").
3. Without consensus no candidate is selected and no selection passes on ("Nobody is selected without consensus"). Where the failed consensus then goes is promised by Consensus decision-making (common), guarantee 8, not here ("A selection the team cannot reach by consensus goes to consensus facilitation first, then to the Management Team"; "The Management Team's own selection without consensus goes to coaching, then to the CEO or the CTO"). The outcome of that route is not the team's selection: it only returns the matter to the team as direction, and nothing passes to the hand-over until the team itself reaches consensus on a candidate ("The outcome of an escalation is not the team's selection"; decision of 5 December 2026, Management domain map, Decisions from review).
4. Selection never offers and never employs: the offer of employment and the hire approval are the Management Team's ("Selection by the team does not offer or employ").

## Error behaviour

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| No vacancy of the team has been opened within corporate hiring procedures | `mgmt.not-ready.vacancy-not-opened` | No selection is made | Have the vacancy agreed, defined and opened (stage 3 of the shape) |
| The team has no candidates for the vacancy | `mgmt.not-ready.no-candidates-for-vacancy` | No selection is made | Source candidates (stage 4 of the shape), then start again |
| The team does not reach consensus on any candidate | `mgmt.declined.consensus-not-reached` | No candidate is selected; nothing passes to the hand-over (guarantee 3) | Decided 5 December 2026 (Management domain map, Decisions from review): the matter goes first to Business Support's consensus facilitation, then, if still unresolved, by escalation to the Management Team; the same route for a Product Team, the Technical Team and the Business Support Team. For the Management Team's own hires: Business Support coaches the team through it and, if that does not resolve it, the matter goes to the CEO or the CTO. In every team the outcome only returns the matter to the team: it is direction, not the team's selection (for the Management Team's own hires, what the CEO or the CTO decides is direction to the team), and the team must then reach consensus on a candidate itself before anything passes to the hand-over. See the Consensus decision-making (common) contract, guarantee 8. If the team still cannot reach consensus, nobody is selected until it agrees, and the team may withdraw the need (K-04; mgmt5-021). *Proposed:* How facilitation and escalation work, and whether the team may keep looking instead, are not recorded (open question 2) |
| A selection is put forward that the team did not reach by consensus (one member's choice, a screening result or a vote) | `mgmt.declined.selection-not-by-consensus` | Nothing stands as the team's selection (guarantees 2 and 3) | Take the candidates to the team's consensus decision |
| A member has a personal stake in a candidate | `mgmt.undecided.personal-stake-in-decision` | The member stands aside and the other members select by consensus; if too few remain to reach consensus, the selection goes the route of a selection the team cannot reach by consensus | Declare the stake and stand aside (Team Management 10) |

A hire declined at intake on a published condition, or a selected person's withdrawal, comes back to Hiring within corporate procedures (common), not here. Whether the team then selects again from the same candidates is Open.

## Rules enforced

- `mgmt:catalog/policy/hiring-within-corporate-procedures`: guarantee 1 and precondition 1. For a Product Team also `pt:catalog/policy/team-selects-its-own-members`.
- `pt:catalog/invariant/consensus-not-voting` (as far as the sources extend it to every team): guarantees 1 and 3, and the third and fourth error rows.
- `bss:catalog/policy/screening-is-advisory`: precondition 3 and guarantee 2.
- `mgmt:catalog/policy/hire-approval-on-published-conditions`: guarantee 4 (the approval and the offer are the Management Team's).

## Related capabilities

Edges to capabilities of `mgmt:journey/common-member-hiring` only, and only where a filler's contract shows them.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| Member selection (common) | requires | Consensus decision-making (common) (`mgmt:capability/common-consensus-decision-making`) | Guarantee 1: the selection is that capability's stage 6 decision (both fillers' contracts) |
| Member selection (common) | requires | Vacancy definition (common) (`mgmt:capability/common-vacancy-definition`) | Precondition 1: the vacancy the candidates are for (`bss:catalog/contract/member-selection`). Every team now fills that slot (decision of 5 December 2026); the other three fillers have no contract of their own |
| Member selection (common) | requires | Hiring procedures (`mgmt:capability/hiring-procedures`) | Precondition 1: the vacancy is opened within the procedures kept there (both fillers' contracts) |
| Preliminary candidate screening (`bss:capability/preliminary-candidate-screening`) | precedes | Member selection (common) | Stage 5 before stage 6; not required (precondition 3; both fillers' contracts) |
| Hiring and interviewing training (`bss:capability/hiring-and-interviewing-training`) | precedes | Member selection (common) | Offered when the team is about to interview; not a condition (`pt:catalog/contract/member-selection-and-hiring`). Business Support's contract says `parallel_with`; the Product Team's edge is kept (entry, difference 8) |
| Hiring within corporate procedures (common) (`mgmt:capability/common-hiring-within-corporate-procedures`) | requires | Member selection (common) | The hand-over carries the team's selection and none exists without it (Business Support and Technical Team contracts) |

## Links

- Capability entry: [`../capabilities/common-member-selection.md`](../capabilities/common-member-selection.md)
- Specification: [`../specifications/common-member-selection.feature`](../specifications/common-member-selection.feature)
- Rules: [`hiring-within-corporate-procedures`](../policies/hiring-within-corporate-procedures.md), [`hire-approval-on-published-conditions`](../policies/hire-approval-on-published-conditions.md), [`consensus-not-voting`](../../../product-team/knowledge-catalog/invariants/consensus-not-voting.md), [`team-selects-its-own-members`](../../../product-team/knowledge-catalog/policies/team-selects-its-own-members.md), [`screening-is-advisory`](../../../business-support/knowledge-catalog/policies/screening-is-advisory.md)
- Decisions: Management domain map, Decisions from review: "Who makes the offer to the person a team has selected: the team or the Management Team?" (4 December 2026); abstract and concrete journeys (4 and 5 December 2026); "When a team other than a Product Team cannot reach consensus on a hiring decision ..., where does it go?" (5 December 2026); "When a hiring decision has gone through consensus facilitation and escalation, does the outcome count as the team's own decision?" (5 December 2026); "How are the Management Team's own deadlocks resolved?".
- Fillers' contracts: [Product Team](../../../product-team/knowledge-catalog/contracts/member-selection-and-hiring.md), [Business Support Team](../../../business-support/knowledge-catalog/contracts/member-selection.md). The Technical and Management Teams' fillers have none yet.
- Cross-domain contracts it relies on: for a Product Team, the Business Support contracts for screened candidates and training. None exists for the other teams' own hiring.

## Open questions

1. Who interviews, what record of interviews and of the selection the team keeps, and for how long.
2. Settled; no longer open: where a failed consensus on a candidate goes. Business Support's consensus facilitation first, then escalation to the Management Team, for a Product Team, the Technical Team and the Business Support Team; for the Management Team's own hires, coaching by Business Support and then the CEO or the CTO, whose decision is direction returned to the team (question 9) (decision of 5 December 2026, Management domain map, Decisions from review; Consensus decision-making (common) contract, guarantee 8). The number is kept so that references to the questions still hold. Still open here: whether the team may keep looking or give up the vacancy instead, and whether it selects again after a decline or a withdrawal.
3. Which selection criteria are lawful and what AI may do: no rule is in a catalog (US federal first, then the states involved, not listed; Canada differs by province).
4. *Settled (Team Management 10; Management other 18; Team Management 7):* a member with a personal stake in a candidate declares it and stands aside; if too few remain, the failed-hiring route applies.
5. Who tells the candidates not selected.
6. Whether the team may delegate the selection to one member under agreed delegated authority.
7. No context-map row carries candidates, screened candidates or training into the non-Product teams' own Membership & hiring.
8. Parked, not decided (decision of 5 December 2026): for the Business Support Team's own hires the decided route has Business Support facilitating its own disagreement on a candidate.
9. Settled; no longer open: the outcome of an escalation to the Management Team, or what the CEO or the CTO decides on a Management Team deadlock, does not stand as the team's selection. It only returns the matter to the team, as direction; the team must then reach consensus on a candidate itself, and nobody is handed over for employment on the outcome of an escalation alone (guarantee 3; decision of 5 December 2026, Management domain map, Decisions from review, "When a hiring decision has gone through consensus facilitation and escalation, does the outcome count as the team's own decision?"; Consensus decision-making (common) contract, guarantee 8 and open question 11). The number is kept so that references to the questions still hold.
10. *Settled (K-04; mgmt5-021 for the Management Team):* nobody is selected or handed over until the team agrees, and the team may withdraw the need.
