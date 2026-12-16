---
id: mgmt:catalog/capability/common-member-selection
status: accepted
steward: mgmt:role/management-membership-steward
version: 1.0.1
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries); corrected in approval round 5c (B3)"
graph_nodes: [mgmt:capability/common-member-selection]
sources:
  - ontologies/management/domain-models/domain-map.md
  - ontologies/management/domain-models/journey-map.md
  - ontologies/_schemas/README.md
  - pt:catalog/capability/member-selection-and-hiring
  - pt:catalog/specification/member-selection-and-hiring
  - pt:catalog/contract/member-selection-and-hiring
  - bss:catalog/capability/member-selection
  - bss:catalog/specification/member-selection
  - bss:catalog/contract/member-selection
  - bss:rag/research-note-selection-and-applicant-records
  - mgmt:rag/organizational-operating-model
  - ontologies/management/domain-models/decisions-steward-survey.md (Team Management 10)
---

# Member selection (common)

The team interviews and selects its new member itself. The team chooses who joins it; the selected person is then employed by Durion through the Management Team.

This is a **slot**: an abstract capability of the common shape *Hiring a team member* (`mgmt:journey/common-member-hiring`). It is written once, for "the team" (any of the four teams). Each team fills it with its own capability (`is_a`) and adds only its bindings and recorded differences (Management domain map, Decisions from review, 4 and 5 December 2026).

## Where it sits

In each team's **Team Management** domain (in the Product Team, the **Management** domain), in the subdomain its filler is `part_of`. A subdomain says where the responsibility sits; it does not act.

## Filled by

| Team | Filler |
| --- | --- |
| Product Team | Member selection and hiring (`pt:capability/member-selection-and-hiring`), which also fills Hiring within corporate procedures (common) |
| Business Support Team | Member selection (`bss:capability/member-selection`) |
| Technical Team | Member selection (`tech:capability/member-selection`); binding entry |
| Management Team | Member selection (`mgmt:capability/member-selection`); binding entry |

## Roles

No role id is used here; roles are bound per team.

- **Accountable:** the team's membership role (the role each filler is `owned_by`).
- **Contributing:** the team's consensus role (the team's selection decision).
- **Deciding:** the team's members.
- **From the Business Support Team, on request:** the roles behind preliminary screening and hiring and interviewing training (shared capabilities of the shape).

The accountable role is accountable for the selection being carried through; the choice is the team's.

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

A slot has no mode and no provider. Each filler carries its own candidate mode in its team's graph (the two fillers with an entry differ: see Differences).

## Starts when

At stage 6 of the shape: a vacancy has been opened within corporate hiring procedures (stage 3) and candidates are available to the team (stage 4), with or without Business Support's preliminary screening (stage 5).

## Ends when

The team has selected a candidate by consensus and the selection passes to [Hiring within corporate procedures (common)](common-hiring-within-corporate-procedures.md) (stage 7), or the team has selected nobody.

## Exceptions

- **No consensus on a candidate.** Nobody is selected ([consensus, never voting](../../../product-team/knowledge-catalog/invariants/consensus-not-voting.md)). The matter then goes the same route for a Product Team, the Technical Team and the Business Support Team: Business Support's consensus facilitation first, then escalation to the Management Team (Governance). For the Management Team's own hires, Business Support coaches the team through it and, if that does not resolve it, the matter goes to the CEO or the CTO. The outcome is not the team's selection: it only returns the matter to the team, as direction (for the Management Team's own hires, what the CEO or the CTO decides is direction to the team), and the team must then reach consensus on a candidate itself before anything passes to the hand-over (decisions of 5 December 2026, Management domain map, Decisions from review; [Consensus decision-making (common)](common-consensus-decision-making.md), Exceptions). How facilitation and escalation work, what happens if the team still cannot reach consensus, and whether the team may keep looking instead, are not recorded.
- **Business Support's screening and the team's view differ.** Screening is preliminary and at the team's request; the team makes the hiring decision.
- **The offer.** The Management Team makes it, in Talent acquisition, on the team's selection; this capability never makes an offer (Management domain map, Decisions from review, 4 December 2026).
- **The member comes by transfer or exchange, or a team's membership is formed or rebuilt.** Not this capability; each team's own capabilities and Product portfolio management cover those.

## Rules it depends on

- [Hiring within corporate procedures](../policies/hiring-within-corporate-procedures.md): every team selects and hires its own members within corporate personnel and budget procedures.
- [Consensus, never voting](../../../product-team/knowledge-catalog/invariants/consensus-not-voting.md) (worded for a Product Team; extended to the other teams by their domain maps and the operating model).
- [Screening is advisory](../../../business-support/knowledge-catalog/policies/screening-is-advisory.md) (Business Support Team).
- [Hire approval on published conditions only](../policies/hire-approval-on-published-conditions.md) and [Published roles and base pay](../policies/published-roles-and-base-pay.md).
- For a Product Team: [The team selects its own members](../../../product-team/knowledge-catalog/policies/team-selects-its-own-members.md).

## Used by

- `mgmt:journey/common-member-hiring`, "Hiring a team member (common shape)", stage 6 (`selection`), Interviewing and selection of the candidate by the team.
- Through its fillers: each team's own hiring journey.

## Specification

[`../specifications/common-member-selection.feature`](../specifications/common-member-selection.feature)

## Contract

[`../contracts/common-member-selection.md`](../contracts/common-member-selection.md) (draft)

