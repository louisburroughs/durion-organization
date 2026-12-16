---
id: mgmt:catalog/contract/common-hiring-within-corporate-procedures
status: accepted
steward: mgmt:role/management-membership-steward
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: mgmt:capability/common-hiring-within-corporate-procedures
graph_nodes: [mgmt:capability/common-hiring-within-corporate-procedures]
sources:
  - mgmt:catalog/capability/common-hiring-within-corporate-procedures
  - mgmt:catalog/specification/common-hiring-within-corporate-procedures
  - pt:catalog/contract/member-selection-and-hiring
  - bss:catalog/contract/hiring-under-corporate-procedures
  - tech:catalog/contract/hiring-within-corporate-procedures
  - mgmt:catalog/contract/team-hiring-within-procedures
  - mgmt:catalog/contract/new-hire-intake
  - mgmt:catalog/policy/hiring-within-corporate-procedures
  - mgmt:catalog/policy/hire-approval-on-published-conditions
  - mgmt:catalog/policy/published-roles-and-base-pay
  - mgmt:catalog/invariant/only-management-ends-employment
  - pt:catalog/invariant/consensus-not-voting
  - ontologies/management/domain-models/domain-map.md
  - ontologies/management/domain-models/journey-map.md
---

# Hiring within corporate procedures (common): capability contract

Promises the team that the person it selected, and nobody else, is handed over for employment within corporate hiring procedures; and promises the Management Team that a hire reaches intake only on the team's selection by consensus, for a published role. A slot's contract: written once for "the team"; each team's filler binds its own subdomain and roles and records its differences. Used at stage 7 of `mgmt:journey/common-member-hiring`. The grouping of inputs and outputs is *Proposed*.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The team's selection | The selected person's identity, as the team's consensus decision | The team's Membership & hiring subdomain (Member selection (common)); held there, the team's own records | yes | always |
| The vacancy and its published role | A vacancy opened within corporate hiring procedures, for a published role | The team's Membership & hiring subdomain; the role is published in Talent acquisition, Management Team | no | always |
| The hiring procedures | The corporate procedures a team hires within; *Proposed:* content Open | Talent acquisition, Management Team | no | always; *Proposed:* Open while none is published |
| The hire approval, or the decline with the condition it rests on | Hire approval (Management glossary); never the findings of a check | Talent acquisition, Management Team (New-hire intake) | yes; held in Talent acquisition | after the hand-over |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The selected hire, handed over for employment | The selected person's identity and the published role the person was selected for. What else is handed over is Open | Talent acquisition, Management Team (New-hire intake); held in Membership & hiring until hand-over, then in Human Resources | yes |
| The hire ended without a new member | That the hire was declined on a published condition, *Proposed:* or that the person withdrew | The team | yes; held in Membership & hiring |

## Preconditions

