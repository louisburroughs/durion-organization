---
id: mgmt:catalog/capability/control-testing
status: accepted
steward: mgmt:role/compliance-officer
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [mgmt:capability/control-testing]
sources:
  - ontologies/management/domain-models/decisions-steward-survey.md (Risk & Compliance 7)
  - ontologies/management/domain-models/decisions-steward-survey.md (Risk & Compliance 8)
  - ontologies/management/domain-models/decisions-steward-survey.md (Risk & Compliance 9)
  - ontologies/management/domain-models/domain-map.md (Risk & Compliance, Compliance; Decisions from review, independent audit; outside auditor as a role)
  - ontologies/management/domain-models/context-map.md (Enterprise risk and Compliance, "Obligations; control status"; External auditors and Compliance, "Control testing"; Risk & Compliance shared kernel; Risk & Compliance to all domains)
  - ontologies/management/domain-models/journey-map.md
  - ontologies/management/knowledge-graph/graph.yaml (capability, roles and mode)
  - mgmt:catalog/policy/obligations-published-once-for-every-domain
  - mgmt:catalog/contract/board-reporting
  - mgmt:catalog/contract/enterprise-risk-register
---

# Control testing

Tests whether the controls that meet each obligation work, including testing by external auditors, and reports control status back to enterprise risk and the findings to Governance for board reporting.

## Where it sits

Compliance subdomain, Risk & Compliance domain, Management Team. (A subdomain says where the responsibility lives; it does not act.) Risk, obligation and control are a shared kernel inside Risk & Compliance (context map, section 2), so control status passes to Enterprise risk inside one domain. External auditors connect to Compliance as an external party, through an anti-corruption layer (context map, external parties: "External auditors, Compliance, Control testing, Two-way").

## Roles

- Accountable: Compliance officer (`mgmt:role/compliance-officer`).
- Contributing: Enterprise risk officer (receipt of control status into the risk register); Outside auditor (testing of controls as part of the outside audit; a role held outside Durion, which still connects as an external party: domain map, Decisions from review).
- In the journeys that use it, the Financial controller, the Treasurer, the Standards steward and the Corporate secretary also appear at its stages (`mgmt:journey/control-testing-cycle`, stages 2, 3 and 6).

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate. Mode: AI-led and human-approved, with a deterministic secondary mode. Provider: in-house. Reason given in the graph: many tests can be coded or run by AI on evidence; a role holder must approve results reported to Governance and auditors.

## Starts when

A control testing period opens, or an external audit is scheduled (`mgmt:journey/control-testing-cycle`, trigger). In `mgmt:journey/enterprise-risk-reporting-cycle` it is used at stage 3, "Intake of control status from Compliance", after a reporting period for enterprise risk opens.

## Ends when

Every control that was tested has a known status approved by the Compliance officer, the control status is with Enterprise risk, and the findings are available to Governance for the board's reporting (`mgmt:journey/control-testing-cycle`, outcome; graph description).

## Exceptions

Settled by a recorded statement:

- A test result that the Compliance officer has not approved is not control status and is not reported as a finding (graph mode and its reason; candidate).
- Testing by the outside auditor is part of this capability; the auditor is arranged by Governance and reports to the board (domain map, Decisions from review, "Is there an independent audit of Durion's books and controls?").
- A shortfall a test finds is followed up in `mgmt:capability/control-remediation-follow-up`, not here (that capability's graph description).

Not settled; each is an open question:

- The split between the outside financial audit (Governance), certification audits (Standards) and control testing (Compliance) (gap, `mgmt:journey/control-testing-cycle`, stage 3).
- What a test consists of, how often a control is tested, and what statuses a control can have.
- How evidence reaches Compliance from the domain that operates a control: no context-map row carries it.

## Rules it depends on

- [`mgmt:catalog/policy/obligations-published-once-for-every-domain`](../policies/obligations-published-once-for-every-domain.md): the controls tested are the required controls published with the obligations.
- Context map, section 1, Enterprise risk and Compliance (both ways), "Obligations; control status" ("controls report back"); no catalog entry.
- Context map, external parties, External auditors and Compliance, "Control testing"; no catalog entry.

No catalog rule says how a control is tested.

## Used by

- `mgmt:journey/enterprise-risk-reporting-cycle`, stage 3.
- `mgmt:journey/control-testing-cycle`, stages 1, 2, 3, 5 and 7.
- Also, per the journey map: `mgmt:journey/annual-financial-statements-and-audit` (3), `mgmt:journey/fraud-prevention-strategy-cycle` (3), `mgmt:journey/regulatory-requirement-to-standard` (6), `mgmt:journey/standard-non-conformance` (1), `mgmt:journey/certification-and-external-audit` (3), `mgmt:journey/board-reporting-cycle` (1), `mgmt:journey/outside-audit-cycle` (2).

## Specification

[`../specifications/control-testing.feature`](../specifications/control-testing.feature)

## Contract

[`../contracts/control-testing.md`](../contracts/control-testing.md) (draft)

## Open questions

1. What a control test consists of, how often each control is tested, which controls are tested in a period, and what statuses a control can have. No source states any of them.
2. Who defines a required control and which domain operates it (Management glossary, "Required control": not decided). Until then it is not known whom a test draws evidence from.
3. How evidence of a control's working reaches Compliance from the domain that operates it. No context-map row carries it (the treasury controls contract raises the same point for its controls).
4. *Settled (steward survey Risk & Compliance 8 and 9; confirmations of 10 December 2026, point 16):* control findings reach Governance as control status, for the board, over the Management context-map row Compliance to Governance.
5. The split between the outside financial audit (Governance) and control testing (Compliance), and what the outside auditor's testing hands to Compliance as distinct from what it reports to the board. *Decided for certification (steward survey Risk & Compliance 9, 7 December 2026):* certification stays in its own journey in Standards, which deals with the certification body; its findings, a refusal or a loss reach Compliance as shortfalls that start remediation and a retest; Compliance's control status carries them to the register and the board; which certifications to pursue is decided by the Management Team on Standards' proposal. *Settled for the outside auditor (steward survey Strategy & Governance 8 and Risk & Compliance 8; confirmations of 10 December 2026, point 16):* the outside auditor is chosen in Governance and reports to the board; Governance passes its findings to Compliance; the auditor's test result stands as given here.
6. What the Compliance officer's approval tests. *Decided (steward survey Risk & Compliance 8):* an outside auditor's result stands as given and needs no approval here. Also decided (steward survey Risk & Compliance 7): named control-test evidence that law requires is kept and inspected inside Human Resources, not here.
7. What happens when the outside auditor's testing is late or not delivered.
8. Whether control status is needed for every enterprise risk report (the risk appetite reporting and risk assessment contracts both leave "whether always" open).
9. Jurisdiction: whether any law (US federal, Delaware, a US state, or Canada) requires particular control testing or attestation of Durion is not in the RAG; listed as evidence needed, no law is stated here.
