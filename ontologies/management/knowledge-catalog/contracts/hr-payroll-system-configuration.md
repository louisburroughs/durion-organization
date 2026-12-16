---
id: mgmt:catalog/contract/hr-payroll-system-configuration
status: accepted
steward: mgmt:role/payroll-and-benefits-administrator
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: mgmt:capability/hr-payroll-system-configuration
graph_nodes: [mgmt:capability/hr-payroll-system-configuration]
sources:
  - mgmt:catalog/capability/hr-payroll-system-configuration
  - mgmt:catalog/specification/hr-payroll-system-configuration
  - mgmt:catalog/policy/published-roles-and-base-pay
  - mgmt:catalog/contract/role-and-pay-frameworks
  - ontologies/management/domain-models/domain-map.md
  - ontologies/management/domain-models/context-map.md
  - ontologies/management/domain-models/journey-map.md
  - ontologies/management/domain-models/decisions-steward-survey.md (Human Resources 11)
  - ontologies/management/domain-models/decisions-steward-survey.md (Shared Operations 12)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (mgmt-067)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (mgmt-044)
---

# HR/payroll system configuration: capability contract

Promises Human Resources that the HR/payroll system holds the published base pay rate for each published role, loaded in a change a role holder approved, and that nothing but a published rate is loaded. It covers only the loading of published rates (`mgmt:journey/role-and-pay-framework-publication`, stage 7); the capability's other configuration and data changes are not covered.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The published roles and their base pay rates | Published role; published pay rate (Management glossary). Open: the form of a rate (entry, open question 3) | Talent acquisition (Role and pay frameworks) | no | always |
| That the platform work a load needs is done | A fact about the platform: accounts, integrations or vendor contact | Workplace technology & support | no | when a load needs platform work. Open: how the need reaches it (entry, open question 5) |
| The approval or *Proposed:* the decline of a prepared change | A role holder's decision on the change | Payroll and benefits administrator. Open: whether the approver may be the role holder the change was prepared for (entry, open question 4) | no | always, before a change takes effect |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The rates the HR/payroll system holds | For each published role, the base pay rate loaded | Payroll & benefits (held there, with the system's configuration and data) | no |
| *Proposed.* Whether the loaded rates are the published ones | Same / differ, per published role | Payroll and benefits administrator | no |

No input or output states the pay of a named person: the rate belongs to the role. The HR/payroll system's other data is personal data held in Payroll & benefits and is outside this contract.

## Preconditions

1. The roles and their base pay rates are published (`mgmt:capability/role-and-pay-frameworks`; `mgmt:catalog/policy/published-roles-and-base-pay`, points 1 and 2; specification, "Roles and rates that are not published are not loaded").
2. The change is a change to the system's configuration or data, not to its platform (Management domain map, Decisions from review, "Who runs the corporation's HR/payroll and finance systems?"; specification, "Platform work is not done as configuration").
3. Where a load needs platform work, Workplace technology & support has done it (Management context map, Workplace technology & support to Payroll & benefits). Open: what a load does while it waits (entry, Exceptions).
4. The configuration change that carries a loaded pay rate has been tested; a loaded rate takes effect only after that (steward survey Human Resources 11; open register mgmt-067). The testing sits in this capability, not in a new one; the load itself stays with `mgmt:capability/role-and-pay-frameworks`.

## Guarantees

