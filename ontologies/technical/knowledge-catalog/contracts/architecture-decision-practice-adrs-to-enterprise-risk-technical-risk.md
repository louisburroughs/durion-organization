---
id: tech:catalog/contract/architecture-decision-practice-adrs-to-enterprise-risk-technical-risk
status: draft
steward: TBD
version: 0.1.0
supersedes:
contract_kind: cross-domain
context_map_link:
  from: tech:subdomain/architecture-decision-practice-adrs
  to: mgmt:subdomain/enterprise-risk
  carries: "technical risk"
  maps: [ontologies/technical/domain-models/context-map.md, ontologies/management/domain-models/context-map.md]
graph_nodes: [tech:subdomain/architecture-decision-practice-adrs, mgmt:subdomain/enterprise-risk]
sources: [ontologies/technical/domain-models/context-map.md, ontologies/management/domain-models/context-map.md, ontologies/technical/domain-models/domain-map.md, ontologies/management/domain-models/domain-map.md, tech:catalog/capability/technical-risk-reporting, tech:catalog/specification/technical-risk-reporting, tech:catalog/contract/technical-risk-reporting]
---

# Architecture decision practice (ADRs) to Enterprise risk, technical risk: cross-domain contract

Promises the Management Team that a technical risk reaching Enterprise risk from the Technical Team has been approved for reporting there, and leaves the assessment, ranking and treatment of the risk to the Management Team.

## Context-map link realized

- Technical Team context map, section 4, Management Team: "Architecture decision practice (ADRs) | technical risk | Out to the team" (`ontologies/technical/domain-models/context-map.md`).
- Management Team context map, Other Durion teams: "Technical Team | Enterprise risk | Technical risk (security is Business Support's; each product runs and owns its own reliability) | Into the Management Team" (`ontologies/management/domain-models/context-map.md`).

The two maps word what crosses differently: the Management map adds "(security is Business Support's; each product runs and owns its own reliability)". Both are quoted; the front matter copies the owner's map. Whether the addition limits what crosses is listed under Open questions, not chosen here. The Management map names the Technical Team and no subdomain; the sending subdomain is taken from the Technical map.

## Owner

Architecture decision practice (ADRs) (Technical Team, Architecture & Standards) owns the meaning of a technical risk as reported. Enterprise risk (Management Team, Risk & Compliance) is its customer and owns what follows: the enterprise risk register, assessment and treatment, and reporting against the risk appetite. (A subdomain says where the responsibility lives; the accountable role is a separate question.)

Source capability: `tech:capability/technical-risk-reporting`. Receiving capability in the journeys: `mgmt:capability/enterprise-risk-register` (candidate; its contract is being written in the same run and was not read).

## Exposed

| What | Kind of fact | Personal data | When it is available |
| --- | --- | --- | --- |
| The technical risk, reported | The approved report of technical risk found in architecture decisions, with the recorded decisions it was found in. Open: how a risk is described and rated (open question 2) | no. Open: whether a report may name the people who took a decision | Once the Reference architect has approved the report (reporting contract, guarantees 1 and 2) |
| That there is nothing to report | That no recorded decision shows a technical risk. Open: whether it is said at all (reporting contract, open question 4) | no | Open |

## Required

| What | Kind of fact | Personal data | When it is needed |
| --- | --- | --- | --- |
| A reporting point | That risk signals are being collected for a review of the product portfolio, or a reporting period for enterprise risk has opened (`mgmt:journey/portfolio-review-cycle`, stage 2; `mgmt:journey/enterprise-risk-reporting-cycle`, stage 1) | no | Open: when reporting happens is not decided |
| The terms a risk is to be put in | The enterprise risk taxonomy and any rating scale | no | Open: neither is defined (gap, `mgmt:journey/enterprise-risk-reporting-cycle`, stage 2) |
| Nothing else is recorded as flowing back on this row | The row is one-way, into the Management Team | no | Open: how a decision on treatment reaches the Technical Team for follow-through (open question 4) |

## Permitted interactions

