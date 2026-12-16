---
id: mgmt:catalog/contract/organizational-well-being-to-enterprise-risk-aggregate-people-risk
status: accepted
steward: mgmt:role/well-being-and-safety-coordinator
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: cross-domain
context_map_link:
  from: mgmt:subdomain/organizational-well-being
  to: mgmt:subdomain/enterprise-risk
  carries: "Aggregate people risk (no individual data)"
  maps:
    - ontologies/management/domain-models/context-map.md
graph_nodes:
  - mgmt:subdomain/organizational-well-being
  - mgmt:subdomain/enterprise-risk
  - mgmt:capability/aggregate-people-risk-reporting
sources:
  - ontologies/management/domain-models/context-map.md (section 1, Organizational well-being to Enterprise risk; section 2, All domains to Risk & Compliance, and Human Resources inside the domain)
  - ontologies/management/domain-models/domain-map.md (Organizational well-being row; Enterprise risk row)
  - mgmt:catalog/capability/aggregate-people-risk-reporting
  - mgmt:catalog/specification/aggregate-people-risk-reporting
  - mgmt:catalog/policy/people-risk-reported-in-aggregate-only
  - mgmt:catalog/contract/enterprise-risk-register
  - ontologies/management/knowledge-graph/graph.yaml (capabilities and roles accepted, approval rounds 3 and 4a)
  - ontologies/management/domain-models/reviews/open-register-3/FINAL-SET.md (P-15)
  - ontologies/management/domain-models/reviews/open-register-4/FINAL-SET.md (mgmt4-048)
---

# Aggregate people risk: cross-domain contract

Organizational well-being makes known to Enterprise risk the people risk it sees, such as a burnout or attrition trend, in aggregate and in Human Resources' own terms, so that it is treated as enterprise risk. No fact about one person crosses. It promises nothing about how Enterprise risk rates or treats the risk.

## Context-map link realized

| From | To | What flows | Why |
| --- | --- | --- | --- |
| Organizational well-being | Enterprise risk | Aggregate people risk (no individual data) | Burnout or attrition is an enterprise risk |

