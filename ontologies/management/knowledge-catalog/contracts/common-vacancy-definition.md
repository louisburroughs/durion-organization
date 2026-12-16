---
id: mgmt:catalog/contract/common-vacancy-definition
status: accepted
steward: mgmt:role/management-membership-steward
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: mgmt:capability/common-vacancy-definition
graph_nodes: [mgmt:capability/common-vacancy-definition]
sources:
  - mgmt:catalog/capability/common-vacancy-definition
  - mgmt:catalog/specification/common-vacancy-definition
  - bss:catalog/contract/vacancy-definition
  - mgmt:catalog/policy/hiring-within-corporate-procedures
  - mgmt:catalog/policy/published-roles-and-base-pay
  - pt:catalog/invariant/consensus-not-voting
  - bss:catalog/policy/screening-is-advisory
  - mgmt:catalog/contract/hiring-procedures
  - ontologies/management/domain-models/journey-map.md
  - ontologies/management/knowledge-graph/graph.yaml
---

# Vacancy definition (common): capability contract

Promises the team (any of the four) that a vacancy is opened for it only on its own consensus decision, a result of "fits" from its own budget check and an approved role description, and promises the Management Team that a team's vacancy is for a published role, at the published base pay, within the corporate hiring procedures. It is the contract of a **slot**: written once, generalized from the one filler's contract (Business Support Team); each team adds only its bindings (its filler, its subdomain, its roles) and its recorded differences. Roles are named generically and are bound per team. It sits in each team's Team Management domain (in the Product Team, Management), in the subdomain the filler is `part_of`. Every team fills the slot (decision of 5 December 2026); the Product, Technical and Management Teams' fillers have no catalog files of their own.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The team's decision to open a vacancy | A decision of the team, by consensus | The team's Consensus decisions & escalation subdomain | no | always |
| The need for a new member | Which skills and role the team lacks | The team's Membership & hiring subdomain (the filler of `mgmt:capability/common-need-identification`) | no | always |
| The result of the budget check | Whether the planned hire fits the team's existing operating budget (fits, or does not fit). The result of the team's own check; not an approval and not a budget confirmation | The team's budget subdomain (the filler of `mgmt:capability/common-operating-budget-planning`) | no | always (precondition 5) |
| The published role and its base pay | A role in the published role and pay frameworks | Talent acquisition, Management Team (Role and pay frameworks) | no | always |
| The hiring procedures | The corporate procedures a team hires within; *Proposed:* content Open | Talent acquisition, Management Team (Hiring procedures) | no | always; *Proposed:* Open while none is published |
| The approval of the role description | That the team has approved the drafted role description by consensus (B4, round 5c) | The team's Consensus decisions & escalation subdomain | no | always, before the vacancy is asked to be opened |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The approved role description | The role the team needs to fill, described for a published role. *Proposed:* Open: what it holds beyond the published role | The team's Membership & hiring subdomain | no |
| The vacancy | A vacancy opened within corporate hiring procedures, for a published role | The team's Membership & hiring subdomain (member selection; the hand-over for employment). *Proposed:* Open: whether and how Talent acquisition is asked or told | no |
| The role's requirements, for screening | What candidates for the role are filtered against | Candidate screening support, People Enablement (Business Support Team), when the team asks for screening | no |

## Preconditions

1. The team has agreed by consensus to open a vacancy ("The team's vacancy is opened for a published role within the hiring procedures"; made true by `mgmt:capability/common-consensus-decision-making`).
2. The team has identified a need for a new member (specification, Background; made true by `mgmt:capability/common-need-identification`).
3. The hiring procedures are published (specification, Background; made true by `mgmt:capability/hiring-procedures`).
4. The role the team needs to fill is in the published role and pay frameworks (first scenario; made true by `mgmt:capability/role-and-pay-frameworks`).
5. The result of the team's own check of the planned hire against its existing operating budget is "fits" ("The team's vacancy is opened for a published role within the hiring procedures"; "No vacancy is opened for a hire that does not fit the team's budget"; made true by `mgmt:capability/common-operating-budget-planning`). The vacancy cannot be opened until the hire fits the existing budget (decision of 5 December 2026, Management domain map, Decisions from review, "When a team's own check says a planned hire does not fit its operating budget, what can the team do?"). This number first held a budget confirmation, removed by the earlier decision of the same day; it is not restored: the condition is on the result of the team's own check, which no role, no other team and not the Management Team confirms or approves.

## Guarantees

