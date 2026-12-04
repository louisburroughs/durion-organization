---
id: bss:catalog/contract/vacancy-definition
status: draft
steward: TBD
version: 0.1.0
supersedes:
contract_kind: capability
capability: bss:capability/vacancy-definition
graph_nodes: [bss:capability/vacancy-definition]
sources:
  - bss:catalog/capability/vacancy-definition
  - bss:catalog/specification/vacancy-definition
  - mgmt:catalog/policy/hiring-within-corporate-procedures
  - mgmt:catalog/policy/published-roles-and-base-pay
  - pt:catalog/invariant/consensus-not-voting
  - bss:catalog/policy/screening-is-advisory
  - mgmt:catalog/contract/hiring-procedures
  - bss:catalog/contract/hiring-under-corporate-procedures
  - ontologies/business-support/domain-models/domain-map.md
  - ontologies/business-support/domain-models/context-map.md
  - ontologies/business-support/domain-models/journey-map.md
  - ontologies/business-support/knowledge-graph/graph.yaml
---

# Vacancy definition: capability contract

Promises the Business Support Team that a vacancy is opened for it only on its own consensus decision and an approved role description, and promises the Management Team that a Business Support vacancy is for a published role, at the published base pay, within the corporate hiring procedures. It sits in **Membership & hiring** (Business Support Team, Team Management). The grouping of inputs and outputs is *Proposed*.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The team's decision to open a vacancy | A decision of the team, by consensus | Consensus decisions & escalation (Consensus decision-making; recorded in the Team decision log) | no | always |
| The staffing need | Which skills and role the team lacks | Membership & hiring (Staffing needs identification) | no | always |
| The published role and its base pay | A role in the published role and pay frameworks | Talent acquisition, Management Team (Role and pay frameworks) | no | always |
| The hiring procedures | The corporate procedures a team hires within; content Open | Talent acquisition, Management Team (Hiring procedures) | no | always; Open while none is published |
| The budget confirmation | That the budget for the vacancy is confirmed. Open: what "confirmed" means | Team budget & profit-share allocation (Operating budget management); Business Support budget steward | no | before the vacancy is asked to be opened (Open: entry, open question 3) |
| The approval of the role description | That the drafted role description is approved. Open: whether one role's or the team's | Business Support membership coordinator (candidate) | no | always, before the vacancy is asked to be opened |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The approved role description | The role the team needs to fill, described for a published role. Open: what it holds beyond the published role | Membership & hiring | no |
| The vacancy | A vacancy opened within corporate hiring procedures, for a published role | Membership & hiring (Hiring under corporate procedures; Member selection). Open: whether and how Talent acquisition is asked or told (Open questions, 1) | no |
| The role's requirements, for screening | What candidates for the role are filtered against | Candidate screening support, People Enablement, when the team asks for screening. Open: no context-map row carries the Business Support Team's own request | no |

## Preconditions