1. After an approved load the HR/payroll system holds, for each published role, its published base pay rate ("The published base pay rates are loaded into the HR/payroll system").
2. *Proposed.* A prepared change does not take effect until a role holder has approved it; until then the system holds what it held before ("A prepared change does not take effect until a role holder approves it"; rests on the capability's candidate mode).
3. A rate that differs from the published pay rate is never loaded, and no rate is determined or altered here ("Only a published rate is loaded"; policy points 1 and 6).
4. Roles and rates that are not published are never loaded ("Roles and rates that are not published are not loaded").
5. Platform matters (accounts, integrations, vendor contact) are not changed here ("Platform work is not done as configuration").
6. The load makes no pay and reward decision. When a loaded rate takes effect, the pay of every employee who holds the role moves to it by rule, with no case approval ("Pay moves when a loaded rate takes effect"; steward survey Human Resources 11).
7. A loaded rate does not take effect until the system change has been tested ("A loaded rate takes effect only after the change is tested"; steward survey Human Resources 11).
8. Payroll & benefits is the owning function of the HR/payroll system: it states and accepts the system's requirements before sourcing, with a security and data check, confirms who has access, and keeps or disposes of its own records; Workplace technology & support runs the platform (Shared Operations 12). No scenario covers it yet: this contract covers only the loading of rates.

## Error behaviour

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| A load is asked for and the roles and rates are not published | `mgmt.not-ready.published-rates-not-available` | Nothing is loaded | Waits for the frameworks to be published (Role and pay frameworks) |
| A prepared change holds a rate that differs from the published one | `mgmt.declined.rate-differs-from-published` | The change is not loaded; the system holds what it held before | Prepares the change again from the published rates. A change to a rate itself is a change to the role and pay frameworks |
| *Proposed.* A change was to take effect and no role holder has approved it | `mgmt.not-ready.configuration-change-not-approved` | The system holds what it held before | Takes the change to approval |
| *Proposed.* The role holder declines a prepared change | `mgmt.declined.configuration-change-not-accepted` | The change does not stand; the system holds what it held before | Changes the prepared change and proposes it again |
| What is asked for is platform work | `mgmt.not-permitted.platform-work-not-configuration` | Nothing is changed here | Takes it to Workplace technology & support |
| *Proposed.* A load needs platform work that is not done | `mgmt.not-ready.platform-work-not-done` | Nothing is loaded. Open: how the need reaches Workplace technology & support | Waits for the platform work |
| *Proposed.* The form of the rate to load is not defined (figure or range; yearly or hourly) | `mgmt.undecided.published-rate-form` | Nothing is assumed about the form | Stops and raises the open question (entry, open question 3) |
| A loaded rate is to take effect and the configuration change that carries it has not been tested | `mgmt.not-ready.configuration-change-not-tested` | The loaded rate does not take effect (guarantee 7, precondition 4) | Tests the change and records the result, then takes it to approval |
| *Proposed.* More than one rate per role is asked for a high-wage area of the US | `mgmt.undecided.high-wage-area-adjustment` (existing) | The published rate stays the South Carolina benchmark | Uses the published rate; the question is parked (Management domain map, open question 4) |

## Rules enforced

- `mgmt:catalog/policy/published-roles-and-base-pay`: precondition 1; guarantees 1, 3, 4 and 6.
- Management domain map, Decisions from review, "Who runs the corporation's HR/payroll and finance systems?" (no catalog entry): precondition 2 and guarantee 5. Shared Operations 12 (steward survey): guarantee 8.
- The capability's candidate mode (graph: "a role holder approves each because errors affect pay and personal data"): guarantee 2. A candidate, not a rule.

## Related capabilities

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| HR/payroll system configuration | requires | Role and pay frameworks (`mgmt:capability/role-and-pay-frameworks`) | Precondition 1 holds only because the frameworks were published (journey stages 6 and 7) |
| HR/payroll system configuration | parallel_with | Role and pay framework alignment (`bss:capability/role-and-pay-framework-alignment`) | Both follow publication in stage 7; neither is produced from the other |
| Internal corporate announcements (`mgmt:capability/internal-corporate-announcements`) | precedes | HR/payroll system configuration | Stage 6 comes before stage 7 in the journey map; mere order, nothing is handed over |

## Links

- Capability entry: [`../capabilities/hr-payroll-system-configuration.md`](../capabilities/hr-payroll-system-configuration.md)
- Specification: [`../specifications/hr-payroll-system-configuration.feature`](../specifications/hr-payroll-system-configuration.feature)
- Rules: [`../policies/published-roles-and-base-pay.md`](../policies/published-roles-and-base-pay.md)
- Decisions: Management domain map, Decisions from review, "Who runs the corporation's HR/payroll and finance systems?", "How are roles and base pay set?"
- Cross-domain contracts it relies on: none written. The context-map row Workplace technology & support to Payroll & benefits ("Platform administration of the HR/payroll system (accounts, integrations, vendor contact)") has no contract yet; it belongs to Workplace technology & support, which owns what is exposed.

## Open questions

1. Settled (guarantee 6; steward survey Human Resources 11). `mgmt.undecided.loaded-rate-and-current-employees-pay` is no longer used here.
2. Settled (guarantee 7, precondition 4; steward survey Human Resources 11; open register mgmt-067): the testing before a rate takes effect sits in this capability. `mgmt.undecided.configuration-change-testing` is replaced by `mgmt.not-ready.configuration-change-not-tested`.
3. Who may approve a change, and whether the approver may be the role holder the change was prepared for (entry, open question 4).
4. The published rates pass from Talent acquisition to Payroll & benefits inside Human Resources, where subdomains may share a model; no context-map row names it and none is needed for a cross-domain contract.
5. How a need for platform work reaches Workplace technology & support: the context-map row runs one way (entry, open question 5).
6. Whether the same contract holds for the capability's other uses (plans, tax and leave set-up, eligibility, a new system), which touch personal data: not written here.
