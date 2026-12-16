---
id: bss:catalog/contract/vacancy-definition
status: accepted
steward: bss:role/bss-membership-coordinator
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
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
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Team Management 4)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Management 2)
---

# Vacancy definition: capability contract

Promises the Business Support Team that a vacancy is opened for it only on its own consensus decision, a result of "fits" from its own budget check and a role description the team has agreed by consensus, and promises the Management Team that a Business Support vacancy is for a published role, at the published base pay, within the corporate hiring procedures. It sits in **Membership & hiring** (Business Support Team, Team Management). The grouping of inputs and outputs is *Proposed*.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The team's decision to open a vacancy | A decision of the team, by consensus | Consensus decisions & escalation (Consensus decision-making; recorded in the Team decision log) | no | always |
| The staffing need | Which skills and role the team lacks | Membership & hiring (Staffing needs identification) | no | always |
| The published role and its base pay | A role in the published role and pay frameworks | Talent acquisition, Management Team (Role and pay frameworks) | no | always |
| The hiring procedures | The corporate procedures a team hires within; content Open | Talent acquisition, Management Team (Hiring procedures) | no | always; Open while none is published |
| The result of the budget check | Whether the planned vacancy fits the team's operating budget (fits / does not fit). The result of the team's own check; not an approval and not a budget confirmation | Team budget & profit-share allocation (Operating budget management) | no | always (precondition 5) |
| The team's agreement of the role description | That the team has agreed the drafted role description by consensus (steward survey, Team Management 4) | Consensus decisions & escalation (Consensus decision-making); the Business Support membership coordinator confirms that the record matches what the team agreed | no | always, before the vacancy is asked to be opened |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The agreed role description | The role the team needs to fill, described for a published role. Open: what it holds beyond the published role | Membership & hiring | no |
| The vacancy | A vacancy opened within corporate hiring procedures, for a published role | Membership & hiring (Hiring under corporate procedures; Member selection). *Proposed:* Open: whether and how Talent acquisition is asked or told (Open questions, 1) | no |
| The role's requirements, for screening | What candidates for the role are filtered against | Candidate screening support, People Enablement, when the team asks for screening, on the row "Membership & hiring | Candidate screening support | a screening request from the team itself" (open register 3, bss3-028) | no |

## Preconditions

1. The Business Support Team has agreed by consensus to open a vacancy (specification, "The team's vacancy is opened for a published role within the hiring procedures"; made true by `bss:capability/consensus-decision-making`).
2. The team has identified a staffing need (specification, Background; made true by `bss:capability/staffing-needs-identification`).
3. The hiring procedures are published (specification, Background; made true by `mgmt:capability/hiring-procedures`).
4. The role the team needs to fill is in the published role and pay frameworks (specification, first scenario; made true by `mgmt:capability/role-and-pay-frameworks`).
5. The result of the team's own check of the planned hire against its existing operating budget is "fits" ("The team's vacancy is opened for a published role within the hiring procedures"; "No vacancy is opened for a hire that does not fit the team's budget"; made true by `bss:capability/operating-budget-management`). The vacancy cannot be opened until the hire fits the existing budget (decision of 5 December 2026, Management domain map, Decisions from review, "When a team's own check says a planned hire does not fit its operating budget, what can the team do?"). This number first held a budget confirmation by the Business Support budget steward, removed by the earlier decision of the same day; it is not restored: the condition is on the result of the team's own check, which no role, no other team and not the Management Team confirms or approves.

## Guarantees

1. With the team's consensus, a result of "fits" from its own budget check, a role description the team has agreed and a published role, the vacancy is opened within corporate hiring procedures for that published role and carries its published base pay ("The team's vacancy is opened for a published role within the hiring procedures").
2. Without the team's consensus to open a vacancy, no role description is put forward and no vacancy is opened ("No vacancy is defined without the team's consensus"). The outcome of consensus facilitation and escalation is not the team's consensus, so no vacancy is opened on it alone ("No vacancy is opened on the outcome of an escalation alone"; decision of 5 December 2026, Management domain map, Decisions from review).
3. A drafted role description the team has not agreed by consensus is never the basis on which a vacancy is asked to be opened; the membership coordinator's confirmation alone does not make it stand ("A role description is not put forward until the team has agreed it"; steward survey, Team Management 4).
4. No vacancy is opened for a role that is not in the published role and pay frameworks, and this capability sets no role and no base pay of its own ("No vacancy is opened for a role that is not published").
5. No vacancy is opened while the result of the team's own budget check is "does not fit": the vacancy cannot be opened until the hire fits the existing budget ("No vacancy is opened for a hire that does not fit the team's budget"; decision of 5 December 2026). It promises nothing about what the team does next.

