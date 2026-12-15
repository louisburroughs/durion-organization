---
id: mgmt:catalog/capability/common-vacancy-definition
status: accepted
steward: mgmt:role/management-membership-steward
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [mgmt:capability/common-vacancy-definition]
sources:
  - ontologies/management/knowledge-graph/graph.yaml
  - ontologies/management/domain-models/journey-map.md
  - ontologies/management/domain-models/domain-map.md
  - ontologies/_schemas/README.md
  - bss:catalog/capability/vacancy-definition
  - bss:catalog/specification/vacancy-definition
  - bss:catalog/contract/vacancy-definition
  - mgmt:catalog/contract/hiring-procedures
  - mgmt:rag/organizational-operating-model
---

# Vacancy definition (common)

The team describes the vacancy it opens: the role and what it needs, within the corporate hiring procedures. It is the team's step between agreeing that it will open a vacancy and looking for candidates.

This is a **slot**: an abstract capability of the common journey shape (`props.abstract: true`, `props.status: accepted`), which each team fills with its own capability through `is_a`. This entry, its specification and its contract are written once, for "the team" (any of the four); a team adds only its bindings and its recorded differences (decision of 5 December 2026, Management domain map). Every team has a filler (decision of 5 December 2026 that every team fills every slot); each has a binding entry, and the Product, Technical and Management Teams' fillers, added that day, mirror the Business Support Team's until each team's domain agent reviews them. Nothing here is invented for the slot: the Business Support filler's wording is generalized to "the team", and what is specific to Business Support is listed under "Differences between the teams' versions".

## Where it sits

In each team's **Team Management** domain (in the Product Team, the **Management** domain), in the subdomain its filler is `part_of`: for all four fillers, Membership & hiring. A subdomain says where the responsibility sits; it does not act.

## Filled by

| Team | Filler | Subdomain | Catalog entry |
| --- | --- | --- | --- |
| Business Support Team | `bss:capability/vacancy-definition` | Membership & hiring, Team Management | [entry](../../../business-support/knowledge-catalog/capabilities/vacancy-definition.md) |
| Product Team | `pt:capability/vacancy-definition` (added 5 December 2026) | Membership & hiring, Management | [binding entry](../../../product-team/knowledge-catalog/capabilities/vacancy-definition.md) |
| Technical Team | `tech:capability/vacancy-definition` (added 5 December 2026) | Membership & hiring, Team Management | [binding entry](../../../technical/knowledge-catalog/capabilities/vacancy-definition.md) |
| Management Team | `mgmt:capability/vacancy-definition` (added 5 December 2026) | Membership & hiring, Team Management | [binding entry](vacancy-definition.md) |

## Roles

A slot names no team's role. The roles are bound per team (candidates, none agreed):

- **Accountable:** the team's membership role, for the vacancy being defined. That the team opens the vacancy, and later whom it chooses, are the team's decisions by consensus.
- **Contributing:** none in the common version. The team's budget role does not contribute here: there is no budget confirmation (decision of 5 December 2026; see Differences, 2). The result of the team's own budget check is a condition of opening the vacancy all the same (same place).
- **From the Management Team:** the role that keeps the hiring procedures and the role and pay frameworks the vacancy follows (Talent acquisition).

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

A slot has no mode and no provider. The Business Support filler's candidates are in its entry (see Differences, 3); the three fillers added on 5 December 2026 mirror its mode in their teams' graphs.

## Starts when

The team has agreed by consensus to open a vacancy for a need it has identified (`mgmt:journey/common-member-hiring`, stage 3, "Consensus to open, and opening of the vacancy within corporate hiring procedures"; the need is stage 1). That consensus can only be taken on a result of "fits" from the team's own check of the planned hire against its budget (stage 2; decision of 5 December 2026).

## Ends when

A vacancy of the team is opened within corporate hiring procedures, for a published role, and sourcing of candidates can start (stage 4); or no vacancy is opened because the role is not a published one, or because the result of the team's own budget check is "does not fit".

Finding, screening and selecting candidates, and carrying the hire through, are outside this capability.

