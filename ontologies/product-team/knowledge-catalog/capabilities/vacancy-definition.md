---
id: pt:catalog/capability/vacancy-definition
status: draft
steward: TBD
version: 0.1.0
graph_nodes: [pt:capability/vacancy-definition]
sources:
  - ontologies/product-team/knowledge-graph/graph.yaml
  - ontologies/product-team/domain-models/domain-map.md
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/product-team/domain-models/journey-map.md
  - ontologies/management/domain-models/domain-map.md
  - mgmt:catalog/capability/common-vacancy-definition
  - mgmt:catalog/specification/common-vacancy-definition
  - mgmt:catalog/contract/common-vacancy-definition
  - mgmt:catalog/contract/talent-acquisition-to-membership-hiring-procedures-and-hires
---

# Vacancy definition

Describing the role the team needs to fill and asking for the vacancy to be opened under the corporate hiring procedures. It is the Product Team's step between agreeing to open a vacancy and looking for candidates.

This is a **binding entry**. The capability fills a slot of the common shape *Hiring a team member* (`mgmt:journey/common-member-hiring`); the slot's files govern, and this entry adds only what is the Product Team's own. Nothing here is agreed until its steward approves it.

## Where it sits

Subdomain **Membership & hiring**, in the Product Team's **Management** domain (the team's own self-management, not the Management Team). The subdomain says where the responsibility sits; it does not act.

The graph relates the capability to no other subdomain.

## Roles

Candidates from the graph; none is agreed.

- **Accountable:** Membership coordinator (`pt:role/membership-coordinator`).
- **Contributing:** the graph names none for this capability.
- **In the hiring journey, stage 3:** Consensus facilitator (`pt:role/consensus-facilitator`), Membership coordinator, and People and pay framework steward (`mgmt:role/people-and-pay-framework-steward`, Management Team) are the stage's roles.

## How it is done

Candidate, from the graph: mode **AI-led and human-approved**, provider **in-house**. Reason given there: "AI drafts the role description from the identified need; the team approves it before asking for the vacancy to be opened. Mirrors Business Support's filler of the same slot (decision of 5 December 2026 that every team fills every slot); not yet reviewed by the team's domain agent."

The mode is the filler's, not the slot's: a slot has no mode (slot entry, Differences, 3).

## Fills the slot

`pt:capability/vacancy-definition` `is_a` `mgmt:capability/common-vacancy-definition`. These govern:

- Entry: [Vacancy definition (common)](../../../management/knowledge-catalog/capabilities/common-vacancy-definition.md)
- Specification: [`common-vacancy-definition.feature`](../../../management/knowledge-catalog/specifications/common-vacancy-definition.feature)
- Contract: [`common-vacancy-definition.md`](../../../management/knowledge-catalog/contracts/common-vacancy-definition.md) (draft)

This capability has no specification, contract or tool design of its own. The slot's starts, ends, exceptions and rules are not restated here.

## This team's bindings

| In the slot | In the Product Team |
| --- | --- |
| "The team" | A Product Team: any one of them, since this ontology describes how every Product Team runs. |
| The team's membership role (accountable) | Membership coordinator (`pt:role/membership-coordinator`), which the graph has this capability `owned_by`. |
| Contributing | None, as in the slot. |
| The Management Team role that keeps the hiring procedures and the role and pay frameworks | People and pay framework steward (`mgmt:role/people-and-pay-framework-steward`), a role of the journey's stage 3. |
| "A need for a new member" | *Membership need* (Product Team glossary). |
| Stage 3 (`open`) | `pt:journey/member-hiring`, stage 3, "Consensus to open, and opening of the vacancy within corporate hiring procedures". |

Other Product Team capabilities it meets, from the graph's typed edges (each with the basis "Management domain map, decisions of 5 December 2026"):

- **Operating budget planning** (`pt:capability/operating-budget-planning`): this capability `requires` it. "The vacancy cannot be opened until the team's own check gives fits against the existing budget."
- **Consensus decision-making** (`pt:capability/consensus-decision-making`): it `precedes` this capability. "No vacancy is defined or opened while consensus to open is not reached."
- **Member selection and hiring** (`pt:capability/member-selection-and-hiring`): it `requires` this capability. "The candidates are for a vacancy opened within corporate hiring procedures."

Across the team boundary, for a Product Team (slot entry, Differences, 5):

- The hiring procedures and conditions the vacancy follows reach Membership & hiring over the context-map row "hiring procedures & conditions ⇄ hires" (two-way, with the Management Team), carried by the cross-domain contract [`talent-acquisition-to-membership-hiring-procedures-and-hires`](../../../management/knowledge-catalog/contracts/talent-acquisition-to-membership-hiring-procedures-and-hires.md).
- Where the team asks for screening, the context-map row "screened candidates" (two-way, with the Business Support Team) is carried by [`candidate-screening-support-to-membership-hiring-screened-candidates`](../../../business-support/knowledge-catalog/contracts/candidate-screening-support-to-membership-hiring-screened-candidates.md).

So the two hand-overs that Business Support's version of this slot leaves open have a row and a contract here.

## Recorded differences

None. The journey's `props.deviations` holds one difference (stage 1 adds Responsibility allocation), which does not touch this capability. Stage 3 has no difference from the shape.

## Used by

- `pt:journey/member-hiring`, "Hiring a team member", stage 3, Consensus to open, and opening of the vacancy within corporate hiring procedures.

## Personal data

None, as the slot's entry says: a vacancy describes a role, not a person.

## Open questions

The slot's open questions apply and are not repeated. The Product Team's own:

1. **Who approves the role description.** The filler's reason says "the team approves it"; the accountable candidate role is the Membership coordinator; the team's decision to open the vacancy is already a consensus decision. Whether the approval is one role's, or the team's and so a second consensus in the stage, is not recorded (slot entry, Differences, 3, and open question 4). The decision of 5 December 2026 names one consensus before selection, the one to open the vacancy.
2. **Of whom the opening is "asked".** The graph description says the team is "asking for the vacancy to be opened"; the Management Team's Hiring procedures contract has the procedures "used, not started" (slot entry, open question 1). The context-map rule that interfaces to Product Teams are never routine approval gates bears on the answer; it is not decided here.
3. **"Vacancy" and "role description" are not in the Product Team glossary.** The Management glossary holds both; this entry uses them in that sense.
4. **This review.** The graph marks the filler as "not yet reviewed by the team's domain agent". This entry binds it as the graph has it; the description, the mode and the owner role are unchanged and stay candidates.
5. **Role question, parked:** who holds the Membership coordinator role is a role question for the Management domain map's open questions.