Shown in one map only, [`ontologies/management/domain-models/context-map.md`](../../domain-models/context-map.md) (section 1): both ends are in the Management Team. Section 2 of the same map sets the pattern: "All domains → Risk & Compliance", with an anti-corruption layer in Risk & Compliance. Each domain reports in its own terms (the map's example for Human Resources is "an attrition trend"), Risk & Compliance translates the report into its risk taxonomy, and "HR sends aggregates only".

## Owner

Organizational well-being subdomain, Human Resources domain, Management Team. It owns the meaning of the people risk it reports. Enterprise risk (Risk & Compliance domain) receives it and owns the risk taxonomy, the enterprise risk register and every decision on assessment and treatment. A subdomain says where the responsibility lives; the accountable role is a separate question.

Source capability: `mgmt:capability/aggregate-people-risk-reporting` (graph: "destination of aggregate people risk"). Receiving capability: `mgmt:capability/enterprise-risk-register` (its contract's Inputs name "aggregate people risk" in a risk report).

## Exposed

| What | Kind of fact | Personal data | When it is available |
| --- | --- | --- | --- |
| The approved people-risk report | Aggregate people-risk signals, such as burnout, attrition or health and safety trends, in Human Resources' own terms. *Proposed:* Open: which signals it must contain (open question 1) | no | When the Well-being and safety coordinator has approved it (capability contract, guarantee 2). *Proposed:* Open: how often (open question 1) |

## Required

| What | Kind of fact | Personal data | When it is needed |
| --- | --- | --- | --- |
| That Enterprise risk's reporting cycle has opened | A fact about the cycle (`mgmt:journey/people-risk-reporting`, trigger) | no | At each cycle. *Proposed:* Open: how Organizational well-being is told, and the period (open question 2) |

No fact about a named person crosses this link in either direction.

## Permitted interactions

Kind of interface: a report from one domain to Risk & Compliance in the reporting domain's own terms, translated on arrival (context map, section 2).

| Who (subdomain or role) | May | May not |
| --- | --- | --- |
| Organizational well-being | Report people risk in aggregate, in its own terms | Pass a fact about one person, or *Proposed:* a report no person has approved (capability contract, guarantees 2 and 3) |
| Organizational well-being | | Be required to report in the risk taxonomy: "other domains never have to adopt it" (context map, section 2) |
| Enterprise risk | Translate the report into its risk taxonomy, record it and treat it as risk | Ask for, or be given, the facts about one person behind a trend (capability contract, guarantee 5) |
| Enterprise risk | | Decide a well-being programme, a pay and reward decision or any other response inside Human Resources on this link: those sit in Human Resources |

Whether Enterprise risk may ask for a report outside its cycle, or for a finer breakdown than was reported, is Open (open question 2).

## Shared meaning

| Term | Glossary | Note |
| --- | --- | --- |
| Aggregate people risk | none | The context-map row's words; in no glossary (reported for the Management glossary) |
| *Proposed.* People-risk report | none | *Proposed term* for what crosses; in no glossary (reported for the Management glossary) |
| Risk report | Management | The receiving side's term for any report in the reporter's own terms |
| Health and safety trends | Management | One kind of signal a people-risk report may carry |
| Engagement signals | Management | They stay inside Human Resources; a people-risk report may take in engagement figures in aggregate (fourth open register, mgmt4-048) |

## Error behaviour

| When | Code | What the other side does next |
| --- | --- | --- |
| A fact about one person is offered or asked for on this link | `mgmt.not-permitted.individual-data-in-risk-reporting` | Supplies, or asks for, the aggregate |
| *Proposed.* A report is asked for and none has been approved | `mgmt.not-ready.people-risk-report-not-approved` | Waits for the approved report |
| A breakdown is asked for, or a report would show, a group so small it could point to one person (fewer than 5 people; third open register, P-15) | `mgmt.not-permitted.fact-identifies-a-person` (existing; replaces `mgmt.undecided.people-risk-aggregation-level`, second confirmation cycle, Q-044, 10 December 2026) | The group is merged with another or withheld, and the reason is given to Enterprise risk (Risk & Compliance 7); for the Management Team while it has fewer than 5 members, its figures are merged into the corporate group, then a company-wide total, else withheld, and role facts may still be reported at role level (fourth open register, mgmt4-048). Enterprise risk works from the merged figure or the stated reason |
| *Proposed.* What a report must contain, or when it is made, is needed and not defined | `mgmt.undecided.people-risk-report-content-and-timing` | Stops and raises the open question |

## Links

- Capability contracts on each side: Organizational well-being: [`aggregate-people-risk-reporting`](aggregate-people-risk-reporting.md). Enterprise risk: [`enterprise-risk-register`](enterprise-risk-register.md).
- Specifications: [`../specifications/aggregate-people-risk-reporting.feature`](../specifications/aggregate-people-risk-reporting.feature)
- Capability entry: [`../capabilities/aggregate-people-risk-reporting.md`](../capabilities/aggregate-people-risk-reporting.md)
- Rules: [`../policies/people-risk-reported-in-aggregate-only.md`](../policies/people-risk-reported-in-aggregate-only.md)
- Decisions: third open register, P-15; second confirmation cycle, Q-044; steward survey Risk & Compliance 7; fourth open register, mgmt4-048.

## Open questions

1. What a people-risk report contains and how often it is made (capability entry, open questions 2 and 6); The size below which a group is too small to report is settled: fewer than 5 people (third open register, P-15, The Board, 10 December 2026). What happens to such a group is settled (merged or withheld, with the reason given; Q-044).
2. Whether Enterprise risk needs to ask for anything beyond the opening of its cycle, and how the opening is made known. The row runs one way.
3. Whether anything comes back on this link: risk insight sharing (`mgmt:capability/risk-insight-sharing`) returns insight to the reporting domains in `mgmt:journey/enterprise-risk-reporting-cycle`, stage 6, with no context-map row from Enterprise risk to Organizational well-being.
4. Whether a team's own people-risk signal (for example a single-person dependency) crosses on this link or on the team's own, which no map records.
5. That `mgmt:capability/enterprise-risk-register` is the receiving end (operation `record-risk-report`) is taken from its contract, and `mgmt-risk-compliance` has confirmed it.
