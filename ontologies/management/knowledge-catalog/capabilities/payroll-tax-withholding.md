---
id: mgmt:catalog/capability/payroll-tax-withholding
status: accepted
steward: mgmt:role/payroll-and-benefits-administrator
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [mgmt:capability/payroll-tax-withholding]
sources:
  - ontologies/management/domain-models/domain-map.md (Human Resources; Compliance; Decisions from review, roles and base pay; the record of where people work)
  - ontologies/management/domain-models/context-map.md
  - ontologies/management/domain-models/journey-map.md
  - ontologies/management/knowledge-graph/graph.yaml
  - mgmt:catalog/policy/published-roles-and-base-pay
  - ontologies/management/domain-models/decisions-steward-survey.md (Human Resources 7)
---

# Payroll tax withholding

Withholds and remits payroll taxes, files the payroll returns and issues employees' annual tax statements, under the payroll tax and employment rules published in Compliance. This entry covers only what the journey *Employing a person a team has selected* needs: setting up a new employee's withholding for the place where the person works. Withholding in a pay run, remitting and the annual statements are not covered.

Payroll tax law is stated only through the external-constraint policies linked below (US federal and Canada federal; no state, local or provincial law). See Open questions.

## Where it sits

Payroll & benefits subdomain, Human Resources domain, Management Team. (A subdomain says where the responsibility lives; it does not act.) The rules it works under are published in Compliance (Risk & Compliance), which sends "payroll tax and employment rules" to Payroll & benefits (Management context map).

## Roles

- Accountable: Payroll and benefits administrator (`mgmt:role/payroll-and-benefits-administrator`).
- Contributing: none recorded in the graph. The rules come from Compliance; the graph's reason says "a role owns the rules" without naming it.

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate. Mode: deterministic. Provider: in-house. Reason given in the graph: withholding, remitting and annual statements follow published rules and run in the payroll system; a role owns the rules.

## Starts when

In this journey: the new employee's [employment record](employee-record-keeping.md) is open and states where the person works (stage 6).

## Ends when

In this journey: the new employee's withholding is set up under the rules Compliance has published for the place where the person works, so that the first pay can be taxed.

## Exceptions

Settled by steward survey Human Resources 7 (7 December 2026, as amended):

- Registration for payroll taxes (withholding accounts and state unemployment accounts) sits in Payroll & benefits, with the payroll returns; this capability covers it, including registration in a US state where Durion has no employee yet. Every other tax registration sits in Statutory financial filing (Tax & statutory filings).
- State new-hire reporting sits in Payroll & benefits; this capability covers it.
- When a new employee gives no withholding certificate, the federal default withholding is applied (US federal; see the policy linked below). Canada would differ.
- Compliance publishes the obligations; which states apply is open (US federal and state law; Canada would differ).

Not settled; each is an open question:

- Compliance has not published the payroll tax and employment rules for the place where the person works.
- The new employee does not supply a fact the withholding needs, other than the withholding certificate (whose absence brings the federal default).
- The person lives in one place and works in another, or works in more than one place.
- The person works outside the US.

## Rules it depends on

- [Published roles and base pay](../policies/published-roles-and-base-pay.md) (Management Team, draft), point 3: South Carolina is the pay benchmark; it does not say where people work. Withholding therefore follows the work location in the employment record, never the benchmark.
- "Pay must be lawful": Compliance sends payroll tax and employment rules to Payroll & benefits (Management context map). No catalog entry; the obligations register that would hold the rules is a candidate capability (`mgmt:capability/obligations-register-publication`) and the rules are not in the RAG.
- "Who owns time worked, leave and the record of where people work?" (Management domain map, Decisions from review): the work-location record sits in Employment & separation.
- "Personal data stays inside this domain" (Management domain map, Human Resources). Recorded; no catalog entry (Management domain map, open question 8).
- [Payroll tax withholding for a new employee](../policies/payroll-tax-withholding-for-a-new-employee.md) (`mgmt:catalog/policy/payroll-tax-withholding-for-a-new-employee`; external constraint, draft): the certificate a new employee gives, the default without one, and the taxes withheld. US federal and Canada federal only; no state or provincial law.

## Used by

- `mgmt:journey/new-hire-employment`, stage 7, "Set-up on payroll, tax withholding and benefits".
- Also, per the graphs (not covered by this entry): `mgmt:journey/payroll-run`, `mgmt:journey/year-end-payroll-reporting`, `mgmt:journey/work-location-change`, `mgmt:journey/tax-obligation-in-new-jurisdiction`, `mgmt:journey/profit-share-bonus-payout`, `bss:journey/profit-share-allocation`, `pt:journey/bonus-structure-and-payout`. The generated journey maps hold the full list.

## Specification

[`../specifications/payroll-tax-withholding.feature`](../specifications/payroll-tax-withholding.feature)

## Contract

[`../contracts/payroll-tax-withholding.md`](../contracts/payroll-tax-withholding.md) (draft)

## Open questions

1. Outside evidence is missing: what an employer must collect from a new employee, withhold, register for, report and remit, to whom and when, in the US (federal, and the states and localities where people work, which are not listed) and then in Canada (federal and the provinces). US federal and Canada federal points are in the policies below; state, local and provincial law is missing. The points are listed as evidence needed in the run notes.
2. **Closed** (steward survey Human Resources 7): payroll tax registration (withholding and state unemployment accounts) sits here; every other tax registration in Statutory financial filing. Which states apply is not known.
3. Which place's rules apply when a remote employee lives in one place and works in another, and what "where the person works" means (employee record keeping, open question 2): depends on law not in the RAG.
4. How Compliance's rules reach this capability: the context-map row exists, the published form (the obligations register) is a candidate and no cross-domain contract exists. The owner of what is exposed is Compliance (`mgmt-risk-compliance`).
5. State new-hire reporting sits here (steward survey Human Resources 7); the US federal frame is in the new-hire reporting policy; each state's agency, content and deadline has no source in the RAG. The context map connects tax authorities to Tax & statutory filings only; no row connects them, or a state new-hire reporting agency, to Payroll & benefits (listed in the knock-on notes).
6. **Closed** (steward survey Human Resources 7): payroll returns sit in Payroll & benefits.
7. No state model is written.
