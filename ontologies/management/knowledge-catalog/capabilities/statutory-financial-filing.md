---
id: mgmt:catalog/capability/statutory-financial-filing
status: accepted
steward: mgmt:role/financial-controller
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [mgmt:capability/statutory-financial-filing]
sources:
  - ontologies/management/domain-models/domain-map.md (Finance & Investor Relations, Tax & statutory filings, New investor relations, Existing investor relations; Risk & Compliance, Compliance; Decisions from review, "Who leads when a government agency opens an inquiry or audit?", "Who may request a legal hold?", "How is a capability's degree of automation recorded?", "Who keeps the corporation's own records and the list of who may bind it?"; Responsibilities confirmed in review)
  - ontologies/management/domain-models/context-map.md (section 1, Accounting & financial reporting to Tax & statutory filings, "Financial records"; Compliance to Tax & statutory filings, "Tax rules"; section 2, Finance & Investor Relations to investors and regulators; section 3, Tax authorities; Securities regulators)
  - ontologies/management/domain-models/journey-map.md (Producing the annual financial statements and their audit, stage 5; Filing tax returns and statutory financial filings, stage 3; Registering for tax where Durion newly creates an obligation, stage 3; Closing the payroll year, stage 3)
  - mgmt:catalog/policy/books-kept-per-team-and-consolidated
  - mgmt:catalog/policy/disclosure-gate-for-what-leaves-the-company
  - mgmt:catalog/policy/obligations-published-once-for-every-domain
  - mgmt:catalog/policy/signing-authority-kept-in-governance
  - mgmt:catalog/capability/financial-statement-preparation
  - mgmt:catalog/capability/regulatory-filings-and-inspections
  - mgmt:catalog/capability/tax-assessment-handling
  - ontologies/management/knowledge-graph/graph.yaml (capability, role and journeys)
  - ontologies/management/domain-models/decisions-steward-survey.md (Finance & Investor Relations 12)
  - ontologies/management/domain-models/decisions-steward-survey.md (Finance & Investor Relations other 19)
  - ontologies/management/domain-models/decisions-steward-survey.md (Human Resources 7)
---

# Statutory financial filing

Prepares and submits the statutory financial filings the corporation must make.

## Where it sits

Tax & statutory filings subdomain, Finance & Investor Relations domain, Management Team. (A subdomain says where the responsibility lives; it does not act.) The financial records a filing is made from come from Accounting & financial reporting in the same domain ("Filings come from the books", context map, section 1), and the rules a filing follows come from Compliance ("Tax rules", "Filings follow the law"), in the published form of the obligations register. Compliance's own [Regulatory filings and inspections](regulatory-filings-and-inspections.md) does not prepare or submit statutory financial filings: they are kept here (that capability's error `mgmt.declined.filing-kept-in-another-subdomain`). Offering filings sit in New investor relations ([Offering filings](offering-filings.md)) and periodic disclosures to securities regulators in Existing investor relations (context map, section 3).

## Roles

- Accountable: Financial controller (`mgmt:role/financial-controller`).
- Contributing: none recorded in the graph for this capability.
- In `mgmt:journey/annual-financial-statements-and-audit`, stage 5 ("Release to investors and filings") also names the Investor relations officer. In `mgmt:journey/year-end-payroll-reporting`, stage 3 names the Payroll and benefits administrator and the Compliance officer.
- The outside firm that prepares the filings is a third-party expert service, not a Durion role; no role for it is in a graph. *Proposed:* it is called "the outside filing service" here (shape only).

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate. Mode: AI-led and human-approved. Provider: third-party. Reason given in the graph: an outside firm that knows each jurisdiction's requirements prepares the filings; a role holder reviews and approves each. For a third-party capability the mode describes Durion's part in it (domain map, Decisions from review): instructing the outside filing service, recording what it hands back, approving or declining it, and submitting.

## Starts when

A statutory financial filing falls due (trigger of `mgmt:journey/tax-and-statutory-filing-cycle`, "A filing obligation falls due"). In `mgmt:journey/annual-financial-statements-and-audit` it is used at stage 5, after the board stage (stage 4), when the year's statements are released "to investors and filings". Which filings are due, to which authorities and by when, is not recorded (Open questions 1).

## Ends when

The approved filing has been submitted to the authority it is due to, and a record that it was made is kept in Tax & statutory filings. *Proposed:* "record of the filing made" is shape only. Any payment or refund that follows is recorded and paid in `mgmt:journey/tax-and-statutory-filing-cycle`, stage 5, outside this capability.

## Exceptions

Settled by a map, a decision or a catalog entry:

- A prepared filing that the Financial controller has not approved is not submitted (candidate mode: "a role holder reviews and approves each").
- A filing is made from the books ("Filings come from the books", context map), and from the closed books (description of `mgmt:journey/tax-and-statutory-filing-cycle`); nothing in the books is changed here ([Books kept per team and consolidated](../policies/books-kept-per-team-and-consolidated.md)).
- An offering filing is not made here: it sits in New investor relations (domain map). A periodic disclosure to securities regulators sits in Existing investor relations (context map, section 3).
- An inquiry, assessment or audit by an authority is not answered from here: Compliance always leads and is the single point of contact (Decisions from review); facts and records reach it through [Tax assessment handling](tax-assessment-handling.md) and its cross-domain contract.
- A legal hold on filing records is requested through Compliance, never directly (Decisions from review, "Who may request a legal hold?").

