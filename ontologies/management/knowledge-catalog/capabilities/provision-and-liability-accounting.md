---
id: mgmt:catalog/capability/provision-and-liability-accounting
status: accepted
steward: mgmt:role/financial-controller
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [mgmt:capability/provision-and-liability-accounting]
sources:
  - ontologies/management/domain-models/domain-map.md (Finance & Investor Relations, Accounting & financial reporting; Risk & Compliance, Disputes & claims; Decisions from review, "Where do card chargebacks end and disputes begin, and does Disputes & claims cover claims against parties other than suppliers?")
  - ontologies/management/domain-models/context-map.md (section 1, Accounting & financial reporting to Tax & statutory filings; section 2, All domains to Risk & Compliance, Risk & Compliance to all domains)
  - ontologies/management/domain-models/journey-map.md (Financial wind-down of a retired, sold or transferred product, stage 4; Closing the books for a period, stage 3)
  - ontologies/management/knowledge-catalog/glossary.md (The books, Closed period, Actuals)
  - mgmt:catalog/policy/books-kept-per-team-and-consolidated
  - mgmt:catalog/contract/team-and-consolidated-bookkeeping
  - ontologies/management/knowledge-graph/graph.yaml (capability, basis "proposal"; roles and journeys)
---

# Provision and liability accounting

Recognizes and records provisions, penalties and contingent liabilities in the books when claims, assessments or customer commitments give rise to them.

## Where it sits

Accounting & financial reporting subdomain, Finance & Investor Relations domain, Management Team. (A subdomain says where the responsibility lives; it does not act.) The capability is a proposal of the graph; no domain-map line names it. What gives rise to a provision arises elsewhere (graph edges): claims by or against the company in Disputes & claims, regulatory penalties and obligations in Compliance, known financial exposures and insurance cover in Enterprise risk, tax assessments and penalties in Tax & statutory filings. Those subdomains decide and handle the matter; only its recording in the books sits here.

## Roles

- Accountable: Financial controller (`mgmt:role/financial-controller`).
- Contributing: none named in the graph. The journeys name the Enterprise risk officer, the Compliance officer and the Disputes and claims coordinator beside it in their own stages.

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate. Mode: AI-led and human-approved. Provider: in-house. Reason given in the graph: AI can draft the estimate from the claim or assessment; recognising and measuring it is a judgement a role holder approves.

## Starts when

A claim, an assessment, a penalty or a customer commitment that may give rise to a provision becomes known. In `mgmt:journey/product-financial-wind-down`, stage 4 ("Provision for remaining obligations and disposal of assets"): a product is retired, sold or spun off and obligations remain after its billing has ended and its suppliers are settled.

## Ends when

The provision, penalty or contingent liability a role holder has approved is recorded in the books; or the proposal is declined and nothing is recorded.

## Exceptions

Rests on the candidate mode, not on a rule:

- A proposed provision is in the books only once a role holder has approved it; a declined proposal does not stand.

Settled by a map or a decision:

- Recording a provision decides, settles and pays nothing: a claim is handled in Disputes & claims (Decisions from review), a payment is made in Payables within a payment run, and an inquiry is led in Compliance.

Not settled; each is an open question:

- The accounting policy on when a provision is recognised, how it is measured and when a contingent liability is only disclosed.
- Which obligations remain when a product is retired, sold or spun off, who states them, and which pass to a buyer.
- How a claim, penalty, exposure or commitment reaches this capability: no context-map row carries it.
- An entry that belongs to a closed period.

## Rules it depends on

- [The Management Team keeps the books, per team and consolidated](../policies/books-kept-per-team-and-consolidated.md) (Management Team, draft).
- The accounting policies the books follow ([Accounting policy maintenance](accounting-policy-maintenance.md)). None is recorded; an entry requires a policy in force (Finance & Investor Relations 10).
- Context map, section 2: each domain reports to Risk & Compliance in its own terms, and Risk & Compliance publishes obligations and required controls once for every domain. Nothing there states what reaches the books.

## Used by

- `mgmt:journey/product-financial-wind-down`, stage 4, "Provision for remaining obligations and disposal of assets".
- `mgmt:journey/period-close`, stage 3, "Recording of provisions, accruals and asset entries".
- Also, per the journey map: recording of insurance recoveries, regulatory outcomes, lawsuit exposure and payment, customer and vendor dispute outcomes, chargeback outcomes, the profit participation liability, a tax assessment's expected outcome and a fraud loss; not examined for this entry.

## Specification

[`../specifications/provision-and-liability-accounting.feature`](../specifications/provision-and-liability-accounting.feature)

## Contract

[`../contracts/provision-and-liability-accounting.md`](../contracts/provision-and-liability-accounting.md) (draft). No cross-domain contract was written: no context-map row carries a claim, a penalty, an exposure or a commitment to Accounting & financial reporting.

## Personal data

An obligation is not personal data by kind. A claim may be by or against a person; the facts of the claim are then personal data, held in Disputes & claims, and only the kind of obligation and its amount are named here.

## Evidence

No outside evidence is in the RAG for this capability. Nothing in this entry states an accounting standard on provisions and contingencies or a tax rule. See the run notes, evidence needed.

## Open questions

1. The accounting policy on provisions and contingent liabilities is not recorded, and no accounting framework is named for the books.
2. In a wind-down, which obligations remain (customer commitments, supplier contracts being exited, warranties given to a buyer), who states them and in whose accounts they are held once the team's accounts are closed.
3. No context-map row carries a claim, a penalty, an exposure, an assessment's facts or a customer commitment to this capability. The Product Team holds the register of what Durion owes a customer after a contract is signed (Decisions from review); nothing carries it here either.
4. Who may approve a provision, and whether a large one needs more than the accountable role (for example the board).
5. What of a claim may be shown in the books and to whom, given that claim facts and legal advice are confidential.
6. An entry for a period that is closed (the bookkeeping contract stops on the same point).
7. How a provision is released or used when the matter ends, and what tells this capability that it has ended.
8. Outside rules on recognising and disclosing provisions and contingencies, and on the deductibility of penalties (US first, then Canada), have no source in the RAG.
