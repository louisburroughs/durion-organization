---
id: mgmt:catalog/contract/corrective-outcome-decisions
status: accepted
steward: mgmt:role/employment-and-separation-officer
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: mgmt:capability/corrective-outcome-decisions
graph_nodes: [mgmt:capability/corrective-outcome-decisions]
sources:
  - mgmt:catalog/capability/corrective-outcome-decisions
  - mgmt:catalog/specification/corrective-outcome-decisions
  - mgmt:catalog/invariant/only-management-ends-employment
  - mgmt:catalog/contract/termination-decision
  - mgmt:catalog/contract/payroll-processing
  - ontologies/management/domain-models/domain-map.md
  - ontologies/management/domain-models/context-map.md
  - ontologies/management/domain-models/journey-map.md
  - ontologies/management/knowledge-graph/graph.yaml
  - ontologies/management/domain-models/decisions-steward-survey.md (Human Resources 5)
  - ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (mgmt2-033)
  - ontologies/management/domain-models/reviews/open-register-2/CONFIRMATIONS.md (16, 20)
  - ontologies/management/domain-models/reviews/open-register-4/FINAL-SET.md (mgmt4-049; R-02)
  - ontologies/management/domain-models/reviews/open-register-3/FINAL-SET.md (R-21, mgmt3-098)
  - ontologies/management/domain-models/reviews/open-register-5/FINAL-SET.md (mgmt5-020)
---

# Corrective outcome decisions: capability contract

Promises a person whose complaint was investigated, and the person it concerns, that the outcome is decided by a person, recorded, and never ends anyone's employment; and promises payroll that a correction of pay from an upheld wage complaint is passed on to be collected for a pay run. For a complaint that is not about a Management Team member, the outcome is decided by someone other than the investigator (steward survey Human Resources 5); the Employment and separation officer decides it (guarantee 9; R-21). Which outcomes exist is not decided.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The investigation findings | What the investigation of the complaint found, and whether the complaint is upheld | Complaint investigation (Employment & separation); held there | yes | always |
| Findings of an outside fraud investigation that concern an employee | What the outside investigator found about an employee, for any conduct outcome (only what Employment & separation must act on) | Compliance (Risk & Compliance), on the context-map row Compliance to Employment & separation (open register-2 mgmt2-022), Employment & separation being one of the readers of the findings for whom Confirmation 20 (10 December 2026) has a row drawn | yes | when an outside investigation of suspected fraud implicating someone in Accounting & financial reporting has closed with findings about an employee (mgmt2-032, mgmt2-033) |
| Findings of a fraud investigation in Accounting & financial reporting that concern an employee | What the investigation on the main branch of `mgmt:journey/suspected-financial-fraud` (nobody in Accounting & financial reporting implicated) found about an employee, for any conduct outcome (only what Employment & separation must act on) | Accounting & financial reporting (`mgmt:capability/financial-fraud-investigation`), on the context-map row Accounting & financial reporting to Employment & separation (Confirmation 20; Q-025, second confirmation cycle, 10 December 2026). Cross-domain contract: [`accounting-financial-reporting-to-employment-separation-fraud-findings-about-an-employee`](accounting-financial-reporting-to-employment-separation-fraud-findings-about-an-employee.md) | yes | when the main-branch investigation has closed with findings about an employee |
| Whom the complaint is about | Whether the person is a Management Team member, and whether a C-level executive | Complaint investigation (Employment & separation) | yes | always |
| The outcome decided by the C-level executives or the board | The decision on a complaint about a Management Team member. Open: no context-map row carries it (entry, open question 6) | Chief executive officer, Chief technology officer or Board member; the list of their decisions is kept in Governance | yes | when the complaint is about a Management Team member |
| The outcome decided by a person | The decision on any other complaint, by someone other than the investigator (steward survey Human Resources 5) | Employment and separation officer (`mgmt:role/employment-and-separation-officer`; R-21), never a holder who investigated the complaint or is named in it | yes | when the complaint is not about a Management Team member |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The corrective outcome | The outcome decided on the complaint, short of termination. Open: which outcomes exist (entry, open question 2) | Employment & separation; held there | yes |
| The correction of pay | That an employee's pay is to be corrected after an upheld wage complaint. Open: what it holds and by when it is paid (entry, open question 3) | Payroll and benefits administrator (Payroll & benefits) | yes |
| That an outcome has been reached | A fact about the complaint, so that protection and support continue. Open: which facts pass | Well-being and safety coordinator (Organizational well-being) | yes |
| The case referred for a termination decision | That the findings may warrant ending employment | Termination decision (Employment & separation) | yes |
| *Proposed.* What the people concerned and the team are told | Open (entry, open question 5) | Open | Open |

