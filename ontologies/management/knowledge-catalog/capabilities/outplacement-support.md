---
id: mgmt:catalog/capability/outplacement-support
status: accepted
steward: mgmt:role/employment-and-separation-officer
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [mgmt:capability/outplacement-support]
sources:
  - ontologies/management/domain-models/domain-map.md (Human Resources, Employment & separation; Procurement; Decisions from review, "Who owns people strategy, workforce planning, collective redundancy and outplacement?", "How is a capability's degree of automation recorded?")
  - ontologies/management/domain-models/context-map.md
  - ontologies/management/domain-models/journey-map.md
  - ontologies/management/knowledge-graph/graph.yaml
  - mgmt:catalog/invariant/only-management-ends-employment
  - mgmt:catalog/capability/collective-separation-measures
  - ontologies/management/domain-models/decisions-steward-survey.md (Human Resources 4)
  - ontologies/management/domain-models/decisions-steward-survey.md (Human Resources 18)
---

# Outplacement support

Arranges help for departing employees to find their next work.

## Where it sits

Employment & separation subdomain, Human Resources domain, Management Team (Management domain map, Employment & separation row: "collective measures when many people leave at once, and outplacement"; Decisions from review, "Who owns people strategy, workforce planning, collective redundancy and outplacement?"). A subdomain says where the responsibility lives; it does not act.

From the graph's `relates_to` edges: any outside outplacement provider is contracted in Procurement ("Buying for the corporation and managing its vendors", Management domain map), and support for the people affected during the transition sits in Organizational well-being.

## Roles

- Accountable: Employment and separation officer (`mgmt:role/employment-and-separation-officer`).
- Contributing: Well-being and safety coordinator (support for the people affected during the transition).
- In `mgmt:journey/collective-separation`, stage 6, the Corporate buyer is a role beside them, with the capability Corporate purchasing (`mgmt:capability/corporate-purchasing`).

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate. Mode: AI-led and human-approved. Provider: third-party. Reason given in the graph: an outplacement provider brings job-search expertise Durion does not hold; a role holder approves the arrangement for each departure. For a third-party capability the mode describes Durion's part in it (Management domain map, Decisions from review).

## Starts when

A person's departure is established and help to find the next work is to be arranged. In `mgmt:journey/collective-separation`, stage 6, this follows the termination decisions and their execution (stage 5) for the people affected. In `mgmt:journey/company-restructuring-or-transaction`, stage 6, it is one of the workforce consequences.

## Ends when

The arrangement for the departure has been approved by a role holder, the departing employee has been handed over to the outplacement provider, and what comes back from the provider is recorded. What comes back, and when the help ends, are open.

## Exceptions

Settled by recorded decisions:

- Arranging help decides nothing about the separation: the decision to terminate employment is reserved to the Management Team and is its own capability ([Only the Management Team ends employment](../invariants/only-management-ends-employment.md)).
- The provider is not contracted here: buying for the corporation and managing its vendors sit in Procurement (Management domain map).
- Outplacement is offered to anyone Durion separates, not only to those separated in a collective measure (steward survey Human Resources 4).
- The outplacement provider is chosen in Organizational well-being; Procurement sources, contracts and holds the contract; the provider is engaged in advance, so one is in place before any departure (steward survey Human Resources 18).

Not settled; each is an open question:

- Whether a person who resigns or retires counts as someone Durion separates.
- The provider does not deliver, or is late.
- The departing employee does not take up the help.
- Whose budget carries the cost.

## Rules it depends on

- [Only the Management Team ends employment](../invariants/only-management-ends-employment.md) (Management Team, draft).
- "Buying for the corporation and managing its vendors" sits in Procurement (Management domain map, Procurement row). Recorded; no catalog rule from this side.
- "Personal data stays inside this domain" (Management domain map, Human Resources). Recorded; no catalog entry. Handing a departing employee to an outside provider passes that person's identity outside the domain; how the statement fits an outside provider is not recorded (the same point is parked for an outside screening provider, Management domain map, open question 8).
- External parties always connect through an anti-corruption layer (context-map design rule). Outplacement providers connect to Employment & separation (Management context map, external parties).

## Used by

- `mgmt:journey/collective-separation`, stage 6, "Outplacement and well-being support".
- `mgmt:journey/company-restructuring-or-transaction`, stage 6, "Workforce consequences".

## Specification

[`../specifications/outplacement-support.feature`](../specifications/outplacement-support.feature)

## Contract

[`../contracts/outplacement-support.md`](../contracts/outplacement-support.md) (draft)

## Open questions

1. Partly closed (steward survey Human Resources 4): outplacement is offered to anyone Durion separates. On what conditions and for how long is not recorded.
2. The provider is chosen in Organizational well-being and contracted and held in Procurement, engaged in advance (steward survey Human Resources 18). The external-party row and the row from Organizational well-being to Procurement are drawn; Business Support's vendor security requirements still need agreement from `bss-data-management-security`.
3. Which facts about a departing employee are handed to the provider, on what basis (the person's agreement or otherwise), and which privacy and retention rules cover them. No source in the RAG; listed as evidence needed in the run notes (US federal and state; Canada).
4. What the provider reports back to Durion, if anything, about a person's use of the help.
5. Whose budget carries the cost, and whether a spending limit applies. Needs agreement from `mgmt-team-management` and `mgmt-finance-investor-relations`.
6. Whether the help can start before the employment ends (for example during a notice period): not recorded.
7. How this capability and Well-being programmes (`mgmt:capability/well-being-programmes`) divide the support in stage 7: well-being event support sits in Organizational well-being, starts at the announcement and covers leavers and those who stay, delivered by outside providers (steward survey Human Resources 4 and 18); outplacement here is help to find the next work.
8. Whether outplacement help is ever a duty under law or under an agreement with the people affected: no source; evidence needed.
