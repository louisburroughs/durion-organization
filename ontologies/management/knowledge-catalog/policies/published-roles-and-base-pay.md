---
id: mgmt:catalog/policy/published-roles-and-base-pay
status: accepted
steward: mgmt:role/people-and-pay-framework-steward
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5a (policies and invariants)"
supersedes:
graph_nodes: [mgmt:capability/role-and-pay-frameworks, mgmt:subdomain/talent-acquisition, mgmt:subdomain/talent-retention]
rule_kind: application-policy
sources:
  - ontologies/management/domain-models/domain-map.md
  - mgmt:rag/organizational-operating-model
---

# Published roles and base pay

The Management Team determines the roles and their base pay and publishes them on the company intranet. Every role has a known, published pay rate.

1. **Who determines and where it is kept.** The Management Team determines the roles and their base pay; the role and pay frameworks are kept in Talent acquisition.[^1]
2. **Publication.** The roles and their base pay rates are published on the company intranet.[^1]
3. **US benchmark.** In the US, every role's published rate is based on the South Carolina market. South Carolina is the pay benchmark; it does not say where people work.[^1]
4. **Other countries and regions.** The same hiring and pay model applies. The South Carolina rates do not carry over: base pay is based on the market of Durion's corporate headquarters in that country or region.[^2]
5. **Yearly adjustment.** The published rates are adjusted yearly for inflation. Pay and reward decisions within the published rates sit in Talent retention. The yearly adjustment changes the role and pay frameworks in Talent acquisition and is agreed by Management Team consensus once costed.[^3]
6. **Earning more than base pay.** Base pay stays the published rate for the role. Team members can add to their earnings through profit sharing, team and corporate.[^4]
7. **One rate everywhere in the US, for now.** One published rate per role applies everywhere in the US. Whether pay varies by high-wage area is decided later, once Durion has products and knows its people's states.[^5]
8. **A successor CEO or CTO.** The board sets the base pay of a successor CEO or CTO at appointment, on a proposal benchmarked to the South Carolina market; the Corporate secretary records it.[^6]

## Classification

`application-policy`: a choice recorded by decision, which a later decision could change. The benchmark market per country and the yearly adjustment behave like parameters, so the steward may prefer `configurable-policy`; that is listed as an open question.

## Open questions

- Whether high-wage areas of the US get pay adjustment bands (Management domain map, open question 4; The Board chose to decide later, P-41, and kept that choice, P-10 of the fifth open register, 11 December 2026: it returns when Durion knows which states its people work in and has its first operating budget; point 7 applies meanwhile).
- Which inflation measure is used for the yearly adjustment, and when it is applied (not decided).
- Which pay data sources the benchmark uses (not decided).
- Which corporate headquarters applies in each country or region outside the US (none named yet).
- Whether this entry is an `application-policy` or a `configurable-policy`.
- Outside evidence is missing: whether US federal or state pay-transparency and equal-pay rules constrain how rates are set and published depends on the states where people work, which are not listed.

[^1]: `ontologies/management/domain-models/domain-map.md`, Human Resources (hiring and pay model paragraph; Talent acquisition row) and Decisions from review, "How are roles and base pay set?". The operating model (`mgmt:rag/organizational-operating-model`, section 08, profit participation) says only "Roles have published pay rates"; it is evidence and a working draft.
[^2]: Same file, Decisions from review, "Does the hiring and pay model change by country?" and "Do the South Carolina rates carry over to other countries?".
[^3]: Same file, Human Resources, Talent retention row; `ontologies/management/domain-models/decisions-steward-survey.md`, Human Resources 11.
[^4]: Same file, Decisions from review, "How can team members earn more than base pay?".
[^5]: `ontologies/management/domain-models/reviews/open-register-3/FINAL-SET.md`, P-41 (mgmt3-081), The Board, 10 December 2026.
[^6]: Same file, R-33 (mgmt3-111), The Board, 10 December 2026.
