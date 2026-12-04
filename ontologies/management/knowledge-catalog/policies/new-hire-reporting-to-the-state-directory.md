---
id: mgmt:catalog/policy/new-hire-reporting-to-the-state-directory
status: draft
steward: TBD
version: 0.1.0
supersedes:
graph_nodes: [mgmt:capability/payroll-processing, mgmt:capability/employee-record-keeping]
rule_kind: external-constraint
sources:
  - mgmt:rag/research-note-payroll-setup-and-withholding
  - mgmt:rag/law-42-653a
  - mgmt:rag/irs-publications-p15
---

# Every new hire is reported to the State Directory of New Hires (US federal)

Draft. Not agreed until the steward approves it.

US federal law requires an employer to report each newly hired employee to the directory of new hires of the state where the employee works. This entry states only what the research note `mgmt:rag/research-note-payroll-setup-and-withholding` records (findings 14 and 15). The note paraphrases its sources as read through a fetch summary: check the wording against the source before anything is built on a point. **State law is not covered**, and each state's own deadline and format are set by the state. No figure is given here.

## US federal

1. **The duty.** Each employer must report every newly hired employee to the Directory of New Hires of the state where the employee works (finding 14).
2. **What the report holds.** The employee's name, address and Social Security number, the date paid services were first performed, and the employer's name, address and federal identifying number. It is made on a Form W-4 or an equivalent, at the employer's option (finding 14).
3. **When.** Within the limit the statute sets after the hire, or by regular transmissions if sent electronically; the state may set its own deadline within that limit (finding 14).
4. **Rehires.** "Newly hired" includes a former employee who has been separated for at least the period the statute names (finding 14).
5. **Employees in more than one state.** An employer with employees in two or more states that reports electronically may designate one state to receive all its reports, and must notify the Secretary of Health and Human Services in writing of the choice (finding 15).
6. **Consequences and use.** A state may set a civil penalty for a failure to report. The state uses the data to match child-support cases and send income-withholding notices to the employer (finding 15).

## Canada

Neither research note records a Canadian federal counterpart of this report.

## Classification

`external-constraint`: a federal duty owed to a state directory, which binds Durion as an employer whatever it decides.

## Open questions

- No capability names new-hire reporting, and no context-map row connects Payroll & benefits or Employment & separation to a state agency. Where the report sits is not decided; this entry lists the two capabilities the note says it bears on (payroll processing and employee record keeping) and decides nothing.
- Whether Durion uses the multistate designation is not decided.
- Each state's deadline, format and penalty are not covered; the US states where people work are not listed.
- The federal Office of Child Support Services guidance is on a host that is not allow-listed; only the statute was read.
