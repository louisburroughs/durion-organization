---
id: mgmt:catalog/capability/control-remediation-follow-up
status: draft
steward: TBD
version: 0.1.0
graph_nodes: [mgmt:capability/control-remediation-follow-up]
sources:
  - ontologies/management/domain-models/domain-map.md (Risk & Compliance, Compliance)
  - ontologies/management/domain-models/context-map.md (Enterprise risk and Compliance, "Obligations; control status"; Risk & Compliance shared kernel; Compliance to Standards, "Regulatory requirements"; External auditors rows)
  - ontologies/management/domain-models/journey-map.md
  - ontologies/management/knowledge-graph/graph.yaml (candidate capability, roles and mode; none agreed)
  - mgmt:catalog/policy/obligations-published-once-for-every-domain
  - mgmt:catalog/contract/control-testing
  - mgmt:catalog/contract/regulatory-filings-and-inspections
---

# Control remediation follow-up

Records the shortfalls that control testing, audits and inspections find, agrees a fix with the domain that operates the control, and follows it up until the control is retested.

## Where it sits

Compliance subdomain, Risk & Compliance domain, Management Team. (A subdomain says where the responsibility lives; it does not act.) Open shortfalls pass to Enterprise risk as control status inside the one domain (graph edge; context map, shared kernel "Risk, obligation and control"). The fix itself is carried out in the domain that operates the control, not here.

## Roles

Candidates from the graph; none is agreed.

- Accountable: Compliance officer (`mgmt:role/compliance-officer`).
- Contributing: Standards steward (update of a working standard when a fix requires it); Enterprise risk officer (recording of open shortfalls as control status).
- The role that agrees a fix for the domain operating the control is not named: who operates a required control is not decided (Management glossary, "Required control").

## How it is done

Candidate. Mode: AI-led and human-approved, with a deterministic secondary mode. Provider: in-house. Reason given in the graph: AI can record shortfalls, propose fixes and chase them by rule; a role holder agrees each fix with the operating domain.

## Starts when

Control testing, an audit or an inspection finds a shortfall in a control (graph description; `mgmt:journey/control-testing-cycle`, stage 4; `mgmt:journey/regulatory-inspection`, stage 5; `mgmt:journey/outside-audit-cycle`, stage 4; `mgmt:journey/certification-and-external-audit`, stage 5; `mgmt:journey/government-inquiry-response`, stage 6). In `mgmt:journey/enterprise-risk-reporting-cycle` it is used at stage 3, where the open shortfalls are taken in as control status.

## Ends when

The fix agreed with the operating domain has been made and the control has been retested (graph description; `mgmt:journey/control-testing-cycle`, stage 7 and outcome: "shortfalls are fixed and retested").

## Exceptions

Settled by a recorded statement:

- A fix stands only once it is agreed with the domain that operates the control and the Compliance officer has approved it (graph description and mode reason; candidate).
- A shortfall stays open, and shows as control status in Enterprise risk, until the control is retested (graph description; graph edge "destination of open shortfalls as control status").
- The retest is made in `mgmt:capability/control-testing`, not here (`mgmt:journey/control-testing-cycle`, stage 7).

Not settled; each is an open question:

- The operating domain and Compliance do not agree on a fix.
- A fix is not made, or is late; no time limit is recorded.
- The retest shows the control still does not work.
- A fix requires a working standard to change: the graph names the Standards steward, and no context-map row carries the request to Standards.

## Rules it depends on

- [`mgmt:catalog/policy/obligations-published-once-for-every-domain`](../policies/obligations-published-once-for-every-domain.md): the controls followed up are the published required controls.
- Context map, section 1, Enterprise risk and Compliance (both ways), "Obligations; control status"; no catalog entry.
- Context-map design rule: Product Teams are customers; an interface to them is never a routine approval gate (`CLAUDE.md`). Agreeing a fix with a team is an agreement, not an instruction; what follows when none is reached is open.

No catalog rule says how a shortfall is fixed or by when.

## Used by

- `mgmt:journey/enterprise-risk-reporting-cycle`, stage 3.
- `mgmt:journey/control-testing-cycle`, stages 4 and 7.
- `mgmt:journey/regulatory-inspection` (5), `mgmt:journey/government-inquiry-response` (6), `mgmt:journey/certification-and-external-audit` (5), `mgmt:journey/outside-audit-cycle` (4).

## Specification

[`../specifications/control-remediation-follow-up.feature`](../specifications/control-remediation-follow-up.feature)

## Contract

[`../contracts/control-remediation-follow-up.md`](../contracts/control-remediation-follow-up.md) (draft)

## Open questions

1. Which domain operates each required control, and which role agrees a fix for it (Management glossary, "Required control": not decided). Until then no fix can be agreed with a known counterpart.
2. What follows when the operating domain and Compliance do not agree on a fix, in particular when the control is operated in a Product Team, to which an interface is never a routine approval gate.
3. Whether a fix has a time limit, and what follows when it is late or not made.
4. What follows a retest that shows the control still does not work: whether the shortfall stays open under the same fix or a new fix is agreed.
5. How a fix that requires a change to a working standard reaches Standards. The context map's only row from Compliance to Standards carries "Regulatory requirements". Needs agreement from `mgmt-shared-operations`.
6. How shortfalls reach this capability from the outside auditor's findings (which the context map sends to Governance), from certification audits (Standards) and from a government inquiry: no context-map row carries any of them to Compliance as shortfalls. Inspection findings arrive inside Compliance (regulatory filings and inspections contract).
7. What the Compliance officer's approval of a fix tests, and whether recording a shortfall and closing it each need an approval of their own.
8. Whether a shortfall may name a person (for example a control a named role holder did not operate). This entry assumes it may not; where such facts would be held is not decided.
9. Jurisdiction: whether any law (US federal, a US state, or Canada) sets a time limit or a reporting duty for remediating a finding of a regulator or an auditor is not in the RAG; listed as evidence needed, no law is stated here.
