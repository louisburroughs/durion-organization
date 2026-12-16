---
id: mgmt:catalog/contract/role-and-pay-frameworks
status: accepted
steward: mgmt:role/people-and-pay-framework-steward
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: mgmt:capability/role-and-pay-frameworks
graph_nodes: [mgmt:capability/role-and-pay-frameworks]
sources:
  - mgmt:catalog/capability/role-and-pay-frameworks
  - mgmt:catalog/specification/role-and-pay-frameworks
  - mgmt:catalog/policy/published-roles-and-base-pay
  - ontologies/management/domain-models/domain-map.md
  - ontologies/product-team/domain-models/journey-map.md
  - ontologies/management/domain-models/decisions-steward-survey.md (Human Resources 11)
  - ontologies/management/domain-models/decisions-steward-survey.md (Human Resources 12)
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Financial Advisory 1)
  - ontologies/technical/domain-models/decisions-steward-survey.md (Talent Development 2)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (tech-059)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (tech-063)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (mgmt-067)
  - ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (pt2-025)
  - ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (tech2-056)
  - ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (mgmt2-007)
  - ontologies/management/domain-models/reviews/open-register-3/FINAL-SET.md (P-41, R-33)
  - ontologies/management/domain-models/reviews/open-register-5/BOARD-ANSWERS.md (P-10, mgmt5-050)
---

# Role and pay frameworks: capability contract

Promises every team that each role it may hire into is published with a known base pay rate. In `pt:journey/member-hiring` (stage 3) the capability is used, not started: the team reads the published role and its rate when it opens the vacancy.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| A reason to set or revise roles or rates | A workforce plan, a new country or region, or a market review | Talent acquisition (people strategy and workforce planning) | no | when roles or rates are set or revised |
| The yearly inflation adjustment | The costed change to the published rates, agreed by Management Team consensus (steward survey Human Resources 11) | Consensus decisions & escalation (Team Management); the planned adjustment is costed in Pricing, budgeting & expense advisory (Business Support), not in cost allocation (Financial Advisory 1) | no | yearly |
| A team's request for a role that is not published | The role a team needs (steward survey Human Resources 12) | The requesting team's Membership & hiring | no | when a team requests a role |
| The role competencies | The competencies of each role, published with it | Role competency definition (Talent acquisition) | no | always (steward survey Human Resources 12) |
| The Technical Team's skills framework | The skills framework, read to check it fits the competencies | Technical Team (context-map row "The skills framework, read to check its fit") | no | when the frameworks are set or revised (steward survey Human Resources 12) |
| The Technical Team's advancement and transfer report | The report that tells of the criteria the Technical Team has agreed, with no member names, also sent to this capability (open register tech-063, condition of `mgmt-human-resources`) | Advancement & transfer pathways (Technical Team), through `tech:capability/advancement-and-transfer-reporting`; cross-domain contract `tech:catalog/contract/advancement-transfer-pathways-to-talent-acquisition-agreed-advancement-criteria` (second open register, tech2-056) | no | each report |
| A request for a role the published framework lacks, from the Technical Team | The Technical Team's criteria do not match the published role and pay framework: the criteria are not published and no advancement is decided on them; a request for a missing role goes to Talent acquisition and the Management Team decides, not only through the Technical report (open register tech-059, condition of `mgmt-human-resources`); the framework stays as published until the Management Team changes it | Technical Team (Advancement & transfer pathways); cross-domain contract `tech:catalog/contract/advancement-transfer-pathways-to-talent-acquisition-agreed-advancement-criteria` (second open register, tech2-056) | no | when criteria do not match |
| The pay benchmark | The market the rate is based on: South Carolina for the US; the corporate headquarters' market in each other country or region | Talent acquisition. Open: the pay data sources (entry, open question 2) | no | always |
| The role a team wants to hire for | Which published role the vacancy is for | Membership & hiring (Product Team) | no | when the frameworks are read for a vacancy |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The published roles and their base pay rates | Published role; published pay rate (Management glossary) | Every team, on the company intranet | no |
| The same frameworks, for training and materials | Role and pay frameworks | People-practice training & materials (Business Support) | no |
| The answer to a team's request for a role | Whether the Management Team publishes the role | The requesting team's Membership & hiring | no |
| That the frameworks are published, for announcement | A fact that names nobody | Internal corporate announcements (Brand & corporate communications) | no |
| The published role and pay framework, read for advancement criteria | Published roles and rates, as published; the Technical Team's criteria are not published before it (Talent Development 2) | Advancement criteria definition (Technical Team, Advancement & transfer pathways) | no |