## Error behaviour

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| The team has not agreed by consensus to open a vacancy | `bss.not-ready.vacancy-opening-not-agreed` | No role description is put forward; no vacancy is opened (guarantee 2) | Take the matter to the team's consensus decision. Where a consensus to open that the team cannot reach then goes is in the Consensus decision-making contract, guarantee 8 (decision of 5 December 2026: Business Support's consensus facilitation first, then escalation to the Management Team). The outcome of that route only returns the matter to the team, as input (K-03): no vacancy is opened on the outcome of an escalation alone, only on the team's own consensus |
| The vacancy is to be defined or opened and the result of the team's own budget check is "does not fit" | `bss.declined.own-hire-does-not-fit-budget` | No vacancy is opened (guarantee 5) | Do not open the vacancy. It can be opened only when the team's own check gives "fits" against the existing budget; what the team does to get there is not recorded (Operating budget management contract, open question 3) |
| *Proposed.* The vacancy is to be opened and no result of the budget check is known | Open: no code is defined (the same gap as in the Consensus decision-making contract, open question 11) | No vacancy is opened (precondition 5) | Check the planned hire against the team budget (Operating budget management) |
| No staffing need has been identified to describe the role from | `bss.not-ready.staffing-need-not-identified` | No role description is drafted | Identify the need (Staffing needs identification), then ask again |
| The role is not in the published role and pay frameworks | `mgmt.not-found.role-not-published` | No vacancy is opened for that role (guarantee 4) | See the Management Team's role and pay frameworks contract. Open: whether a team may request a new role (`mgmt:journey/new-role-request`) |
| *Proposed.* No hiring procedures are published yet | `mgmt.undecided.hiring-procedures-not-defined` | Open | Stops and raises the open question |
| The vacancy is asked to be opened and the team has not agreed the role description | `bss.not-ready.role-description-not-approved` | The vacancy is not asked to be opened (guarantee 3) | Take the draft to the team's consensus decision |
| *Proposed.* The team does not agree the role description | `bss.declined.role-description-not-accepted` | The draft does not stand | Change the draft and propose it again |
| *Proposed.* It is not decided whether opening the vacancy needs a Management Team step, or of whom the opening is asked | `bss.undecided.own-vacancy-opening-step` | Open: no context-map row and no cross-domain contract carries a Business Support vacancy | Stops and raises the open question (Open questions, 1 and 2) |
| *Proposed.* A vacancy is looked for and none has been opened for the team | `bss.not-ready.own-vacancy-not-opened` | Nothing is returned as an opened vacancy | Define the vacancy and ask for it to be opened |
| *Proposed.* The team withdraws or changes a vacancy, or a framework changes while it is open | `bss.undecided.own-vacancy-withdrawn-or-changed` | Open | Stops and raises the open question (entry, open question 8) |

## Rules enforced

- `mgmt:catalog/policy/hiring-within-corporate-procedures`: precondition 3, guarantee 1 and the procedure errors.
- `mgmt:catalog/policy/published-roles-and-base-pay`: precondition 4 and guarantees 1 and 4.
- `pt:catalog/invariant/consensus-not-voting` (point 1, as far as the Business Support domain map and the operating model extend it to this team): precondition 1 and guarantee 2.
- `bss:catalog/policy/screening-is-advisory`: the role's requirements go to Candidate screening support only at the team's request; screening decides nothing.

No policy or invariant in a catalog states that the role description is agreed by consensus (guarantee 3); it rests on the steward survey, Team Management 4. None states the budget condition either (precondition 5, guarantee 5); it rests on the decision of 5 December 2026 (Management domain map, Decisions from review).

## Related capabilities

