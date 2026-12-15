---
id: mgmt:catalog/capability/finance-system-configuration
status: accepted
steward: mgmt:role/financial-controller
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [mgmt:capability/finance-system-configuration]
sources:
  - ontologies/management/domain-models/domain-map.md (Finance & Investor Relations, Accounting & financial reporting; Shared Operations, Workplace technology & support; Decisions from review, "Who runs the corporation's HR/payroll and finance systems?" and "Is the standard billing service part of the finance system?")
  - ontologies/management/domain-models/context-map.md (section 1, Workplace technology & support to Accounting & financial reporting)
  - ontologies/management/domain-models/journey-map.md
  - ontologies/management/knowledge-graph/graph.yaml (capability, roles and journeys)
  - mgmt:catalog/capability/funding-envelope-accounting
  - mgmt:catalog/capability/capital-allocation
  - ontologies/management/domain-models/decisions-steward-survey.md (Finance & Investor Relations 3)
  - ontologies/management/domain-models/reviews/open-register-2/CONFIRMATIONS.md (Confirmation 5)
  - ontologies/management/domain-models/reviews/open-register-2/confirm-apply/ROUND-2-OUTCOME.md (Q-028)
---

# Finance system configuration

Configures the corporation's finance system and looks after the data in it, on the platform administered in Workplace technology & support. This entry covers only what the journey *Allocating capital and funding envelopes across the product portfolio* needs: a change to the finance system's configuration so that the funding envelopes of a capital allocation can be held in the books against their products and teams. The capability's other changes (a new team's accounts, an accounting policy, a profit participation rule, a product or plan in central billing, a system brought into use) are not covered. It also covers one duty on the data, decided in the second confirmation cycle (Q-028, C-06, 10 December 2026): on the outside fraud investigation, Compliance says which records in the finance system to preserve under the legal hold it has requested, and they are kept from change and disposal while the hold lasts (`record-preservation-instruction`). Only which records is taken in: the hold notice stays with Compliance, and nothing about who is implicated is received (Confirmation 5).

## Where it sits

Accounting & financial reporting subdomain, Finance & Investor Relations domain, Management Team. (A subdomain says where the responsibility lives; it does not act.) The system is split by layer, by decision: Accounting & financial reporting owns the configuration and the data; Workplace technology & support (Shared Operations) administers the platform, meaning accounts, integrations and vendor contact (Management domain map, Decisions from review, "Who runs the corporation's HR/payroll and finance systems?"). The standard billing service is not part of the finance system; its configuration and data sit in Revenue collection & billing operations (Decisions from review, "Is the standard billing service part of the finance system?").

Funding envelopes are decided in Capital planning ([Capital allocation](capital-allocation.md)) and recorded and tracked in [Funding envelope accounting](funding-envelope-accounting.md); nothing is decided or recorded as an envelope here.

## Roles

- Accountable: Financial controller (`mgmt:role/financial-controller`).
- Contributing: Compliance officer (`mgmt:role/compliance-officer`): judges in the hold request whether Accounting may be implicated (R-01, fourth open register). The graph also ties the Financial controller to this capability for record preservation (R-27), which is part of its accountability. The Workplace technology administrator (`mgmt:role/workplace-technology-administrator`) does the platform work in `mgmt:journey/finance-system-change` (stage 3); the graph ties the capability to the Workplace technology & support subdomain ("administration of the platform: accounts, integrations and vendor contact"), not to that role.
- In this journey the journey map names the Financial controller and the Treasurer at stage 6; the Treasurer is accountable for the envelopes, not for this capability.

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate. Mode: AI-led and human-approved. Provider: in-house. Reason given in the graph: AI can prepare and test changes; a role holder approves each because configuration determines what the books record.

## Starts when

In this journey: funding envelopes are to be recorded in the books (stage 6) and the finance system's configuration has to change for it to hold them against their products and teams. In its own journey: an accounting policy, team structure, profit participation rule or reporting need changes (trigger of `mgmt:journey/finance-system-change`, candidate).

## Ends when

In this journey: the finance system, in a change a role holder approved, can hold a funding envelope against each product and team concerned, so that funding envelope accounting can record and track it. The data already in the finance system is as it was.

## Exceptions

Settled by a recorded decision or an existing rule:

- A change has been prepared and no role holder has approved it: it does not take effect, and the finance system holds what it held before (graph, mode reason; a candidate).
- What is asked for is platform work (accounts, integrations, vendor contact): it is not done here; it sits in Workplace technology & support (decision above).
- A prepared change would set or alter a funding envelope: it is not made. An envelope comes only from the decided capital allocation (Management glossary, "Funding envelope" and "Capital allocation"; capital allocation contract, guarantee 5).
- What is asked for is a change to the billing service: it is not made here; the billing service is separate (decision above).

- A change is put forward before the capital allocation is approved, or where the accounts and forms already held fit the approved envelopes: no change is made (Finance & Investor Relations 3, 7 December 2026).
- A change has not been tested: it does not take effect. Every change can be reversed (Finance & Investor Relations 3).
- The role holder who configures is to post entries: they do not; whoever configures does not post entries (Finance & Investor Relations 3).

