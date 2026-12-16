---
id: mgmt:catalog/contract/workplace-service-management
status: accepted
steward: mgmt:role/workplace-support-agent
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: mgmt:capability/workplace-service-management
graph_nodes: [mgmt:capability/workplace-service-management]
sources:
  - mgmt:catalog/capability/workplace-service-management
  - mgmt:catalog/specification/workplace-service-management
  - mgmt:catalog/policy/workplace-technology-within-security-and-access-policies
  - mgmt:catalog/contract/workplace-technology-planning
  - mgmt:catalog/contract/workplace-user-support
  - ontologies/management/domain-models/domain-map.md
  - ontologies/management/domain-models/context-map.md
  - ontologies/management/domain-models/journey-map.md
  - ontologies/management/domain-models/decisions-steward-survey.md (Shared Operations 15)
---

# Workplace service management: capability contract

Promises the review of current systems and service performance that it receives the performance and cost of workplace technology support over the period, taken against an approved support offering, with recurring problems and needs by kind and never by person. It also promises that how support is offered stands only once approved and stays within Business Support's security and access policies. It resolves no support request and changes nothing in the workplace technology plan. It covers `mgmt:journey/workplace-technology-planning-cycle`, stage 2; the intake and the closure of a single support request are not covered. "Support offering" and "support performance summary" are proposed names.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| That a review is due | That a planning point, or a significant change in needs, has brought the review of current systems and service performance | Workplace technology & support (Workplace technology planning; same subdomain). *Proposed:* Open: which planning points there are | no | always |
| The support requests of the period | What was asked, how it was resolved and whether it was confirmed; used to measure, and passed on by kind only | Workplace technology & support (Workplace user support; same subdomain). *Proposed:* Open: what is kept about a support request and for how long | yes; held in Workplace technology & support | always |
| *Proposed.* The cost of support | What workplace technology support cost over the period | Open: where the cost is held is not recorded and no context-map row carries it (entry, open question 3) | no | Open |
| *Proposed.* The measures of performance | Which measures are taken, and over what period | Open: not recorded (entry, open question 2) | no | always |
| The security and access policies | Published policies | Business Support Team (Security policy & risk and Identity & access management), on the row "Security and access policies" | no | when a support offering is drafted or approved |
| *Proposed.* The fit with the workplace technology plan | Whether the support offering fits the plan | Workplace technology planner (graph contribution, a candidate) | no | Open |
| *Proposed.* The approval or the decline of a drafted support offering | A role holder's decision | Workplace support agent (graph mode and accountable role, candidates) | no | always, before a support offering stands |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The support performance summary | The performance and cost of support over the period, taken against the support offering, and recurring problems and needs by kind | Workplace technology planner; Workplace technology administrator (roles of the journey's stage 2); Workplace technology planning takes "Recurring problems and needs" from it (its contract, Inputs) | no: by kind, never by person |
| *Proposed.* The drafted support offering | How support is to be offered, requested and resolved, for approval | Workplace support agent | no |
| *Proposed.* The support offering | How support is offered, requested and resolved, approved | Workplace technology & support (Workplace user support; same subdomain). Open: how the people who use workplace technology learn of it | no |

## Preconditions

1. A planning point in the Management Team's own budget cycle, or a significant change in needs, has brought the review (trigger and stage 2 of the journey, candidates; "The review receives the performance and cost of support").
2. *Proposed.* A support offering approved by the Workplace support agent stands (same scenario; "How support is offered does not stand before it is approved"). Needed for guarantee 1.
3. *Proposed.* The measures of performance, and the period, are defined (graph mode reason, "measured by rule", a candidate). Open: they are not recorded. Needed for guarantee 1.
4. Business Support's security and access policies are published (`mgmt:catalog/policy/workplace-technology-within-security-and-access-policies`; "The support offering stays within the security and access policies"). Open: their content is not in the repository. Needed for guarantees 3 and 4.

## Guarantees

1. The review has the support performance summary for the period: the performance and cost of workplace technology support, taken against the support offering ("The review receives the performance and cost of support").
2. The summary shows recurring problems and needs by kind and never by person; nothing about a person leaves the support records through it (same scenario; planning contract, input "Recurring problems and needs").
3. *Proposed.* No support offering stands before the Workplace support agent has approved it, a declined one does not stand, and nothing is measured against a draft as if it were agreed ("How support is offered does not stand before it is approved").
4. An approved support offering is within Business Support's security and access policies and has support grant no access ("The support offering stays within the security and access policies").
5. It changes nothing in the workplace technology plan: the plan is changed in Workplace technology planning and agreed by consensus ("The measure informs the plan and changes nothing in it"). It resolves no support request (entry, Where it sits).
6. The approved support offering is where the limits within which AI resolves a support request with no person present are set, and it keeps every effect that cannot be undone or that reaches outside for a person to confirm (Shared Operations 15, read with `mgmt:catalog/contract/workplace-user-support`, guarantee 8). No scenario; what the limits are is not recorded.

