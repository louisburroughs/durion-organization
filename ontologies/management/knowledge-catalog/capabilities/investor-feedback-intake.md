---
id: mgmt:catalog/capability/investor-feedback-intake
status: accepted
steward: mgmt:role/chief-executive-officer
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [mgmt:capability/investor-feedback-intake]
sources:
  - ontologies/management/domain-models/domain-map.md (Strategy & Governance, Strategy and Governance; Finance & Investor Relations, Existing investor relations)
  - ontologies/management/domain-models/context-map.md (section 1, Existing investor relations to Strategy and Governance to Existing investor relations; section 2, Finance & Investor Relations to investors and regulators; section 3, Existing investors & shareholders)
  - ontologies/management/domain-models/journey-map.md
  - ontologies/management/knowledge-graph/graph.yaml (capability, roles and journeys)
  - mgmt:catalog/capability/strategic-theme-setting
  - mgmt:catalog/capability/disclosure-policy
  - mgmt:catalog/policy/disclosure-gate-for-what-leaves-the-company
  - ontologies/management/domain-models/decisions-steward-survey.md (Strategy & Governance 2)
---

# Investor feedback intake

Takes investor expectations and feedback into the strategy without letting them bypass the disclosure policy.

## Where it sits

Strategy subdomain, Strategy & Governance domain, Management Team. (A subdomain says where the responsibility lives; it does not act.) The feedback comes from Existing investor relations (Finance & Investor Relations domain), where the investors and shareholders connect; collecting it is that subdomain's candidate capability Investor feedback handling.

## Roles

- Accountable: Chief executive officer (`mgmt:role/chief-executive-officer`).
- Contributing: Governance rules steward (check of the intake against the disclosure policy).
- In the journeys, the Investor relations officer hands the feedback over.

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate. Mode: AI-assisted. Provider: in-house. Reason given in the graph: investors speak to people, and weighing their feedback against the disclosure policy is judgement; AI records and summarizes.

## Starts when

Investor feedback is handed over from Existing investor relations to Strategy (context map, "Investor feedback"; `mgmt:journey/investor-reporting-cycle`, stage 6; `mgmt:journey/corporate-strategy-cycle`, stage 2).

## Ends when

The investor expectations and feedback are at hand in Strategy as evidence for the corporate themes and goals ("Investor expectations inform strategy", context map; [Strategic theme setting](strategic-theme-setting.md), input "Investor feedback").

## Exceptions

Settled by the maps:

- Existing investors and shareholders are an external party connected to Existing investor relations; their feedback reaches Strategy from there, not from the investors directly (context map, External parties).
- What may be said to investors is controlled by the disclosure policy, and only information approved under it leaves the company; internal plans and the portfolio model are never exposed directly. Taking feedback in gives no exception.
- Investor feedback informs strategy and does not set it: the choice of themes and goals remains the Management Team's ([Strategic theme setting](strategic-theme-setting.md) contract, guarantee 4).
- **Only through Existing investor relations.** Investor input reaches Strategy only through the domain that owns the relationship; feedback given to a person in Strategy directly is passed to Existing investor relations, not taken in here (steward survey decisions, Strategy & Governance 2).
- **Binding force.** An investor's expectation binds only through an agreement, a board seat or a vote; otherwise it is evidence (Strategy & Governance 2).

Not settled; each is an open question:

- An investor who is also a board member speaks as a director: whether that is board oversight or investor feedback.
- The feedback names an investor or a person.
- What, if anything, goes back to the investors about what was done with their feedback.

## Rules it depends on

- [What leaves the company passes the disclosure gate](../policies/disclosure-gate-for-what-leaves-the-company.md) (Management Team, draft), points 3 to 5.
- [Disclosure policy](disclosure-policy.md) (Management Team, draft capability): the policy in force and the check against it.
- "Between domains, only agreed messages cross" (context-map design rule; no catalog entry): the agreed message here is "Investor feedback".

## Used by

- `mgmt:journey/corporate-strategy-cycle`, stage 2, "Intake of investor expectations and feedback".
- Also, in the graph, not taken through phase 5 here: `mgmt:journey/investor-reporting-cycle`, stage 6, "Collection of investor feedback and hand-over to Strategy".

## Specification

[`../specifications/investor-feedback-intake.feature`](../specifications/investor-feedback-intake.feature)

## Contract

[`../contracts/investor-feedback-intake.md`](../contracts/investor-feedback-intake.md) (draft)

## Open questions

1. What "without letting them bypass the disclosure policy" covers. This entry reads it from the maps: nothing is said back to investors except as the policy allows, and internal plans are not exposed in the exchange. Feedback comes through Existing investor relations only (Strategy & Governance 2).
2. *Settled* (Strategy & Governance 2): an expectation binds only through an agreement, a board seat or a vote. Which agreements exist is not in the RAG.
3. *Partly settled* (Strategy & Governance 2): feedback given directly is passed to Existing investor relations. Whether a board member's view counts as investor feedback or board oversight is still open.
4. Whether the feedback can name an investor or a person, and where that record is held ("one investor record" sits in Finance & Investor Relations).
5. No context-map row carries anything from Strategy back to Existing investor relations (that the feedback was taken in, or a reply). Reported as a hand-over with no row.
6. Where this capability ends and Investor feedback handling (Existing investor relations) begins; see [Investor feedback handling](investor-feedback-handling.md).
7. Which law binds what may be said to some investors and not others (selective disclosure) is not in the RAG; no law is stated here.