## Preconditions

1. The complaint has been investigated and its findings are recorded (`mgmt:capability/complaint-investigation`; "The outcome of an investigated complaint is decided by a person and recorded"); or the findings of a fraud investigation that concern an employee have reached Employment & separation, from Compliance on the outside-investigation branch or from Accounting & financial reporting on the main branch (guarantee 8; open register-2 mgmt2-033; Confirmation 20; Q-025).
2. Where the complaint is about a Management Team member: the outcome has been decided by the C-level executives for a member below C-level, or by the board for a C-level executive (Management domain map, Decisions from review; the two scenarios on Management Team members).
3. Where a correction of pay is passed on: the wage complaint is upheld and an outcome is recorded ("An upheld wage complaint leads to a correction of pay in a pay run").

## Guarantees

1. The outcome is decided by a person and *Proposed:* never by an AI agent, and it is recorded in Employment & separation ("The outcome of an investigated complaint is decided by a person and recorded"; graph mode, human-only).
2. No outcome here ends employment. Where the findings may warrant it, the case is referred for a termination decision and nothing else changes the person's employment ("An outcome short of termination never ends employment"; invariant).
3. Where a wage complaint is upheld, the correction of pay is passed to Payroll & benefits to be collected for a pay run. This capability calculates no pay and pays nothing ("An upheld wage complaint leads to a correction of pay in a pay run").
4. For a complaint about a Management Team member, the outcome recorded and applied is the one the C-level executives decided for a member below C-level, or the board decided for a C-level executive. The Employee relations investigator does not decide it (the two scenarios on Management Team members; Decisions from review).
5. Organizational well-being is told that an outcome has been reached, so that protection and support for the person who raised the complaint continue ("The outcome of an investigated complaint is decided by a person and recorded"; graph edge "continued protection and support after the outcome").
6. The findings and the outcome are not passed to a team or to another domain on this contract (entry, Rules it depends on: "Personal data stays inside this domain"; no scenario; the route to the executives and the board is open).
7. The person who decides an outcome is never the person who investigated the complaint ("The investigator does not decide the outcome"; steward survey Human Resources 5).
8. Findings of an outside fraud investigation (`mgmt:capability/controller-fraud-outside-investigation`, Compliance) that concern an employee are acted on here without a second investigation: Employment & separation decides any conduct outcome on them, short of termination, or refers the case to the reserved termination decision through `mgmt:journey/termination` (guarantee 2). Human Resources does not re-investigate the same facts and does not instruct or join the outside investigator; the investigator decides nothing about employment ("Findings of an outside fraud investigation are acted on without re-investigating"; open register-2 mgmt2-033, with mgmt2-022 and mgmt2-032). The same holds for the findings of the main-branch investigation in Accounting & financial reporting (`mgmt:capability/financial-fraud-investigation`), taken as given (Confirmation 20; Q-025, second confirmation cycle, 10 December 2026).
9. For a complaint not about a Management Team member, the outcome is decided by the Employment and separation officer (`mgmt:role/employment-and-separation-officer`), never on a case that person investigated or is named in. For a Management Team member, the CEO and the CTO decide, or the board (guarantee 4) (third open register, R-21, mgmt3-098, The Board, 10 December 2026). When a holder of the Employment and separation officer role is named in the complaint, a holder who is not named decides. When every holder of the role is named, the complaint concerns Management Team members: the CEO and the CTO decide the outcome jointly (R-21), and the board where either of them is named; the investigation is by the outside employee relations investigator, who reports only to the deciding role (fourth open register, R-02, The Board, 11 December 2026; complaint investigation contract, guarantee 9). A holder of the Employment and separation officer role who made or approved the pay decision a wage complaint is about decides as if named in it, whether or not the complaint names that holder; the route above then applies unchanged (fifth open register, mgmt5-020, settled by consent).
10. **C-level executive**, in this contract, means one of the C-level executives (to start, the CEO and the CTO), so the route still works if the board adds a C-level role. A C-suite title held as a team member (decision of 6 December 2026) is not a C-level executive here: the CEO and the CTO decide the outcome of a complaint about its holder, as for any Management Team member (fourth open register, mgmt4-049, settled by consent; R-21).

