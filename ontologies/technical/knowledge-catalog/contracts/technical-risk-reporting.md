---
id: tech:catalog/contract/technical-risk-reporting
status: accepted
steward: tech:role/reference-architect
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: tech:capability/technical-risk-reporting
graph_nodes: [tech:capability/technical-risk-reporting]
sources:
  - tech:catalog/capability/technical-risk-reporting
  - tech:catalog/specification/technical-risk-reporting
  - ontologies/technical/domain-models/domain-map.md
  - ontologies/technical/domain-models/context-map.md
  - ontologies/technical/domain-models/journey-map.md
  - ontologies/management/domain-models/domain-map.md
  - ontologies/management/domain-models/context-map.md
  - ontologies/management/domain-models/journey-map.md
  - ontologies/business-support/domain-models/journey-map.md
---

# Technical risk reporting: capability contract

Promises the Management Team that what reaches Enterprise risk as a technical risk found in architecture decisions has been approved by the Reference architect; and promises every team that a report assesses and treats nothing, changes no architecture decision and takes over no team's own risk report. The grouping of inputs and outputs is *Proposed*.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| Recorded architecture decisions | The decision records in which a risk may show, singly or as a pattern across several. *Proposed:* Open: whose records, and how a Product Team's reach the Technical Team (entry, open question 2) | Architecture decision practice (ADRs); *Proposed:* Open for a Product Team's records | no; *Proposed:* Open where a record names the people who decided (entry, Personal data) | always |
| Risk from gaps in or exceptions to standards | A technical risk that arises from a gap in, or an exception to, a standard | Standards proposer (`tech:role/standards-proposer`); Technical standards, same domain | no | when there is one. *Proposed:* Open: whether it is reported here with no recorded decision behind it (entry, open question 7) |
| *Proposed.* What a technical risk is, and how it is described | The terms a risk is put in so the enterprise risk register can take it. Open: no definition, taxonomy or rating scale is recorded (entry, open question 3) | Open; the taxonomy is Enterprise risk's (Management Team) | no | Open |
| *Proposed.* A reporting point | That risk signals are being collected for a review of the product portfolio, or a reporting period for enterprise risk has opened. Open: when reporting happens (entry, open question 4) | Enterprise risk (Management Team); an input fact, not a request to approve | no | Open |
| The Reference architect's approval | That the drafted report may go to the Management Team as it stands | Reference architect (`tech:role/reference-architect`) | no | always |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| A drafted technical risk report, awaiting approval | The technical risks found, with the recorded decisions they were found in; it reports nothing | Reference architect | no |
| The technical risk, reported | The approved report of technical risk found in architecture decisions | Enterprise risk (Management Team), by the context-map row "technical risk"; taken up in the Enterprise risk register (`mgmt:capability/enterprise-risk-register`) | no |
| The reported risk, for follow-through | What was reported, for use in proposed standards and reference architectures | Standards proposer; Reference architect; same domain (`tech:journey/technical-risk-reporting`, stage 4; context-map row from Architecture decision practice (ADRs) to Technical standards, "decisions") | no |
| *Proposed.* That nothing was reported | That no technical risk was found, or that the risk is not one this capability reports | Whoever asked | no |

## Preconditions

1. A recorded architecture decision, or a pattern across several, shows a technical risk (specification, first scenario, Given; `tech:journey/technical-risk-reporting`, trigger). Open: what a technical risk is (entry, open question 3).
2. A technical risk report has been drafted (graph mode reason; specification, "A drafted report reports nothing until the Reference architect has approved it").
3. The Reference architect has approved the report (graph mode; same scenario).

## Guarantees

