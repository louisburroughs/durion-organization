---
id: mgmt:catalog/capability/outside-auditor-arrangement
status: draft
steward: TBD
version: 0.1.0
graph_nodes: [mgmt:capability/outside-auditor-arrangement]
sources:
  - ontologies/management/domain-models/domain-map.md (Strategy & Governance, Governance; Decisions from review on the independent audit, the outside auditor as a role, and roles held outside Durion)
  - ontologies/management/domain-models/context-map.md (section 3, External auditors and Governance, Compliance, Accounting & financial reporting)
  - ontologies/management/domain-models/journey-map.md
  - ontologies/management/knowledge-graph/graph.yaml (candidate capability, mode, roles and edges)
  - mgmt:catalog/policy/outside-audit-arranged-in-governance
  - mgmt:catalog/contract/financial-statement-preparation
  - mgmt:catalog/contract/control-testing
  - mgmt:catalog/contract/board-reporting
  - ontologies/management/domain-models/decisions-steward-survey.md (Strategy & Governance 1)
  - ontologies/management/domain-models/decisions-steward-survey.md (Strategy & Governance 8)
---

# Outside auditor arrangement

Arranges the independent audit of Durion's books and controls by an outside auditor who reports to the board.

The arrangement audits nothing itself and supplies nothing to be audited: the books and financial statements come from Accounting & financial reporting and the control testing results from Compliance (graph edges of this capability).

## Where it sits

Governance subdomain, Strategy & Governance domain, Management Team. (A subdomain says where the responsibility lives; it does not act.) The external auditors connect to Governance as an external party, through an anti-corruption layer (context map, section 3: "The audit engagement Governance arranges; findings reported to the board" and "Audit findings, management letters"). The same external party also connects to Compliance ("Control testing") and to Accounting & financial reporting ("Financial audits").

## Roles

Candidates from the graph; none is agreed.

- Accountable: Corporate secretary (`mgmt:role/corporate-secretary`).
- Contributing: Chief executive officer (`mgmt:role/chief-executive-officer`; "Management Team side of the audit engagement"); Board member (`mgmt:role/board-member`; "Receipt of the outside auditor's report"); Outside auditor (`mgmt:role/outside-auditor`; "Independent audit of the books and controls under the engagement").
- The Outside auditor is a role held outside Durion: the firm holds the role and still connects as an external party (domain map, Decisions from review).
- In `mgmt:journey/outside-audit-cycle`, stage 1 also names the Corporate buyer (`mgmt:role/corporate-buyer`), for vendor sourcing and corporate purchasing.

## How it is done

Candidate. Mode: AI-assisted. Provider: third-party. Reason given in the graph: the audit needs independent outside expertise; a Durion role holder selects and engages the auditor and works with them, with AI help.

## Starts when

An audit is due, or the board or investors call for one (trigger of `mgmt:journey/outside-audit-cycle`). In `mgmt:journey/control-testing-cycle` and `mgmt:journey/annual-financial-statements-and-audit` it is used at stage 3, when the outside auditor tests or audits.

## Ends when

An outside auditor stands as arranged for the audit, engaged to report to the board, and what the auditor reports has reached Governance for the board (context map: "findings reported to the board"). The report's way to the board is [Board reporting](board-reporting.md); the journey's outcome is that the auditor's report has reached the board and the shortfalls it found are with Compliance for follow-up.

## Exceptions

Settled by a recorded decision or an existing contract:

- No outside auditor has been arranged when an audit is to be supported or the auditor's testing is to be taken in: nothing is named as the auditor, and the matter comes to Governance (financial statement preparation contract, `mgmt.not-ready.outside-auditor-not-arranged`; control testing contract, precondition 4).

None of the following is settled; each is an open question.

- The board itself appoints the auditor, or objects to the auditor selected (gap in the journey, stage 1).
- The auditor selected does not take the engagement, or cannot be independent of Durion.
- The auditor's report is late or is not delivered.
- The engagement must be signed, or its cost needs a budget confirmation or the board's approval.
- The auditor is to be replaced during an engagement.

## Rules it depends on

