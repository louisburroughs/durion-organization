---
id: mgmt:catalog/contract/common-vacancy-definition
status: draft
steward: TBD
version: 0.1.0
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

Promises the team (any of the four) that a vacancy is opened for it only on its own consensus decision and an approved role description, and promises the Management Team that a team's vacancy is for a published role, at the published base pay, within the corporate hiring procedures. It is the contract of a **slot**: written once, generalized from the one filler's contract (Business Support Team); each team adds only its bindings (its filler, its subdomain, its roles) and its recorded differences. Roles are named generically and are bound per team. It sits in each team's Team Management domain (in the Product Team, Management), in the subdomain the filler is `part_of`. Three teams have no filler yet.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The team's decision to open a vacancy | A decision of the team, by consensus | The team's Consensus decisions & escalation subdomain | no | always |
| The need for a new member | Which skills and role the team lacks | The team's Membership & hiring subdomain (the filler of `mgmt:capability/common-need-identification`) | no | always |
| The published role and its base pay | A role in the published role and pay frameworks | Talent acquisition, Management Team (Role and pay frameworks) | no | always |
| The hiring procedures | The corporate procedures a team hires within; content Open | Talent acquisition, Management Team (Hiring procedures) | no | always; Open while none is published |
| The budget confirmation | That the budget for the vacancy is confirmed. Open: what "confirmed" means, and whether the check at stage 2 gives one | The team's budget subdomain; the team's budget role (bound per team) | no | before the vacancy is asked to be opened (Open: entry, Differences, 2) |
| The approval of the role description | That the drafted role description is approved. Open: whether one role's or the team's | Bound per team | no | always, before the vacancy is asked to be opened (rests on the one filler; entry, Differences, 3) |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The approved role description | The role the team needs to fill, described for a published role. Open: what it holds beyond the published role | The team's Membership & hiring subdomain | no |
| The vacancy | A vacancy opened within corporate hiring procedures, for a published role | The team's Membership & hiring subdomain (member selection; the hand-over for employment). Open: whether and how Talent acquisition is asked or told | no |
| The role's requirements, for screening | What candidates for the role are filtered against | Candidate screening support, People Enablement (Business Support Team), when the team asks for screening | no |

## Preconditions

1. The team has agreed by consensus to open a vacancy ("The team's vacancy is opened for a published role within the hiring procedures"; made true by `mgmt:capability/common-consensus-decision-making`).
2. The team has identified a need for a new member (specification, Background; made true by `mgmt:capability/common-need-identification`).
3. The hiring procedures are published (specification, Background; made true by `mgmt:capability/hiring-procedures`).
4. The role the team needs to fill is in the published role and pay frameworks (first scenario; made true by `mgmt:capability/role-and-pay-frameworks`).
5. The team's budget role has confirmed the budget for the vacancy (first scenario; made true by `mgmt:capability/common-operating-budget-planning`). Needed for asking for the vacancy to be opened only. It rests on the one filler's candidates; that slot's contract states a result, not a confirmation (Open questions, 2).

## Guarantees

1. With the team's consensus, an approved role description and a published role, the vacancy is opened within corporate hiring procedures for that published role and carries its published base pay ("The team's vacancy is opened for a published role within the hiring procedures").
2. Without the team's consensus to open a vacancy, no role description is put forward and no vacancy is opened ("No vacancy is defined without the team's consensus").
3. A drafted role description that is not approved is never the basis on which a vacancy is asked to be opened ("A role description is not put forward until it is approved").
4. No vacancy is opened for a role that is not in the published role and pay frameworks, and this capability sets no role and no base pay of its own ("No vacancy is opened for a role that is not published").

## Error behaviour

New codes are proposed in the run's notes for `contracts/errors.md`. The Business Support Team's equivalent codes are named there.

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| The team has not agreed by consensus to open a vacancy | `mgmt.not-ready.vacancy-opening-not-agreed` | No role description is put forward; no vacancy is opened (guarantee 2) | Take the matter to the team's consensus decision |
| No need has been identified to describe the role from | `mgmt.not-ready.membership-need-not-identified` | No role description is drafted | Identify the need, then ask again |
| The role is not in the published role and pay frameworks | `mgmt.not-found.role-not-published` | No vacancy is opened for that role (guarantee 4) | See the role and pay frameworks contract. Open: whether a team may request a new role |
| No hiring procedures are published yet | `mgmt.undecided.hiring-procedures-not-defined` | Open | Stop and raise the open question |
| The vacancy is asked to be opened and the role description is not approved | `mgmt.not-ready.role-description-not-approved` | The vacancy is not asked to be opened (guarantee 3) | Take the draft to approval |
| The role description is declined at approval | `mgmt.declined.role-description-not-accepted` | The draft does not stand | Change the draft and propose it again |
| The vacancy is asked to be opened and the budget for it is not confirmed | `mgmt.not-ready.vacancy-budget-not-confirmed` | The vacancy is not asked to be opened | Ask the team's budget role for the confirmation |
| The vacancy does not fit corporate personnel and budget procedures | `mgmt.undecided.vacancy-outside-corporate-procedures` | Open: the procedures are not defined | Stop and raise the open question |
| It is not decided whether opening the vacancy needs a Management Team step, or of whom the opening is asked | `mgmt.undecided.vacancy-opening-step` | Open | Stop and raise the open question (Open questions, 1) |
| A vacancy is looked for and none has been opened for the team | `mgmt.not-ready.vacancy-not-opened` | Nothing is returned as an opened vacancy | Define the vacancy and ask for it to be opened |
| The team withdraws or changes a vacancy, or a framework changes while it is open | `mgmt.undecided.vacancy-withdrawn-or-changed` | Open | Stop and raise the open question |

