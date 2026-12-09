---
id: mgmt:catalog/capability/employee-hr-enquiries
status: draft
steward: TBD
version: 0.1.0
graph_nodes: [mgmt:capability/employee-hr-enquiries]
sources:
  - ontologies/management/domain-models/domain-map.md (Human Resources; Decisions from review, "Who owns employee relations ...?", "Who owns time worked, leave and the record of where people work?", "Where does a team member's long absence sit?")
  - ontologies/management/domain-models/context-map.md (Human Resources shared kernel)
  - ontologies/management/domain-models/journey-map.md (mgmt:journey/long-absence; mgmt:journey/employee-hr-enquiry; mgmt:journey/wage-complaint; mgmt:journey/work-location-change; mgmt:journey/benefits-enrolment-and-claims)
  - ontologies/management/knowledge-graph/graph.yaml
  - mgmt:catalog/capability/leave-administration
  - mgmt:catalog/capability/employee-record-keeping
  - mgmt:catalog/capability/role-and-pay-frameworks
  - mgmt:catalog/policy/published-roles-and-base-pay
  - mgmt:catalog/policy/obligations-published-once-for-every-domain
  - ontologies/management/domain-models/decisions-steward-survey.md (Human Resources 16)
---

# Employee HR enquiries

Answers individual employees' questions about their pay, benefits and employment.

**Scope of this draft.** Written for the journey *Supporting an employee through a long absence* (`mgmt:journey/long-absence`), where the capability takes part in the notice of the absence (stage 1). Answering a question from records and published rules, and passing on what is really a complaint, are stated as far as the graph and the journey map go.

The capability is a proposal of the domain agents (graph `basis: proposal`); no domain-map row names it. No law is stated here.

## Where it sits

Payroll & benefits subdomain, Human Resources domain, Management Team (graph, `part_of`). A subdomain says where the responsibility lives; it does not act.

From the graph's `relates_to` edges: answers to questions about employment agreements, and the passing on of complaints, involve Employment & separation; answers to questions about benefits and well-being programmes involve Organizational well-being.

## Roles

Candidates from the graph; none is agreed.

- Accountable: Payroll and benefits administrator (`mgmt:role/payroll-and-benefits-administrator`).
- Contributing: Employment and separation officer ("Answers on employment agreements"); Well-being and safety coordinator ("Answers on benefits and well-being programmes"); Employee relations investigator ("Receipt of enquiries that turn out to be complaints").

## How it is done

Candidate. Mode: AI-autonomous, with an AI-assisted secondary mode. Provider: in-house. Reason given in the graph: most pay, benefits and employment questions can be answered from records and policy; sensitive or disputed ones go to a person.

## Starts when

An employee asks a question about pay, benefits, leave or employment (`mgmt:journey/employee-hr-enquiry`, trigger). In `mgmt:journey/long-absence`, stage 1: an employee tells Human Resources that they will be or have been away for a long period.

## Ends when

"The employee has an answer, or the matter is with the subdomain that handles it" (`mgmt:journey/employee-hr-enquiry`, outcome). In `mgmt:journey/long-absence`, stage 1: the notice of the absence is with leave administration.

## Exceptions

Settled by the graph and recorded decisions:

- A sensitive or disputed question goes to a person (graph, mode reason).
- An enquiry about health or leave goes to a person first; the AI agent does not answer it on its own (steward survey Human Resources 16).
- An enquiry that is really a complaint is passed on: receiving conduct and wage complaints sits in Employment & separation (graph edge "passing on of complaints"; Decisions from review, "Who owns employee relations ...?"; `mgmt:journey/employee-hr-enquiry`, stage 3; `mgmt:journey/wage-complaint`, stage 1).
- A long absence is administered in leave administration, in Payroll & benefits; cover is planned in the member's own team (Decisions from review, "Where does a team member's long absence sit?"). An enquiry administers no leave and plans no cover.

Not settled; each is an open question:

- What makes a question sensitive or disputed.
- The limits the AI agent answers within.
- A question about another person, or from someone who is not the employee concerned.
- A privacy request (`mgmt:journey/employee-hr-enquiry`, stage 3, passes it to Business Support's Privacy request handling; no context-map row carries it).
- "Whether a move needs anyone's agreement, especially to another country, is not decided" (gap, `mgmt:journey/work-location-change`, stage 1).

## Rules it depends on

- [Published roles and base pay](../policies/published-roles-and-base-pay.md) (Management Team, draft): an answer about a role's base pay is the published rate.
- [Obligations are published once, for every domain](../policies/obligations-published-once-for-every-domain.md) (Management Team, draft): an answer that rests on an employment rule rests on the rule as Compliance publishes it.
- The decisions on employee relations and on a long absence (Management domain map, Decisions from review). Recorded; no catalog rule.
- "Personal data stays inside this domain" (Management domain map, Human Resources). Recorded; no catalog entry. A question and its answer are personal data.

## Used by

- `mgmt:journey/long-absence`, stage 1, "Notice of the absence".
- `mgmt:journey/employee-hr-enquiry`, stages 1 and 2; `mgmt:journey/wage-complaint`, stage 1; `mgmt:journey/work-location-change`, stage 1; `mgmt:journey/benefits-enrolment-and-claims`, stage 1.

This entry was written for the first journey; the others are listed from the graph and the journey map and not covered in detail.

## Specification

[`../specifications/employee-hr-enquiries.feature`](../specifications/employee-hr-enquiries.feature)

## Contract

[`../contracts/employee-hr-enquiries.md`](../contracts/employee-hr-enquiries.md) (draft)

## Open questions

1. Partly closed (steward survey Human Resources 16): health and leave enquiries go to a person first. What else makes a question sensitive or disputed is not recorded.
2. The limits the AI agent answers within, and what the person who reviews afterwards tests against. Nothing is recorded.
3. Whether an employee may be answered only about themselves, and what happens to a question from a former employee, an applicant or someone acting for an employee. "Personal data stays inside this domain" does not settle it.
4. To which role a question goes when it goes to a person. The graph names three contributing roles by subject; a question that fits none is not covered. Parked as a role question.
5. How a notice (of a long absence, of a move) that arrives as an enquiry reaches the capability that records it. Both stay inside Human Resources; what the notice must hold is open (leave administration entry, open questions 6 and 7).
6. A privacy request raised in an enquiry: the journey passes it to Business Support's Privacy request handling, and no context-map row links Human Resources and Privacy & data protection. Needs agreement from `bss-data-management-security`.
7. Whether an answer may explain a legal rule. Nothing here is legal advice; Business Support's Legal domain advises Product Teams, and the Management Team takes legal advice from a third-party expert service (Decisions from review).
8. Whether enquiries are kept, for how long, and whether themes from them count as engagement signals. Nothing is recorded.
9. The capability is a proposal with no domain-map row; whether it stays in Payroll & benefits or spans the Human Resources subdomains is not decided.