1. *Proposed.* Nothing is reported to the Management Team until the Reference architect has approved the report; a drafted report reports nothing, and no risk signal rests on it ("A drafted report reports nothing until the Reference architect has approved it").
2. An approved report of technical risk reaches the Management Team, in Enterprise risk, where it can be taken into the enterprise risk register ("A technical risk found in recorded architecture decisions is reported to the Management Team once the report is approved").
3. A report decides no treatment: assessment and treatment of the risk are decided by the Management Team ("Reporting decides no treatment and changes no architecture decision").
4. A report changes no architecture decision of any team (same scenario; Technical domain map, scope decision "Architecture & platform services").
5. A security risk is not reported as technical risk; reporting security risk stays with the Business Support Team ("A security risk is not reported as technical risk"; Management context map, "security is Business Support's").
6. A report takes over no Product Team's own risk report: each Product Team reports its own product risk, including its AI agents' risk (Technical domain map, Decisions from review, "Who watches the risk from AI agents and from the AI model providers they depend on?"; no scenario, because how a risk seen in a product's decisions is then reported is open).

## Error behaviour

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| *Proposed.* A report is to reach the Management Team, or to be read as reported, and the Reference architect has not approved it | `tech.not-ready.technical-risk-report-not-approved` | Nothing is reported (guarantee 1) | Puts the drafted report to the Reference architect; the Management side waits or asks for the report |
| A report is to be approved and none has been drafted | `tech.not-ready.technical-risk-report-not-drafted` | Nothing is approved or reported | Drafts the report first |
| *Proposed.* The Reference architect declines the drafted report | `tech.declined.technical-risk-report-not-accepted` | The draft does not stand and nothing is reported | Changes the draft and proposes it again |
| *Proposed.* A report is asked for and no recorded decision shows a technical risk | `tech.not-found.no-technical-risk-to-report` | Open: whether a report saying so is given | Nothing; asks again at the next reporting point |
| *Proposed.* A report is asked about and none exists | `tech.not-found.no-technical-risk-report` | Nothing is returned; a draft is not returned in its place | Checks which report is meant |
| The capability is asked to assess, rank, treat or accept a risk, or to change or stop a team's architecture decision | `tech.declined.outside-technical-risk-reporting` | Nothing changes (guarantees 3 and 4) | Enterprise risk for assessment and treatment; the team that took the decision for the decision |
| A security risk is put forward to be reported as technical risk | `tech.declined.security-risk-not-reported-as-technical-risk` | It is not reported under this contract (guarantee 5) | Takes it to Business Support's Data Management & Security. *Proposed:* Open: no context-map row carries it there |
| *Proposed.* A risk is seen in a Product Team's own decisions, and no rule says how it is reported without taking over that team's report | `tech.undecided.risk-in-product-team-decisions` | Nothing about the product is reported on an assumption (guarantee 6) | Stops and raises the open question (entry, open question 1) |
| *Proposed.* It is needed what makes something a technical risk, or how it is described or rated for the register, and nothing is defined | `tech.undecided.technical-risk-not-defined` | Open | Stops and raises the open question (entry, open question 3) |
| *Proposed.* It is needed when reporting happens, and no reporting point is agreed | `tech.undecided.technical-risk-reporting-point-not-defined` | Open | Stops and raises the open question (entry, open question 4) |
| *Proposed.* A reliability risk, a risk from a gap in the standards with no recorded decision behind it, or a model-provider risk is put forward, and no rule says whether it is reported here | `tech.undecided.technical-risk-scope-not-defined` | Nothing is reported under this contract on an assumption | Stops and raises the open question (entry, open questions 5, 7 and 10) |
| *Proposed.* The report is asked for as an input to Business Support's security risk assessment | `tech.undecided.technical-risk-to-security-assessment` | Nothing is given on this contract | Stops and raises the open question (entry, open question 6) |

## Rules enforced

No catalog policy or invariant governs this capability (entry, "Rules it depends on"). Recorded lines the guarantees rest on, none with a catalog entry:

- Technical domain map, scope decisions "Architecture & platform services" and "Security, identity & compliance": guarantees 4 and 5.
- Technical domain map, Decisions from review, "Who watches the risk from AI agents and from the AI model providers they depend on?": guarantee 6.
- Management domain map, Enterprise risk: guarantees 2 and 3.

## Related capabilities

Edges to other capabilities of `mgmt:journey/portfolio-review-cycle` only. Report only; proposed.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| Technical risk reporting | triggers | Enterprise risk register (`mgmt:capability/enterprise-risk-register`) | A technical risk report is taken into the register (guarantee 2; Management context map, Technical Team to Enterprise risk, "Technical risk"; `tech:journey/technical-risk-reporting`, stage 2, outcome "The risk is in the enterprise risk register"). Not `requires`: the register draws risk from every domain and team. Corrected from `precedes` to match the graph and the register's contract (contract-table review, 13 December 2026) |

No edge to Revenue concentration monitoring, in the same stage, is reported: no source relates the two. No edge to Product results reporting, Product health assessment, Financial risk reporting, Product P&L reporting, Company benchmarking, Investment case management, Capital allocation, Funding envelope accounting, Product succession and retirement, Team failure determination, Board reporting or Investor reporting is reported: no source shows a technical risk report reaching any of them except through Enterprise risk.

## Links

- Capability entry: [`../capabilities/technical-risk-reporting.md`](../capabilities/technical-risk-reporting.md)
- Specification: [`../specifications/technical-risk-reporting.feature`](../specifications/technical-risk-reporting.feature)
- Rules: none in a catalog.
- Decisions: Technical domain map, Decisions from review, "Who watches the risk from AI agents and from the AI model providers they depend on?". None recorded on technical risk reporting itself.
- Cross-domain contracts it relies on: [`architecture-decision-practice-adrs-to-enterprise-risk-technical-risk.md`](architecture-decision-practice-adrs-to-enterprise-risk-technical-risk.md) (draft, written with this contract)

## Open questions

1. A risk seen in a Product Team's own decisions (entry, open question 1): guarantee 6 says only what a report does not do. In `mgmt:journey/portfolio-review-cycle`, which reviews products, this decides what the capability can contribute at all.
2. Whose recorded decisions are read; the first input is open for a Product Team's records (entry, open question 2).
3. What a technical risk is and how it is described; precondition 1 and the second output rest on it (entry, open question 3).
4. When reporting happens, and whether a report is given when there is nothing to report (entry, open question 4).
5. Reliability, standards gaps and model-provider risk (entry, open questions 5, 7 and 10).
6. `bss:journey/security-risk-assessment-cycle`, stage 2, uses this capability, and nothing here promises Business Support anything: no context-map row carries it (entry, open question 6).
7. The third output rests on the accepted journey `tech:journey/technical-risk-reporting`, stage 4; anything coming back from the Management Team is open, and the row is one-way (entry, open question 9).
8. Whether drafting and approval are two steps by different role holders; the graph names one accountable role, and another team's journey names the Work coordinator (entry, open question 8).
9. Whether a report may name the people who took a decision. No law is stated; no source in the RAG.
