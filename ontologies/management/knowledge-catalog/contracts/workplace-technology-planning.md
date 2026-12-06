---
id: mgmt:catalog/contract/workplace-technology-planning
status: draft
steward: TBD
version: 0.1.0
supersedes:
contract_kind: capability
capability: mgmt:capability/workplace-technology-planning
graph_nodes: [mgmt:capability/workplace-technology-planning]
sources:
  - mgmt:catalog/capability/workplace-technology-planning
  - mgmt:catalog/specification/workplace-technology-planning
  - mgmt:catalog/policy/workplace-technology-within-security-and-access-policies
  - mgmt:catalog/policy/corporate-buying-sits-in-procurement
  - mgmt:catalog/contract/vendor-sourcing-and-selection
  - ontologies/management/domain-models/domain-map.md
  - ontologies/management/domain-models/context-map.md
  - ontologies/management/domain-models/journey-map.md
---

# Workplace technology planning: capability contract

Promises that, once the workplace technology plan calls for a new or replacement internal system and the owning function has stated what it needs, approved system requirements stand for sourcing to work from, stated within Business Support's security policies. It buys nothing and decides nothing about a system's configuration or data. It covers the requirements for one internal system only (`mgmt:journey/internal-system-lifecycle`, stage 1); making and agreeing the plan, reviewing current systems and the refresh decision for a device are not covered. "System requirements" is a proposed name for the result.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| That the plan calls for the system | That the workplace technology plan calls for a new or replacement internal system | Workplace technology & support (the plan; same subdomain). Open: whether the plan must be agreed first (entry, open question 6) | no | always |
| The owning function's needs | What the function that owns the system needs from it | Payroll & benefits; Accounting & financial reporting (journey map, stage 1). Open: no context-map row carries the needs to Workplace technology & support, and the owner of any other system is not decided (entry, open questions 2 and 3) | no | always |
| The state of the current systems | What exists and what state it is in, from the asset register | Workplace technology administrator (graph contribution, a candidate) | no | when a system is replaced |
| Recurring problems and needs | What support requests show, by kind and never by person | Workplace support agent (graph contribution, a candidate) | no | when there are any |
| Market and cost input | What the market offers and at what cost, by kind | Corporate buyer (graph contribution, a candidate) | no | Open |
| The security policies | Published policies | Security policy & risk (Business Support Team). Open: no context-map row carries them to the Management Team | no | always |
| The approval or the decline of the drafted requirements | A role holder's decision | Workplace technology planner | no | always, before requirements stand (graph mode, a candidate) |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The drafted system requirements | What is needed from the system, for approval | Workplace technology planner | no |
| The system requirements | What is needed from the system, approved | Procurement (Vendor sourcing and selection; same domain), as the need for a purchase. Context-map row Procurement to Workplace technology & support, "Devices and software". Open: whether the owning function also receives them (entry, open question 1) | no |
| A need about a system's configuration or data | What the owning function needs configured or loaded, recorded and not decided | The subdomain that owns the system's configuration and data. Open: no context-map row carries it | no |

No input or output is a fact about a person. Needs drawn from support requests are stated by kind.

## Preconditions

1. The workplace technology plan calls for the new or replacement internal system (trigger of `mgmt:journey/internal-system-lifecycle`, a candidate; "The requirements for an internal system are stated with the owning function").
2. The function that owns the system has stated what it needs from it (journey map, stage 1; same scenario). Open: which function owns a system other than the HR/payroll system, the finance system and the billing service.
3. Business Support's security policies are published (`mgmt:catalog/policy/workplace-technology-within-security-and-access-policies`; same scenario). Open: their content is not in the repository.
4. The Workplace technology planner has approved the drafted requirements ("Requirements do not stand before they are approved"; graph mode, a candidate). Needed for guarantee 1 only.

## Guarantees

1. Once approved, the system requirements stand for sourcing to work from ("The requirements for an internal system are stated with the owning function").
2. The system requirements are stated within Business Support's security policies (same scenario).
3. No system requirements stand before the Workplace technology planner has approved them, and declined requirements do not stand ("Requirements do not stand before they are approved").
4. What the requirements call for is sourced and bought in Procurement; nothing is sourced or bought here ("What the requirements call for is bought through Procurement").
5. It decides nothing about the configuration or the data of the HR/payroll system, the finance system or the billing service; such a need is recorded and left to the subdomain that owns them ("Requirements leave a system's configuration and data to its owner").