No output states the pay of a named person: the rate belongs to the role.

## Preconditions

1. The Management Team has determined the roles and their base pay rates (`mgmt:catalog/policy/published-roles-and-base-pay`, point 1).
2. For a role outside the US: Durion has a corporate headquarters in that country or region (specification, "A role in another country is benchmarked to the corporate headquarters' market there"). Open: none is named (entry, open question 3).

## Guarantees

1. A team that opens a vacancy for a published role can see the base pay rate, and the vacancy carries that rate ("A team finds the role and its base pay when it opens a vacancy").
2. A US rate is based on the South Carolina market, and the benchmark does not say where the person works ("A US role is benchmarked to the South Carolina market wherever the person works").
3. A rate in another country or region is based on the corporate headquarters' market there; the South Carolina rates do not carry over ("A role in another country is benchmarked to the corporate headquarters' market there").
4. Base pay stays the published rate; extra earnings are profit sharing, never a change to base pay ("Base pay stays the published rate and extra earnings come from profit sharing").
5. After the yearly adjustment every role still has a known, published rate, and teams hire within the adjusted rates from then on ("The published rates carry the yearly inflation adjustment").
6. Each role has one published rate. The yearly adjustment changes the frameworks only once it is costed and agreed by Management Team consensus ("The yearly adjustment is agreed by consensus once costed"; steward survey Human Resources 11).
7. Each role is published with its competencies, and the Technical Team's skills framework is read to check that it fits them ("Competencies are published with each role"; steward survey Human Resources 12).
8. A team's request for a role that is not published is decided by the Management Team ("A team may request a role that is not published"; steward survey Human Resources 12).
9. An announcement of the frameworks comes only after publication and names nobody ("Announcements follow publication and name nobody"; steward survey Human Resources 12).
10. A loaded pay rate takes effect only after the configuration change that carries it has been tested; the testing sits in `mgmt:capability/hr-payroll-system-configuration` (precondition 4 there), the load stays here (open register mgmt-067).
11. The frameworks set roles and base pay only and hold no bonus rules. The corporate bonus rules are drafted in `mgmt:capability/corporate-bonus-rule-setting` (Governance), and a team designs its bonus structure within them; this capability is not read at stage 1 of `pt:journey/bonus-structure-and-payout` and does not precede `pt:capability/bonus-structure-design` (open register-2 pt2-025, Board answer 6). The published frameworks still reach that stage through `bss:capability/role-and-pay-framework-alignment`.
12. One published rate per role applies everywhere in the US; whether pay varies by high-wage area is to be decided later, once Durion has products and knows its people's states (third open register, P-41, mgmt3-081, The Board, 10 December 2026). Reaffirmed: one South Carolina rate per role applies in every US state until Durion knows which states its people work in and has its first operating budget (fifth open register, P-10, mgmt5-050, The Board, 11 December 2026).
13. The base pay of a successor CEO or CTO is set by the board at appointment, on a proposal benchmarked to the South Carolina market; the Corporate secretary records it (third open register, R-33, mgmt3-111, The Board, 10 December 2026). This capability prepares the benchmark only; it does not set that rate.

