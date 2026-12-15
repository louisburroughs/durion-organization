---
id: mgmt:catalog/policy/people-risk-reported-in-aggregate-only
status: accepted
steward: mgmt:role/enterprise-risk-officer
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5a (policies and invariants)"
supersedes:
graph_nodes: [mgmt:capability/aggregate-people-risk-reporting, mgmt:subdomain/organizational-well-being, mgmt:subdomain/enterprise-risk, mgmt:capability/government-inquiry-response, bss:capability/anonymised-pattern-sharing]
rule_kind: application-policy
sources:
  - ontologies/management/domain-models/domain-map.md
  - ontologies/management/domain-models/context-map.md
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Coaching & Advice 11)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (mgmt-080)
  - ontologies/management/domain-models/reviews/open-register-3/FINAL-SET.md (P-15, mgmt3-084)
  - ontologies/management/domain-models/reviews/open-register-5/BOARD-ANSWERS.md (P-16, bss5-065)
---

# People risk is reported in aggregate only

1. **Aggregates only.** People-risk signals reach Enterprise risk from Organizational well-being in aggregate, never as individual data.[^1]
2. **Personal data stays inside Human Resources.** What the aggregate is made from stays in the Human Resources subdomain that holds it.[^2]
3. **In Human Resources' own terms.** People risk is reported in Human Resources' own terms (the context map's example is "an attrition trend"); Risk & Compliance translates it into its risk taxonomy, and Human Resources never has to adopt that taxonomy.[^3]
4. **Anonymised patterns too.** An anonymised pattern shared from a team's work (for example a coaching pattern) is bound by this rule as well as by Business Support's one rule on what may be shown at a walk or shared as a pattern: it crosses in aggregate only, never about one person.[^4]
5. **Small groups.** No group of fewer than 5 people is reported. A smaller group is merged with another group or withheld, with the reason sent to Enterprise risk (The Board, third open register, 10 December 2026, P-15; draft). A confidential-service usage line merged into the next period's line sends no reason. A reason goes to Enterprise risk only when the line is withheld, and it gives the periods and "withheld under P-15" only, never a count or a team (The Board, fifth open register, 11 December 2026, P-16; bss5-065; draft). The number of periods after which a merged line is withheld is for The Board to set.

## Owner

*Decided 9 December 2026 (open register, mgmt-080):* this policy is owned by `mgmt:subdomain/enterprise-risk`. Organizational well-being, Compliance (`mgmt:capability/government-inquiry-response`) and Business Support's anonymised pattern sharing are bound by it, not owners. The owner does not change who is bound.

## Classification

`application-policy`: a choice Durion has made about what crosses from Human Resources to Risk & Compliance, stated in the Management domain map and context map (both draft). It is not written here as an external constraint: the RAG holds no source on the privacy or employment law that may also bear on it (US federal and state, Canada), and none is stated.

## Open questions

- *Set on 10 December 2026 (P-15):* a group of fewer than 5 is not reported (point 5). Whether the same threshold applies to engagement and exit-feedback aggregates, and whether a team of fewer than 5 can ever have its own figure reported, is not recorded.
- Whether the rule also binds a people-risk signal a team reports itself (gap in `mgmt:journey/mgmt-key-person-dependency`, stage 5) is not recorded; the domain map states it for Organizational well-being, and the context map for "HR".
- Whether a named role (not a person) may appear in a people-risk report, for example a single-person dependency on one role, is not recorded.
- Outside evidence is missing: which US federal and state rules, and which Canadian rules, bear on passing workforce health, complaint or attrition information inside an employer.

[^1]: `ontologies/management/domain-models/domain-map.md`, Human Resources, Organizational well-being row ("aggregate people-risk signals for enterprise risk (never individual data)"); `ontologies/management/domain-models/context-map.md`, section 1, row "Organizational well-being | Enterprise risk | Aggregate people risk (no individual data)".
[^2]: `ontologies/management/domain-models/domain-map.md`, Human Resources ("Personal data stays inside this domain"); `ontologies/management/domain-models/context-map.md`, section 2, Human Resources ("Personal data stays inside this domain").
[^3]: `ontologies/management/domain-models/context-map.md`, section 2, "All domains → Risk & Compliance" ("Each domain reports in its own terms ... HR sends aggregates only").
[^4]: `ontologies/business-support/domain-models/decisions-steward-survey.md`, Coaching & Advice 11 ("anonymised pattern sharing is also bound by the Management Team's aggregate-only policy").