## Exceptions

Settled by the sources:

- **The role is not in the published role and pay frameworks.** No vacancy is opened for it ([Published roles and base pay](../policies/published-roles-and-base-pay.md); Hiring procedures contract, guarantee 1). The Management graph holds a candidate journey, `mgmt:journey/new-role-request`; whether a team may request a new role at all is not decided.
- **No consensus to open a vacancy.** No vacancy is defined or put forward. Where the failed consensus goes is not this capability's: see [Consensus decision-making (common)](common-consensus-decision-making.md), Exceptions (Business Support's consensus facilitation first, then escalation to the Management Team; for the Management Team's own hires, coaching by Business Support and then the CEO or the CTO; for the Management Team that answer binds on opening a vacancy (The Board, L-29a, 11 December 2026); decision of 5 December 2026, Management domain map, Decisions from review). For the other teams the outcome of that route only returns the matter to the team, as input: the Management Team's decision is input, and no vacancy is opened on the outcome of an escalation alone, only on the team's own consensus (decision of 5 December 2026, same table; The Board, round 5b, 15 December 2026).
- **The planned hire does not fit the team's budget.** The vacancy cannot be opened until the hire fits the existing budget: a result of "does not fit" from the team's own check stops the vacancy (decision of 5 December 2026, Management domain map, Decisions from review). This depends on the result of the check, not on a confirmation: nobody approves or confirms it. What the team does next is not recorded ([Operating budget planning (common)](common-operating-budget-planning.md), open questions 9 to 11).
- **The role description is not approved.** It is not put forward (rests on the filler's candidate mode only; see Differences, 3).

Not settled; each is an open question:

- Whether opening a vacancy needs any Management Team step beyond following the corporate procedures, and so of whom the opening is "asked".
- The vacancy does not fit the corporate personnel and budget procedures, which are not defined.
- The team withdraws or changes the vacancy, or a framework changes while it is open.

## Rules it depends on

No new rule is written for the slot.

- [Hiring within corporate procedures](../policies/hiring-within-corporate-procedures.md) (`mgmt`, policy, draft). Its open questions include whether opening a vacancy needs any Management Team step.
- [Published roles and base pay](../policies/published-roles-and-base-pay.md) (`mgmt`, policy, draft): the role and its base pay are the published ones; this capability sets neither.
- [Consensus, never voting](../../../product-team/knowledge-catalog/invariants/consensus-not-voting.md) (`pt`, invariant, draft). Worded for a Product Team; for the other teams the same rule rests on their domain maps and the operating model.
- [Screening is advisory](../../../business-support/knowledge-catalog/policies/screening-is-advisory.md) (`bss`, policy, draft), where the role's requirements go to Candidate screening support at the team's request.

## Used by

- `mgmt:journey/common-member-hiring`, "Hiring a team member (common shape)", stage 3.
- Through the Business Support filler: `bss:journey/member-hiring` (stage 3), `bss:journey/capacity-shortfall-response` (stage 5) and `mgmt:journey/new-role-request` (stage 1), as listed in the filler's entry.
- Through the Product, Technical and Management Teams' fillers: each team's own hiring journey, stage 3.

## Specification

[`../specifications/common-vacancy-definition.feature`](../specifications/common-vacancy-definition.feature)

## Contract

[`../contracts/common-vacancy-definition.md`](../contracts/common-vacancy-definition.md) (draft)

## Personal data

None. A vacancy describes a role, not a person. Nothing about a candidate or a member belongs in a role description.

## Differences between the teams' versions

There is one written version, the Business Support Team's. These points are specific to it, or cannot be assumed for the three teams whose fillers have no catalog files. Listed, not decided, except items 1 and 2.

1. **Three teams had no capability for this.** Settled by the decision of 5 December 2026 (Management domain map, Decisions from review, "The hiring shape has unfilled slots ... What should happen?"): each team gets the missing capability, so every team fills every slot. *Vacancy definition* was added as a candidate capability in the Product, Technical and Management Teams (`pt:capability/vacancy-definition`, `tech:capability/vacancy-definition`, `mgmt:capability/vacancy-definition`), each mirroring Business Support's filler (mode, owner role of the team's membership role) until the team's domain agent reviews it. Each has a binding entry only. Business Support's capability serving all teams, and leaving the slots unfilled, were not chosen.
2. **The budget confirmation as a condition.** Settled by the decision of 5 December 2026 (Management domain map, Decisions from review): the budget check is the hiring team's own check at stage 2, not an approval; the team weighs its result in the consensus to open the vacancy, nobody confirms or approves the budget for a hire, and no budget confirmation is a condition of opening the vacancy. The common files have no budget confirmation as a condition. By a further decision of the same day (same table, "When a team's own check says a planned hire does not fit its operating budget, what can the team do?") the result of that check binds: the vacancy cannot be opened until the hire fits the existing budget, and a result of "does not fit" stops it. So the common files do have a condition on the *result* of the team's own check ("fits"), which nobody confirms or approves. The Business Support version (the one filler with catalog files) was brought into line on 5 December 2026: it no longer requires its budget role's confirmation and takes the result "fits" of the team's own check as its precondition 5. So were the Technical and Management versions of the hand-over capability, which carried a budget confirmation, and the Product Team's budget version (`operating-budget-planning`); the Product Team's filler here has a binding entry only.
3. **The approval of the role description.** It rests on the Business Support filler's candidate mode (AI-led and human-approved: "AI drafts the role description from the identified need; the team approves it before asking for the vacancy to be opened"). A slot has no mode; whether the approval is one role's or the team's is open.
4. **"Staffing need".** The Business Support and Technical glossaries say "staffing need"; the Product Team says "membership need". The common files say "a need for a new member", as the shape does.
5. **Cross-team links.** For a Product Team, a cross-domain contract carries the hiring procedures and hires (`talent-acquisition-to-membership-hiring-procedures-and-hires`) and a context-map row carries screened candidates. For the Business Support Team's own vacancy neither exists, so its version leaves both hand-overs open. The Technical and Management Teams were not examined.
6. **The Management Team's own vacancies.** A hire for a C-level role is a recorded open case in the Management Team's hand-over contract (`mgmt.undecided.own-hire-c-level-role`); how it bears on defining the vacancy is not modelled.
7. **The Technical Team's stage name** is "Consensus agreement to open the position, and opening of the vacancy within corporate hiring procedures"; whether "position" means something other than the vacancy is not recorded.

