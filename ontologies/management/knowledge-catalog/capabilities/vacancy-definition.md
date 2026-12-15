---
id: mgmt:catalog/capability/vacancy-definition
status: accepted
steward: mgmt:role/management-membership-steward
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [mgmt:capability/vacancy-definition]
sources:
  - ontologies/management/knowledge-graph/graph.yaml
  - ontologies/management/domain-models/domain-map.md (Team Management; Decisions from review, 5 December 2026)
  - ontologies/management/domain-models/context-map.md
  - ontologies/management/domain-models/journey-map.md
  - mgmt:catalog/capability/common-vacancy-definition
  - mgmt:catalog/specification/common-vacancy-definition
  - mgmt:catalog/contract/common-vacancy-definition
  - ontologies/management/domain-models/decisions-steward-survey.md (Team Management 14)
  - ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (mgmt2-011)
  - ontologies/management/domain-models/reviews/open-register-2/CONFIRMATIONS.md (point 1)
---

# Vacancy definition

Describing the role the Management Team needs to fill and asking for the vacancy to be opened under the corporate hiring procedures. It is the Management Team's step between agreeing to open a vacancy of its own and looking for candidates.

This is a **binding entry**. The capability fills a slot of the common shape *Hiring a team member* (`mgmt:journey/common-member-hiring`); the slot's files govern, and this entry adds only what is the Management Team's own.

## Where it sits

Subdomain **Membership & hiring** (`mgmt:subdomain/membership-hiring`), in the Management Team's **Team Management** domain: the team's own self-management, not Human Resources. The subdomain says where the responsibility sits; it does not act.

The graph relates the capability to no other subdomain.

## Roles

- **Accountable:** Management Team membership steward (`mgmt:role/management-membership-steward`).
- **Contributing:** the graph names none for this capability.
- **In the hiring journey, stage 3:** Management Team membership steward, Management Team consensus facilitator (`mgmt:role/management-consensus-facilitator`) and People and pay framework steward (`mgmt:role/people-and-pay-framework-steward`) are the stage's roles.

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate, from the graph: mode **AI-led and human-approved**, provider **in-house**. Reason given there: "AI drafts the role description from the identified need; the team approves it before asking for the vacancy to be opened. Mirrors Business Support's filler of the same slot (decision of 5 December 2026 that every team fills every slot); not yet reviewed by the team's domain agent."

The mode is the filler's, not the slot's: a slot has no mode (slot entry, Differences, 3).

## Fills the slot

`mgmt:capability/vacancy-definition` `is_a` `mgmt:capability/common-vacancy-definition`. These govern:

- Entry: [Vacancy definition (common)](common-vacancy-definition.md)
- Specification: [`common-vacancy-definition.feature`](../specifications/common-vacancy-definition.feature)
- Contract: [`common-vacancy-definition.md`](../contracts/common-vacancy-definition.md) (draft)

This capability has no specification, contract or tool design of its own. The slot's starts, ends, exceptions and rules are not restated here.

## This team's bindings

| In the slot | In the Management Team |
| --- | --- |
| "The team" | The Management Team, for a vacancy in its own membership only. Vacancies of other teams are those teams' own. |
| The team's membership role (accountable) | Management Team membership steward (`mgmt:role/management-membership-steward`), which the graph has this capability `owned_by`. |
| Contributing | None, as in the slot. The Management Team budget steward does not contribute here: there is no budget confirmation. |
| The Management Team role that keeps the hiring procedures and the role and pay frameworks | People and pay framework steward (`mgmt:role/people-and-pay-framework-steward`), a role of the journey's stage 3. Here it is a role of the same team, in another domain (Human Resources, Talent acquisition). |
| "A need for a new member" | The need stated in Membership needs assessment (`mgmt:capability/membership-needs-assessment`); "membership need" in the Management glossary. |
| The team's Consensus decisions & escalation subdomain | `mgmt:subdomain/consensus-decisions-escalation`. |
| The team's budget subdomain | Team budget & profit-share allocation (`mgmt:subdomain/team-budget`). |
| Stage 3 (`open`) | `mgmt:journey/mgmt-member-hiring`, stage 3, "Consensus to open, and opening of the search within corporate hiring procedures". |

Other Management Team capabilities it meets. The graph holds no typed edge from this filler itself; the slot's edges reach it through `is_a`, read with the Management Team's fillers of the other slots:

