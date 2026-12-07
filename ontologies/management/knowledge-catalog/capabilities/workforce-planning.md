---
id: mgmt:catalog/capability/workforce-planning
status: draft
steward: TBD
version: 0.1.0
graph_nodes: [mgmt:capability/workforce-planning]
sources:
  - ontologies/management/domain-models/domain-map.md (Human Resources, Talent acquisition; Decisions from review, "Who owns people strategy, workforce planning, collective redundancy and outplacement?")
  - ontologies/management/domain-models/context-map.md (Product portfolio management to Talent acquisition, "Team capacity needs")
  - ontologies/management/domain-models/journey-map.md
  - ontologies/business-support/domain-models/journey-map.md
  - ontologies/technical/domain-models/journey-map.md
  - ontologies/management/knowledge-graph/graph.yaml
  - mgmt:catalog/policy/hiring-within-corporate-procedures
  - mgmt:catalog/policy/published-roles-and-base-pay
  - ontologies/management/domain-models/decisions-steward-survey.md (Human Resources 3)
  - ontologies/management/domain-models/decisions-steward-survey.md (Human Resources 15)
---

# Workforce planning

Plans the numbers and kinds of roles the company as a whole will need, and adjusts the role frameworks and hiring procedures to match. The result is the workforce plan: a plan of roles, never of named people.

## Where it sits

Talent acquisition subdomain, Human Resources domain, Management Team, by decision ("Who owns people strategy, workforce planning, collective redundancy and outplacement?", Management domain map, Decisions from review). (A subdomain says where the responsibility lives; it does not act.) The role frameworks and the hiring procedures the plan leads to changing are capabilities of their own in the same subdomain: [Role and pay frameworks](role-and-pay-frameworks.md) and [Hiring procedures](hiring-procedures.md). Collective measures, where the plan leads to them, sit in Employment & separation.