## Open questions

1. Settled for a Product Team (PT steward survey, Management 1 and 3): the role description is agreed inside the team's consensus to open the vacancy, and nothing crosses to Talent acquisition. Still open for the other teams: does opening a vacancy need a Management Team step? The filler's graph description says the team is "asking for the vacancy to be opened"; the Hiring procedures contract says the procedures are "used, not started: the team reads what is published".
2. Settled; no longer open (Differences, 2). The number is kept so that references to the questions below still hold.
3. Corporate personnel and budget procedures are not defined, so what a vacancy must contain to follow them is not known.
4. Settled for a Product Team (PT steward survey, Management 1 and 3): the role description is agreed inside the team's consensus to open the vacancy, and nothing crosses to Talent acquisition. Still open for the other teams: what a role description holds beyond the published role, and who approves it.
5. Where and to whom a vacancy is made known; the shape records at stage 4 that no capability for posting the vacancy is in any team's graph. What a vacancy notice may lawfully say, including any duty to state pay, is not covered by the RAG: US federal law first, then the states involved, which are not listed; Canada differs by province.
6. Withdrawing or changing a vacancy, and a framework that changes while a vacancy is open, have no rule.
7. Who holds the team's membership role in each team is a role question, parked in the Management domain map's open questions.
8. How the result of the budget check reaches this capability is not recorded: where the result is held, and whether a result of "fits" must still stand when the vacancy is opened (Operating budget planning (common), open questions 10 and 11). Whether the condition also holds where the Business Support filler is used outside the hiring journey (`bss:journey/capacity-shortfall-response`, `mgmt:journey/new-role-request`) was not examined.