- [The outside audit is arranged in Governance, and the auditor reports to the board](../policies/outside-audit-arranged-in-governance.md) (Management Team, draft; written with this entry).
- [Buying for the corporation sits in Procurement and is paid through Payables](../policies/corporate-buying-sits-in-procurement.md) (Management Team, draft): its open question asks whether the outside auditor is always bought through Procurement.
- [Signing authority kept in Governance](../policies/signing-authority-kept-in-governance.md) and [Contracts above delegated limits signed in Governance](../policies/contracts-above-delegated-limits-signed-in-governance.md) (Management Team, draft): the engagement is a contract of the corporation; who signs it is open, and the delegated limits are not defined.
- [What leaves the company passes the disclosure gate](../policies/disclosure-gate-for-what-leaves-the-company.md) (Management Team, draft): whether what is given to the auditor passes the gate is open (its own open question on which material must pass).
- External parties connect through an anti-corruption layer (Management context map, section 3; no catalog entry).

## Used by

- `mgmt:journey/outside-audit-cycle`, stage 1, "Selection and engagement of the auditor".
- `mgmt:journey/control-testing-cycle`, stage 3, "Testing by the outside auditor".
- `mgmt:journey/annual-financial-statements-and-audit`, stage 3, "Audit by the outside auditor".
- `bss:journey/records-production`, stage 1 (Business Support graph).

## Specification

[`../specifications/outside-auditor-arrangement.feature`](../specifications/outside-auditor-arrangement.feature)

## Contract

[`../contracts/outside-auditor-arrangement.md`](../contracts/outside-auditor-arrangement.md) (draft). No cross-domain contract was written: the external auditors are an external party, and no context-map row links Governance with Accounting & financial reporting, Compliance or Procurement for the audit (Open questions 5 and 6).

## Personal data

The engagement is with a firm, not a person; whether a contact at the firm is a person whose details are held is open (the same question as for a supplier's contact, vendor sourcing and selection entry). The auditor's findings are not personal data by kind; whether a finding may name a person, and where such a finding is held, is not recorded. Whatever is held stays in Governance.

## Open questions

1. Whether the board itself appoints the auditor (gap in `mgmt:journey/outside-audit-cycle`, stage 1). Until it is decided, no scenario says who makes the selection final beyond the capability's candidate mode.
2. Whether the audit firm is chosen and ordered through Procurement (vendor sourcing and selection, corporate purchasing) or chosen in Governance with Procurement's support. The graph says "support for the engagement of the audit firm as a corporate vendor"; the journey lists the three capabilities in one stage with no order. Needs agreement from `mgmt-shared-operations`.
3. What makes an auditor independent, and what a selection is measured against. Nothing is recorded, and the conflict-of-interest rule's content is not in a catalog.
4. What the audit covers and how often it is due ("books and controls" is all the domain map says), and whether one engagement covers the financial audit and the testing of controls. The split between the outside financial audit (Governance), certification audits (Standards) and control testing (Compliance) is not spelled out (gap in `mgmt:journey/control-testing-cycle`, stage 3).
5. How Accounting & financial reporting and Compliance learn that an auditor is arranged: their contracts depend on it and no context-map row carries it.
6. How the shortfalls an audit finds reach Compliance: the journey's outcome says they are with Compliance for follow-up, the context map sends the findings to Governance, and no row carries them on (`mgmt.undecided.audit-shortfall-link-not-agreed`). Whether this capability, board reporting or the auditor passes them on is not recorded. Needs agreement from `mgmt-risk-compliance`.
7. Who signs the engagement, and whether its cost needs a budget confirmation (Team budget & profit-share allocation) or the board's approval. The delegated signature and buying limits are not defined.
8. The context map has two rows between the external auditors and Governance; whether they are one link or two is not recorded.
9. What follows when the auditor does not take the engagement, reports late or is to be replaced.
10. The journey's "Leads to" names audited statements to investors (Existing investor relations); whether investors may call for an audit directly, and by which link, is not recorded.
11. The journey `mgmt:journey/annual-financial-statements-and-audit` names the Governance rules steward at the stage that uses this capability, while the graph makes the Corporate secretary accountable. A role question; parked.
12. Outside law, standards and documents that may bind the audit (whether one is required, who appoints the auditor, auditor independence, what the board must receive) have no source in the RAG: Delaware and US federal law first, the states involved, the corporate documents and investor agreements, then Canada.