## Personal data

Who the candidates are, what the team learned of them and who was selected are personal data, held in the team's own records in its Membership & hiring subdomain. Nothing about a person is stored in this repository.

## Evidence

[`bss:rag/research-note-selection-and-applicant-records`](../../../business-support/rag/sources/research-notes/selection-and-applicant-records.md): research note on selection of candidates and applicant records (US federal and Canadian federal level only). Evidence is not policy. No state, provincial or local rule is covered: the US states and Canadian provinces involved are not listed.

## Differences between the teams' versions

Where the versions differ the Product Team's wording is kept. Nothing here is decided, except item 9.

1. **One capability or two.** In the Product Team, Member selection and hiring covers both the selection and the hand-over for employment, and fills two slots. The other three teams have Member selection and a separate hiring capability. The shape has two slots (stages 6 and 7), so the common text stops at the selection; the hand-over is in the next slot.
2. **"Interviewed" or "considered".** Product Team: the team has interviewed the candidates. Business Support: the team has considered them (whether it interviews is open there). The Product Team's wording is kept; it is also the shape's stage name.
3. **What precedes the selection.** Product Team, as first written: the team has agreed by consensus that it needs a new member. Business Support: a vacancy of the team has been opened (the consensus was on opening it). The common text follows the shape: a vacancy the team agreed by consensus to open. That consensus is the only one before the selection; the need is not agreed by a consensus decision of its own (decision of 5 December 2026, Management domain map, Decisions from review). The Product Team's version was brought into line on 5 December 2026 (its precondition on an agreed need is removed).
4. **Recording the selection.** Business Support's specification has its membership role record the selection; the Product Team's hands the selected hire over directly.
5. **Mode.** Product Team: AI-assisted. Business Support: human-only, with a guarantee that no AI agent selects, ranks or rejects a candidate. The slot has no mode and the common contract carries no such guarantee.
6. **Selection not by consensus, and screening by a member of the team itself.** Business Support has error rows for both; the Product Team has neither. The first is kept (it follows from the invariant); the second is specific to Business Support.
7. **How candidates reach the team.** Product Team: through a context-map row (Candidates, external party, anti-corruption layer). The other teams have no context-map row for their own hiring.
8. **Training edge.** Product Team: Hiring and interviewing training `precedes` selection. Business Support: `parallel_with`. Reported as a conflict.
9. **Where a failed consensus on a candidate goes.** Settled by the decision of 5 December 2026 (Management domain map, Decisions from review): a team other than a Product Team takes the same route as a Product Team, Business Support's consensus facilitation first and then escalation to the Management Team (Governance). It holds for the Technical Team and for Business Support's own hires; for the Management Team's own hires the earlier decision on its own deadlocks stands. By a further decision of the same day the outcome of that route is not the team's selection: it only returns the matter to the team, as direction, and the team must then reach consensus itself. Both fillers' versions, written earlier, left the next step open (Product Team: Member selection and hiring; Business Support: Member selection, and its Hiring under corporate procedures contract), as did the Management Team's own hand-over version (`team-hiring-within-procedures`); all were brought into line on 5 December 2026. Parked, not decided: that Business Support would be facilitating its own disagreement (open question 9).

## Open questions

1. Who interviews, what record of interviews the team keeps and for how long.
2. Settled; no longer open: where a failed consensus on a candidate goes (Exceptions; Differences, 9; decision of 5 December 2026). The number is kept so that references to the questions still hold. Still open: whether the team may keep looking, and whether it selects again after a decline or a withdrawal. Withdrawing the need is allowed (K-04).
3. What AI may do in comparing candidates, and which selection criteria are lawful: no rule is in a catalog. US federal law first, then the states involved, which are not listed; Canada differs by province.
4. *Settled (steward survey, 7 December 2026: Team Management 10, one shape for every team (Board answer 9, tech2-012); Management other 18 for the Product Team; Team Management 7 for the Technical Team; corrected in approval round 5c, B3, The Board, 15 December 2026):* a member with a personal stake in a candidate declares it and stands aside; if too few remain to reach consensus, the failed-hiring route applies. What Governance's conflict-of-interest rule adds is not in a catalog.
5. Who tells the candidates not selected.
6. Whether the team may delegate the selection to one member under agreed delegated authority.
7. Whether the team has any say in a new member's pay beyond the published role and base pay is not recorded.
8. **Role question, parked:** who holds each team's membership role is a role question for the Management domain map's open questions.
9. **Parked, not decided (decision of 5 December 2026):** for the Business Support Team's own hires the decided route has Business Support facilitating its own disagreement on a candidate.
10. Settled; no longer open: the outcome of an escalation to the Management Team, or what the CEO or the CTO decides on a Management Team deadlock, does not stand as the team's selection. It only returns the matter to the team, as direction; the team must then reach consensus on a candidate itself, and nobody is handed over for employment on the outcome of an escalation alone (decision of 5 December 2026, Management domain map, Decisions from review, "When a hiring decision has gone through consensus facilitation and escalation, does the outcome count as the team's own decision?"; Exceptions; [Consensus decision-making (common)](common-consensus-decision-making.md), open question 12). The number is kept so that references to the questions still hold.
11. Settled (K-04; mgmt5-021 for the Management Team): nobody is selected or handed over until the team agrees, and the team may withdraw the need ([Consensus decision-making (common)](common-consensus-decision-making.md), open question 13).
