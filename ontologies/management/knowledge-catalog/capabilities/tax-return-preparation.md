---
id: mgmt:catalog/capability/tax-return-preparation
status: accepted
steward: mgmt:role/financial-controller
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [mgmt:capability/tax-return-preparation]
sources:
  - ontologies/management/domain-models/domain-map.md (Finance & Investor Relations, Tax & statutory filings, Capital planning; Risk & Compliance, Compliance; Decisions from review, "Who leads when a government agency opens an inquiry or audit?", "Who may request a legal hold?", "How is a capability's degree of automation recorded?", "Who keeps the corporation's own records and the list of who may bind it?"; Responsibilities confirmed in review)
  - ontologies/management/domain-models/context-map.md (section 1, Accounting & financial reporting to Tax & statutory filings, "Financial records"; Compliance to Tax & statutory filings, "Tax rules"; section 3, Tax authorities; Billing service provider)
  - ontologies/management/domain-models/journey-map.md (Producing the annual financial statements and their audit, stage 5; Filing tax returns and statutory financial filings, stages 3 to 5)
  - mgmt:rag/organizational-operating-model (Management Team handles finance transactions, including tax)
  - mgmt:catalog/policy/books-kept-per-team-and-consolidated
  - mgmt:catalog/policy/disclosure-gate-for-what-leaves-the-company
  - mgmt:catalog/policy/obligations-published-once-for-every-domain
  - mgmt:catalog/policy/signing-authority-kept-in-governance
  - mgmt:catalog/capability/sales-tax-oversight
  - mgmt:catalog/capability/tax-assessment-handling
  - mgmt:catalog/capability/statutory-financial-filing
  - ontologies/management/knowledge-graph/graph.yaml (capability, role and journeys)
  - ontologies/management/domain-models/decisions-steward-survey.md (Finance & Investor Relations 11)
---

# Tax return preparation

Prepares and files the corporation's tax returns from the books.

## Where it sits

Tax & statutory filings subdomain, Finance & Investor Relations domain, Management Team. (A subdomain says where the responsibility lives; it does not act.) The financial records a return is prepared from come from Accounting & financial reporting in the same domain ("Filings come from the books"), and the tax rules come from Compliance ("Filings follow the law", context map, section 1), in the published form of the obligations register. Sales tax is handled by the billing provider (domain map, Tax & statutory filings); checking it against the books is [Sales tax oversight](sales-tax-oversight.md), in the same subdomain. Paying tax due and recording a payment or refund happen in `mgmt:journey/tax-and-statutory-filing-cycle`, stage 5, through Capital planning's payment run and the books, not here. The operating model places tax among the finance transactions the Management Team handles (`mgmt:rag/organizational-operating-model`).

## Roles