The graph relates the capability to Product portfolio management ("source of the product and Product Team plans that drive staffing needs"), Capital planning ("source of the funding envelopes the plan must fit"; since steward survey Human Resources 15 the plan takes the portfolio's team capacity needs, not funding envelopes, and Capital planning receives the gap of a plan cut to fit), the Product Team's Membership & hiring ("source of the team's own hiring intentions, the hiring decision staying with the team") and Employment & separation ("destination of the plan where it leads to collective measures").

## Roles

Candidates from the graph; none is agreed.

- Accountable: People and pay framework steward (`mgmt:role/people-and-pay-framework-steward`).
- Contributing: Management Team membership steward (the Management Team's own hiring needs); Employment and separation officer (the separation side of the plan, including collective measures).
- In the journey, the Portfolio steward and the Treasurer supply the portfolio plans and the funding envelopes at stage 1, and the Management Team consensus facilitator takes the plan to the team's agreement at stage 5.

## How it is done

Candidate. Mode: AI-led and human-approved. Provider: in-house. Reason given in the graph: AI can model the numbers and kinds of roles needed; a role holder approves the plan and any framework changes.

## Starts when

The corporate strategy, the product portfolio plan or the funding envelopes change, or the planning cycle comes round (trigger of `mgmt:journey/people-strategy-and-workforce-planning`), and the people strategy has been drafted (stage 3 comes before stage 4). The length of the planning cycle is not recorded.

## Ends when

A draft workforce plan has been put to the Management Team and the team has agreed it by consensus, its only approval (journey stage 5; steward survey Human Resources 15), and the changes it calls for have been passed on: to the role and pay frameworks and the hiring procedures, and to Employment & separation where the plan leads to collective measures (journey stage 6 and "Leads to"). The journey's outcome: an agreed people strategy and workforce plan, carried into role frameworks, pay, benefits and, where needed, collective measures.

## Exceptions

Settled by the sources:

- The plan does not decide a team's hiring. Hiring decisions stay with the teams ([hiring within corporate procedures](../policies/hiring-within-corporate-procedures.md), point 1), so the plan opens no vacancy, selects nobody and approves or declines no team's intention.
- The Management Team's consensus is the only approval of the plan; no role holder approves it first (steward survey Human Resources 15). The graph's mode reason ("a role holder approves the plan") states the old position.
- A plan the Management Team has not agreed is not carried into the frameworks, the procedures or collective measures (journey stages 5 and 6).
- The plan takes the portfolio's team capacity needs, not funding envelopes. A plan that does not fit is cut, and the gap goes to Capital planning (steward survey Human Resources 15).
- The plan informs the teams and binds none: a team's own need or hiring intention may differ from it (steward survey Human Resources 15).
- The signal of a collective measure comes here; workforce planning sizes the measure in aggregate and passes it to Collective separation measures, which names the people (steward survey Human Resources 3).

Not settled; each is an open question:

- The Management Team does not reach consensus on the plan. The deadlock route for the Management Team's own decisions is recorded (coaching by Business Support, then the CEO or the CTO); whether it applies to the plan as to any other decision is not stated.
- An input changes after the plan is agreed and before the next cycle.

## Rules it depends on

- [Hiring within corporate procedures](../policies/hiring-within-corporate-procedures.md) (Management Team, draft): the team decides; the procedures and frameworks the plan adjusts are corporate.
- [Published roles and base pay](../policies/published-roles-and-base-pay.md) (Management Team, draft): the plan is expressed in roles; a role a team may hire into is a published one.
- [The team selects its own members](../../../product-team/knowledge-catalog/policies/team-selects-its-own-members.md) (Product Team, draft).
- Context-map design rule (`CLAUDE.md`): interfaces to Product Teams are services or published constraints, never routine approval gates. Recorded as a design rule; no catalog entry holds it.
- "Aggregate people-risk signals ... (never individual data)" and "Personal data stays inside this domain" (Management domain map, Human Resources). No catalog entry was written for either; see Open questions.

No new rule was written: no domain map, decision or operating-model passage states a rule for workforce planning beyond where it sits.

## Used by

- `mgmt:journey/people-strategy-and-workforce-planning`, stage 4, "Drafting of the workforce plan".
- `mgmt:journey/role-and-pay-framework-publication`, stage 1, "Identification of the roles needed".
- `mgmt:journey/collective-separation`, stage 2, "Identification of who is affected and of redeployment options".
- Also, in the Management graph, not taken through phase 5: `mgmt:journey/company-restructuring-or-transaction` (stage 6, "Workforce consequences"), `mgmt:journey/new-venture-to-running-team` (stage 5, "Forming of the first members") and `mgmt:journey/workplace-technology-planning-cycle` (stage 1, "Gathering of needs").
- Business Support: `bss:journey/capacity-and-staffing-review` (stage 2). Technical Team: `tech:journey/mentor-capacity` (stage 4) and `tech:journey/staffing-plan-review` (stage 4, "Input to corporate workforce planning").

## Specification

[`../specifications/workforce-planning.feature`](../specifications/workforce-planning.feature)

## Contract

[`../contracts/workforce-planning.md`](../contracts/workforce-planning.md) (draft)

## Open questions

1. **How the teams' own staffing intentions are gathered without becoming an approval gate** is not decided (journey stage 2, gap). Until it is, the plan can state what teams intend only as an input whose form is open.
2. **How the workforce plan bears on a team's own need or hiring decision** (information only, or a constraint) is not recorded. The same question stands in the need-identification slot and in Business Support's and the Technical Team's entries.
3. **What happens when the needs do not fit the funding envelopes**: whether the plan is cut to the envelopes, the envelopes are reopened with Capital planning, or the teams are asked again.
4. **The role holder's approval and the Management Team's agreement.** The graph has a role holder approving the plan and any framework changes; the journey has the Management Team agreeing the plan by consensus. This entry reads them as two steps (approval of the draft, then agreement); no source says so.
5. **Whether carrying the plan into the frameworks and procedures belongs to this capability** (its description says it "adjusts" them) or to Role and pay frameworks and Hiring procedures, which stage 6 of the journey uses. This entry has workforce planning pass on the changes called for and the other two capabilities make them.
6. **What the plan holds and for how long**: its horizon, its planning cycle, whether it is stated per team, per product or per country or region, and whether it counts positions, roles or both. Nothing is recorded.
7. **Personal data.** The plan is of roles and numbers. In `mgmt:journey/collective-separation` (stage 2) the capability is used to identify who is affected, which is about people; whether that identification belongs here or in Collective separation measures is open, and it would change whether this capability touches personal data. Whether small numbers in a plan can identify a person is also not addressed.
8. **Who may see the plan.** Whether the agreed plan is published to the teams, as the frameworks are, is not recorded. The Business Support and Technical journeys use it; no context-map row carries it to them, to the Management Team's own Membership & hiring or to Workplace technology & support.
9. **Legal points with no source in the RAG** (US federal and the states involved first, which are not listed; then Canada): whether a plan to reduce roles brings notice or consultation duties before it is agreed, and whether planning by role and number raises equal-opportunity points. Nothing is stated here; see the notes for the evidence needed.
