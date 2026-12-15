---
id: mgmt:catalog/policy/employment-and-payroll-records-kept
status: accepted
steward: mgmt:role/payroll-and-benefits-administrator
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5a (policies and invariants)"
supersedes:
graph_nodes: [mgmt:capability/employee-record-keeping, mgmt:capability/payroll-processing]
rule_kind: external-constraint
sources:
  - mgmt:rag/research-note-employee-records-and-benefits
  - mgmt:rag/research-note-payroll-setup-and-withholding
  - mgmt:rag/law-29-516-2
  - mgmt:rag/law-29-516-3
  - mgmt:rag/law-29-516-5
  - mgmt:rag/law-29-516-6
  - mgmt:rag/law-29-516-7
  - mgmt:rag/dol-fact-sheets-21-flsa-recordkeeping
  - mgmt:rag/eeoc-employers-recordkeeping-requirements
  - mgmt:rag/law-29-825-500
  - mgmt:rag/law-26-31-6001-1
  - mgmt:rag/law-26-31-6001-5
  - mgmt:rag/irs-small-businesses-self-employed-employment-tax-recordkeep
  - mgmt:rag/irs-small-businesses-self-employed-hiring-employees
  - mgmt:rag/irs-publications-p15
  - mgmt:rag/irs-taxtopics-tc753
  - mgmt:rag/canada-t4001-employers-guide-payroll-deductions-remittances
  - mgmt:rag/canada-keeping-records-where-keep-your-records-long-request
  - mgmt:rag/canada-set-up-new-employee-social-insurance-number-html
  - mgmt:rag/canada-labour-standards-employer-compliance-html
---

# Employment and payroll records an employer must keep (US federal; Canada federal)

Federal law fixes what an employer records about each employee and each payment, for at least how long, and that the records can be produced for inspection. This entry states only what the research notes `mgmt:rag/research-note-employee-records-and-benefits` ("records note") and `mgmt:rag/research-note-payroll-setup-and-withholding` ("payroll note") record. The notes paraphrase their sources as read through a fetch summary: check the wording against the source before anything is built on a point. **State and provincial law is not covered.** No retention period is given here as a figure: the notes hold the periods, per rule.

## US federal

1. **What is recorded for each covered employee (Fair Labor Standards Act rules).** Full name as used for social security records and any identifying number used in its place; home address; date of birth if under the age the rule names; sex and occupation; the time and day the workweek begins; the regular hourly rate, the basis of pay and any payment excluded from the regular rate; hours worked each day and week; straight-time earnings; overtime premium pay; additions to and deductions from wages; total wages paid each pay period; and the date of payment and the period it covers (records note, finding 1). For bona fide executive, administrative and professional employees and outside sales employees, fewer items are kept and the basis on which wages are paid must be recorded (finding 2).
2. **Name and Social Security number.** The employer records each new employee's name and Social Security number, from the card when available; an Individual Taxpayer Identification Number is not to be accepted in its place (payroll note, finding 7).
3. **Employment tax records.** The records the IRS lists include the Employer Identification Number; amounts and dates of wage payments; employees' names, addresses, Social Security numbers and occupations; dates of employment; the withholding certificates; dates and amounts of deposits; and copies of returns filed (payroll note, finding 18).
4. **The withholding certificate is kept.** Each signed Form W-4 is kept for at least the period the IRS sets and made available for IRS inspection. An electronic system for receiving it is permitted, and the employer must be able to supply a hard copy (payroll note, finding 6).
5. **Minimum periods.** Each rule sets its own minimum: personnel records, wage-computation records, payroll records, Family and Medical Leave Act records, employment tax records and Form I-9 each have a different one. All are minimums; no federal source fetched sets a maximum (records note, findings 3, 5, 6 and 7, the last a collation; payroll note, finding 17).
6. **Inspection.** Fair Labor Standards Act records must be kept safe and accessible at the place of employment or at an established central records office, open to inspection by the Wage and Hour Division, and produced on notice within the time the rule sets when held at a central office (records note, finding 4). Employment tax records must be at a convenient, safe place open to inspection by revenue officers (payroll note, finding 17). No particular form of record is required.
7. **Medical records kept apart.** For an employer covered by the Family and Medical Leave Act, medical certifications and histories created for its purposes are kept as confidential medical records in files separate from the usual personnel files (records note, finding 6). Coverage depends on headcount.

## Canada (federal), where it differs

1. Payroll records, paper and electronic, are kept for at least the period the Canada Revenue Agency sets, which is longer than the US period for tax records (read from context); earlier destruction needs the agency's written permission (records note, finding 20).
2. Records must be kept at the place of business or residence in Canada unless the agency gives written permission to keep them elsewhere. Records held outside Canada and accessed electronically from Canada do not count as kept in Canada (finding 21).
3. The employer must get the employee's Social Insurance Number within the deadline the agency sets after the start of work, and show reasonable efforts if none is given (payroll note, finding 21).
4. Federally regulated employers only have further record, statement and posting duties under the Canada Labour Code; other workplaces fall under provincial or territorial law (records note, finding 22).

## Classification

`external-constraint`: law that binds Durion as an employer whatever it decides. The retention schedule that carries these periods out is set in Business Support's Records management & retention; this entry sets no schedule.

## Open questions

- State personnel-file, pay-statement and retention rules are not covered; the US states where people work are not listed. Canadian provincial employment-standards law is not covered.
- Whether any Durion role is exempt under the Fair Labor Standards Act is not in the repository, so which of point 1's items apply to whom is open.
- How "place of employment" reads for a fully remote workforce was not found.
- The rules on separate medical files and several periods depend on headcount, which is not recorded.
- How the "records in Canada" rule applies to an employer with no place of business in Canada was not found. Needs agreement from `bss-data-management-security` on where records are hosted.
- No US federal source fetched sets general rules on who may see a personnel file.
- The employee record is in the HR/payroll system: Payroll & benefits owns its data and Employment & separation records employment facts (Human Resources 9). Which of the records in points 1 to 7 each keeps is not listed.