## Error behaviour

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| Requirements are asked for a system the workplace technology plan does not call for | `mgmt.not-ready.system-not-called-for-in-workplace-technology-plan` | Nothing is drafted | Takes the need to the planning of workplace technology and internal systems. Open: whether the plan must be agreed (entry, open question 6) |
| Requirements are to be drafted and the owning function has not stated what it needs | `mgmt.not-ready.owning-function-needs-not-stated` | Nothing is drafted | Asks the owning function for its needs. Open: how they cross (entry, open question 2) |
| The system's owning function is needed and no decision names it | `mgmt.undecided.owning-function-of-internal-system-not-defined` | Open | Stops and raises the open question (entry, open question 3) |
| The security policies are not published | `mgmt.undecided.security-and-access-policies-not-defined` (existing) | Open | Stops and raises the open question |
| The requirements are relied on, or passed to sourcing, and have not been approved | `mgmt.not-ready.system-requirements-not-approved` | No requirements stand (guarantee 3) | Brings the drafted requirements to the Workplace technology planner |
| The Workplace technology planner does not accept the drafted requirements | `mgmt.declined.system-requirements-not-accepted` | The requirements do not stand | Changes the draft and proposes it again. Open: on what grounds requirements are declined |
| The system requirements are asked for and none has been stated for the system | `mgmt.not-found.system-requirements-not-stated` | Nothing is returned as the requirements; a draft is never returned as approved | Starts the requirements with the owning function |
| It is asked to source or buy what the requirements call for | `mgmt.not-permitted.sourcing-and-buying-sit-in-procurement` | Nothing is sourced or bought here (guarantee 4) | Takes the need for a purchase to Procurement; see the [sourcing contract](vendor-sourcing-and-selection.md) |
| It is asked to decide the configuration or the data of the HR/payroll system, the finance system or the billing service | `mgmt.not-permitted.system-configuration-or-data-change` (existing) | Nothing is decided here (guarantee 5) | Asks the subdomain that owns the system's configuration and data |
| The needs conflict with each other or with the security policies | `mgmt.undecided.system-needs-in-conflict` | Open | Stops and raises the open question (entry, Exceptions) |
| The requirements do not fit the funding the plan was agreed with | `mgmt.undecided.system-requirements-beyond-plan-funding` | Open | Stops and raises the open question (entry, open question 7) |
| The plan changes, or no longer calls for the system, after the requirements are stated | `mgmt.undecided.plan-changed-after-system-requirements` | Open | Stops and raises the open question (entry, Exceptions) |

## Rules enforced

- `mgmt:catalog/policy/workplace-technology-within-security-and-access-policies`: precondition 3, guarantee 2 and, for its point 3, guarantee 4.
- `mgmt:catalog/policy/corporate-buying-sits-in-procurement`: guarantee 4.
- The split of platform administration from configuration and data (Management domain map, Decisions from review; no catalog rule): guarantee 5.
- The capability's candidate mode (graph: "a role holder approves it because it commits spending and priorities"): precondition 4 and guarantee 3. A candidate, not a rule.

## Related capabilities

Edges to other capabilities of the journey *Introducing, running and retiring an internal system*.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| Workplace technology planning (`mgmt:capability/workplace-technology-planning`) | precedes | Vendor sourcing and selection (`mgmt:capability/vendor-sourcing-and-selection`) | Order of the journey: requirements at stage 1, sourcing and contracting at stage 2. The sourcing contract's precondition 1 is "a need for a purchase has been stated", and the glossary lets the workplace technology plan state one; whether approved system requirements are a condition of sourcing is not recorded, so no `requires` is reported |
| Workplace technology planning | parallel_with | HR/payroll system configuration (`mgmt:capability/hr-payroll-system-configuration`) | Same stage, "Requirements with the owning function"; the owning function states its needs while the requirements are gathered |
| Workplace technology planning | parallel_with | Finance system configuration (`mgmt:capability/finance-system-configuration`) | Same stage, for the same reason |

## Links

- Capability entry: [`../capabilities/workplace-technology-planning.md`](../capabilities/workplace-technology-planning.md)
- Specification: [`../specifications/workplace-technology-planning.feature`](../specifications/workplace-technology-planning.feature)
- Rules: [`../policies/workplace-technology-within-security-and-access-policies.md`](../policies/workplace-technology-within-security-and-access-policies.md); [`../policies/corporate-buying-sits-in-procurement.md`](../policies/corporate-buying-sits-in-procurement.md)
- Decisions: Management domain map, Decisions from review, "Who plans the company's internal (non-product) systems and disposes of old equipment?"; "Who runs workplace technology and buys for the corporation?"; "Who runs the corporation's HR/payroll and finance systems?"; "Is the standard billing service part of the finance system?".
- Cross-domain contracts it relies on: none. Procurement is in the same domain, where the subdomains may share a model. The owning functions' needs cross from Human Resources and from Finance & Investor Relations with no context-map row, and the security policies cross from Business Support with no context-map row; no cross-domain contract was written for either. The three context-map rows from Workplace technology & support (platform administration; staff accounts and access) are carried out in company software administration, not here.

## Open questions

1. What the stage produces, who approves it, and whether the owning function must accept it (entry, open question 1). It decides precondition 4 and guarantee 3.
2. How the owning function's needs reach Workplace technology & support (entry, open question 2).
3. Which function owns any other internal system, and whether the billing service is in this journey (entry, open questions 3 and 4).
4. Whether a security and data check belongs to this stage (entry, open question 5).
5. Whether the plan must be agreed first, and what follows when requirements do not fit its funding or the plan changes (entry, open questions 6 and 7).
6. Whether approved system requirements are a condition of sourcing; it decides whether the first edge above is `requires`.
7. Whether the same contract holds for the capability's other uses (entry, open question 10).