1. The team has selected the candidate by consensus (specification, "The team's selected hire is handed over for employment"; made true by the team's fillers of `mgmt:capability/common-member-selection` and `mgmt:capability/common-consensus-decision-making`).
2. The person was selected for a vacancy opened within corporate hiring procedures, for a published role (specification, Background; made true by `mgmt:capability/hiring-procedures` and `mgmt:capability/role-and-pay-frameworks`).

There is no budget condition on the hand-over: the budget check is the team's own check at stage 2, and nobody confirms or approves the budget for a hire (decision of 5 December 2026, Management domain map, Decisions from review; entry, difference 2).

## Guarantees

1. The person the team selected by consensus is handed over to the Management Team for employment, with the published role, and the choice of person remains the team's ("The team's selected hire is handed over for employment").
2. Without the team's selection by consensus, nobody is handed over ("Nobody is handed over without the team's selection"). The outcome of consensus facilitation and escalation is not the team's selection, so nobody is handed over on it alone ("Nobody is handed over on the outcome of an escalation alone"; decision of 5 December 2026, Management domain map, Decisions from review).
3. The hand-over never offers and never employs: the offer and the hire approval sit in Talent acquisition *Proposed:* and the employment agreement in the Management Team; the person is a member of the team once employed by Durion ("The hand-over does not offer or employ").
4. A person whose hire is declined on a published condition of employment does not become a member of the team; this capability takes the decline as given and tests nothing itself ("A hire is declined only on a published condition").
5. After hand-over, the Management Team approves the hire against specific published conditions of employment only and does not otherwise substitute its judgment for the team's (`mgmt:catalog/policy/hire-approval-on-published-conditions`). This is promised to the team by New-hire intake, not by this capability.

## Error behaviour

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| A hand-over is asked for and the team has not selected a candidate by consensus | `mgmt.not-ready.member-not-selected` | Nobody is handed over | Take the selection to the team's consensus decision. Where a selection the team cannot reach by consensus then goes is in the Consensus decision-making (common) contract, guarantee 8 (decision of 5 December 2026: Business Support's consensus facilitation first, then escalation to the Management Team; for the Management Team's own hires, coaching by Business Support and then the CEO or the CTO). Settled; no longer open: an outcome reached that way cannot be handed over as the team's selection. It only returns the matter to the team, as direction, and nobody is handed over for employment on the outcome of an escalation alone: the team must first reach consensus on a candidate itself (guarantee 2; decision of 5 December 2026, Management domain map, Decisions from review; that contract, guarantee 8 and open question 11). If the team still cannot reach consensus, nobody is handed over until the team agrees, and the team may withdraw the need (K-04; mgmt5-021) |
| No vacancy has been opened within corporate hiring procedures | `mgmt.not-ready.vacancy-not-opened` | Nobody is handed over | Have the vacancy agreed, defined and opened (stage 3 of the shape) |
| The role is not in the published role and pay frameworks | `mgmt.not-found.role-not-published` | Nobody is handed over | See the role and pay frameworks contract |
| *Proposed.* The hire does not fit the hiring procedures or a published role and rate | `mgmt.undecided.hire-outside-procedures-budget-or-rate` | Open: the procedures are not defined | Stop and raise the open question |
| *Proposed.* No hiring procedures are published yet | `mgmt.undecided.hiring-procedures-not-defined` | Open | Stop and raise the open question |
| After the hand-over, a published condition of employment is not met | `mgmt.declined.published-condition-not-met`, passed on from intake | The person does not become a member of the team (guarantee 4) | *Proposed:* The team decides what to do with its vacancy; Open |
| *Proposed.* After the hand-over, the selected person withdraws or declines the offer | `mgmt.withdrawn.selected-person-withdrew`, passed on from intake | Open | Open (entry, open question 4) |
| *Proposed.* The hand-over has no agreed message to travel by | `mgmt.undecided.hire-handover-message-not-agreed` | Open: a context-map row and a cross-domain contract carry the hand-over for Product Teams only | Stop and raise the open question (entry, difference 8) |

## Rules enforced

- `mgmt:catalog/policy/hiring-within-corporate-procedures`: precondition 2, guarantee 1 and the procedure errors.
- `mgmt:catalog/policy/hire-approval-on-published-conditions`: guarantees 3, 4 and 5.
- `mgmt:catalog/policy/published-roles-and-base-pay`: precondition 2.
- `pt:catalog/invariant/consensus-not-voting` (as far as the sources extend it to every team): precondition 1 and guarantee 2.
- `mgmt:catalog/invariant/only-management-ends-employment`: the limit of the team's side; guarantee 3.

## Related capabilities

Edges to capabilities of `mgmt:journey/common-member-hiring` only, and only where a filler's contract shows them.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| Hiring within corporate procedures (common) | requires | Member selection (common) (`mgmt:capability/common-member-selection`) | Precondition 1: the hand-over carries the team's selection (Business Support and Technical Team contracts) |
| Hiring within corporate procedures (common) | requires | Hiring procedures (`mgmt:capability/hiring-procedures`) | Precondition 2: the procedures hired within are kept there (Product Team and Technical Team contracts) |
| Hiring within corporate procedures (common) | requires | Role and pay frameworks (`mgmt:capability/role-and-pay-frameworks`) | Precondition 2: the hand-over names a published role (Management Team contract) |
| New-hire intake (`mgmt:capability/new-hire-intake`) | requires | Hiring within corporate procedures (common) | Intake starts only when a team passes on the person it has selected (all four fillers' contracts) |
| Hiring within corporate procedures (common) | precedes | Non-hire record disposal (`bss:capability/non-hire-record-disposal`) | Stage 8 follows; disposal starts when the team's hiring has ended (Product Team contract) |

## Links

- Capability entry: [`../capabilities/common-hiring-within-corporate-procedures.md`](../capabilities/common-hiring-within-corporate-procedures.md)
- Specification: [`../specifications/common-hiring-within-corporate-procedures.feature`](../specifications/common-hiring-within-corporate-procedures.feature)
- Rules: [`hiring-within-corporate-procedures`](../policies/hiring-within-corporate-procedures.md), [`hire-approval-on-published-conditions`](../policies/hire-approval-on-published-conditions.md), [`published-roles-and-base-pay`](../policies/published-roles-and-base-pay.md), [`only-management-ends-employment`](../invariants/only-management-ends-employment.md), [`consensus-not-voting`](../../../product-team/knowledge-catalog/invariants/consensus-not-voting.md)
- Decisions: Management domain map, Decisions from review: "Does new-hire intake approve the hire a team has selected?"; "Who makes the offer to the person a team has selected: the team or the Management Team?" (4 December 2026); abstract and concrete journeys (4 and 5 December 2026); "When a hiring decision has gone through consensus facilitation and escalation, does the outcome count as the team's own decision?" (5 December 2026).
- Fillers' contracts: [Product Team](../../../product-team/knowledge-catalog/contracts/member-selection-and-hiring.md), [Business Support Team](../../../business-support/knowledge-catalog/contracts/hiring-under-corporate-procedures.md), [Technical Team](../../../technical/knowledge-catalog/contracts/hiring-within-corporate-procedures.md), [Management Team](team-hiring-within-procedures.md).
- Cross-domain contracts it relies on: [`talent-acquisition-to-membership-hiring-procedures-and-hires`](talent-acquisition-to-membership-hiring-procedures-and-hires.md), which covers Product Teams only. The other side's capability contract is [`new-hire-intake`](new-hire-intake.md).

## Open questions

1. Settled; no longer open: no budget confirmation is a condition of the hand-over (decision of 5 December 2026, Management domain map; entry, difference 2). The number is kept so that references to the questions below still hold.
2. What the team hands over beyond the selected person's identity and the published role.
3. Corporate personnel and budget procedures are not defined, so a hire that does not fit them has no outcome.
4. What the team does when a hire is declined at intake, the person withdraws, or the team changes its selection after the hand-over.
5. No context-map row carries the hand-over for the Business Support, Technical and Management Teams' own hires.
6. When a person counts as a member of the team (hand-back, start date, first day).
7. Whether the published conditions and the checks apply to the non-Product teams' own hires as to a Product Team's (Management domain map, open question 8).