1. With the team's consensus, a result of "fits" from its own budget check, an approved role description and a published role, the vacancy is opened within corporate hiring procedures for that published role and carries its published base pay ("The team's vacancy is opened for a published role within the hiring procedures").
2. Without the team's consensus to open a vacancy, no role description is put forward and no vacancy is opened ("No vacancy is defined without the team's consensus"). For a Product Team, the Technical Team or the Business Support Team, the outcome of consensus facilitation and escalation is not the team's consensus, so no vacancy is opened on it alone; for the Management Team's own vacancy, the answer of the CEO or the CTO, or of the board of directors, binds the team (The Board, L-29a) ("No vacancy is opened on the outcome of an escalation alone"; decision of 5 December 2026, Management domain map, Decisions from review).
3. A drafted role description that is not approved is never the basis on which a vacancy is asked to be opened ("A role description is not put forward until it is approved").
4. No vacancy is opened for a role that is not in the published role and pay frameworks, and this capability sets no role and no base pay of its own ("No vacancy is opened for a role that is not published").
5. No vacancy is opened while the result of the team's own budget check is "does not fit": the vacancy cannot be opened until the hire fits the existing budget ("No vacancy is opened for a hire that does not fit the team's budget"; decision of 5 December 2026). It promises nothing about what the team does next.
6. For a C-level successor, the role description and the stated need go to the board of directors with the team's proposal, and the team opens no vacancy on its own consensus (B4, round 5c; W-30).

## Error behaviour

New codes are proposed in the run's notes for `contracts/errors.md`. The Business Support Team's equivalent codes are named there.

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| The team has not agreed by consensus to open a vacancy | `mgmt.not-ready.vacancy-opening-not-agreed` | No role description is put forward; no vacancy is opened (guarantee 2) | Take the matter to the team's consensus decision. Where a consensus to open that the team cannot reach then goes is in the Consensus decision-making (common) contract, guarantee 8 (decision of 5 December 2026). For a Product Team, the Technical Team or the Business Support Team, the outcome of that route only returns the matter to the team, as direction: no vacancy is opened on the outcome of an escalation alone, only on the team's own consensus (same guarantee; decision of 5 December 2026); for the Management Team's own vacancy, the answer of the CEO or the CTO, or of the board of directors, binds the team (The Board, L-29a) |
| The vacancy is to be defined or opened and the result of the team's own budget check is "does not fit" | `mgmt.declined.hire-does-not-fit-budget` | No vacancy is opened (guarantee 5) | Do not open the vacancy. It can be opened only when the team's own check gives "fits" against the existing budget; what the team does to get there is not recorded (Operating budget planning (common), open questions 9 to 11) |
| The vacancy is to be opened and no result of the budget check is known | *Proposed:* Open: no code is defined (the same gap as in the Consensus decision-making (common) contract, open question 7) | No vacancy is opened (precondition 5) | Check the planned hire against the team budget (Operating budget planning (common)) |
| No need has been identified to describe the role from | `mgmt.not-ready.membership-need-not-identified` | No role description is drafted | Identify the need, then ask again |
| The role is not in the published role and pay frameworks | `mgmt.not-found.role-not-published` | No vacancy is opened for that role (guarantee 4) | See the role and pay frameworks contract. *Proposed:* Open: whether a team may request a new role |
| *Proposed.* No hiring procedures are published yet | `mgmt.undecided.hiring-procedures-not-defined` | Open | Stop and raise the open question |
| The vacancy is asked to be opened and the role description is not approved | `mgmt.not-ready.role-description-not-approved` | The vacancy is not asked to be opened (guarantee 3) | Take the draft to approval |
| *Proposed.* The role description is declined at approval | `mgmt.declined.role-description-not-accepted` | The draft does not stand | Change the draft and propose it again |
| *Proposed.* The vacancy does not fit corporate personnel and budget procedures | `mgmt.undecided.vacancy-outside-corporate-procedures` | Open: the procedures are not defined | Stop and raise the open question |
| *Proposed.* It is not decided whether opening the vacancy needs a Management Team step, or of whom the opening is asked | `mgmt.undecided.vacancy-opening-step` | Open | Stop and raise the open question (Open questions, 1) |
| *Proposed.* A vacancy is looked for and none has been opened for the team | `mgmt.not-ready.vacancy-not-opened` | Nothing is returned as an opened vacancy | Define the vacancy and ask for it to be opened |
| *Proposed.* The team withdraws or changes a vacancy, or a framework changes while it is open | `mgmt.undecided.vacancy-withdrawn-or-changed` | Open | Stop and raise the open question |

## Rules enforced

