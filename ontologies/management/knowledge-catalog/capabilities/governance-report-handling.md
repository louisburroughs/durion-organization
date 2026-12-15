---
id: mgmt:catalog/capability/governance-report-handling
status: accepted
steward: mgmt:role/employee-relations-investigator
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [mgmt:capability/governance-report-handling]
sources:
  - ontologies/management/knowledge-graph/graph.yaml
  - ontologies/management/domain-models/domain-map.md (Human Resources, Employment & separation row, "Its employee relations work includes reports about Governance"; Governance row; Decisions from review, "Who handles a complaint about a Management Team member?", "Who decides the outcome of a complaint about a Management Team member?", "Where does investigating a complaint about a Management Team member sit?", "Can a Management Team member's complaint be investigated from inside?", "Who sets the code of conduct ...?"; open question 7)
  - ontologies/management/domain-models/context-map.md (section 1, Governance to Employment & separation, "Code of conduct"; section 2, Human Resources shared kernel, "Personal data stays inside this domain"; section 3, Board of directors & advisors)
  - ontologies/management/domain-models/journey-map.md (mgmt:journey/governance-report-handling; mgmt:journey/management-member-complaint, stage 1 gap)
  - mgmt:catalog/policy/complaints-about-management-team-members-received-in-governance
  - mgmt:catalog/policy/code-of-conduct-and-conflict-of-interest-rule-set-in-governance
  - mgmt:catalog/policy/people-risk-reported-in-aggregate-only
  - mgmt:catalog/capability/management-member-complaint-intake
  - mgmt:catalog/capability/complaint-investigation
  - mgmt:catalog/capability/complainant-protection-and-support
  - mgmt:catalog/capability/board-reporting
  - ontologies/management/domain-models/decisions-steward-survey.md (Human Resources 5)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (mgmt-030)
---

# Governance report handling

Receives reports about Governance and investigates them, other than a report about a C-level executive, which goes to an external investigator managed by the board, so that a complaint about Governance is not handled in Governance itself, and passes the findings to whoever decides the outcome for a Management Team member.

*Proposed:* in this draft the capability receives the report, routes it (to the board, or to investigation here), hands the person reporting over for protection and passes the findings on; the investigation work itself is recorded in `mgmt:capability/complaint-investigation`, whose contract already names governance report handling as one of its sources (its precondition 1). This split is a shape, not a decision (Open questions, 6).

No law is stated here. The RAG holds no source on protection for a person who reports a concern about the people who run a company, in the US (federal or any state) or in Canada (federal or provincial). See Open questions.

## Where it sits

Employment & separation subdomain, Human Resources domain, Management Team. Domain map, Employment & separation row: "Its employee relations work includes reports about Governance". Decisions from review: "**Governance** takes complaints about Management Team members. **Human Resources** takes reports about Governance." Later decisions (steward survey Strategy & Governance 14 and Human Resources 5; open register mgmt-030): Human Resources takes a complaint about someone working in Governance; Governance receives every other complaint about a Management Team member, through the Corporate secretary role; a mixed complaint goes wholly to the board. A subdomain says where the responsibility lives; it does not act.

From the graph's `relates_to` edges:

- **Governance**: "the subject of the report; intake of complaints about every other Management Team member".
- **Organizational well-being**: "protection and support for the person who made the report". Inside Human Resources (shared kernel); no cross-domain contract is needed.

The board is an external party connected to Governance through an anti-corruption layer (context map, section 3: "complaints about a C-level executive, for which the board manages an external investigator"). No context-map row connects Employment & separation to the board.

## Roles

- **Accountable:** Employee relations investigator (`mgmt:role/employee-relations-investigator`).
- **Contributing:** Well-being and safety coordinator (`mgmt:role/well-being-and-safety-coordinator`), "Protection and support of the person reporting".
- **Contributing:** Outside employee relations investigator (`mgmt:role/outside-employee-relations-investigator`): investigates when every holder of the Employee relations investigator role is the subject or is named (R-02).
- **In the journey:** at stage 2 the Corporate secretary (`mgmt:role/corporate-secretary`) and the Board member (`mgmt:role/board-member`); at stage 5 the Chief executive officer (`mgmt:role/chief-executive-officer`) and the Chief technology officer (`mgmt:role/chief-technology-officer`).

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate, from the graph. Mode: **AI-assisted**. Provider: **in-house**. Reason given there: "Investigating a report about Governance needs an independent, trusted person and strict confidentiality; AI only helps with the record."

## Starts when

Someone reports a concern about Governance or a person acting in it (journey trigger), and the report reaches Human Resources: brought directly, or pointed there by Governance, which does not receive it (`mgmt:catalog/contract/management-member-complaint-intake`, guarantee 4).

## Ends when

One of:

- For a report not about a C-level executive: the findings have been passed to whoever decides the outcome (journey stage 5, "Passing of findings to the decision-maker"). How they are passed is not agreed (Open questions, 3).
- For a report about a C-level executive: the report has gone to the board, which manages an external investigator (graph description; Decisions from review). How it reaches the board is not decided (Open questions, 2).