Not settled; each is an open question:

- How a test is run and recorded; no capability names testing a finance system change (gap in `mgmt:journey/finance-system-change`, stage 4).
- What has to be configured for an envelope depends on what a funding envelope contains, which is not defined (Management glossary, "Funding envelope").
- A change needs platform work first and that work is not done.

## Rules it depends on

- "Accounting & financial reporting owns the configuration and data; Workplace technology & support administers the platform" (Management context map, Workplace technology & support to Accounting & financial reporting; Decisions from review). Recorded; no catalog entry.
- [Portfolio capital is planned apart from the corporation's own capital spending](../policies/portfolio-capital-apart-from-corporate-own-spending.md) (Management Team, draft): no envelope exists for the corporation's own capital spending, so nothing is configured to hold one.
- [Workplace technology stays within Business Support's security and access policies](../policies/workplace-technology-within-security-and-access-policies.md) (Management Team, draft): the platform the finance system runs on is administered under it.
- "Finance operates the fraud controls under Compliance's strategy" (Management context map, Compliance to Accounting & financial reporting). The journey map places Financial fraud controls beside this capability when a change is released (`mgmt:journey/finance-system-change`, stage 4); what the controls require of a configuration change is not recorded.
- Business Support's security and privacy policies bind every team as they are (context-map design rules, `CLAUDE.md`). Which of them apply to this system's configuration and data is not in a catalog entry this entry rests on.

## Used by

- `mgmt:journey/portfolio-capital-allocation`, stage 6, "Recording of envelopes in the books and notice to teams" (the journey this entry was written for).
- Also, in the Management graph, not covered by this entry: `mgmt:journey/finance-system-change` (stages 2 and 4), its home journey; `mgmt:journey/venture-financial-setup` (stage 3); `mgmt:journey/product-billing-setup` (stage 5); `mgmt:journey/profit-participation-rule-change` (stage 4); `mgmt:journey/internal-system-lifecycle` (stages 1 and 4).

## Specification

[`../specifications/finance-system-configuration.feature`](../specifications/finance-system-configuration.feature)

## Contract

[`../contracts/finance-system-configuration.md`](../contracts/finance-system-configuration.md) (draft)

## Personal data

None in what this entry covers: a funding envelope is set for a product and team, never for a person. The finance system's other data (payroll costs by team, expense reimbursements, supplier and payment records) may include personal data; it is held in Accounting & financial reporting and is outside this entry.

## Evidence

No outside evidence is in the RAG for this capability. Nothing in this entry states a legal rule. Points still needed are in Open question 8.

## Open questions

1. **Testing: settled.** Every change is tested before use and can be reversed (Finance & Investor Relations 3). How a test is run and recorded, and whether testing gets a capability of its own, are not recorded (`mgmt:journey/finance-system-change`, stage 4 gap).
2. **Segregation: settled.** Whoever configures does not post entries (Finance & Investor Relations 3). The graph names the Financial controller as accountable both here and for the books; which role posts and which configures is a role question (Management domain map, open questions).
3. What is configured for a funding envelope: it follows what an envelope contains (amount, period, conditions), which is not defined.
4. **When a change is needed: settled.** Only after the allocation is approved and an envelope needs new accounts or forms (Finance & Investor Relations 3). The graph's `precedes` from Capital allocation becomes `requires`.
5. How a need for platform work reaches Workplace technology & support, and what a change does while it waits. The context-map row carries platform administration to Accounting & financial reporting; its cross-domain contract is not written (it belongs to Workplace technology & support, the side that owns what is exposed).
6. "Notice to teams" in stage 6: it is not done by this capability. The funding envelope reaches teams through Product portfolio management (Finance & Investor Relations 1), so the stage's "notice to teams" belongs there.
7. Whether the same contract holds for the capability's other uses, some of which touch personal data: not written here.
8. Outside evidence is missing (US first, federal law and the states involved, which are not listed; then Canada): what financial-reporting, record-keeping or internal-control rules require of changes to an accounting system and of keeping its data (Delaware for the entity). Nothing in the RAG covers it, and nothing here states it.
9. **Preservation under a legal hold: settled where it is received** (Q-028; C-06). **Who carries out the preservation: answered** (The Board, R-27, third open register item mgmt3-104, 10 December 2026; The Board's own choice): the Financial controller approves and carries it out, unless Accounting may be implicated; then the Records manager (`bss:role/records-manager`) places the hold. Who judges that Accounting may be implicated is not recorded. The Board confirmed on 10 December 2026 (K-11) that this stands together with Risk & Compliance 10 and mgmt2-034: Compliance requests the hold, and on finance records these roles place it. *Answered since* (The Board, fourth open register, 11 December 2026): the Compliance officer judges whether Accounting may be implicated and records it in the hold request (R-01); where it is not ruled out, the Records manager places the hold and the records-to-preserve instruction goes to Records management & retention, not here (C-06). No cross-domain contract or event yet carries the instruction from Compliance.
