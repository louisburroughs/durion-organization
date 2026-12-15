---
id: mgmt:catalog/capability/financial-statement-preparation
status: accepted
steward: mgmt:role/financial-controller
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [mgmt:capability/financial-statement-preparation]
sources:
  - ontologies/management/domain-models/domain-map.md (Finance & Investor Relations, Accounting & financial reporting; Decisions from review, "Is there an independent audit of Durion's books and controls?"; Responsibilities confirmed in review)
  - ontologies/management/domain-models/context-map.md (section 1, links of Accounting & financial reporting; section 3, External auditors)
  - ontologies/management/domain-models/journey-map.md (Raising capital from new investors)
  - mgmt:catalog/policy/books-kept-per-team-and-consolidated
  - mgmt:catalog/policy/disclosure-gate-for-what-leaves-the-company
  - mgmt:catalog/contract/due-diligence-support
  - ontologies/management/knowledge-graph/graph.yaml (capability, roles and journeys)
  - ontologies/management/domain-models/decisions-steward-survey.md (Finance & Investor Relations 12)
---

# Financial statement preparation

Produces the company's financial statements and supports their audit by external auditors.

## Where it sits

Accounting & financial reporting subdomain, Finance & Investor Relations domain, Management Team. (A subdomain says where the responsibility lives; it does not act.) The books and the period close the statements are drawn from sit in the same subdomain (`mgmt:capability/team-and-consolidated-bookkeeping`, `mgmt:capability/period-close`). Arranging the outside auditor sits in Governance; the auditor reports to the board (domain map, Decisions from review). Releasing statements to a prospective investor is not done here: it sits in New investor relations ([Due diligence support](due-diligence-support.md)), and reporting them to investors sits in Existing investor relations.

## Roles

- Accountable: Financial controller (`mgmt:role/financial-controller`).
- Contributing: Board member (`mgmt:role/board-member`): receipt of the audited financial statements; Outside auditor (`mgmt:role/outside-auditor`): audit of the financial statements. The Outside auditor is a role held outside Durion that connects as an external party (domain map, Decisions from review); it audits and does not prepare.
- In `mgmt:journey/capital-raise`, stage 4 also names the Investor relations officer and the Corporate secretary.

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate. Mode: AI-led and human-approved. Provider: in-house. Reason given in the graph: AI drafts statements from the closed books; an accountable role holder approves them and answers the auditors.

## Starts when

The books of a period are closed and its statements are due (graph: "from the closed books"). When statements are due is not recorded (Open questions 2).

In `mgmt:journey/capital-raise`, stage 4 ("Due diligence by prospective investors"), it starts when a due diligence request asks for the company's financial statements.

## Ends when

The financial statements are approved by the accountable role holder and are available to Existing investor relations (context map: "Investors receive the company's statements"), with the financial records available to Tax & statutory filings ("Filings come from the books"). Where an audit is under way, it ends for that audit when the outside auditor has what it asked for; the findings go to the board, not to this capability.

## Exceptions

Settled by a map, a decision or a catalog entry:

- The period is not closed: no statement is drafted as the company's financial statements from open books (graph, mode reason).
- A drafted statement that the accountable role holder has not approved does not stand as the company's financial statements (candidate mode).
- Statements supplied for a due diligence request leave the company only through the release approved in [Due diligence support](due-diligence-support.md), after the disclosure gate ([What leaves the company passes the disclosure gate](../policies/disclosure-gate-for-what-leaves-the-company.md)).

Not settled; each is an open question:

- No outside auditor has been arranged when an audit is to be supported.
- A prospective investor asks for audited statements and no audit is complete.
- A statement already approved is found to be wrong.
- The auditor's findings call for a change to the statements.

## Rules it depends on

- [The Management Team keeps the books, per team and consolidated](../policies/books-kept-per-team-and-consolidated.md) (Management Team, draft): point 1, the financial statements sit in Accounting & financial reporting.
- [What leaves the company passes the disclosure gate](../policies/disclosure-gate-for-what-leaves-the-company.md) (Management Team, draft): statements go to investors only under the disclosure policy.
- "Governance arranges it: an outside auditor who reports to the board" (domain map, Decisions from review). Recorded as a decision; no catalog entry.
- Which accounting standards the statements follow is not recorded (Open questions 1). No rule is stated here.

## Used by

- `mgmt:journey/capital-raise`, stage 4, "Due diligence by prospective investors".
- Also, per the graph, other journeys of the Management Team; not examined for this entry.

## Specification

[`../specifications/financial-statement-preparation.feature`](../specifications/financial-statement-preparation.feature)

## Contract

[`../contracts/financial-statement-preparation.md`](../contracts/financial-statement-preparation.md) (draft). No cross-domain contract was written: the links to Existing investor relations and Tax & statutory filings are inside the domain, the external auditors are an external party, and no context-map row links Accounting & financial reporting and Governance for the audit (Open questions 5).

## Personal data

Financial statements are not personal data by kind. Accounting records an auditor asks for may show persons (an employee's expense, a supplier who is an individual); whether and how such records are given is open (Open questions 6). The records stay in Accounting & financial reporting.

## Evidence

No outside evidence is in the RAG for this capability. Nothing in this entry states a legal or accounting rule. See the run notes, evidence needed.

## Open questions

1. Which accounting standards the statements follow, and which statements make up "the company's financial statements". Nothing is recorded (also an open question of the books policy).
2. For which periods statements are produced and when they are due.
3. Whether anyone beyond the accountable role holder approves the statements (the board, the CEO). The graph names the Financial controller only. Finance & Investor Relations 12 (7 December 2026) refers to "board-approved statements" for filings that need final figures, which are passed to Tax & statutory filings; how the board's approval reaches this capability is not recorded.
4. Whether statements given to prospective investors in a raise must be audited, and what is given when no audit is complete.
5. How the audit is carried: Governance arranges the auditor and holds the engagement and the findings; Accounting & financial reporting has the "Financial audits" interface with the external auditors. No row links the two subdomains, so how the engagement reaches Accounting, and how a finding that calls for a change to the statements comes back, is not recorded.
6. Whether accounting records that show persons may be given to the auditor, and under which safeguard.
7. What happens when an approved statement is found to be wrong after it has been passed on or released.
8. Outside law and standards that bind the statements and their audit (US federal and Delaware first, the states involved, then Canada) have no source in the RAG.