## Exceptions

Settled by a source:

- **A report about Governance is not received, investigated or decided in Governance** (graph description, "so that a complaint about Governance is not handled in Governance itself"; [policy](../policies/complaints-about-management-team-members-received-in-governance.md), item 2).
- **A report about a C-level executive is not investigated here.** It goes to an external investigator managed by the board, which decides the outcome (graph description; policy, items 4 and 5).
- **Nobody investigates a complaint about themselves** (Decisions from review, "Can a Management Team member's complaint be investigated from inside?"; policy, item 6).
- **The findings decide nothing here.** For a Management Team member below C-level the C-level executives decide the outcome (Decisions from review, "Who decides the outcome ...?").
- **A matter that is not a report about Governance** is not handled here: a complaint about another Management Team member is received in Governance (policy, item 1), and a complaint about someone who is not a Management Team member in complaint intake (graph description of `mgmt:capability/complaint-intake`).
- **Nothing about the individuals leaves Human Resources** except the findings for the decision on the outcome (context map, Human Resources shared kernel; [People risk is reported in aggregate only](../policies/people-risk-reported-in-aggregate-only.md)).
- **A complaint about a member of Governance is a report about Governance** and is received here, not in Governance (steward survey Human Resources 5).
- **A report about a C-level executive goes to the board** (steward survey Human Resources 5). The person reporting is protected from intake, once.
- **Someone other than the investigator decides the outcome** (steward survey Human Resources 5).
- **When every holder of the Employee relations investigator role is the subject or is named**, the Outside employee relations investigator investigates (fourth open register, R-02).

Not settled; each is an open question:

- By which route a report about a C-level executive reaches the board without passing through Governance, which keeps the board link (journey stage 2 gap). The survey option behind the decision proposed a new row; none is in the context map.
- Who decides the outcome of a report about Governance that is not about one Management Team member below C-level (Open questions, 4).

## Rules it depends on

- [Complaints about Management Team members are received in Governance](../policies/complaints-about-management-team-members-received-in-governance.md) (Management Team, draft): items 2, 4, 5 and 6.
- [The code of conduct and the conflict-of-interest rule are set in Governance](../policies/code-of-conduct-and-conflict-of-interest-rule-set-in-governance.md) (Management Team, draft): conduct is measured against Governance's code, also when the report is about Governance (Open questions, 5).
- [People risk is reported in aggregate only](../policies/people-risk-reported-in-aggregate-only.md) (Management Team, draft): what the report and the findings are made from stays in Human Resources.
- No external constraint is linked: the law on protecting a person who reports (US federal and the states involved, which are not listed; then Canada) is not in the RAG.

## Used by

- `mgmt:journey/governance-report-handling`, stage 1 "Receipt of the report", stage 2 "Routing of a report about a C-level executive to the board", stage 4 "Investigation" and stage 5 "Passing of findings to the decision-maker".

## Personal data

A report about Governance is personal data about at least the person reporting and the person it concerns. Both are named by kind only; the report, the routing and the findings are held in Employment & separation (Human Resources shared kernel), and the protection record in Organizational well-being.

## Specification

[`../specifications/governance-report-handling.feature`](../specifications/governance-report-handling.feature)

## Contract

[`../contracts/governance-report-handling.md`](../contracts/governance-report-handling.md) (draft)

## Open questions

1. **Closed** (steward survey Human Resources 5): a complaint about a member of Governance is a report about Governance and starts here. Governance's own intake (`mgmt:capability/management-member-complaint-intake`) needs the same carve-out (listed for `mgmt-strategy-governance` in the knock-on notes).
2. **How a report about a C-level executive reaches the board** without passing through Governance, which keeps the board link (journey stage 2 gap). No context-map row runs from Employment & separation to the board; the only route recorded is the board's link to Governance (context map, section 3).
3. **How the findings reach the C-level executives.** No context-map row carries them from Employment & separation (same question as `mgmt:catalog/capability/complaint-investigation`, open question 2).
4. **Who decides the outcome** of a report about Governance as a function (its rules, a decision it took) rather than about one Management Team member below C-level. Only the deciders for complaints about Management Team members are recorded.
5. **A report about the code of conduct or the conflict-of-interest rule themselves**: investigations measure conduct against the code Governance sets; what applies when the report questions that code is not recorded.
6. **Whether this capability or complaint investigation carries the investigation** of a report about Governance. The graph gives both at stage 4 and describes both as investigating; this draft proposes that the investigation is recorded in complaint investigation.
7. **Who receives the report** inside Employment & separation, and how it passes to investigation (role question, parked: Management domain map, open question 7).
8. **What a report holds, a withdrawn report, and what the person reporting and the person concerned are told.** Not recorded.
9. **Law** (US federal and the states involved, which are not listed; then where Canada differs): any protection for a person who reports a concern about the people who run the company, and any rule on how such a report is received, kept or investigated. Not in the RAG.