## Error behaviour

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| *Proposed.* The support offering is asked for, or a measure is to be taken against it, and none has been stated | `mgmt.not-found.support-offering-not-stated` | Nothing is returned as the support offering and nothing is measured against one | Has a support offering drafted and brought for approval |
| *Proposed.* A drafted support offering is relied on, or measured against, and has not been approved | `mgmt.not-ready.support-offering-not-approved` | No support offering stands (guarantee 3) | Brings the draft to the Workplace support agent |
| *Proposed.* The Workplace support agent does not accept the drafted support offering | `mgmt.declined.support-offering-not-accepted` | The draft does not stand; an earlier approved support offering, if any, still does | Changes the draft and proposes it again. Open: on what grounds one is declined |
| *Proposed.* Performance is to be measured and no rule states which measures are taken or over what period | `mgmt.undecided.support-performance-measures-not-defined` | Open; no measure is invented | Stops and raises the open question (entry, open question 2) |
| *Proposed.* The cost of support is needed and no source says where it is held or how it crosses | `mgmt.undecided.support-cost-source-not-defined` | Open; the summary gives no cost | Stops and raises the open question (entry, open question 3) |
| *Proposed.* The period holds no support requests to measure | `mgmt.not-found.support-requests-not-found-for-period` | Nothing is measured and nothing is assumed about performance | Checks the period. Open: what the review is told |
| *Proposed.* The security and access policies are not published | `mgmt.undecided.security-and-access-policies-not-defined` (existing) | Open | Stops and raises the open question |
| *Proposed.* The support offering is to state the limits set for AI and they are not set | `mgmt.undecided.support-limits-not-set` (existing) | The limits are part of the approved offering (guarantee 6; Shared Operations 15); what they are is open | Stops and raises the open question (entry, open question 1) |
| A drafted support offering would have support grant, change or remove access | `mgmt.not-permitted.access-granted-in-identity-access-management` (existing) | No support offering stands with that content (guarantee 4) | Removes it from the draft; access is asked of Identity & access management (Business Support Team) |
| The summary, or a measure, is asked for by person | `mgmt.not-permitted.support-measure-by-person` | Nothing about a person is given (guarantee 2) | Asks for it by kind. Open: whether any measure by person is allowed (entry, open question 7) |
| It is asked to change or agree the workplace technology plan | `mgmt.not-permitted.plan-change-sits-in-workplace-technology-planning` | Nothing in the plan is changed (guarantee 5) | Takes the matter to Workplace technology planning; the plan is agreed by consensus |
| *Proposed.* The measure shows support does not fit the plan or performs badly, and what follows beyond a proposed change to the support offering is needed | `mgmt.undecided.support-performance-shortfall-follow-up` | Open | Stops and raises the open question (entry, open question 8) |

## Rules enforced

- `mgmt:catalog/policy/workplace-technology-within-security-and-access-policies`: precondition 4 and guarantee 4.
- The split of accounts and access (Management domain map, Decisions from review, 4 December 2026; no catalog rule): guarantee 4.
- The capability's candidate mode (graph: "a role holder approves how support is offered"): precondition 2 and guarantee 3. A candidate, not a rule.
- No personal data leaves the support records through the summary (planning contract's input, "by kind and never by person"; no catalog rule): guarantee 2.

## Related capabilities

Edges to other capabilities of the journey *Planning workplace technology and internal systems*.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| Workplace service management (`mgmt:capability/workplace-service-management`) | parallel_with | Workplace technology planning (`mgmt:capability/workplace-technology-planning`) | Same stage, "Review of current systems and service performance". The planning contract takes "Recurring problems and needs" as an input "when there are any", so it is not a precondition and no `requires` is reported |
| Workplace service management | parallel_with | Workplace asset register (`mgmt:capability/workplace-asset-register`) | Same stage: the register gives the state of the current systems while service management gives the performance of support |

No edge is reported to the stage 3 checks (Security risk assessment, Data protection impact checks): they are made of the plan, and no source relates them to this capability.

## Links

- Capability entry: [`../capabilities/workplace-service-management.md`](../capabilities/workplace-service-management.md)
- Specification: [`../specifications/workplace-service-management.feature`](../specifications/workplace-service-management.feature)
- Rules: [`../policies/workplace-technology-within-security-and-access-policies.md`](../policies/workplace-technology-within-security-and-access-policies.md)
- Decisions: Management domain map, Decisions from review, "Who runs workplace technology and buys for the corporation?"; "Who plans the company's internal (non-product) systems and disposes of old equipment?"; "Where does granting a new employee's access to company systems sit" (4 December 2026).
- Cross-domain contracts it relies on: none. The summary goes to Workplace technology planning in the same subdomain. The cost of support has no recorded source and no context-map row. The security and access policies cross from Business Support on the row "Security and access policies"; no cross-domain contract was written for either.

## Open questions

1. What the support offering contains, and whether the limits set for AI are part of it (entry, open question 1).
2. Which measures of performance are used and over what period (entry, open question 2). Precondition 3 cannot hold until they are defined.
3. Where the cost of support comes from (entry, open question 3).
4. Who approves the support offering, and whether the Workplace technology planner must accept its fit with the plan (entry, open question 4). It decides precondition 2 and guarantee 3.
5. Whether any measure may be taken by person (entry, open question 7).
6. What follows when support performs badly or does not fit the plan (entry, open question 8).
7. Whether the same contract holds for the capability's uses in *Resolving a workplace support request* (entry, open question 9).
