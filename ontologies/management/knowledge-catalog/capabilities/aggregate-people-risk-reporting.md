---
id: mgmt:catalog/capability/aggregate-people-risk-reporting
status: accepted
steward: mgmt:role/well-being-and-safety-coordinator
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [mgmt:capability/aggregate-people-risk-reporting]
sources:
  - ontologies/management/domain-models/domain-map.md
  - ontologies/management/domain-models/context-map.md
  - ontologies/management/domain-models/journey-map.md
  - ontologies/technical/domain-models/journey-map.md
  - ontologies/management/knowledge-graph/graph.yaml
  - mgmt:catalog/policy/people-risk-reported-in-aggregate-only
  - mgmt:catalog/contract/enterprise-risk-register
  - mgmt:catalog/contract/workplace-health-and-safety
  - mgmt:catalog/contract/engagement-measurement
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (mgmt-080)
---

# Aggregate people-risk reporting

Reports aggregate people-risk signals, such as burnout or attrition trends, to enterprise risk without any individual data.

## Where it sits

Organizational well-being subdomain, Human Resources domain, Management Team. (A subdomain says where the responsibility lives; it does not act.) What is reported goes to Enterprise risk (Risk & Compliance domain), which translates it into its risk taxonomy, records it and decides everything about its assessment and treatment; see [Enterprise risk register](enterprise-risk-register.md). The personal data the aggregates are made from stays in the Human Resources subdomain that holds it.

## Roles

- Accountable: Well-being and safety coordinator (`mgmt:role/well-being-and-safety-coordinator`).
- Contributing: Employee relations investigator (`mgmt:role/employee-relations-investigator`: aggregate complaint trends, never individual cases); Reward and retention specialist (`mgmt:role/reward-and-retention-specialist`: aggregate retention-risk trends).
- On the receiving side: Enterprise risk officer (`mgmt:role/enterprise-risk-officer`), accountable for the enterprise risk register.
- This capability leaves stage 5 of `mgmt:journey/mgmt-key-person-dependency`: a team's residual key-person dependency goes into the team's own risk report (third open register, mgmt3-025 (b); D-04).

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate. Mode: AI-led and human-approved. Provider: in-house. Reason given in the graph: AI can compile the aggregate report; a person approves each one to confirm no individual can be identified.

## Starts when

Enterprise risk's reporting cycle opens (in `mgmt:journey/enterprise-risk-reporting-cycle`: a reporting period for enterprise risk opens), or a people-risk signal arises that cannot wait (`mgmt:journey/people-risk-reporting`, trigger). What makes a signal one that cannot wait is open.

## Ends when

Enterprise risk holds a current aggregate people-risk picture (`mgmt:journey/people-risk-reporting`, outcome): the approved report has been passed to Enterprise risk for the enterprise risk register.

## Exceptions

Settled by the domain map and the context map:

- A compiled report holds a fact about one person: it is not approved and nothing about the person leaves Human Resources ([people risk is reported in aggregate only](../policies/people-risk-reported-in-aggregate-only.md)).
- Enterprise risk, or anyone outside Human Resources, asks this capability for a fact about one person: nothing about a person is returned.

- A group is so small that an aggregate could show one person: a group of fewer than 5 people is not reported; it is merged with another group or withheld, and the reason is given to Enterprise risk (Q-044; third open register, P-15, The Board, 10 December 2026).
- The Management Team has fewer than 5 members: no exception from P-15. Its people-risk figures are merged first into the corporate group (with the Business Support and Technical Teams), then into a company-wide total; if still under 5, withheld, with the reason given to Enterprise risk. Role facts and key-person dependency on the CEO and the CTO may still be reported at role level, never saying why a holder is absent or may leave (fourth open register, mgmt4-048, settled by consent; contract guarantee 9).

Not settled; each is an open question:

- No signal is available for a period, or one of the sources has nothing to give.
- A signal cannot wait for the cycle.
- The Well-being and safety coordinator does not approve a report for a reason other than a person being identifiable.

## Rules it depends on

