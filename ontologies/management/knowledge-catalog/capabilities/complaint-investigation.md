---
id: mgmt:catalog/capability/complaint-investigation
status: accepted
steward: mgmt:role/employee-relations-investigator
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [mgmt:capability/complaint-investigation]
sources:
  - ontologies/management/domain-models/domain-map.md (Human Resources, Employment & separation; Governance; Decisions from review, "Who owns employee relations ...?", "Who sets the code of conduct ...?", "Who handles a complaint about a Management Team member?", "Who decides the outcome of a complaint about a Management Team member?", "Where does investigating a complaint about a Management Team member sit?", "Can a Management Team member's complaint be investigated from inside?")
  - "ontologies/management/domain-models/context-map.md (section 1, Governance to Employment & separation: code of conduct; complaints about Management Team members, for investigation; Other parties, Board of directors & advisors)"
  - ontologies/management/domain-models/journey-map.md (mgmt:journey/management-member-complaint; mgmt:journey/conduct-complaint; mgmt:journey/wage-complaint; mgmt:journey/management-member-complaint-investigation; mgmt:journey/governance-report-handling)
  - ontologies/management/knowledge-graph/graph.yaml
  - mgmt:catalog/policy/code-of-conduct-and-conflict-of-interest-rule-set-in-governance
  - mgmt:catalog/contract/governance-to-employment-separation-code-of-conduct
  - mgmt:catalog/capability/corrective-outcome-decisions
  - mgmt:catalog/capability/termination-decision
  - ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (mgmt2-033)
---

# Complaint investigation

Investigates conduct and wage complaints, and complaints about Management Team members other than C-level executives, whose complaints go to an external investigator managed by the board, and establishes what happened, with nobody investigating a complaint about themselves.

**Scope of this draft.** Written for the journey *Handling a complaint about a Management Team member* (`mgmt:journey/management-member-complaint`, stage 4, "Investigation"). Conduct and wage complaints and reports about Governance are stated as far as the recorded decisions go.

No law is stated here. The RAG holds no source on how a workplace complaint must be investigated, on the records an investigation keeps, or on protection against retaliation, in the US (federal or any state) or in Canada. See Open questions.

## Where it sits

Employment & separation subdomain, Human Resources domain, Management Team (Management domain map, Employment & separation row: "employee relations (receiving conduct and wage complaints, investigating them ...)", "Its employee relations work includes reports about Governance", "investigating a complaint about a Management Team member unless the complaint is about a C-level executive"; Decisions from review, "Where does investigating a complaint about a Management Team member sit?"). A subdomain says where the responsibility lives; it does not act.

From the graph's `relates_to` edges: Compliance is the "source of the employment rules an investigation works under"; Payroll & benefits the "source of pay records for wage complaints"; Governance the "source of the code of conduct investigations use; passing on of the complaints received there about Management Team members; the link to the board, which manages the external investigator for a complaint about a C-level executive".

## Roles

- Accountable: Employee relations investigator (`mgmt:role/employee-relations-investigator`).
- Contributing: Payroll and benefits administrator (`mgmt:role/payroll-and-benefits-administrator`): "Pay and time records for wage complaints".
- Contributing: Outside employee relations investigator (`mgmt:role/outside-employee-relations-investigator`): investigates when every holder of the Employee relations investigator role is the subject or is named (R-02).
- In `mgmt:journey/conduct-complaint`, stage 4, the Governance rules steward and the Compliance officer are also at the stage "Investigation under the code of conduct".

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate. Mode: AI-assisted. Provider: in-house. Reason given in the graph: interviews, credibility and findings need a person's judgement and confidentiality; AI helps organise evidence and draft the record.

## Starts when

A complaint is passed on for investigation: for a complaint about a Management Team member below C-level, from Governance, where it was received (context-map row "Complaints about Management Team members, for investigation"; `mgmt:journey/management-member-complaint`, stages 3 and 4); otherwise from complaint intake or governance report handling, both in Employment & separation.

## Ends when

The findings are recorded, including whether the complaint is upheld (glossary, "Investigation findings"), and are ready for the decision on the outcome: in Employment & separation for a conduct or wage complaint (`mgmt:capability/corrective-outcome-decisions`), or by the C-level executives for a complaint about a Management Team member below C-level (`mgmt:journey/management-member-complaint`, stage 5; `mgmt:journey/management-member-complaint-investigation`, stage 5).

## Exceptions

Settled by recorded decisions:

