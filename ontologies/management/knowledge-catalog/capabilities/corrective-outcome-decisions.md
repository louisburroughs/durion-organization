---
id: mgmt:catalog/capability/corrective-outcome-decisions
status: draft
steward: TBD
version: 0.1.0
graph_nodes: [mgmt:capability/corrective-outcome-decisions]
sources:
  - ontologies/management/domain-models/domain-map.md (Human Resources, Employment & separation; Governance; Decisions from review, "Who owns employee relations ...?", "Who decides the outcome of a complaint about a Management Team member?", "How do the executives fit a Management Team that decides by consensus?", "Where does investigating a complaint about a Management Team member sit?", "Can a Management Team member's complaint be investigated from inside?", "Who sets the code of conduct ...?")
  - "ontologies/management/domain-models/context-map.md (Governance to Employment & separation: code of conduct; complaints about Management Team members, for investigation)"
  - ontologies/management/domain-models/journey-map.md (mgmt:journey/payroll-run; mgmt:journey/wage-complaint; mgmt:journey/conduct-complaint; mgmt:journey/termination; mgmt:journey/management-member-complaint; mgmt:journey/suspected-financial-fraud)
  - ontologies/management/knowledge-graph/graph.yaml
  - mgmt:catalog/invariant/only-management-ends-employment
  - mgmt:catalog/capability/termination-decision
  - mgmt:catalog/capability/payroll-processing
  - ontologies/management/domain-models/decisions-steward-survey.md (Human Resources 5)
  - ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (mgmt2-033)
---

# Corrective outcome decisions

Decides and applies the outcome of an investigated complaint where it falls short of termination.

**Scope of this draft.** Written for the journey *Running a payroll* (`mgmt:journey/payroll-run`), where the capability supplies the corrections of pay that a pay run collects (stage 2). Deciding the outcome of a conduct or wage complaint is stated as far as the recorded decisions go.

No law is stated here. The RAG holds no source on the correction of unpaid wages, on discipline or on the protection of a person who complains, in the US (federal or any state) or in Canada. See Open questions.

## Where it sits

Employment & separation subdomain, Human Resources domain, Management Team (Management domain map, Employment & separation row: "employee relations (receiving conduct and wage complaints, investigating them and deciding outcomes short of termination)"; Decisions from review, "Who owns employee relations ...?"). A subdomain says where the responsibility lives; it does not act, and it does not say who decides.

From the graph's `relates_to` edges: the correction of pay where a wage complaint is upheld is carried out in Payroll & benefits; protection and support continue after the outcome in Organizational well-being.

## Roles

Candidates from the graph; none is agreed.

- Accountable in the graph: Employee relations investigator (`mgmt:role/employee-relations-investigator`). Since steward survey Human Resources 5, someone other than the investigator decides the outcome, so the investigator cannot be the deciding role. The Employment and separation officer (`mgmt:role/employment-and-separation-officer`) decides, never on a case it investigated or is named in; for Management Team members the CEO and CTO or the board (third open register, R-21, mgmt3-098, The Board, 10 December 2026). The graph's accountable role is to change to it (steward).
- Contributing: Payroll and benefits administrator ("Correction of pay where a wage complaint is upheld"); Well-being and safety coordinator ("Continued protection and support after the outcome").
- For a complaint about a Management Team member, the Chief executive officer, the Chief technology officer and the Board member are the roles at the decision on the outcome (`mgmt:journey/management-member-complaint`, stage 5).

## How it is done

Candidate. Mode: human-only. Provider: in-house. Reason given in the graph: deciding a consequence for a person's conduct is an accountable judgement that a person must make and own.

## Starts when

A complaint has been investigated and its findings are ready for an outcome (`mgmt:journey/conduct-complaint`, stage 5; `mgmt:journey/wage-complaint`, stage 4). In `mgmt:journey/payroll-run`, stage 2: a pay period closes and the corrections of pay that outcomes have produced are collected.

## Ends when

The outcome is decided, recorded and applied (`mgmt:journey/conduct-complaint`, outcome: "an outcome is decided and applied"). Where a wage complaint is upheld: the correction of pay has been passed to Payroll & benefits for the pay run (`mgmt:journey/wage-complaint`, stage 5; `mgmt:journey/payroll-run`, stage 2). Where the outcome would be termination: the case has been referred for a termination decision (`mgmt:journey/conduct-complaint`, leads to; `mgmt:journey/termination`, stage 1).

## Exceptions

Settled by recorded decisions:

