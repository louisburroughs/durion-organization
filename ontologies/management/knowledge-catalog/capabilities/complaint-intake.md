---
id: mgmt:catalog/capability/complaint-intake
status: accepted
steward: mgmt:role/employee-relations-investigator
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [mgmt:capability/complaint-intake]
sources:
  - ontologies/management/knowledge-graph/graph.yaml
  - ontologies/management/domain-models/domain-map.md (Human Resources, Employment & separation and Organizational well-being rows; Governance row; Decisions from review, "Who owns employee relations ...?", "Who handles a complaint about a Management Team member?"; open question 7)
  - ontologies/management/domain-models/context-map.md (section 1; no row between Employment & separation and Business Support's Conflict coaching & advice)
  - ontologies/management/domain-models/journey-map.md (Handling a conduct complaint; Handling a wage complaint; Answering an employee's HR question)
  - ontologies/business-support/domain-models/journey-map.md (Signposting a conduct or wage concern)
  - mgmt:catalog/policy/complaints-about-management-team-members-received-in-governance
  - mgmt:catalog/policy/people-risk-reported-in-aggregate-only
  - mgmt:catalog/capability/complaint-investigation
  - mgmt:catalog/capability/complainant-protection-and-support
  - mgmt:catalog/capability/management-member-complaint-intake
  - mgmt:catalog/contract/employee-hr-enquiries
  - ontologies/management/domain-models/decisions-steward-survey.md (Human Resources 5)
  - ontologies/management/domain-models/decisions-steward-survey.md (Team Management 8)
  - ontologies/management/domain-models/decisions-steward-survey.md (Team Management 9)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Management 14)
---

# Complaint intake

Receives conduct and wage complaints from employees in any team, former employees, applicants and contractors (steward survey Human Resources 5), other than complaints about Management Team members, which go to Governance, and records them for handling.

Intake receives, records and passes on. It does not investigate, protect the complainant, decide an outcome or record one; each of those is another capability (see Used by).

**Scope of this draft.** Written for the journey *Handling a conduct complaint* (`mgmt:journey/conduct-complaint`, stage 2, "Intake and recording of the complaint"). Wage complaints and complaints that arrive as an HR enquiry are stated as far as the recorded decisions go.

No law is stated here. The RAG holds no source on how an employer must receive or keep a workplace complaint, or on protection against retaliation for raising one, in the US (federal or any state) or in Canada. See Open questions.

## Where it sits

Employment & separation subdomain, Human Resources domain, Management Team (Management domain map, Employment & separation row: "employee relations (receiving conduct and wage complaints, investigating them and deciding outcomes short of termination)"; Decisions from review, "Who owns employee relations ...?": "mainly **Employment & separation** (complaints, investigation, outcomes)"). A subdomain says where the responsibility lives; it does not act.

From the graph's `relates_to` edges:

- **Organizational well-being** (same domain): "protection and support for the person who raised the complaint". Inside Human Resources the subdomains may share a model; no context-map row is needed.
- **Governance** (Strategy & Governance): "intake of complaints about Management Team members; reports about Governance itself remaining with Human Resources". Nothing is handed to Governance: a complaint about a Management Team member is not received here, and the person who brought it is told where it is received.
- **Conflict coaching & advice** (`bss:subdomain/mediation-conflict-resolution`, Business Support Team): "conflict coaching in peer disagreements, separately". No context-map row carries anything between the two (Open questions, 5).

## Roles

- **Accountable:** Employee relations investigator (`mgmt:role/employee-relations-investigator`).
- **Contributing:** Well-being and safety coordinator (`mgmt:role/well-being-and-safety-coordinator`), "Protection and support of the complainant from intake onward".
- **In the journeys:** the Payroll and benefits administrator (`mgmt:role/payroll-and-benefits-administrator`) at stage 1 of *Handling a wage complaint* (with Employee HR enquiries), and at stage 3 of *Answering an employee's HR question*, where an enquiry that is a complaint is passed on.

The Employee relations investigator takes a complaint from intake to investigation, never someone named in the complaint (third open register, R-25, mgmt3-102, The Board, 10 December 2026). Both capabilities are owned by that role; the gap in `mgmt:journey/conduct-complaint`, stage 2, can be closed in the graph (steward).

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate, from the graph: mode **AI-assisted**, with a deterministic secondary mode; provider **in-house**. Reason given there: "Recording and routing are programmable, but people raising a complaint need a person they can trust to receive it." So a person receives every complaint; an AI agent may help record it and check its route only in a session that person drives.

## Starts when

One of these (each from a candidate journey):

- An employee raises a conduct complaint (`mgmt:journey/conduct-complaint`, trigger and stage 2).
- An employee complains they were not paid correctly (`mgmt:journey/wage-complaint`, trigger and stage 1).
- An enquiry turns out to be a complaint about conduct or pay and is passed on from Employee HR enquiries (`mgmt:catalog/contract/employee-hr-enquiries`, guarantee 3; `mgmt:journey/employee-hr-enquiry`, stage 3).
- A colleague whom Business Support has signposted chooses to report (`bss:journey/complaint-signposting`, stage 4). Signposting hands nothing over; the person reports, or does not (`bss:catalog/contract/complaint-route-signposting`, Outputs).

## Ends when

- The complaint is recorded in Employment & separation and passed on for investigation (`mgmt:catalog/contract/complaint-investigation`, precondition 1), and the person who raised it is handed over for protection and support (graph edge "Hand-off of complainants needing protection from intake and investigation"; `mgmt:catalog/contract/complainant-protection-and-support`, precondition 2).
- Or the matter is not received here, and the place that receives it is known: Governance for a complaint about a Management Team member; governance report handling for a report about Governance.

## Exceptions

Settled by a source:

- **A complaint about a Management Team member** is received in Governance, not here (graph description; [policy](../policies/complaints-about-management-team-members-received-in-governance.md), item 1).
- **A report about Governance itself** stays with Human Resources and is received in governance report handling (`mgmt:capability/governance-report-handling`, Employment & separation), not taken in as a conduct complaint (policy, item 2; graph edge to Governance).
- **A complaint that arrives as an HR enquiry** is passed here and is not answered as an enquiry (`mgmt:catalog/contract/employee-hr-enquiries`, guarantee 3).
- **A person receives every complaint** (graph mode reason, a candidate).
- **Nothing about the individuals concerned leaves Human Resources**; complaint trends reach people-risk reporting in aggregate only (glossary, "Complaint trends"; [policy](../policies/people-risk-reported-in-aggregate-only.md), point 2).
- **Who may complain:** employees, former employees, applicants and contractors (steward survey Human Resources 5).
- **A peer disagreement** is offered conflict coaching (Business Support's Conflict coaching & advice) rather than taken in as a complaint (steward survey Human Resources 5).
- **A complaint about a member of Governance** is a report about Governance and goes to governance report handling (steward survey Human Resources 5).
- **A report about a C-level executive** goes to the board (steward survey Human Resources 5).
- **Protection starts at intake**: the person who raised the complaint is handed to Organizational well-being for protection once, when the complaint is received (steward survey Human Resources 5).
- **Someone other than the investigator decides the outcome** (steward survey Human Resources 5); intake decides nothing.
- **A person at intake who is named in the complaint** never takes it: the Employee relations investigator takes it, never a holder named in it (third open register, R-25).
- **Every holder of the Employee relations investigator role is named in the complaint:** the Outside employee relations investigator takes it (fourth open register, R-02).

Not settled; each is an open question:

- What a complaint holds and in what form it is received (open question 1).
- Who says that a matter is a peer disagreement rather than a complaint (open question 5).
- A complaint withdrawn by the person who raised it (open question 6).

## Rules it depends on

- [Complaints about Management Team members are received in Governance](../policies/complaints-about-management-team-members-received-in-governance.md) (draft), items 1 and 2: what is not received here.
- [People risk is reported in aggregate only](../policies/people-risk-reported-in-aggregate-only.md) (draft), point 2: the complaint record stays in Human Resources.
- The decision on employee relations (Management domain map, Decisions from review). Recorded; no catalog rule.
- No external constraint is linked (see the note above and open question 9).

## Used by

- `mgmt:journey/conduct-complaint`, stage 2, "Intake and recording of the complaint".
- `mgmt:journey/wage-complaint`, stage 1, "Intake and recording of the complaint".
- `mgmt:journey/employee-hr-enquiry`, stage 3, "Passing on of a complaint or a privacy request".
- `bss:journey/complaint-signposting`, stage 4.

## Personal data

A complaint is personal data about at least two people: the person who raised it and the person it is about, and for a wage complaint the person's pay. Intake names them by kind only. The record is held in Employment & separation ("Personal data stays inside this domain", Human Resources). How long it is kept is not recorded (open question 7).

## Specification

[`../specifications/complaint-intake.feature`](../specifications/complaint-intake.feature)

## Contract

[`../contracts/complaint-intake.md`](../contracts/complaint-intake.md) (draft)

## Open questions

1. **What a complaint holds and in what form** it is received is not recorded.
2. **Closed** (third open register, R-25, The Board, 10 December 2026): the Employee relations investigator takes a complaint from intake to investigation, never someone named in the complaint.
3. **Closed** (steward survey Human Resources 5): former employees, applicants and contractors may complain.
4. **A person at intake who is named in the complaint: closed** (R-25; fourth open register, R-02, The Board, 11 December 2026): a holder named in the complaint never takes it. When every holder of the role is named, the complaint concerns Management Team members: the Corporate secretary receives it through management member complaint intake, an outside employee relations investigator engaged through Procurement investigates it, and the CEO and the CTO decide the outcome jointly, or the board where either is named (contract guarantee 14). "C-level executive" means one of the C-level executives (to start, the CEO and the CTO) (mgmt4-049).
5. **Complaint or disagreement.** Peer disagreements are offered conflict coaching (steward survey Human Resources 5). No rule says who decides that a matter is a disagreement, and no context-map row links Employment & separation with Conflict coaching & advice (listed in the knock-on notes).
6. **A withdrawn complaint**: what happens is not recorded.
7. **Retention**: how long a complaint record is kept, and under which records rule (Business Support's Records management & retention is not linked).
8. **When protection starts: closed** (steward survey Human Resources 5): at intake, once. What the complainant is told at intake about protection is not recorded.
9. **Law** (US federal and the states involved, which are not listed; then Canada): any duty on receiving or keeping a conduct or wage complaint, and any protection for the person who raises it, is not in the RAG.
10. No state model is written: the states of a complaint are not defined.
11. **Closed** (Team Management 8 and 9): a complaint or concern about the whole Management Team is received here, and one about someone working in Governance comes here from the Management Team and is handled as a report about Governance; a C-level subject goes to the board. **Closed** (Product Team Management 14): a complaint raised in Business Support's conflict coaching is brought by the person, except where law puts the employer on notice. Which law does so (US federal and state; Canada) is not in the RAG.