- `mgmt:catalog/policy/hiring-within-corporate-procedures`: precondition 3, guarantee 1 and the procedure errors.
- `mgmt:catalog/policy/published-roles-and-base-pay`: precondition 4 and guarantees 1 and 4.
- `pt:catalog/invariant/consensus-not-voting` (as each team's domain map and the operating model extend it to that team): precondition 1 and guarantee 2.
- `bss:catalog/policy/screening-is-advisory`: the role's requirements go to Candidate screening support only at the team's request; screening decides nothing.

No policy or invariant in a catalog states the approval (guarantee 3); it rests on The Board's decision B4 (round 5c, 15 December 2026): the team's consensus approves the role description. None states the budget condition either (precondition 5, guarantee 5); it rests on the decision of 5 December 2026 (Management domain map, Decisions from review).

## Related capabilities

Only edges between capabilities of `mgmt:journey/common-member-hiring`, and only where the filler's contract shows them; the edge to Operating budget planning (common) rests on the decision of 5 December 2026 instead.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| `mgmt:capability/common-vacancy-definition` | requires | `mgmt:capability/common-consensus-decision-making` | Precondition 1: the decision to open a vacancy is the team's, by consensus (stage 3) |
| `mgmt:capability/common-vacancy-definition` | requires | `mgmt:capability/common-need-identification` | Precondition 2: the role description is drafted from the identified need (stage 1) |
| `mgmt:capability/common-vacancy-definition` | requires | `mgmt:capability/common-operating-budget-planning` | Precondition 5: the vacancy cannot be opened until the team's own check gives "fits" against the existing budget (stage 2 before stage 3; decision of 5 December 2026). It depends on the result of the check, not on a confirmation |
| `mgmt:capability/common-vacancy-definition` | requires | `mgmt:capability/hiring-procedures` | Precondition 3: the vacancy is opened within the published procedures (stage 3) |
| `mgmt:capability/common-vacancy-definition` | requires | `mgmt:capability/role-and-pay-frameworks` | Precondition 4: the vacancy is for a published role (stage 3) |
| `mgmt:capability/common-hiring-within-corporate-procedures` | requires | `mgmt:capability/common-vacancy-definition` | The hand-over's precondition that the person was selected for a vacancy opened within corporate hiring procedures (Business Support contracts) |
| `mgmt:capability/common-member-selection` | requires | `mgmt:capability/common-vacancy-definition` | A person is selected only for an opened vacancy (stage 3 before stage 6; Business Support member selection contract, the only team with a filler for that slot when the graph edge was drawn). Replaces an earlier `precedes` row |
| `mgmt:capability/common-vacancy-definition` | precedes | `bss:capability/screening-criteria-definition` | Destination of the role's requirements when screening is requested; on request, so not required (stage 5) |

## Links

- Capability entry: [`../capabilities/common-vacancy-definition.md`](../capabilities/common-vacancy-definition.md)
- Specification: [`../specifications/common-vacancy-definition.feature`](../specifications/common-vacancy-definition.feature)
- Rules: [`hiring-within-corporate-procedures`](../policies/hiring-within-corporate-procedures.md), [`published-roles-and-base-pay`](../policies/published-roles-and-base-pay.md), [`consensus-not-voting`](../../../product-team/knowledge-catalog/invariants/consensus-not-voting.md), [`screening-is-advisory`](../../../business-support/knowledge-catalog/policies/screening-is-advisory.md)
- Decisions: Management domain map, Decisions from review, 4 and 5 December 2026 (abstract and concrete journeys; a slot's entry, specification and contract are written once; there is no budget confirmation; the vacancy cannot be opened until the hire fits the existing budget); "How are roles and base pay set?".
- Filler's contract: [Business Support Team](../../../business-support/knowledge-catalog/contracts/vacancy-definition.md). Product, Technical and Management Teams: none.
- Cross-domain contracts it relies on: for a Product Team, [`talent-acquisition-to-membership-hiring-procedures-and-hires`](talent-acquisition-to-membership-hiring-procedures-and-hires.md); for the other three teams none exists. The other side's capability contract is [`hiring-procedures`](hiring-procedures.md).

## Open questions

1. Settled for a Product Team (PT steward survey, Management 1 and 3): the role description is agreed inside the team's consensus to open the vacancy, and nothing crosses to Talent acquisition. Still open for the other teams: **whether opening a vacancy needs any Management Team step** beyond following the corporate procedures, and of whom the opening is asked. Guarantee 1 says only that the vacancy is opened within the procedures. Would change stage 3 of the shape.
2. Settled; no longer open: no budget confirmation is a condition of opening the vacancy (decision of 5 December 2026, Management domain map, Decisions from review; entry, Differences, 2). The row in which this capability `requires` `mgmt:capability/common-operating-budget-planning` and the error row for an unconfirmed budget were removed with the old precondition 5. By the later decision of the same day the `requires` row is back on another basis, the result of the team's own check (precondition 5 as it now reads, guarantee 5); the error row for an unconfirmed budget is not. The number is kept so that references to the questions below still hold.
3. Settled; no longer open: every team fills the slot (decision of 5 December 2026; entry, Differences, 1). The new fillers (`pt:capability/vacancy-definition`, `tech:capability/vacancy-definition`, `mgmt:capability/vacancy-definition`) have no catalog files of their own, and each is owned by its team's membership role as a candidate, until the team's domain agent reviews it. The number is kept so that references to the questions below still hold.
4. Corporate personnel and budget procedures are not defined, so a vacancy that does not fit them has no outcome.
5. What a role description holds beyond the published role. (Its approval is the team's, by consensus: B4, round 5c.)
6. No context-map row carries a vacancy, or the role's requirements for screening, for a non-Product team's own hire.
7. Withdrawing or changing a vacancy, and a framework that changes while a vacancy is open.
8. Where a vacancy is made known, and what a vacancy notice may lawfully say: no source is in the RAG (US federal law and the states involved, which are not listed; Canada by province).
9. How the result of the budget check reaches this capability: where it is held, whether a result of "fits" must still stand when the vacancy is opened, and no error code is defined for a vacancy asked to be opened with no result known. Whether precondition 5 also holds where the one filler is used outside the hiring journey was not examined (entry, open question 8).