## Rules enforced

- `mgmt:catalog/policy/hiring-within-corporate-procedures`: precondition 3, guarantee 1 and the procedure errors.
- `mgmt:catalog/policy/published-roles-and-base-pay`: precondition 4 and guarantees 1 and 4.
- `pt:catalog/invariant/consensus-not-voting` (as each team's domain map and the operating model extend it to that team): precondition 1 and guarantee 2.
- `bss:catalog/policy/screening-is-advisory`: the role's requirements go to Candidate screening support only at the team's request; screening decides nothing.

No policy or invariant in a catalog states the approval (guarantee 3) or the budget confirmation (precondition 5); both rest on the one filler's graph candidates.

## Related capabilities

Only edges between capabilities of `mgmt:journey/common-member-hiring`, and only where the filler's contract shows them.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| `mgmt:capability/common-vacancy-definition` | requires | `mgmt:capability/common-consensus-decision-making` | Precondition 1: the decision to open a vacancy is the team's, by consensus (stage 3) |
| `mgmt:capability/common-vacancy-definition` | requires | `mgmt:capability/common-need-identification` | Precondition 2: the role description is drafted from the identified need (stage 1) |
| `mgmt:capability/common-vacancy-definition` | requires | `mgmt:capability/hiring-procedures` | Precondition 3: the vacancy is opened within the published procedures (stage 3) |
| `mgmt:capability/common-vacancy-definition` | requires | `mgmt:capability/role-and-pay-frameworks` | Precondition 4: the vacancy is for a published role (stage 3) |
| `mgmt:capability/common-vacancy-definition` | requires | `mgmt:capability/common-operating-budget-planning` | Precondition 5: the budget for the vacancy is confirmed there (stage 2 in the shape). Rests on candidates only; the Business Support budget contract reports the pair as `parallel_with` instead |
| `mgmt:capability/common-hiring-within-corporate-procedures` | requires | `mgmt:capability/common-vacancy-definition` | The hand-over's precondition that the person was selected for a vacancy opened within corporate hiring procedures (Business Support contracts) |
| `mgmt:capability/common-vacancy-definition` | precedes | `mgmt:capability/common-member-selection` | Stage 3 before stage 6; mere order |
| `mgmt:capability/common-vacancy-definition` | precedes | `bss:capability/screening-criteria-definition` | Destination of the role's requirements when screening is requested; on request, so not required (stage 5) |

## Links

- Capability entry: [`../capabilities/common-vacancy-definition.md`](../capabilities/common-vacancy-definition.md)
- Specification: [`../specifications/common-vacancy-definition.feature`](../specifications/common-vacancy-definition.feature)
- Rules: [`hiring-within-corporate-procedures`](../policies/hiring-within-corporate-procedures.md), [`published-roles-and-base-pay`](../policies/published-roles-and-base-pay.md), [`consensus-not-voting`](../../../product-team/knowledge-catalog/invariants/consensus-not-voting.md), [`screening-is-advisory`](../../../business-support/knowledge-catalog/policies/screening-is-advisory.md)
- Decisions: Management domain map, Decisions from review, 4 and 5 December 2026 (abstract and concrete journeys; a slot's entry, specification and contract are written once); "How are roles and base pay set?".
- Filler's contract: [Business Support Team](../../../business-support/knowledge-catalog/contracts/vacancy-definition.md). Product, Technical and Management Teams: none.
- Cross-domain contracts it relies on: for a Product Team, [`talent-acquisition-to-membership-hiring-procedures-and-hires`](talent-acquisition-to-membership-hiring-procedures-and-hires.md); for the other three teams none exists. The other side's capability contract is [`hiring-procedures`](hiring-procedures.md).

## Open questions

1. **Whether opening a vacancy needs any Management Team step** beyond following the corporate procedures, and of whom the opening is asked. Guarantee 1 says only that the vacancy is opened within the procedures. Would change stage 3 of the shape.
2. **Whether the budget confirmation is a condition of opening the vacancy** (precondition 5), what "confirmed" means, and whether it is the fact the hand-over at stage 7 needs. Would change the first scenario's outcome.
3. **Three teams have no filler.** Whether each gets one, and which role is accountable, is not decided.
4. Corporate personnel and budget procedures are not defined, so a vacancy that does not fit them has no outcome.
5. What a role description holds beyond the published role, and whether its approval is one role's or the team's by consensus.
6. No context-map row carries a vacancy, or the role's requirements for screening, for a non-Product team's own hire.
7. Withdrawing or changing a vacancy, and a framework that changes while a vacancy is open.
8. Where a vacancy is made known, and what a vacancy notice may lawfully say: no source is in the RAG (US federal law and the states involved, which are not listed; Canada by province).