- Accountable: Financial controller (`mgmt:role/financial-controller`).
- Contributing: none recorded in the graph for this capability.
- In `mgmt:journey/tax-and-statutory-filing-cycle`, stage 4 ("Sign-off and submission") also names the Chief executive officer; stage 5 names the Treasurer. In `mgmt:journey/annual-financial-statements-and-audit`, stage 5 names the Investor relations officer.
- The outside tax firm (the graph's words) is a third-party expert service, not a Durion role; no role for it is in a graph.

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate. Mode: AI-led and human-approved. Provider: third-party. Reason given in the graph: an outside tax firm prepares returns from the books; a role holder approves and may have to sign by law (jurisdiction to check). For a third-party capability the mode describes Durion's part in it (domain map, Decisions from review): instructing the outside tax firm, recording what it hands back, approving or declining it, and filing. `mgmt:journey/tax-and-statutory-filing-cycle`, stage 4, records that whether an outside tax preparer is used is not decided (Open questions 2).

## Starts when

A tax return falls due (trigger of `mgmt:journey/tax-and-statutory-filing-cycle`, "A filing obligation falls due"), after the obligations due are identified (stage 1) and the sales tax handled by the billing provider is checked (stage 2). In `mgmt:journey/annual-financial-statements-and-audit` it is used at stage 5, when the year's results are released "to investors and filings". Which returns are due, to which authorities and by when, is not recorded (Open questions 1).

## Ends when

The approved return has been filed with the tax authority and a record that it was filed is kept in Tax & statutory filings, and the tax the return shows as due, or the refund it claims, is passed on for payment or recording (`mgmt:journey/tax-and-statutory-filing-cycle`, stage 5, "Payment or refund and recording"). *Proposed:* "record of the return filed" and "tax due or refund claimed" are shape only; what is passed on, and to whom, is open (Open questions 7).

## Exceptions

Settled by a map, a decision or a catalog entry:

- A prepared return that the Financial controller has not approved is not filed (candidate mode).
- A return is prepared from the books ("Filings come from the books", context map), and from the closed books (description of `mgmt:journey/tax-and-statutory-filing-cycle`); nothing in the books is changed here ([Books kept per team and consolidated](../policies/books-kept-per-team-and-consolidated.md)).
- Sales tax is handled by the billing provider (domain map); it is checked in [Sales tax oversight](sales-tax-oversight.md), not handled here.
- No tax is paid from here: payment goes through Capital planning's payment run (journey, stage 5; domain map, Capital planning, "payment runs").
- An assessment, enquiry or audit by a tax authority is not answered from here: Compliance always leads and is the single point of contact (Decisions from review); facts and records reach it through [Tax assessment handling](tax-assessment-handling.md).
- A legal hold on tax records is requested through Compliance, never directly (Decisions from review, "Who may request a legal hold?").

Not settled; each is an open question:

- Which tax returns the corporation must file, with which authorities and by when.
- How the outside tax firm is engaged (that one firm is used is settled: Finance & Investor Relations 11).
- The outside tax firm does not hand back a prepared return, or a date is at risk.
- Who signs a return for the corporation (gap in `mgmt:journey/tax-and-statutory-filing-cycle`, stage 4).
- A return is late, or the tax authority rejects it or asks a question about it.
- Whether a return that draws on the annual statements waits for the audit and the board stage.
- A filed return is found to be wrong.

## Rules it depends on

- [The Management Team keeps the books, per team and consolidated](../policies/books-kept-per-team-and-consolidated.md) (Management Team, draft): the figures come from the books.
- [Obligations and required controls are published once for every domain](../policies/obligations-published-once-for-every-domain.md) (Management Team, draft): the form in which Compliance's "Tax rules" reach this capability. Their content is not recorded.
- [What leaves the company passes the disclosure gate](../policies/disclosure-gate-for-what-leaves-the-company.md) (Management Team, draft), point 2. Whether a tax return is material the gate covers is that policy's own open question.
- [Signing authority is kept in Governance](../policies/signing-authority-kept-in-governance.md) (Management Team, draft): who may sign a return for the corporation is on Governance's list.
- "Compliance always leads and is the single point of contact" (domain map, Decisions from review). No Management catalog entry of its own.
- Domain map, Tax & statutory filings: "sales tax is handled by the billing provider". No catalog entry of its own.

## Used by

- `mgmt:journey/annual-financial-statements-and-audit`, stage 5, "Release to investors and filings".
- `mgmt:journey/tax-and-statutory-filing-cycle`, stage 3, "Preparation of returns and filings from the books", and stage 4, "Sign-off and submission".

## Specification

[`../specifications/tax-return-preparation.feature`](../specifications/tax-return-preparation.feature)

## Contract

[`../contracts/tax-return-preparation.md`](../contracts/tax-return-preparation.md) (draft). No cross-domain contract was written: the financial records come from inside the domain, as does the hand-on to Capital planning for payment; the row "Compliance to Tax & statutory filings, Tax rules" is Compliance's to write; the tax authorities are an external party; and no context-map row links an outside tax firm to Tax & statutory filings (Open questions 2).

## Personal data

A corporate tax return is not personal data by kind. Whether a return must name persons (officers, a signatory, a preparer) is not in any source (Open questions 8); the prepared return is flagged as possible personal data until that is known. Payroll tax for employees is withheld in Payroll & benefits ([Payroll tax withholding](payroll-tax-withholding.md)), not here.

## Evidence

No outside evidence is in the RAG for this capability. Nothing in this entry states which returns US federal law, Delaware law for the entity, or the states where Durion has people or customers (not listed) require, who must sign them, or what Canada would require. The graph's mode reason itself says "jurisdiction to check". See the run notes, evidence needed.

## Open questions

1. Which tax returns the corporation must file, with which authorities and by when (US federal, Delaware, the states involved; then Canada). No source in the RAG; the states are not listed (CLAUDE.md, known gaps).
2. **Settled (Finance & Investor Relations 11, 7 December 2026):** one outside tax firm prepares the returns and advises on planning; Durion supplies the records and a Finance role approves; the graph's `provider: third-party` stands and the gap at `mgmt:journey/tax-and-statutory-filing-cycle`, stage 4, is closed. Still open: how the firm is engaged (Procurement holds the contract for an outside service the corporation uses, per Shared Operations 7; the billing and tax hand-over is Shared Operations 16), and no context-map row links the firm to Tax & statutory filings.
3. Who signs a return for the corporation, and whether anyone beyond the Financial controller approves it (the CEO is named at the sign-off stage). The graph says a role holder "may have to sign by law (jurisdiction to check)".
4. Whether a return that draws on the year's results waits for the audit report and the board's approval of the statements (gap in `mgmt:journey/annual-financial-statements-and-audit`, stage 4).
5. What follows a late, rejected or questioned return, and where the line lies between a routine question on a return and an enquiry that Compliance leads ([Tax assessment handling](tax-assessment-handling.md), open question 2).
6. What follows when a filed return is found to be wrong.
7. What is passed to Capital planning and Accounting & financial reporting for payment or recording of tax due or a refund, and when.
8. Whether a return names persons, and which safeguards then apply.
9. Whether the sales tax the billing provider handles appears in any return prepared here ([Sales tax oversight](sales-tax-oversight.md), open question 5).
10. **Settled (Finance & Investor Relations 12):** payroll returns stay in Payroll & benefits.