- **Nobody investigates a complaint about themselves** (Decisions from review, "Can a Management Team member's complaint be investigated from inside?").
- **A complaint about a C-level executive is not investigated here.** It is investigated by an external investigator managed by the board (same decision; "Where does investigating a complaint about a Management Team member sit?"; context map, Board of directors & advisors).
- **Conduct is measured against the code of conduct Governance sets** ([The code of conduct and the conflict-of-interest rule are set in Governance](../policies/code-of-conduct-and-conflict-of-interest-rule-set-in-governance.md), point 3; [cross-domain contract](../contracts/governance-to-employment-separation-code-of-conduct.md)).
- **The investigation does not decide the outcome of a complaint about a Management Team member.** The C-level executives decide for a member below C-level and the board for a C-level executive (Decisions from review).
- Further special cases are not modelled (Decisions from review; journey gap at stage 4).
- **When every holder of the Employee relations investigator role is the subject or is named**, the Outside employee relations investigator investigates (fourth open register, R-02).

Not settled; each is an open question:

- How the findings reach the C-level executives (no context-map row).
- How a wage complaint is investigated when the payroll administrator's own calculation is in question (`mgmt:journey/wage-complaint`, stage 3 gap).
- What an investigation must do, how long it may take, and what the people concerned are told.

## Rules it depends on

- [The code of conduct and the conflict-of-interest rule are set in Governance and applied by every team](../policies/code-of-conduct-and-conflict-of-interest-rule-set-in-governance.md) (Management Team, draft): conduct is measured against Governance's code.
- [People risk is reported in aggregate only](../policies/people-risk-reported-in-aggregate-only.md) (Management Team, draft), point 2: what the findings are made from stays in Human Resources.
- The decisions on investigating complaints about Management Team members (Decisions from review). Recorded; no catalog rule.
- The conflict-of-interest rule Governance sets is recorded "for consensus decisions"; whether it governs who investigates is not recorded (open question 7).

## Used by

- `mgmt:journey/management-member-complaint`, stage 4, "Investigation".
- `mgmt:journey/conduct-complaint`, stage 4; `mgmt:journey/wage-complaint`, stage 3; `mgmt:journey/management-member-complaint-investigation`, stages 1, 2, 4 and 5; `mgmt:journey/governance-report-handling`, stage 4.

## Specification

[`../specifications/complaint-investigation.feature`](../specifications/complaint-investigation.feature)

## Contract

[`../contracts/complaint-investigation.md`](../contracts/complaint-investigation.md) (draft)

## Open questions

1. **Closed** (fourth open register, R-02, The Board, 11 December 2026): who investigates when the person holding the Employee relations investigator role is the subject of the complaint. A holder who is not named investigates; when every holder is named, a new candidate role, the outside employee relations investigator (an outside firm engaged through Procurement, reporting only to the deciding role), investigates, and the CEO and the CTO decide the outcome jointly, or the board where either is named (contract guarantee 9). The role is in the graph; the stage-2 gap of `mgmt:journey/management-member-complaint-investigation` closes with the route of mgmt5-017 and mgmt5-018: Employment & separation asks Procurement to engage the firm at stage 2, and the firm passes its findings to the deciding role only (fifth open register). "C-level executive" means one of the C-level executives (to start, the CEO and the CTO) (mgmt4-049).
2. How the findings about a Management Team member below C-level reach the C-level executives, and in what form. No context-map row carries them from Employment & separation; the journey `mgmt:journey/management-member-complaint-investigation`, stage 5, names the hand-over. Reported, not invented.
3. How the employment rules an investigation works under reach it from Compliance. The graph relates the capability to Compliance, but no context-map row runs from Compliance to Employment & separation.
4. Nobody investigating their own work in a wage complaint, when the payroll administrator's own calculation is in question (`mgmt:journey/wage-complaint`, stage 3 gap).
5. What the person who complained, the person complained about and that person's team are told during and at the end of an investigation. Not recorded.
6. What an investigation must contain (interviews, evidence, a standard of proof) and how long it may take. Nothing recorded; US federal and state law and Canadian law on workplace investigations are not in the RAG.
7. Whether checking that no investigator has a personal stake is part of Governance's conflict-of-interest rule, a capability of its own, or this capability's own check (`mgmt:journey/management-member-complaint-investigation`, stage 2 uses `mgmt:capability/conflict-of-interest-rule-setting`; question already raised in `ontologies/management/domain-models/reviews/operating-rule-revision.md`).
8. Which text of the code applies when it changes during an investigation (`mgmt.undecided.code-of-conduct-changed-during-investigation`).
9. How an investigation that involves an employee joins a financial fraud investigation (`mgmt:catalog/capability/financial-fraud-investigation`, open question 2). **Closed for the outside investigation** (open register-2 mgmt2-033): Compliance's outside investigation of suspected fraud implicating someone in Accounting & financial reporting (`mgmt:capability/controller-fraud-outside-investigation`) stays apart from this capability; its findings go to Employment & separation, which decides any conduct outcome on them in `mgmt:capability/corrective-outcome-decisions` without a second investigation here, and this capability neither instructs nor joins the outside investigator. Whether a complaint investigation joins the main-branch investigation in Accounting & financial reporting is not covered here.
10. No state model is written: the states of an investigation are not defined.
