---
id: mgmt:catalog/capability/consensus-decision-making
status: draft
steward: TBD
version: 0.1.0
graph_nodes: [mgmt:capability/consensus-decision-making]
sources:
  - ontologies/management/knowledge-graph/graph.yaml
  - ontologies/management/domain-models/domain-map.md
  - ontologies/management/domain-models/context-map.md
  - ontologies/management/domain-models/journey-map.md
  - mgmt:catalog/capability/common-consensus-decision-making
  - mgmt:catalog/specification/common-consensus-decision-making
  - mgmt:catalog/contract/common-consensus-decision-making
---

# Consensus decision-making

Making the Management Team's own collective decisions by consensus among its members, apart from the decisions listed in Governance as belonging to the CEO or the CTO. In hiring a Management Team member it is how the team decides to open the vacancy and how it selects the new member.

This is a **binding entry**. The capability fills a slot of the common shape *Hiring a team member* (`mgmt:journey/common-member-hiring`); the slot's files govern, and this entry adds only what is the Management Team's own. Nothing here is agreed until its steward approves it.

## Where it sits

Subdomain **Consensus decisions & escalation**, in the Management Team's **Team Management** domain. The subdomain says where the responsibility sits; it does not act.

The graph relates the capability to two other subdomains:

- **Governance** (Strategy & Governance, Management Team): "the list of decisions that belong to the CEO or the CTO".
- **Consensus facilitation & escalation support** (Business Support Team): "facilitation of consensus, on request".

## Roles

Candidates from the graph; none is agreed.

- **Accountable:** Management Team consensus facilitator (`mgmt:role/management-consensus-facilitator`).
- **Contributing:** Management Team work coordinator (`mgmt:role/management-work-coordinator`): "Scheduling of decision items in the team's work plan".
- **In the hiring journey:** stage 3 lists the Management Team membership steward, the consensus facilitator and the People and pay framework steward; stage 6 lists the membership steward and the consensus facilitator.

## How it is done

Candidate, from the graph: mode **human-only**, with an AI-assisted secondary mode; provider **in-house**. Reason given there: "Consensus is members giving their own consent and carrying accountability; AI can only prepare options and background."

The mode is the filler's, not the slot's: a slot has no mode.

## Fills the slot

`mgmt:capability/consensus-decision-making` `is_a` `mgmt:capability/common-consensus-decision-making`. These govern:

- Entry: [Consensus decision-making (common)](common-consensus-decision-making.md)
- Specification: [`common-consensus-decision-making.feature`](../specifications/common-consensus-decision-making.feature)
- Contract: [`common-consensus-decision-making.md`](../contracts/common-consensus-decision-making.md) (draft)

This capability has no specification, contract or tool design of its own. The slot's starts, ends, exceptions and rules are not restated here.

## This team's bindings

| In the slot | In the Management Team |
| --- | --- |
| "The team" | The Management Team, deciding a matter of its own. |
| The team's consensus role (accountable) | Management Team consensus facilitator (`mgmt:role/management-consensus-facilitator`), which the graph has this capability `owned_by`. |
| The team's membership role (contributing, stages 3 and 6) | Management Team membership steward (`mgmt:role/management-membership-steward`). Bound through the journey's stages only: no `relates_to` edge joins that role to this capability (open question 1). |
| The team's members (deciding) | The members of the Management Team. No graph role stands for "a member". |
| "Consensus" | *Consensus (Management Team)* (Management glossary). |
| "Reserved outside the team" | For the Management Team, the graph's own description: the decisions Governance lists as belonging to the CEO or the CTO (`mgmt:subdomain/governance`). The only entry named so far is the outcome of a complaint about a member below C-level (Management domain map, Decisions from review). |
| Where a hiring decision without consensus goes | As the slot states for the Management Team's own hires: Own-deadlock handling (`mgmt:capability/own-deadlock-handling`), same subdomain. |
| Stage 3 (`open`) and stage 6 (`selection`) | `mgmt:journey/mgmt-member-hiring`, stage 3, "Consensus to open, and opening of the search within corporate hiring procedures", and stage 6, "Selection of the new member by consensus". |

Other Management Team capabilities it meets, from the graph (same journey stages; the Management graph holds no typed edge from or to this capability):

- Stage 3: **Vacancy definition** (`mgmt:capability/vacancy-definition`), **Hiring procedures**, **Role and pay frameworks** and **Conditions of employment publication** (the last three in the shape, in Talent acquisition).
- Stage 6: **Member selection** (`mgmt:capability/member-selection`) and **Decision conflict handling** (`mgmt:capability/decision-conflict-handling`).
- Before it, by the shape's order: **Membership needs assessment** (stage 1) and **Operating budget planning** (stage 2).

## Recorded differences

None in the journey's `props.deviations` is a difference of this capability: the slot is filled as written.

One recorded difference touches a stage it is used in:

- **Stage 6 adds Decision conflict handling** (`mgmt:capability/decision-conflict-handling`). Reason: "The team's own capability, used in this stage alongside the shape's." Decision: "Deliberate difference: Management domain map, Decisions from review, 5 December 2026." See [Decision conflict handling](decision-conflict-handling.md).

## Used by

- `mgmt:journey/mgmt-member-hiring`, "Hiring a Management Team member", stages 3 and 6.
- Many other Management Team journeys in the graph (journey map), none taken through phase 5; the slot's contract speaks only of the hiring shape's two uses.

## Personal data

As the slot's contract says: each member's position on a matter, and at stage 6 the candidates and the team's selection, are personal data held by the team (Consensus decisions & escalation; Membership & hiring). Nothing about a person is stored in this repository.

## Open questions

The slot's open questions apply and are not repeated. The Management Team's own:

1. **The membership steward's part.** The slot names the team's membership role as contributing at stages 3 and 6; the Management graph binds it through the journey's stage roles only, and names the work coordinator as the contributing role. Whether a `relates_to` edge is wanted is for the graph.
2. **The stage 3 gap.** Where a C-level role is being filled, the board sets the C-level roles; how a board-level search joins the team's own consensus to open is not modelled (gap in the journey's stage 3).
3. **No context-map row** carries Governance's list of CEO and CTO decisions, or Business Support's facilitation of consensus on request, to the Management Team's own Consensus decisions & escalation. The one row is "Coaching through the Management Team's own deadlocks" (two-way, with the Business Support Team).
4. **A hiring deadlock and "the domain the matter belongs to".** Whether the CEO or the CTO gives the direction on a deadlocked hiring decision depends on the domain and the weight of the matter; neither is set for a hire (Management domain map, Decisions from review, "How are the Management Team's own deadlocks resolved?"; open question 6 there).
5. **How a member's personal stake changes the decision** is in [Decision conflict handling](decision-conflict-handling.md), open question 1.
6. **Role question, parked:** who holds the Management Team consensus facilitator role, and whether it rotates (Management domain map, open question 7).
