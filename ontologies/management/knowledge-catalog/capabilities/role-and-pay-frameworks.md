---
id: mgmt:catalog/capability/role-and-pay-frameworks
status: accepted
steward: mgmt:role/people-and-pay-framework-steward
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [mgmt:capability/role-and-pay-frameworks]
sources:
  - ontologies/management/domain-models/domain-map.md
  - ontologies/management/domain-models/context-map.md
  - ontologies/management/domain-models/journey-map.md
  - ontologies/product-team/domain-models/journey-map.md
  - mgmt:rag/organizational-operating-model
  - ontologies/management/domain-models/decisions-steward-survey.md (Human Resources 11)
  - ontologies/management/domain-models/decisions-steward-survey.md (Human Resources 12)
  - ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (pt2-025)
  - ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (mgmt2-007)
---

# Role and pay frameworks

Determines the roles and their base pay rates, based on the South Carolina market in the US and the corporate headquarters' market in each other country or region, and publishes them on the company intranet for teams to hire within.

Here "role" means a published role with a pay rate that a person is hired into. It is not the same thing as a candidate role in a role map (a named set of responsibilities); see the glossary note in Open questions.

## Where it sits

Talent acquisition subdomain, Human Resources domain, Management Team. (A subdomain says where the responsibility lives; it does not act.) The yearly inflation adjustment changes the frameworks here, agreed by Management Team consensus once costed (steward survey Human Resources 11); the costing, at stage 2 of `mgmt:journey/yearly-pay-rate-adjustment`, uses Business Support's `bss:capability/budget-planning-advice` (open register-2 mgmt2-007), and how the adjustment reaches each team's budget and P&L is still not decided (that stage's gap); applying the rates to employees' pay sits in Talent retention (Pay and reward decisions).

## Roles

- Accountable: People and pay framework steward (`mgmt:role/people-and-pay-framework-steward`).
- Contributing: Reward and retention specialist (yearly inflation adjustment of the published base pay rates); Payroll and benefits administrator (loading of the published rates into the HR/payroll system).
- Contributing: Board member (`mgmt:role/board-member`): sets a successor CEO's or CTO's base pay at appointment; Corporate secretary (`mgmt:role/corporate-secretary`): records it (R-33).
- In the hiring journey, the team's Membership coordinator (Product Team) reads the frameworks when it opens a vacancy.

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate. Mode: AI-led and human-approved. Provider: in-house. Reason given in the graph: AI can benchmark market pay and draft the rates; setting published pay is an accountable decision a role holder approves.

## Starts when

- A workforce plan, a new country or region, or a market review calls for roles or rates to be set or revised (journey `mgmt:journey/role-and-pay-framework-publication`).
- The yearly inflation adjustment falls due.
- In the hiring journey, the capability is used, not started: the team reads the published role and its base pay rate when it opens the vacancy.

## Ends when

Every role has a known base pay rate, published on the company intranet, that teams hire within.

## Exceptions

Settled by recorded decisions:

- Each role has one published rate, applied by rule without case approval (steward survey Human Resources 11).
- The yearly adjustment is a change to the frameworks, agreed by Management Team consensus once it is costed (steward survey Human Resources 11).
- Competencies are published with each role (steward survey Human Resources 12; [Role competency definition](role-competency-definition.md)).
- A team may request a role that is not published; the Management Team decides (steward survey Human Resources 12). How fast it is answered is not decided.
- The Technical Team's skills framework is read here and must fit the published competencies (steward survey Human Resources 12).
- Announcements of the frameworks follow publication and name nobody (steward survey Human Resources 12).
- The frameworks set roles and base pay only and hold no bonus rules. The corporate bonus rules are drafted in `mgmt:capability/corporate-bonus-rule-setting` (Governance), and a team designs its bonus structure within them; a Product Team's reading of the corporate bonus rules (stage 1 of `pt:journey/bonus-structure-and-payout`) does not use this capability, which does not precede `pt:capability/bonus-structure-design` (open register-2 pt2-025, Board answer 6).

Other cases:

- The role a team wants to hire for is not in the published frameworks: the team may request it (above); what the team does while it waits is open.
- The person will work in a high-wage area of the US. The published rate is still the South Carolina benchmark; whether adjustment bands exist is undecided (Management domain map, open question 4).
- The hire is in another country or region. The rate is based on the market of Durion's corporate headquarters there; the South Carolina rates do not carry over.

## Rules it depends on

- [Published roles and base pay](../policies/published-roles-and-base-pay.md) (Management Team, draft).
- [Hiring within corporate procedures](../policies/hiring-within-corporate-procedures.md) (Management Team, draft).
- Pay-transparency and equal-pay obligations: not in the catalog and no source in the RAG. See Open questions.

## Used by

- `pt:journey/member-hiring`, stage 3, "Opening of the vacancy within corporate hiring procedures".
- `mgmt:journey/role-and-pay-framework-publication`, stages 3 and 6.
- Also, per the journey maps: "Adding a role a team needs" (Management, stages 3 and 4); the yearly pay rate adjustment (Management, stages 1, 3 and 4); the company-wide people strategy journey (stage 6); employee HR enquiries (stage 2); the Management Team's own member hiring (stage 3); Business Support's training-material and framework-change journeys and its own hiring; the Technical Team's role-framework intake and advancement check.

## Specification

[`../specifications/role-and-pay-frameworks.feature`](../specifications/role-and-pay-frameworks.feature)

## Contract

[`../contracts/role-and-pay-frameworks.md`](../contracts/role-and-pay-frameworks.md) (draft)

## Open questions

1. Whether there are pay adjustment bands for employees in high-wage areas of the US (Management domain map, open question 4). The Board chose to decide later, once Durion has products and knows its people's states; meanwhile one rate applies everywhere in the US (third open register, P-41, 10 December 2026). The Board kept that choice: it returns when Durion knows which states its people work in and has its first operating budget (fifth open register, P-10, mgmt5-050, 11 December 2026). The base pay of a successor CEO or CTO is set by the board at appointment on a proposal benchmarked to South Carolina, and the Corporate secretary records it (R-33; contract guarantee 13).
2. Which pay data sources the benchmark uses, and which inflation measure the yearly adjustment uses and when.
3. Which corporate headquarters applies in each country or region outside the US; none is named.
4. Partly closed (steward survey Human Resources 12): a team may request a role and the Management Team decides. What a team does while it waits is open.
5. Partly closed (steward survey Human Resources 11): each role has one published rate. Whether that rate is a yearly or an hourly figure is still not recorded.
6. Who may see the published rates: the domain map says "the company intranet", and does not say whether candidates or the public see them. The answer may also depend on US state pay-transparency rules.
7. Glossary: "role" is used in two senses (published role with a pay rate; role as a set of responsibilities in the role maps). A term is proposed in the phase 5 notes.
8. Outside evidence is missing for pay-transparency, equal-pay and minimum-pay and overtime-classification rules (US federal and state first, then Canada): see the phase 5 notes.
