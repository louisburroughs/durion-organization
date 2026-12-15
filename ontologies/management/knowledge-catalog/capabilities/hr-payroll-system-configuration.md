---
id: mgmt:catalog/capability/hr-payroll-system-configuration
status: accepted
steward: mgmt:role/payroll-and-benefits-administrator
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [mgmt:capability/hr-payroll-system-configuration]
sources:
  - ontologies/management/domain-models/domain-map.md (Human Resources, Payroll & benefits; Shared Operations, Workplace technology & support; Decisions from review, "Who runs the corporation's HR/payroll and finance systems?")
  - ontologies/management/domain-models/context-map.md (Workplace technology & support to Payroll & benefits; Talent retention to Payroll & benefits)
  - ontologies/management/domain-models/journey-map.md
  - ontologies/management/knowledge-graph/graph.yaml
  - mgmt:catalog/policy/published-roles-and-base-pay
  - mgmt:catalog/capability/role-and-pay-frameworks
  - ontologies/management/domain-models/decisions-steward-survey.md (Human Resources 9)
  - ontologies/management/domain-models/decisions-steward-survey.md (Human Resources 11)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (mgmt-067)
---

# HR/payroll system configuration

Owns the configuration and the data of the corporation's HR/payroll system, on the platform administered in Workplace technology & support. This entry covers only what the journey *Defining and publishing roles and base pay* needs: loading the published base pay rates into the HR/payroll system once they are published. The other changes the capability makes (plans, payroll tax and leave set-up, profit-share eligibility, a system brought into use) are not covered.

## Where it sits

Payroll & benefits subdomain, Human Resources domain, Management Team. (A subdomain says where the responsibility lives; it does not act.) The system is split by layer, by decision: Payroll & benefits owns the configuration and the data; Workplace technology & support (Shared Operations) administers the platform, meaning accounts, integrations and vendor contact (Management domain map, Decisions from review, "Who runs the corporation's HR/payroll and finance systems?").

The roles and their rates are determined and published in Talent acquisition ([Role and pay frameworks](role-and-pay-frameworks.md)); nothing is determined here.

## Roles

- Accountable: Payroll and benefits administrator (`mgmt:role/payroll-and-benefits-administrator`).
- Contributing: Workplace technology administrator (`mgmt:role/workplace-technology-administrator`): platform administration, meaning accounts, integrations and vendor contact.
- In this journey the People and pay framework steward (`mgmt:role/people-and-pay-framework-steward`) is accountable for the published rates that are loaded; that role is not a contributor to this capability in the graph.

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate. Mode: AI-led and human-approved. Provider: in-house. Reason given in the graph: AI can prepare configuration and data changes; a role holder approves each because errors affect pay and personal data.

## Starts when

In this journey: the roles and their base pay rates have been published on the company intranet (stage 6) and are to be loaded into the HR/payroll system (stage 7).

## Ends when

In this journey: the HR/payroll system holds, for each published role, its published base pay rate, in a change a role holder approved.

## Exceptions

Settled by a recorded decision or an existing rule:

- The roles and rates are not published (a draft, or a revision not yet approved): nothing is loaded. Only the Management Team's published rates exist to load ([Published roles and base pay](../policies/published-roles-and-base-pay.md), points 1 and 2).
- A prepared change holds a rate that differs from the published one: it is not loaded. Rates are determined in Talent acquisition and base pay stays the published rate (same policy, points 1 and 6).
- What is asked for is platform work (accounts, integrations, vendor contact): it is not done here; it sits in Workplace technology & support (decision above).
- Employees already hold a role whose rate changes: their pay moves when the loaded rate takes effect, with no case approval; a role's one published rate is applied by rule (steward survey Human Resources 11).
- A change is tested before it takes effect; a loaded rate pays nobody until the system change is tested (steward survey Human Resources 11). The testing sits in this capability (open register mgmt-067).
- The employee record is held in the HR/payroll system; Payroll & benefits owns its data and Employment & separation records the employment facts (steward survey Human Resources 9).