- [People risk is reported in aggregate only](../policies/people-risk-reported-in-aggregate-only.md) (Management Team, draft; written in this run from the domain map and the context map). The policy is owned by Enterprise risk; Organizational well-being, Compliance and Business Support's anonymised pattern sharing are bound by it, not owners (open register mgmt-080).
- Management context map, section 2, "All domains → Risk & Compliance: ACL in Risk & Compliance": each domain reports in its own terms and never has to adopt the risk taxonomy. No catalog entry of its own; point 3 of the policy above carries it for people risk.
- No external constraint is stated. The RAG holds no source on the law that may bear on this reporting (see Open questions, 8).

## Used by

- `mgmt:journey/enterprise-risk-reporting-cycle`, stage 1, "Collection of risk reports from domains and teams".
- `mgmt:journey/people-risk-reporting`, stage 1, "Compilation of aggregate signals".
- `mgmt:journey/well-being-programme-cycle`, stage 1, "Reading of engagement and people-risk signals".
- `mgmt:journey/health-and-safety-report`, stage 5, and `mgmt:journey/health-and-safety-reporting`, stage 4: passing of trends to Enterprise risk.
- No longer `mgmt:journey/mgmt-key-person-dependency`, stage 5: the `uses` edge is to be removed in the graph (third open register, mgmt3-025 (b)).
- `tech:journey/advancement-and-transfer-reporting`, stage 3, "Intake by the Management Team".

## Specification

[`../specifications/aggregate-people-risk-reporting.feature`](../specifications/aggregate-people-risk-reporting.feature)

## Contract

[`../contracts/aggregate-people-risk-reporting.md`](../contracts/aggregate-people-risk-reporting.md) (draft). Cross-domain contract for the context-map row: [`../contracts/organizational-well-being-to-enterprise-risk-aggregate-people-risk.md`](../contracts/organizational-well-being-to-enterprise-risk-aggregate-people-risk.md) (draft).

## Open questions

1. *Partly closed (third open register, P-15, The Board, 10 December 2026):* no group of fewer than 5 people is reported; a smaller group is merged or withheld, with the reason sent to Enterprise risk (the same figure as Business Support's usage reports, bss3-062). The approving person now has that test, and a scenario states it. Other levels of aggregation (by team, period or kind of signal) are not decided. Whether the same threshold also applies to engagement signals, take-up of well-being programmes, exit feedback and health and safety trends is not stated by P-15, which names people-risk reporting only.
2. Which signals make up people risk. The sources name burnout and attrition trends (graph), health and safety trends (journey map), complaint trends and retention-risk trends (role edges). Whether engagement signals are drawn on is not recorded (engagement measurement contract, open question 6), and nothing says what a report must contain.
3. How the aggregates reach this capability from the other Human Resources subdomains (Talent retention; Employment & separation). They are inside one domain and may share a model, but whether the contributing subdomains pass aggregates only, or this capability reads their records and aggregates them itself, is not recorded. *Proposed shape:* each contributing subdomain supplies its own trends already in aggregate, as the role edges word them ("aggregate complaint trends, never individual cases").
4. *Closed (Risk & Compliance 5 and 7; second open register, Confirmation 16, 10 December 2026):* a team's own people risk, its residual key-person dependency included, reaches Enterprise risk in that team's one approved report per cycle from its Team Management, not through this capability. Third open register, mgmt3-025 (b): this capability leaves stage 5 of `mgmt:journey/mgmt-key-person-dependency`, and the journey's outcome is reworded so that residual dependency goes into the team's own risk report (D-04); the graph change is the steward's.
5. *Closed (Human Resources 9; Talent Development 5; same confirmation):* the Technical Team's outcomes go to advancement outcome intake in Talent retention (only role-changing outcomes by name, the rest as counts) and reach this capability only within Talent retention's aggregate trends.
6. How often a report is made, and what makes a signal one that cannot wait. The journey names the reporting cycle and gives no period.
7. Whether anything comes back to Organizational well-being. `mgmt:journey/enterprise-risk-reporting-cycle`, stage 6, returns risk insight to the reporting domains (risk insight sharing); the context-map row runs one way.
8. Outside evidence is missing: the US federal and state rules (the states are not listed) and the Canadian rules that bear on passing workforce health, complaint and attrition information inside an employer, including the confidentiality of health information. None is stated here.
9. Where compiled and approved reports are kept, for how long, and who in Human Resources may read them.