Kind of interface: an **agreed message** from the Technical Team to the Management Team. It is not an approval gate in either direction: the Technical Team asks no approval of an architecture decision by reporting a risk in it, and a report obliges the Management Team to no treatment.

| Who (subdomain or role) | May | May not |
| --- | --- | --- |
| Architecture decision practice (ADRs) | Report a technical risk found in architecture decisions, once the report is approved | Report on a drafted report alone; report a security risk as technical risk; assess, rank, treat or accept the risk; take over a Product Team's own risk report |
| Enterprise risk (Management Team) | Take a reported risk into the enterprise risk register; assess it and decide its treatment; ask for the report | Open: nothing is recorded that the Management side may not do. Each Product Team still chooses its own architectures within the approved standards (Technical domain map) |
| Either side | | Treat a report as a decision to change or stop a team's architecture decision |

## Shared meaning

| Term | Glossary | Note |
| --- | --- | --- |
| Technical risk | Technical Team | Proposed term; not yet in a glossary. No definition is recorded; the Management map's row sets security and each product's reliability apart |
| Technical risk report | Technical Team | Proposed term; not yet in a glossary |
| Enterprise risk register | Management | Open: whether the Management glossary holds it was not checked against the register's entry, written in the same run |
| Architecture decision record | Technical Team | Proposed term; not yet in a glossary |

## Error behaviour

| When | Code | What the other side does next |
| --- | --- | --- |
| A report is expected and no approved report has been given | `tech.not-ready.technical-risk-report-not-approved` | Waits for, or asks for, the report |
| A report is asked for and no recorded decision shows a technical risk | `tech.not-found.no-technical-risk-to-report` | Nothing; asks again at the next reporting point |
| The Technical Team is asked through this link to assess, rank, treat or accept a risk, or to change or stop a team's decision | `tech.declined.outside-technical-risk-reporting` | Assessment and treatment are decided in Enterprise risk |
| A security risk is asked for through this link | `tech.declined.security-risk-not-reported-as-technical-risk` | Asks Business Support's Data Management & Security |
| A risk in a Product Team's own decisions is asked for, and no rule says how it is reported | `tech.undecided.risk-in-product-team-decisions` | Either side stops and raises the open question; the Product Team's own report is unaffected |
| It is needed how a risk is described or rated and nothing is defined | `tech.undecided.technical-risk-not-defined` | Either side stops and raises the open question |
| It is needed when a report is due and no reporting point is agreed | `tech.undecided.technical-risk-reporting-point-not-defined` | Stops and raises the open question |

## Links

- Capability contracts on each side: [`technical-risk-reporting.md`](technical-risk-reporting.md); Management Team: the contract of the Enterprise risk register (`mgmt:capability/enterprise-risk-register`), being written in the same run.
- Specifications: [`../specifications/technical-risk-reporting.feature`](../specifications/technical-risk-reporting.feature)
- Rules: none in a catalog.
- Decisions: Technical domain map, Decisions from review, "Who watches the risk from AI agents and from the AI model providers they depend on?". None recorded on what the link carries.

## Open questions

1. Whether the Management map's addition, "(security is Business Support's; each product runs and owns its own reliability)", limits what crosses on this row, and whether the Technical map should say the same. The reporting contract treats security as outside (its guarantee 5) and leaves reliability open.
2. How a technical risk is described and rated so the register can take it; the taxonomy and scale are Enterprise risk's and are not defined.
3. How a risk the Technical Team sees in a Product Team's decisions is reported without taking over that team's report (gap, `tech:journey/technical-risk-reporting`, stage 2).
4. Whether anything comes back on this link: the assessment, the treatment decided, or a request to follow it through in standards or reference architectures.
5. When reporting happens: on each risk, at each portfolio review, at each enterprise risk reporting period.
6. Which Technical Team role sends the report: the Reference architect (Technical graph) or the Work coordinator (`mgmt:journey/enterprise-risk-reporting-cycle`, stage 1). Role question.
7. Needs agreement from `mgmt-risk-compliance`: the Management side is stated only as its context map, its domain map and its journeys state it.