Not settled; each is an open question:

- Which statutory financial filings the corporation must make, with which authorities and by when.
- The outside filing service does not hand back a prepared filing, or a date is at risk.
- A filing is late, or the authority rejects it or asks for more.
- Nobody is named to sign the filing for the corporation (gap in `mgmt:journey/tax-and-statutory-filing-cycle`, stage 4).
- Which filings need final figures (those that do wait for board-approved statements: Finance & Investor Relations 12).

## Rules it depends on

- [The Management Team keeps the books, per team and consolidated](../policies/books-kept-per-team-and-consolidated.md) (Management Team, draft): the figures come from the books.
- [Obligations and required controls are published once for every domain](../policies/obligations-published-once-for-every-domain.md) (Management Team, draft): the form in which Compliance's "Tax rules" reach this capability. Their content is not recorded.
- [What leaves the company passes the disclosure gate](../policies/disclosure-gate-for-what-leaves-the-company.md) (Management Team, draft), point 2. Whether a statutory filing is material the gate covers is that policy's own open question.
- [Signing authority is kept in Governance](../policies/signing-authority-kept-in-governance.md) (Management Team, draft): who may sign a filing for the corporation is on Governance's list.
- "Compliance always leads and is the single point of contact" (domain map, Decisions from review). Recorded; no catalog entry of its own in the Management catalog.
- "Where the substance of a Management capability is legal advice or legal judgement, outside legal counsel provides it" (domain map, Decisions from review) concerns legal advice; the outside filing service is recorded by the graph as a third-party expert service of the kind that decision lists ("legal and regulatory, tax, audit and the like").

## Used by

- `mgmt:journey/annual-financial-statements-and-audit`, stage 5, "Release to investors and filings".
- `mgmt:journey/tax-and-statutory-filing-cycle`, stage 3, "Preparation of returns and filings from the books".
- `mgmt:journey/tax-obligation-in-new-jurisdiction`, stage 3, "Registration with the tax authority" (the stage's gap says no capability names tax registration as such; Open questions 6).
- `mgmt:journey/year-end-payroll-reporting`, stage 3, "Year-end payroll filings" (the stage's gap leaves open whether payroll returns sit here or in Payroll & benefits; Open questions 5).

## Specification

[`../specifications/statutory-financial-filing.feature`](../specifications/statutory-financial-filing.feature)

## Contract

[`../contracts/statutory-financial-filing.md`](../contracts/statutory-financial-filing.md) (draft). No cross-domain contract was written: the financial records come from Accounting & financial reporting inside the domain; the row "Compliance to Tax & statutory filings, Tax rules" is Compliance's to write, as the owner of what is exposed; the authorities are external parties; and no context-map row links an outside filing service to Tax & statutory filings (Open questions 2).

## Personal data

A statutory financial filing is not personal data by kind. Whether a filing must name persons (directors, officers or a signatory) is not in any source (Open questions 8); the prepared filing is flagged as possible personal data until that is known. The records stay in Accounting & financial reporting and in Tax & statutory filings.

## Evidence

No outside evidence is in the RAG for this capability. Nothing in this entry states which statutory financial filings US federal law, Delaware law for the entity, or the states where Durion has people or customers (not listed) require, or what Canada would require. See the run notes, evidence needed.

## Open questions

1. Which statutory financial filings the corporation must make, with which authorities and by when (US federal, Delaware, the states involved; then Canada). No source in the RAG, and the states are not listed (CLAUDE.md, known gaps).
2. How the outside filing service is engaged and instructed, and whether it is the same firm as the outside tax firm of [Tax return preparation](tax-return-preparation.md). No context-map row links such a service to Tax & statutory filings, One outside tax firm prepares the tax returns (Finance & Investor Relations 11); whether it also prepares statutory financial filings is not stated.
3. The context map connects only Tax authorities to Tax & statutory filings. A statutory financial filing due to another authority (for example the place of incorporation) has no external-party row.
4. Who signs a filing for the corporation, and whether anyone beyond the Financial controller approves it (the CEO is named at the sign-off stage of the filing cycle).
5. **Settled (Finance & Investor Relations 12, 7 December 2026):** year-end payroll returns stay in Payroll & benefits. Payroll tax registration (withholding and state unemployment accounts) is done there too; every other tax registration stays here (Human Resources 7).
6. **Settled (Finance & Investor Relations 12):** registering with a tax authority is this capability; the capability covers every statutory financial filing to the authority it is due to.
7. **Settled (Finance & Investor Relations 12):** a filing that needs final figures requires board-approved statements from Financial statement preparation. Which filings need final figures is not stated.
8. Whether a filing names persons, and which safeguards then apply.
9. What follows when a filing is late, rejected or questioned, and where the line lies between a routine question on a filing and an inquiry that Compliance leads (the same line is open in [Tax assessment handling](tax-assessment-handling.md), open question 2).
10. Whether a fee or amount due with a filing is paid through Capital planning's payment run, as tax is in the filing cycle's stage 5. Settled for every payment due, tax included: it comes through Payables (Finance & Investor Relations 4).
11. Point 9 also bears on the line between routine notices and inquiries, which is set in Compliance (Finance & Investor Relations other 19); the line itself is not recorded yet.