## Error behaviour

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| *Proposed.* The role a team wants to hire for is not in the published frameworks | `mgmt.not-found.role-not-published` | No rate exists for the vacancy to carry. Open: what the team does while it waits (entry, open question 4) | Requests the role; the Management Team decides (guarantee 8) |
| *Proposed.* The person will work in a high-wage area of the US | `mgmt.undecided.high-wage-area-adjustment` | The published rate is still the South Carolina benchmark; one rate applies everywhere in the US (guarantee 12) | Uses the published rate; the question is decided later (P-41; Management domain map, open question 4) |

## Rules enforced

- `mgmt:catalog/policy/published-roles-and-base-pay`: preconditions 1 and 2, guarantees 1 to 5.
- `mgmt:catalog/policy/hiring-within-corporate-procedures`: the frameworks are what teams hire within (guarantee 1).

## Related capabilities

| Capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| Role and pay framework alignment (`bss:capability/role-and-pay-framework-alignment`) | requires | Role and pay frameworks | Materials are aligned to what the Management Team has published (Business Support entry; `bss:catalog/policy/people-practice-materials-follow-management-frameworks`) |
| New-hire intake (`mgmt:capability/new-hire-intake`) | requires | Role and pay frameworks | The employee holds the published role at its published rate (intake specification, "The new employee's role and base pay are the published ones") |
| Employment agreements (`mgmt:capability/employment-agreements`) | requires | Role and pay frameworks | The agreement carries the published role and rate (agreements specification, first scenario) |
| Hiring procedures (`mgmt:capability/hiring-procedures`) | parallel_with | Role and pay frameworks | Written in the graph edge's direction. Both are published for stage 3; neither is produced from the other |
| Role and pay frameworks | requires | Role competency definition (`mgmt:capability/role-competency-definition`) | Competencies are published with each role, so a role is published only with its competencies (Management steward survey, Human Resources 12) |
| Advancement criteria definition (`tech:capability/advancement-criteria-definition`) | requires | Role and pay frameworks | Criteria are published only after the role and pay framework is published, and read it (Talent Development 2) |

The frameworks and the Technical Team's skills framework are drafted in parallel; neither waits for the other (Talent Development 2). Only publication is ordered: the frameworks are published before the advancement criteria.

## Links

- Capability entry: [`../capabilities/role-and-pay-frameworks.md`](../capabilities/role-and-pay-frameworks.md)
- Specification: [`../specifications/role-and-pay-frameworks.feature`](../specifications/role-and-pay-frameworks.feature)
- Rules: [`../policies/published-roles-and-base-pay.md`](../policies/published-roles-and-base-pay.md), [`../policies/hiring-within-corporate-procedures.md`](../policies/hiring-within-corporate-procedures.md)
- Decisions: Management domain map, Decisions from review, "How are roles and base pay set?", "Does the hiring and pay model change by country?", "Do the South Carolina rates carry over to other countries?", "How can team members earn more than base pay?"; steward survey Human Resources 11 and 12; open register mgmt-067, tech-059, tech-063; second open register pt2-025, tech2-056; third open register P-41, R-33; fifth open register P-10
- Cross-domain contracts it relies on: [`talent-acquisition-to-people-practice-training-materials-role-and-pay-frameworks`](talent-acquisition-to-people-practice-training-materials-role-and-pay-frameworks.md); [`talent-acquisition-to-membership-hiring-procedures-and-hires`](talent-acquisition-to-membership-hiring-procedures-and-hires.md)

## Open questions

1. Settled (guarantee 6; steward survey Human Resources 11): one published rate per role. Whether it is a yearly or an hourly figure is open (entry, open question 5).
2. No error code covers a yearly adjustment put forward before it is costed, or a skills framework that does not fit the competencies; neither is in this contract.
3. Who may see the published rates beyond the intranet, which may depend on US state pay-transparency rules; the states are not listed (entry, open question 6). US federal and state first, then Canada; no evidence is in the RAG.
4. No context-map row to the Product Teams names the role and pay frameworks; the domain map says only that they are published on the company intranet.