## Error behaviour

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| No investigation findings are recorded for the complaint | `mgmt.not-ready.complaint-not-investigated` | No outcome is recorded | Has the complaint investigated (complaint investigation) |
| The outcome asked for would end the person's employment | `mgmt.not-permitted.outcome-would-end-employment` | The person remains an employee; no outcome is recorded (guarantee 2) | Refers the case for a termination decision |
| An outcome is recorded for a complaint about a Management Team member as decided by anyone other than the C-level executives or the board | `mgmt.not-permitted.management-member-outcome-decided-elsewhere` | No outcome is recorded (guarantee 4) | Puts the findings to the C-level executives, or to the board for a C-level executive |
| The complaint is about a Management Team member and the executives' or the board's decision is not yet made | `mgmt.not-ready.executive-or-board-outcome-not-decided` | No outcome is recorded or applied | Waits for the decision. Open: how the findings reach them (entry, open question 6) |
| An outcome of a complaint that is not about a Management Team member is to be recorded as decided by the person who investigated it | `mgmt.not-permitted.outcome-decided-by-investigator` (new; second open register, Confirmation 16) | No outcome is recorded (guarantee 7) | Puts the findings to someone other than the investigator. The Employment and separation officer decides (guarantee 9) |
| *Proposed.* Which outcomes may be decided, or on what grounds, is asked | `mgmt.undecided.corrective-outcomes-not-defined` | No list of outcomes is assumed | Stops and raises the open question (entry, open question 2) |
| *Proposed.* What a correction of pay holds, how it is calculated or by when it is paid is asked | `mgmt.undecided.pay-correction-content-and-timing` | The correction is passed on as decided; no amount, method or date is assumed | Stops and raises the open question (entry, open question 3) |
| A correction of pay is asked to be passed on and the wage complaint is not upheld, or no outcome is recorded | `mgmt.not-found.corrective-outcome-not-recorded` | Nothing is passed to Payroll & benefits | Has the outcome decided and recorded first |
| *Proposed.* What the person who complained, the person complained about or the team is told is asked | `mgmt.undecided.outcome-notice-to-people-concerned` | Nothing is passed to a team (guarantee 6) | Stops and raises the open question (entry, open question 5) |
| Every holder of the Employment and separation officer role is named in the complaint, or made or approved the pay decision it is about (mgmt5-020) | `mgmt.not-ready.executive-or-board-outcome-not-decided` (existing; replaces `mgmt.undecided.outcome-decider-named-in-complaint`, fourth open register, R-02) | No outcome is recorded by a named holder; the complaint concerns Management Team members (guarantee 9) | Puts the findings to the CEO and the CTO jointly, or to the board where either is named, and waits for their decision |

## Rules enforced

- `mgmt:catalog/invariant/only-management-ends-employment`: guarantee 2 and the second error row.
- The decision on employee relations (Management domain map, Decisions from review; no catalog rule): the outcome is decided and recorded in Employment & separation (guarantee 1) and protection continues in Organizational well-being (guarantee 5).
- The decisions on the outcome of a complaint about a Management Team member (Decisions from review; no catalog rule): precondition 2 and guarantee 4.
- "Personal data stays inside this domain" (Management domain map; no catalog entry): guarantee 6.