- **Operating budget planning** (`mgmt:capability/operating-budget-planning`): this capability `requires` it. The vacancy cannot be opened until the team's own check gives "fits" against the existing budget.
- **Membership needs assessment** (`mgmt:capability/membership-needs-assessment`): this capability `requires` it. The role description is drafted from the identified need.
- **Consensus decision-making** (`mgmt:capability/consensus-decision-making`): it `precedes` this capability. No vacancy is defined before the consensus to open.
- **Hiring procedures** (`mgmt:capability/hiring-procedures`) and **Role and pay frameworks** (`mgmt:capability/role-and-pay-frameworks`), Talent acquisition: this capability `requires` both. Conditions of employment publication is used in the same stage.
- **Member selection** (`mgmt:capability/member-selection`) and **Team hiring within procedures** (`mgmt:capability/team-hiring-within-procedures`): each `requires` this capability. The candidates, and the person handed over, are for a vacancy opened within corporate hiring procedures.

Where the slot leaves a point to the team:

- **A consensus to open the vacancy that the team cannot reach.** For the Management Team's own hires: Business Support coaches the team through it and, if that does not resolve it, the matter goes to the CEO or the CTO; if that does not resolve it, the CEO's or the CTO's answer, or the board's, binds the team on opening the vacancy (The Board, L-29a, 11 December 2026; Management domain map, Decisions from review, 5 December 2026; slot entry, Exceptions). This is the Management Team's own case only: for the other teams the Management Team's decision on opening a vacancy is input (The Board, round 5b, 15 December 2026). The context map carries the coaching ("Coaching through the Management Team's own deadlocks").
- **Across the domain boundary.** The hiring procedures and the role and pay frameworks are kept in Talent acquisition, in the Management Team's Human Resources domain. No context-map row carries them to the Management Team's own Membership & hiring; the cross-domain contract `talent-acquisition-to-membership-hiring-procedures-and-hires` covers Product Teams only (slot entry, Differences, 5). The same holds for the role's requirements going to Business Support's Candidate screening support.

## Recorded differences

None. The journey's `props.deviations` holds two differences (stage 1 adds Responsibility coverage review; stage 6 adds Decision conflict handling); neither touches this capability. Stage 3 has no difference from the shape.

The stage is named "opening of the search" in this journey and "opening of the vacancy" in the shape. The graph records no difference for it; see open question 2.

## Used by

- `mgmt:journey/mgmt-member-hiring`, "Hiring a Management Team member", stage 3, Consensus to open, and opening of the search within corporate hiring procedures.

## Personal data

None, as the slot's entry says: a vacancy describes a role, not a person.

## Open questions

The slot's open questions apply and are not repeated. The Management Team's own:

1. **Of whom the opening is "asked".** The graph description says the team is "asking for the vacancy to be opened"; the Hiring procedures contract has the procedures "used, not started" (slot entry, open question 1). For the Management Team the question has a further side: the team that would be asked, if any step exists, is itself, in Talent acquisition. Whether the conflict-of-interest rule that Governance sets bears on that is not recorded (the hand-over contract holds the same point as `mgmt.undecided.own-hire-conflict-of-interest`). Needs agreement from `mgmt-human-resources` and `mgmt-strategy-governance`.
2. **"Search" or "vacancy".** This journey's stage 3 is named "opening of the search"; the shape and the other teams say "opening of the vacancy". Whether "search" means anything other than the vacancy is not recorded.
3. *Settled (Team Management 14, as corrected by Board answer 1, open register mgmt2-011, 10 December 2026):* a founder is not hired. When a founder leaves, the board appoints the successor CEO or CTO (in Governance), and the Management Team's hiring journey assists and gives the board its view. The journey has no founder-role branch, variant or deviation. For any other C-suite role, held as a regular team member, the Management Team defines the vacancy here as for any member, within a role the board has set. Confirmed on 10 December 2026 (second open register, Confirmation 1): describing the role is one of the steps that assist the board's appointment. *Settled (second confirmation cycle, Q-019, 10 December 2026):* for a successor CEO or CTO the role is described here, but the team opens no vacancy on its own consensus; the role description and the stated need go to the board with the team's proposal of candidates (Board reporting's input "A matter for the board's approval").
4. **Who approves the role description.** The filler's reason says "the team approves it"; the accountable candidate role is the membership steward. Whether the approval is one role's, or the team's and so a second consensus in the stage, is not recorded (slot entry, Differences, 3). The decision of 5 December 2026 names one consensus before selection, the one to open the vacancy.
5. **This review.** The graph marks the filler as "not yet reviewed by the team's domain agent". This entry binds it as the graph has it: the description, the mode and the owner role are unchanged and stay candidates. The domain agent's view is that nothing in the graph node contradicts the domain map's Membership & hiring row; the mode reason's "the team approves it" is the one point that needs a decision (question 4).
6. **Role question, parked:** who holds the Management Team membership steward role (Management domain map, open question 7).
