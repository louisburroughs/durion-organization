---
id: mgmt:catalog/policy/payroll-tax-withholding-for-a-new-employee
status: accepted
steward: mgmt:role/payroll-and-benefits-administrator
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5a (policies and invariants)"
supersedes:
graph_nodes: [mgmt:capability/payroll-tax-withholding, mgmt:capability/payroll-processing]
rule_kind: external-constraint
sources:
  - mgmt:rag/research-note-payroll-setup-and-withholding
  - mgmt:rag/law-26-3402
  - mgmt:rag/law-26-3102
  - mgmt:rag/law-26-3111
  - mgmt:rag/law-26-3301
  - mgmt:rag/irs-publications-p15
  - mgmt:rag/irs-small-businesses-self-employed-employer-identification-n
  - mgmt:rag/irs-small-businesses-self-employed-hiring-employees
  - mgmt:rag/irs-small-businesses-self-employed-understanding-employment
  - mgmt:rag/irs-small-businesses-self-employed-depositing-and-reporting
  - mgmt:rag/irs-taxtopics-tc751
  - mgmt:rag/irs-taxtopics-tc753
  - mgmt:rag/irs-taxtopics-tc759
  - mgmt:rag/canada-t4001-employers-guide-payroll-deductions-remittances
  - mgmt:rag/canada-topics-payroll-html
  - mgmt:rag/canada-open-manage-payroll-account-determine-need-register-h
  - mgmt:rag/canada-set-up-new-employee-filing-form-td1-html
---

# Payroll tax withholding for a new employee (US federal; Canada federal)

An employer must withhold payroll taxes from a new employee's pay from the first wage payment, on the certificate the employee gives or, without one, on the default the law sets. This entry states only what the research note `mgmt:rag/research-note-payroll-setup-and-withholding` records. The note paraphrases its sources as read through a fetch summary: check the wording against the source before anything is built on a point. **State, provincial and local law is not covered.** No rate, wage limit or threshold is given here: they change by year.

## US federal

1. **Duty to withhold income tax.** Every employer paying wages must deduct and withhold federal income tax from them, under the tables or procedures the Treasury prescribes (note, finding 2).
2. **The withholding certificate.** A new employee must give the employer a signed withholding certificate (Form W-4) on or before the date employment starts. A first certificate takes effect from the first payroll period ending on or after the date it is furnished; IRS guidance says to make it effective with the first wage payment (finding 3).
3. **No certificate.** If a new employee gives no properly completed Form W-4, the employer withholds as if the employee were single or married filing separately with no entries in steps 2, 3 or 4 of the form (finding 4).
4. **Forms that may not be used, and lock-in letters.** An invalid form (altered, defaced, or stated by the employee to be false) must not be used. An IRS lock-in letter overrides any later form that would reduce withholding, and an electronic system must not let an employee override it. A replacement form must be put into effect within the time the statute sets (finding 5).
5. **Social security and Medicare tax.** The employer must deduct the employee's social security and Medicare tax from wages as they are paid, and is liable for it. The employer also owes its own share. An Additional Medicare Tax is withheld from wages above a yearly threshold, with no employer match (findings 8 and 9).
6. **Federal unemployment tax.** It is an employer tax: employees do not pay it and it is not withheld from pay. A credit depends on state unemployment tax paid, which was not surveyed (finding 10).
7. **Deposits and returns.** Withheld income tax and both shares of social security and Medicare tax must be deposited by electronic funds transfer, on a schedule fixed before each calendar year from a lookback period. The returns named are Form 941, Form 940 and Form W-2 with Form W-3 (findings 12 and 13).
8. **Employer Identification Number.** An employer with employees needs one; the note records it as a precondition of the first payroll (finding 1).

## Canada (federal), where it differs

1. The Canada Revenue Agency lists the employer's duties as: open and keep a payroll program account; get each employee's Social Insurance Number and a completed Form TD1; deduct Canada Pension Plan contributions, Employment Insurance premiums and income tax; and remit them with the employer's share (finding 19). One agency account and one remittance cover what the US pages describe as separate federal taxes (read from context).
2. An employer must register for a payroll account before its first remittance due date (finding 20).
3. The employee gives a federal Form TD1 when starting work, and a provincial or territorial TD1 in the case the note describes. With no TD1, the employer deducts tax using the basic personal amount only (finding 22).
4. For an employee in Quebec, provincial plans and Revenu Québec take the place of part of the federal deductions; Quebec law was not researched (finding 24).

## Classification

`external-constraint`: law that binds Durion as an employer whatever it decides. US federal law applies first; the Canadian points apply only if Durion employs a person in Canada.

## Open questions

- State and local income tax withholding, state unemployment tax and state registration are not covered; the US states where people work are not listed.
- Whether Durion already holds an Employer Identification Number is not in the repository.
- Registration for payroll taxes and the payroll returns sit in Payroll & benefits; every other tax registration sits in Statutory financial filing (Human Resources 7; Finance & Investor Relations 12). Payroll taxes are remitted on time even when a payment fails (Human Resources 14). Whether the Employer Identification Number counts as a payroll-tax registration is not recorded.
- The federal default withholding when no certificate is given sits in Payroll & benefits (Human Resources 7); the contract still treats it as undecided (`mgmt.undecided.withholding-facts-not-given`) and needs bringing into line.
- What applies to a US employer with no establishment in Canada that employs a Canadian resident was not verified (note, finding 27 and Gaps).
- The detailed rules for an electronic Form W-4 system were named by the source but not read.