- An outcome here is short of termination. The decision to terminate employment is reserved to the Management Team and is its own capability ([Only the Management Team ends employment](../invariants/only-management-ends-employment.md); [Termination decision](termination-decision.md)).
- The outcome of a complaint about a Management Team member is decided by the C-level executives for a member below C-level and by the board for a C-level executive (Decisions from review). It is the one entry named so far on Governance's list of decisions that belong to the CEO or the CTO.
- A complaint about a C-level executive is investigated by an external investigator managed by the board; nobody investigates a complaint about themselves (Decisions from review).
- Conduct is measured against the code of conduct that Governance sets (Decisions from review, "Who sets the code of conduct ...?"; context-map row "Code of conduct").
- Someone other than the person who investigated the complaint decides its outcome (steward survey Human Resources 5).
- **Findings of an outside fraud investigation** (open register-2 mgmt2-033, with mgmt2-022 and mgmt2-032): the outside investigation that Compliance has made of suspected fraud implicating someone in Accounting & financial reporting (`mgmt:capability/controller-fraud-outside-investigation`) stays apart from Human Resources' own investigation. Its findings that concern an employee reach Employment & separation from Compliance on the context-map row of mgmt2-022, and the conduct outcome is decided here on them: an outcome short of termination, or a referral to the Management Team's reserved termination decision through `mgmt:journey/termination`. Human Resources does not re-investigate the same facts and does not instruct or join the outside investigator, and the investigator does not decide employment.

Not settled; each is an open question:

- Which role decides the outcome of a complaint that is not about a Management Team member, other than the investigator.
- Which outcomes may be decided, and on what grounds.
- What the person who complained, the person complained about and that person's team are told.
- What a correction of pay holds and by when it is paid.
- Whether an outcome can be challenged.
- "How a C-level executive steps out of a decision about a peer is not modelled" (gap, `mgmt:journey/management-member-complaint`, stage 5).

## Rules it depends on

- [Only the Management Team ends employment](../invariants/only-management-ends-employment.md) (Management Team, draft): no outcome here ends employment.
- The decisions on employee relations, on the outcome of a complaint about a Management Team member and on the code of conduct (Management domain map, Decisions from review). Recorded; no catalog rule.
- "Personal data stays inside this domain" (Management domain map, Human Resources). Recorded; no catalog entry. Findings and outcomes are personal data. The outcome of a complaint about a Management Team member is decided by executives or the board, whose authority Governance records in another domain; how the two statements fit is not recorded.

## Used by

- `mgmt:journey/payroll-run`, stage 2, "Collection of pay changes, bonuses and corrections".
- `mgmt:journey/wage-complaint`, stages 4 and 5; `mgmt:journey/conduct-complaint`, stage 5; `mgmt:journey/termination`, stage 1; `mgmt:journey/management-member-complaint`, stage 5; `mgmt:journey/suspected-financial-fraud`, stage 5.

This entry was written for the first journey; the others are listed from the graph and the journey map and not covered in detail.

## Specification

[`../specifications/corrective-outcome-decisions.feature`](../specifications/corrective-outcome-decisions.feature)

## Contract

[`../contracts/corrective-outcome-decisions.md`](../contracts/corrective-outcome-decisions.md) (draft)

## Open questions

1. **Closed** (steward survey Human Resources 5; third open register, R-21): the Employment and separation officer decides, never on a case it investigated or is named in; for Management Team members the CEO and CTO or the board. *Closed* (fourth open register, R-02): when every holder of the Employment and separation officer role is named in the complaint, the CEO and the CTO decide jointly, or the board where either is named (contract guarantee 9).
2. Which outcomes exist short of termination, and on what grounds each may be decided. Nothing is recorded, so no specification scenario names an outcome other than a correction of pay.
3. What a correction of pay holds, how it is calculated and by when it must be paid. US federal and state wage law and Canadian law on unpaid wages are not in the RAG.
4. Whether a complaint that is not upheld has an outcome that is recorded here.
5. What the person who complained, the person complained about and that person's team are told of an outcome. A team learns nothing on this entry.
6. How the findings about a Management Team member reach the C-level executives or the board, and how their decision comes back to be applied. No context-map row carries either. Whether this capability applies an outcome the board decided about a C-level executive is not recorded.
7. Whether the outcome of a complaint about a Management Team member, when it is the end of employment, is the termination decision or comes before it (termination decision entry, Exceptions).
8. **Closed** (fourth open register, R-02; fifth open register, mgmt5-020): when the person who would decide the outcome is named in the complaint, a holder of the role who is not named decides; when every holder is named, the CEO and the CTO decide jointly, or the board where either is named. A holder who made or approved the pay decision a wage complaint is about decides as if named in it, whether or not the complaint names that holder (contract guarantee 9).
9. Whether an outcome can be challenged, and where.
10. In `mgmt:journey/suspected-financial-fraud`, stage 5, the Employment and separation officer is the role beside this capability, not the investigator. **Closed for the outside-investigation branch** (open register-2 mgmt2-033): the findings come from Compliance, and the outcome is decided here without re-investigating (Exceptions). **Closed for the main branch** (Confirmation 20; Q-025, second confirmation cycle, 10 December 2026): findings of the investigation in Accounting & financial reporting (nobody there implicated) reach this capability on the row Accounting & financial reporting to Employment & separation and are taken as given in the same way; that row's cross-domain contract is not yet written (exposed side: Finance & Investor Relations).
11. Complaint intake, complaint investigation and complainant protection and support have no catalog entry yet, so the inputs from them rest on the graph and the journey map only.
12. No state model is written: the states of a complaint and its outcome are not defined.