Not settled; each is an open question:

- The form of a rate is not recorded (one figure or a range; a yearly or an hourly figure), so what exactly is loaded for a role is open.
- A load needs platform work first (for example an integration) and that work is not done.
- The person will work in a high-wage area of the US: whether adjustment bands exist, and so whether more than one rate per role is loaded, is not decided (Management domain map, open question 4).

## Rules it depends on

- [Published roles and base pay](../policies/published-roles-and-base-pay.md) (Management Team, draft): what is loaded is the published rate and nothing else (points 1, 2 and 6); the US benchmark does not say where people work (point 3); pay and reward decisions sit in Talent retention (point 5).
- "Payroll & benefits owns the configuration and data; Workplace technology & support administers the platform" (Management context map, Workplace technology & support to Payroll & benefits; Decisions from review). Recorded; no catalog entry.
- "Payroll pays what retention decides" (Management context map, Talent retention to Payroll & benefits). Recorded; no catalog entry.
- "Personal data stays inside this domain" (Management domain map, Human Resources). Recorded; no catalog entry (Management domain map, open question 8). The published rates are not personal data; the system's other data is.
- [Employment and payroll records an employer must keep](../policies/employment-and-payroll-records-kept.md) (Management Team, external constraint, draft; US federal and Canada federal only): the system's data includes pay records. Which capability keeps which record is open there.
- Business Support's security and privacy policies bind every team as they are (context-map design rules, `CLAUDE.md`). Which of them apply to this system's configuration and data is not in a catalog entry this entry rests on.

## Used by

- `mgmt:journey/role-and-pay-framework-publication`, stage 7, "Loading of rates into the HR/payroll system and alignment of Business Support materials".
- Also, per the Management graph (not covered by this entry): `mgmt:journey/hr-payroll-system-change` (stages 1 and 4), `mgmt:journey/yearly-pay-rate-adjustment` (stage 5), `mgmt:journey/benefits-programme-renewal` (stage 5), `mgmt:journey/employee-transfer-between-teams` (stage 3), `mgmt:journey/work-location-change` (stage 4), `mgmt:journey/internal-system-lifecycle` (stages 1 and 4).

## Specification

[`../specifications/hr-payroll-system-configuration.feature`](../specifications/hr-payroll-system-configuration.feature)

## Contract

[`../contracts/hr-payroll-system-configuration.md`](../contracts/hr-payroll-system-configuration.md) (draft)

## Open questions

1. **Closed** (steward survey Human Resources 11): pay moves when a loaded rate takes effect, with no case approval.
2. **Closed** (steward survey Human Resources 11; open register mgmt-067): a change is tested before it takes effect, and the testing sits in this capability as a precondition (contract precondition 4); no new capability, and the load stays with Role and pay frameworks.
3. The form of a published rate (a single figure or a range; yearly or hourly): Role and pay frameworks entry, open question 5; Payroll processing entry, open question 2.
4. Who approves a change: the graph says "a role holder approves each" and names only the accountable role. Whether the role holder who approves may be the one for whom the change was prepared is not recorded (a role question; Management domain map, open question 7).
5. How a need for platform work reaches Workplace technology & support, and what a load does while it waits. The context-map row carries platform administration to Payroll & benefits; its cross-domain contract is not written (it belongs to Workplace technology & support, the side that owns what is exposed).
6. Whether a load of rates needs the privacy and security check that `mgmt:journey/hr-payroll-system-change` (stage 3) places in Business Support. The rates themselves are not personal data.
7. **Closed** (steward survey Human Resources 9): the employee record is held in the HR/payroll system; Payroll & benefits owns its data and Employment & separation records the employment facts.
8. Whether rates for a country or region outside the US are loaded the same way: no corporate headquarters is named there (Role and pay frameworks entry, open question 3).
9. Outside evidence is missing: whether a law requires notice to an employee before a rate of pay changes, and what privacy law requires of an employer's HR system, depends on the US states where people work (not listed) and, in Canada, on the province. Nothing here states it.