Edges to capabilities of `bss:journey/member-hiring` only.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| Vacancy definition | requires | Consensus decision-making (`bss:capability/consensus-decision-making`) | Precondition 1: the decision to open a vacancy is the team's, by consensus (stage 3) |
| Vacancy definition | requires | Staffing needs identification (`bss:capability/staffing-needs-identification`) | Precondition 2: the role description is drafted "from the identified need" (graph, mode reason; stage 1) |
| Vacancy definition | requires | Hiring procedures (`mgmt:capability/hiring-procedures`) | Precondition 3: the vacancy is opened within the published procedures (stage 3) |
| Vacancy definition | requires | Role and pay frameworks (`mgmt:capability/role-and-pay-frameworks`) | Precondition 4: the vacancy is for a published role (stage 3) |
| Vacancy definition | requires | Operating budget management (`bss:capability/operating-budget-management`) | Precondition 5: the vacancy cannot be opened until the team's own check gives "fits" against the existing budget (stage 2 before stage 3; decision of 5 December 2026). It depends on the result of the check, not on a confirmation. The pair is not `parallel_with`: the check is a stage earlier |
| Team decision log (`bss:capability/team-decision-log`) | precedes | Vacancy definition | Same stage 3, the decision and its record first; mere order |
| Hiring under corporate procedures (`bss:capability/hiring-under-corporate-procedures`) | requires | Vacancy definition | That contract's precondition 2: the person was selected for a vacancy opened within corporate hiring procedures |
| Member selection (`bss:capability/member-selection`) | requires | Vacancy definition | Stage 3 before stage 6. That contract's precondition 1 (the vacancy the candidates are for) makes it `requires` from its side, as in the graph; replaces the earlier `precedes` row |
| Vacancy definition | precedes | Screening criteria definition (`bss:capability/screening-criteria-definition`) | Graph edge to Candidate screening support, "destination of the role's requirements when screening is requested"; on request, so not required (stage 5) |

## Links

- Capability entry: [`../capabilities/vacancy-definition.md`](../capabilities/vacancy-definition.md)
- Specification: [`../specifications/vacancy-definition.feature`](../specifications/vacancy-definition.feature)
- Rules: [`hiring-within-corporate-procedures`](../../../management/knowledge-catalog/policies/hiring-within-corporate-procedures.md), [`published-roles-and-base-pay`](../../../management/knowledge-catalog/policies/published-roles-and-base-pay.md), [`consensus-not-voting`](../../../product-team/knowledge-catalog/invariants/consensus-not-voting.md), [`screening-is-advisory`](../policies/screening-is-advisory.md)
- Decisions: Business Support domain map, Decisions from review, "How does Business Support run itself?"; Management domain map, Decisions from review, "How are roles and base pay set?" and 5 December 2026 (there is no budget confirmation; the vacancy cannot be opened until the hire fits the existing budget; the outcome of consensus facilitation and escalation only returns the matter to the team).
- Common version: [`common-vacancy-definition`](../../../management/knowledge-catalog/contracts/common-vacancy-definition.md) (Management catalog), the slot this capability fills.
- Cross-domain contracts it relies on: none exists. [`talent-acquisition-to-membership-hiring-procedures-and-hires`](../../../management/knowledge-catalog/contracts/talent-acquisition-to-membership-hiring-procedures-and-hires.md) covers Product Teams only; [`candidate-screening-support-to-membership-hiring-screened-candidates`](candidate-screening-support-to-membership-hiring-screened-candidates.md) is with a Product Team's Membership & hiring. [`candidate-screening-support-to-bss-membership-hiring-screened-candidates`](candidate-screening-support-to-bss-membership-hiring-screened-candidates.md) carries the team's own screening request. The other side's capability contract is [`hiring-procedures`](../../../management/knowledge-catalog/contracts/hiring-procedures.md).

## Open questions

1. Whether opening a vacancy needs any Management Team step beyond following the corporate procedures, and of whom the opening is asked. Guarantee 1 says only that the vacancy is opened within the procedures.
2. No context-map row carries a Business Support vacancy to or from Talent acquisition, so no cross-domain contract was written and the tool design has no event.
3. Settled; no longer open: no budget confirmation is a condition of opening the vacancy, and none is needed before the hand-over (decision of 5 December 2026, Management domain map, Decisions from review). The error row for an unconfirmed budget was removed with the old precondition 5. By the later decision of the same day this capability `requires` Operating budget management on another basis, the result of the team's own check (precondition 5 as it now reads, guarantee 5). The number is kept so that references to the questions below still hold.
4. Corporate personnel and budget procedures are not defined, so a vacancy that does not fit them has no outcome.
5. What a role description holds beyond the published role. Settled: the team agrees it by consensus and the membership coordinator confirms the record (steward survey, Team Management 4); the tool design names the membership coordinator as the role that confirms the record. Still open: whether that consensus is the same one as the consensus to open the vacancy, the only consensus before selection (decision of 5 December 2026).
6. Settled; no longer open: the row "Membership & hiring | Candidate screening support | a screening request from the team itself" carries it (open register 3, bss3-028).
7. Withdrawing or changing a vacancy, and a framework that changes while a vacancy is open.
8. Where a vacancy is made known, and what a vacancy notice may lawfully say: no source is in the RAG (US federal law and the states involved, which are not listed; Canada by province).
9. How the result of the budget check reaches this capability: where it is held, whether a result of "fits" must still stand when the vacancy is opened, and no error code is defined for a vacancy asked to be opened with no result known. Whether precondition 5 also holds where this capability is used outside the hiring journey was not examined.