1. The Business Support Team has agreed by consensus to open a vacancy (specification, "The team's vacancy is opened for a published role within the hiring procedures"; made true by `bss:capability/consensus-decision-making`).
2. The team has identified a staffing need (specification, Background; made true by `bss:capability/staffing-needs-identification`).
3. The hiring procedures are published (specification, Background; made true by `mgmt:capability/hiring-procedures`).
4. The role the team needs to fill is in the published role and pay frameworks (specification, first scenario; made true by `mgmt:capability/role-and-pay-frameworks`).
5. The Business Support budget steward has confirmed the budget for the vacancy (specification, first scenario; graph, the budget steward's contribution; made true by `bss:capability/operating-budget-management`). Needed for asking for the vacancy to be opened only. Whether it is a condition rests on candidates only (Open questions, 3).

## Guarantees

1. With the team's consensus, an approved role description and a published role, the vacancy is opened within corporate hiring procedures for that published role and carries its published base pay ("The team's vacancy is opened for a published role within the hiring procedures").
2. Without the team's consensus to open a vacancy, no role description is put forward and no vacancy is opened ("No vacancy is defined without the team's consensus").
3. A drafted role description that is not approved is never the basis on which a vacancy is asked to be opened ("A role description is not put forward until it is approved").
4. No vacancy is opened for a role that is not in the published role and pay frameworks, and this capability sets no role and no base pay of its own ("No vacancy is opened for a role that is not published").

## Error behaviour

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| The team has not agreed by consensus to open a vacancy | `bss.not-ready.vacancy-opening-not-agreed` | No role description is put forward; no vacancy is opened (guarantee 2) | Take the matter to the team's consensus decision |
| No staffing need has been identified to describe the role from | `bss.not-ready.staffing-need-not-identified` | No role description is drafted | Identify the need (Staffing needs identification), then ask again |
| The role is not in the published role and pay frameworks | `mgmt.not-found.role-not-published` | No vacancy is opened for that role (guarantee 4) | See the Management Team's role and pay frameworks contract. Open: whether a team may request a new role (`mgmt:journey/new-role-request`) |
| No hiring procedures are published yet | `mgmt.undecided.hiring-procedures-not-defined` | Open | Stops and raises the open question |
| The vacancy is asked to be opened and the role description is not approved | `bss.not-ready.role-description-not-approved` | The vacancy is not asked to be opened (guarantee 3) | Take the draft to approval |
| The role description is declined at approval | `bss.declined.role-description-not-accepted` | The draft does not stand | Change the draft and propose it again |
| The vacancy is asked to be opened and the budget for it is not confirmed | `bss.not-ready.vacancy-budget-not-confirmed` | The vacancy is not asked to be opened | Ask the Business Support budget steward for the confirmation |
| The vacancy does not fit corporate personnel and budget procedures | `bss.undecided.own-hire-outside-corporate-procedures` | Open: the procedures are not defined | Stops and raises the open question |
| It is not decided whether opening the vacancy needs a Management Team step, or of whom the opening is asked | `bss.undecided.own-vacancy-opening-step` | Open: no context-map row and no cross-domain contract carries a Business Support vacancy | Stops and raises the open question (Open questions, 1 and 2) |
| A vacancy is looked for and none has been opened for the team | `bss.not-ready.own-vacancy-not-opened` | Nothing is returned as an opened vacancy | Define the vacancy and ask for it to be opened |
| The team withdraws or changes a vacancy, or a framework changes while it is open | `bss.undecided.own-vacancy-withdrawn-or-changed` | Open | Stops and raises the open question (entry, open question 8) |

## Rules enforced

- `mgmt:catalog/policy/hiring-within-corporate-procedures`: precondition 3, guarantee 1 and the procedure errors.
- `mgmt:catalog/policy/published-roles-and-base-pay`: precondition 4 and guarantees 1 and 4.
- `pt:catalog/invariant/consensus-not-voting` (point 1, as far as the Business Support domain map and the operating model extend it to this team): precondition 1 and guarantee 2.
- `bss:catalog/policy/screening-is-advisory`: the role's requirements go to Candidate screening support only at the team's request; screening decides nothing.

No policy or invariant in a catalog states the approval (guarantee 3) or the budget confirmation (precondition 5); both rest on the graph's candidates.

## Related capabilities

Edges to capabilities of `bss:journey/member-hiring` only.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| Vacancy definition | requires | Consensus decision-making (`bss:capability/consensus-decision-making`) | Precondition 1: the decision to open a vacancy is the team's, by consensus (stage 2) |
| Vacancy definition | requires | Staffing needs identification (`bss:capability/staffing-needs-identification`) | Precondition 2: the role description is drafted "from the identified need" (graph, mode reason; stage 1) |
| Vacancy definition | requires | Hiring procedures (`mgmt:capability/hiring-procedures`) | Precondition 3: the vacancy is opened within the published procedures (stage 3) |
| Vacancy definition | requires | Role and pay frameworks (`mgmt:capability/role-and-pay-frameworks`) | Precondition 4: the vacancy is for a published role (stage 3) |
| Vacancy definition | requires | Operating budget management (`bss:capability/operating-budget-management`) | Precondition 5: the budget for the vacancy is confirmed there (stage 3; graph edge to Team budget & profit-share allocation). Rests on candidates only; if that capability needs the defined role first, the pair is `parallel_with` instead |
| Team decision log (`bss:capability/team-decision-log`) | precedes | Vacancy definition | Stage 2 before stage 3; mere order |
| Hiring under corporate procedures (`bss:capability/hiring-under-corporate-procedures`) | requires | Vacancy definition | That contract's precondition 2: the person was selected for a vacancy opened within corporate hiring procedures |
| Vacancy definition | precedes | Member selection (`bss:capability/member-selection`) | Stage 3 before stage 6. Mere order here: that contract is written by another run and says whether it requires the vacancy |
| Vacancy definition | precedes | Screening criteria definition (`bss:capability/screening-criteria-definition`) | Graph edge to Candidate screening support, "destination of the role's requirements when screening is requested"; on request, so not required (stage 5) |

## Links

- Capability entry: [`../capabilities/vacancy-definition.md`](../capabilities/vacancy-definition.md)
- Specification: [`../specifications/vacancy-definition.feature`](../specifications/vacancy-definition.feature)
- Rules: [`hiring-within-corporate-procedures`](../../../management/knowledge-catalog/policies/hiring-within-corporate-procedures.md), [`published-roles-and-base-pay`](../../../management/knowledge-catalog/policies/published-roles-and-base-pay.md), [`consensus-not-voting`](../../../product-team/knowledge-catalog/invariants/consensus-not-voting.md), [`screening-is-advisory`](../policies/screening-is-advisory.md)
- Decisions: Business Support domain map, Decisions from review, "How does Business Support run itself?"; Management domain map, Decisions from review, "How are roles and base pay set?".
- Cross-domain contracts it relies on: none exists. [`talent-acquisition-to-membership-hiring-procedures-and-hires`](../../../management/knowledge-catalog/contracts/talent-acquisition-to-membership-hiring-procedures-and-hires.md) covers Product Teams only; [`candidate-screening-support-to-membership-hiring-screened-candidates`](candidate-screening-support-to-membership-hiring-screened-candidates.md) is with a Product Team's Membership & hiring. The other side's capability contract is [`hiring-procedures`](../../../management/knowledge-catalog/contracts/hiring-procedures.md).

## Open questions

1. Whether opening a vacancy needs any Management Team step beyond following the corporate procedures, and of whom the opening is asked. Guarantee 1 says only that the vacancy is opened within the procedures.
2. No context-map row carries a Business Support vacancy to or from Talent acquisition, so no cross-domain contract was written and the tool design has no event.
3. Whether the budget confirmation is a condition of opening the vacancy (precondition 5), what "confirmed" means, and whether it is the same confirmation that Hiring under corporate procedures needs before the hand-over (that contract's precondition 3).
4. Corporate personnel and budget procedures are not defined, so a vacancy that does not fit them has no outcome.
5. What a role description holds beyond the published role, and whether its approval is the membership coordinator's or the team's by consensus. The tool design names the capability's candidate owner as approver.
6. No context-map row carries the role's requirements from the Business Support Team's own Membership & hiring to Candidate screening support.
7. Withdrawing or changing a vacancy, and a framework that changes while a vacancy is open.
8. Where a vacancy is made known, and what a vacancy notice may lawfully say: no source is in the RAG (US federal law and the states involved, which are not listed; Canada by province).
