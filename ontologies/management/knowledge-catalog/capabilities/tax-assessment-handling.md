---
id: mgmt:catalog/capability/tax-assessment-handling
status: accepted
steward: mgmt:role/financial-controller
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [mgmt:capability/tax-assessment-handling]
sources:
  - ontologies/management/domain-models/domain-map.md (Finance & Investor Relations, Tax & statutory filings; Risk & Compliance, Compliance; Decisions from review, "Who leads when a government agency opens an inquiry or audit?", "Who may request a legal hold?")
  - ontologies/management/domain-models/context-map.md (section 1, Tax & statutory filings to Compliance, "Facts and records for a government inquiry" and "The need for a legal hold"; Accounting & financial reporting to Tax & statutory filings; section 3, Tax authorities; Business Support Team, Legal hold requests)
  - ontologies/management/domain-models/journey-map.md (Responding to a government inquiry or audit, stage 3; Responding to a tax assessment, enquiry or audit, stages 1 to 3)
  - bss:catalog/policy/who-may-request-a-legal-hold
  - bss:catalog/contract/legal-hold-handling
  - mgmt:catalog/contract/regulatory-filings-and-inspections
  - ontologies/management/knowledge-graph/graph.yaml (capability, roles and journeys)
  - ontologies/management/domain-models/decisions-steward-survey.md (Risk & Compliance 10)
---

# Tax assessment handling

Supplies the facts and records when a tax authority raises an assessment, enquiry or audit, for which the response is led from Compliance as the single point of contact, and asks for a legal hold on the records concerned to be requested through Compliance.

## Where it sits

Tax & statutory filings subdomain, Finance & Investor Relations domain, Management Team. (A subdomain says where the responsibility lives; it does not act.) The response to the tax authority is led from Compliance (Risk & Compliance domain), which is the single point of contact for every government inquiry or audit; the subdomain that knows the subject supplies the facts and records (Decisions from review). A legal hold is placed in Business Support's Records management & retention, and a need for one in Tax & statutory filings reaches it only through Compliance (Decisions from review; [Who may request a legal hold](../../../business-support/knowledge-catalog/policies/who-may-request-a-legal-hold.md), Business Support, draft).

## Roles

- Accountable: Financial controller (`mgmt:role/financial-controller`).
- Contributing: Payables specialist (payment and expense records requested by the tax authority); Billing operations specialist (billing and sales tax records requested by the tax authority).

The Compliance officer leads the response; that role is accountable for Government inquiry response (`mgmt:capability/government-inquiry-response`, Compliance), not for this capability.

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate. Mode: AI-led and human-approved. Provider: in-house. Reason given in the graph: AI assembles the facts and records; a role holder approves what goes to Compliance because it reaches a tax authority.

## Starts when

A tax authority raises an assessment, enquiry or audit (trigger of `mgmt:journey/tax-assessment-or-audit`), and the matter is with Compliance as the single point of contact. In `mgmt:journey/government-inquiry-response` it is used in stage 3 ("Gathering of facts and records from the subject's owner"), where the subject of the inquiry is tax.

## Ends when

The facts and records asked for have been supplied to Compliance with the Financial controller's approval, and the need for a legal hold on the records concerned has been made known to Compliance. The matter itself ends elsewhere: the response in Compliance, any provision in Accounting & financial reporting, any payment through Capital planning's payment run. *Proposed:* "supply" (the set of facts and records assembled for one request) is shape only.

## Exceptions

Settled by a decision or a map:

- Nothing is answered to the tax authority from here: Compliance always leads and is the single point of contact (Decisions from review, "Who leads when a government agency opens an inquiry or audit?").
- A notice of an assessment, enquiry or audit that reaches Tax & statutory filings is passed to Compliance and is not answered here (same decision; `mgmt:journey/tax-assessment-or-audit`, stage 1, "Receipt and hand-over to Compliance as single point of contact").
- No legal hold is requested from Records management & retention directly: Tax & statutory filings goes through Compliance (Decisions from review, "Who may request a legal hold?").
- No provision is recorded and no tax, interest or penalty is paid here: those are provision and liability accounting and payment run planning (journey, stages 4 and 5).
- Payroll facts and records for an inquiry come from Payroll & benefits over its own row to Compliance (context map), not through this capability.
- A routine question on a filed tax return stays in Tax & statutory filings and is not an assessment; an assessment, enquiry or audit runs the inquiry journey, of which `mgmt:journey/tax-assessment-or-audit` is a concrete case (Risk & Compliance 10).

Not settled; each is an open question:

- The context map connects Tax authorities to Tax & statutory filings two-way ("Filings, assessments"), while the decision makes Compliance the single contact: what, if anything, of an assessment passes between the tax authority and this subdomain directly.
- Whether a contested assessment becomes a matter for Disputes & claims (gap in `mgmt:journey/tax-assessment-or-audit`, stage 5).
- Whether an outside tax adviser takes part in an assessment (one outside tax firm prepares returns: Finance & Investor Relations 11; none is named for assessments).

## Rules it depends on

- Management domain map, Decisions from review, "Who leads when a government agency opens an inquiry or audit?" Recorded; no catalog entry of its own in the Management catalog.
- [Who may request a legal hold](../../../business-support/knowledge-catalog/policies/who-may-request-a-legal-hold.md) (Business Support, draft), from Management domain map, Decisions from review, "Who may request a legal hold?"
- [What leaves the company passes the disclosure gate](../policies/disclosure-gate-for-what-leaves-the-company.md) (Management Team, draft): the response that leaves the company is Compliance's; nothing leaves from here.
- [Books kept per team and consolidated](../policies/books-kept-per-team-and-consolidated.md) (Management Team, draft): the records supplied come from the books and are not changed by supplying them.
- "Tax rules" from Compliance (context map, section 1). Their content is not recorded.

## Used by

- `mgmt:journey/government-inquiry-response`, stage 3, "Gathering of facts and records from the subject's owner".
- `mgmt:journey/tax-assessment-or-audit`, stages 1 ("Receipt and hand-over to Compliance as single point of contact"), 2 ("Legal hold on the records concerned") and 3 ("Supply of facts and records").

## Specification

[`../specifications/tax-assessment-handling.feature`](../specifications/tax-assessment-handling.feature)

## Contract

[`../contracts/tax-assessment-handling.md`](../contracts/tax-assessment-handling.md) (draft). Two cross-domain contracts were written for the two context-map rows this capability's subdomain owns: [`tax-statutory-filings-to-compliance-facts-and-records-for-a-government-inquiry`](../contracts/tax-statutory-filings-to-compliance-facts-and-records-for-a-government-inquiry.md) and [`tax-statutory-filings-to-compliance-the-need-for-a-legal-hold`](../contracts/tax-statutory-filings-to-compliance-the-need-for-a-legal-hold.md).

## Personal data

The records a tax authority asks for may hold personal data: for example the identity of an employee in an expense record, of a supplier who is an individual, or of a customer who is an individual in a billing record. They are named here by kind only. The records stay where they are held (Payables, Revenue collection & billing operations, Accounting & financial reporting); what is supplied to Compliance is flagged as personal data until it is known that it holds none. Which security and privacy requirements bind the supply is not recorded.

## Evidence

No outside evidence is in the RAG for this capability. Nothing in this entry states what a US federal or state tax authority, or the Canadian tax authority, may ask for, by when it must be answered, or how long tax records must be kept. See the run notes, evidence needed.

## Open questions

1. What passes directly between a tax authority and Tax & statutory filings once an assessment, enquiry or audit is open. The external-party row (Tax authorities, "Filings, assessments", two-way) and the single-point-of-contact decision read differently; the decision is the later statement and is followed here.
2. **The line between routine and inquiry: settled** (Risk & Compliance 10). Routine questions on a filed tax return stay in Tax & statutory filings; an assessment, enquiry or audit runs the inquiry journey, of which the tax journey is a concrete case. Which statutory filing capability answers a routine question is not named.
3. Whether a contested assessment becomes a matter for Disputes & claims (journey gap).
4. Whether an outside tax adviser takes part in an assessment, and who instructs it. For filings, one outside tax firm prepares the returns (Finance & Investor Relations 11); for disputes and inquiries, Disputes & claims instructs outside counsel (Risk & Compliance 14). Neither names an adviser for an assessment.
5. What the need for a legal hold must state (which records, held where), and whether it is stated once or again as the matter widens. Business Support's legal hold handling records that what a request must hold is not recorded.
6. How the Payables specialist and the Billing operations specialist supply records they hold: inside the domain no message is needed, but nothing says who assembles and who confirms.
7. Whether more than the Financial controller's approval is needed before facts and records go to Compliance.
8. Who asks for the hold to be lifted when the tax matter ends: `mgmt:journey/tax-assessment-or-audit` ends with "records are released from hold", and no capability names the release.
9. Which security, privacy and retention requirements bind the facts and records supplied, and what personal data may be included.
10. Outside rules on tax examinations, time limits for answering and record keeping (US federal, the states involved, which are not listed; then Canada) have no source in the RAG.
