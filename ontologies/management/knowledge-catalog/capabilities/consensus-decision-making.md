---
id: mgmt:catalog/capability/consensus-decision-making
status: accepted
steward: mgmt:role/management-consensus-facilitator
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [mgmt:capability/consensus-decision-making]
sources:
  - ontologies/management/knowledge-graph/graph.yaml
  - ontologies/management/domain-models/domain-map.md
  - ontologies/management/domain-models/context-map.md
  - ontologies/management/domain-models/journey-map.md
  - mgmt:catalog/capability/common-consensus-decision-making
  - mgmt:catalog/specification/common-consensus-decision-making
  - mgmt:catalog/contract/common-consensus-decision-making
  - ontologies/management/domain-models/decisions-steward-survey.md (Team Management 1, 2, 13, 14)
  - ontologies/management/domain-models/decisions-steward-survey.md (Risk & Compliance 2)
  - ontologies/management/domain-models/decisions-steward-survey.md (Shared Operations 5)
  - ontologies/management/domain-models/reviews/survey-knock-on/conflicts/OUTCOME.md (conflict 8)
  - ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (mgmt2-011)
  - ontologies/management/domain-models/reviews/open-register-2/CONFIRMATIONS.md (point 1)
---

# Consensus decision-making

Making the Management Team's own collective decisions by consensus among its members, apart from the decisions listed in Governance as belonging to the CEO or the CTO. In hiring a Management Team member it is how the team decides to open the vacancy and how it selects the new member.

This is a **binding entry**. The capability fills a slot of the common shape *Hiring a team member* (`mgmt:journey/common-member-hiring`); the slot's files govern, and this entry adds only what is the Management Team's own.

## Where it sits

Subdomain **Consensus decisions & escalation**, in the Management Team's **Team Management** domain. The subdomain says where the responsibility sits; it does not act.

The graph relates the capability to two other subdomains:

- **Governance** (Strategy & Governance, Management Team): "the list of decisions that belong to the CEO or the CTO".
- **Consensus facilitation & escalation support** (Business Support Team): "facilitation of consensus, on request".

## Roles

- **Accountable:** Management Team consensus facilitator (`mgmt:role/management-consensus-facilitator`).
- **Contributing:** Management Team work coordinator (`mgmt:role/management-work-coordinator`): "Scheduling of decision items in the team's work plan".
- **In the hiring journey:** stage 3 lists the Management Team membership steward, the consensus facilitator and the People and pay framework steward; stage 6 lists the membership steward and the consensus facilitator.

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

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
| "Reserved outside the team" | For the Management Team, the graph's own description: the decisions Governance lists as belonging to the CEO or the CTO (`mgmt:subdomain/governance`). The only entry named so far is the outcome of a complaint about a member below C-level (Management domain map, Decisions from review). When the team finds that a matter is on that list, it hands the matter to the executive the list names and the consensus ends for the team; the version of the list in force when the matter was checked holds (steward survey decision, Team Management 13; needs agreement from `mgmt-strategy-governance`). |
| Where a hiring decision without consensus goes | As the slot states for the Management Team's own hires: Own-deadlock handling (`mgmt:capability/own-deadlock-handling`), same subdomain. The CEO's or the CTO's answer on people and hiring is direction only (Decisions from review, 7 December 2026), except on opening a vacancy, where it binds (The Board, L-29a, 11 December 2026). |
| The decision record | The consensus outcome is the team's decision record: recording it is the same act, not a second one in Team decision recording. Team decision recording (`mgmt:capability/team-decision-recording`) is kept and narrowed to keeping the record: stable ids, binding decisions received from outside the team, correction on the record, and reopening only by consensus (steward survey decision, Team Management 1; conflict 8, A). |
| A situation that crosses teams | The Management Team, when it owns the situation, refers it to Enterprise risk through this subdomain by its consensus; any member who holds the incident role may refer it without waiting for consensus. The first referral opens the case and a later one joins it; nobody waits for the Privacy officer's notification assessment (steward survey decision, Risk & Compliance 2). |
| Exit from a vendor every product depends on | The Management Team decides the exit by consensus, after Enterprise risk has checked the continuity plan; Procurement prepares the risk assessment and exit plan (steward survey decision, Shared Operations 5). |
| Stage 3 (`open`) and stage 6 (`selection`) | `mgmt:journey/mgmt-member-hiring`, stage 3, "Consensus to open, and opening of the search within corporate hiring procedures", and stage 6, "Selection of the new member by consensus". |

Other Management Team capabilities it meets, from the graph (same journey stages; the graph's typed edges include Decision conflict handling `precedes` it, it `precedes` Own-deadlock handling and `triggers` Team decision recording):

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
2. *Settled (Team Management 14, as corrected by Board answer 1, open register mgmt2-011, 10 December 2026):* a founder is not hired. When a founder leaves, the board appoints the successor CEO or CTO (in Governance); the Management Team's hiring journey assists and gives the board its view, and no consensus of the team selects the successor. Confirmed on 10 December 2026 (second open register, Confirmation 1): the team gives the board its view by consensus, and the assisting steps are stating the need, describing the role, and screening and proposing candidates; the board chooses and appoints. For any other C-suite role, held as a regular team member, the team runs the hiring journey, with both consensus uses, as for any member, within a role the board has set.
3. **No context-map row** carries Governance's list of CEO and CTO decisions, or Business Support's facilitation of consensus on request, to the Management Team's own Consensus decisions & escalation. The one row is "Coaching through the Management Team's own deadlocks" (two-way, with the Business Support Team).
4. **A hiring deadlock and "the domain the matter belongs to".** On people and hiring the answer is direction only (Decisions from review, 7 December 2026); whether the CEO or the CTO gives it is still not set for a hire (open question 6 of the domain map).
5. **How a member's personal stake changes the decision** is in [Decision conflict handling](decision-conflict-handling.md), open question 1.
6. **Role question, parked:** who holds the Management Team consensus facilitator role, and whether it rotates (Management domain map, open question 7).