## Related capabilities

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| Corrective outcome decisions | precedes | Payroll processing (`mgmt:capability/payroll-processing`) | Guarantee 3: the correction of pay is collected before pay is calculated (`mgmt:journey/payroll-run`, stages 2 and 3; `mgmt:journey/wage-complaint`, stage 5). Order only: payroll processing's contract has no input for a correction yet |
| Corrective outcome decisions | parallel_with | Pay and reward decisions (`mgmt:capability/pay-and-reward-decisions`) | Both are in stage 2 of `mgmt:journey/payroll-run`; no source orders them |
| Corrective outcome decisions | parallel_with | Bonus payout (`mgmt:capability/bonus-payout`) | Same stage; no source orders them |
| Corrective outcome decisions | requires | Complaint investigation (`mgmt:capability/complaint-investigation`) | Precondition 1. Not a capability of this journey |
| Corrective outcome decisions | triggers | Termination decision (`mgmt:capability/termination-decision`) | Guarantee 2: a case that may warrant ending employment is referred (`mgmt:journey/termination`, stage 1). Not a capability of this journey |

## Links

- Capability entry: [`../capabilities/corrective-outcome-decisions.md`](../capabilities/corrective-outcome-decisions.md)
- Specification: [`../specifications/corrective-outcome-decisions.feature`](../specifications/corrective-outcome-decisions.feature)
- Rules: [`../invariants/only-management-ends-employment.md`](../invariants/only-management-ends-employment.md)
- Decisions: steward survey Human Resources 5; second open register mgmt2-022, mgmt2-032, mgmt2-033 and Confirmations 16 and 20; second confirmation cycle Q-025; third open register R-21; fourth open register R-02 and mgmt4-049; fifth open register mgmt5-020. Management domain map, Decisions from review: "Who owns employee relations ...?", "Who decides the outcome of a complaint about a Management Team member?", "How do the executives fit a Management Team that decides by consensus?", "Can a Management Team member's complaint be investigated from inside?"
- Cross-domain contracts it relies on: [`governance-to-employment-separation-code-of-conduct`](governance-to-employment-separation-code-of-conduct.md), [`governance-to-employment-separation-complaints-about-management-team-members`](governance-to-employment-separation-complaints-about-management-team-members.md) (Governance owns what they expose) and [`accounting-financial-reporting-to-employment-separation-fraud-findings-about-an-employee`](accounting-financial-reporting-to-employment-separation-fraud-findings-about-an-employee.md). No contract was found for the Compliance to Employment & separation row (mgmt2-022). No context-map row carries investigation findings to the executives or the board, or their decision back.

## Open questions

1. Who decides (entry, open question 1). Guarantees 1 and 7 say a person other than the investigator decides, not which role. Whether the investigator or someone else decides is settled (steward survey Human Resources 5), so `mgmt.undecided.corrective-outcome-decider` is no longer used here and its row is replaced by `mgmt.not-permitted.outcome-decided-by-investigator` (second open register, Confirmation 16, 10 December 2026); which role decides is a role question. *Settled (third open register, R-21):* the Employment and separation officer decides, never on a case it investigated or is named in; for Management Team members, the CEO and CTO or the board (guarantee 9). *Settled (fourth open register, R-02):* when every holder of the Employment and separation officer role is named in the complaint, the CEO and the CTO decide jointly, or the board where either is named (guarantee 9); `mgmt.undecided.outcome-decider-named-in-complaint` is no longer used here.
2. The input "The outcome decided by the C-level executives or the board" crosses from Strategy & Governance with no context-map row; so does the hand-over of findings to them. Reported, not invented.
3. Whether this capability applies an outcome the board decided about a C-level executive, whose complaint an external investigator investigated (entry, open question 6). Guarantee 4 records it; nothing says who applies it.
4. Payroll processing's contract covers only the set-up of a new employee, so it has no input for a correction of pay; the `precedes` edge is reported from this side only.
5. Guarantee 5 passes "that an outcome has been reached" to Organizational well-being; which facts that holds is open.
6. The termination decision contract takes "Investigation findings" from the Employee relations investigator for a conduct-based case; whether the referral here is that input is not stated.
